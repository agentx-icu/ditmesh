part of 'tim2tox_identity_service.dart';

const _deletionCleanupPending = ChatException(
  'identity_deletion_pending',
  'The identity was removed and its on-disk cleanup is pending',
);

/// Recovery from a restore the process did not survive, and the guard that
/// keeps the profile tree untouched while a native teardown is unconfirmed.
///
/// Current restores use a journal. On older builds a crash between two
/// renames could leave no root and the previous identity in an unmarked
/// staging directory. Roll back those stages as well. Callers hold the
/// mutation lock.
extension _IdentityRecovery on Tim2ToxIdentityService {
  Future<void> _deleteIdentity() async {
    _opened = null;
    if (await _finishCommittedDeletion()) return;
    final authenticated = _record;
    final record =
        authenticated ?? await IdentityRecord.read(_paths.identityFile);
    final password = _sessionPassword;
    final rollback = <Future<void> Function()>[];
    try {
      await _prepareForReplacement();
      await _disconnectImpl();
      _requireTeardownConfirmed();
      if (record != null) {
        final publicKey = record.toIdentity().publicKey;
        for (final store in _dataStores.whereType<IdentityDeletionStore>()) {
          rollback.add(await store.clearForIdentityDeletion(publicKey));
        }
        final store = _store;
        if (store != null && record.toxId.length >= 16) {
          final prefix = record.toxId.substring(0, 16).toUpperCase();
          bool belongsToIdentity(String key) =>
              Tim2ToxPreferencesAdapter.ownsPreferenceKey(key, prefix);
          final before = KvSnapshot.capture(store, includes: belongsToIdentity);
          rollback.add(
            () => before.restore(store, includes: belongsToIdentity),
          );
        }
      }
      Future<void> removeFiles() async {
        if (record != null) await _clearPreferences(record.toxId);
        await _paths.commitDeletion();
      }

      if (record == null) {
        await removeFiles();
      } else {
        await _verifier.replacePassword(record.toxId, null, removeFiles);
      }
    } on Object catch (error, stack) {
      for (final restore in rollback.reversed) {
        try {
          await restore();
        } on Object catch (e, st) {
          _logger.error(
            '[Identity] deletion preference rollback failed',
            e,
            st,
          );
        }
      }
      _restoreAuthentication(
        _paths.profileExists ? authenticated : null,
        password,
      );
      Error.throwWithStackTrace(error, stack);
    }
    // The rename committed. Cleanup failure must not restore preferences,
    // re-publish the old identity, or expose a recoverable import stage.
    if (await _finishCommittedDeletion()) return;
    _recoveryBlocked = false;
    _forgetIdentity();
  }

  Future<bool> _finishCommittedDeletion() async {
    if (!await _paths.deletionCommitted) return false;
    try {
      _requireTeardownConfirmed();
      await _paths.finishDeletion();
    } on Object catch (error, stack) {
      _logger.error(
        '[Identity] could not clean up deleted identity',
        error,
        stack,
      );
      _blockRestoreAccess();
      throw _deletionCleanupPending;
    }
    _recoveryBlocked = false;
    _forgetIdentity();
    return true;
  }

  void _restoreAuthentication(IdentityRecord? authenticated, String? password) {
    if (authenticated == null) {
      _forgetIdentity();
      return;
    }
    _sessionPassword = password;
    _publish(authenticated);
  }

  Future<void> _clearPreferences(String toxId) async {
    final store = _store;
    if (store == null || toxId.length < 16) return;
    await Tim2ToxPreferencesAdapter(
      store,
      accountPrefix: toxId.substring(0, 16).toUpperCase(),
    ).clear();
  }

  /// Returns false while a previous identity is still waiting in staging:
  /// this attempt failed, or several candidates make the choice ambiguous.
  /// `inspect` / `open` / `unlock` then report no identity as before (the
  /// next start retries), but `create` must not install a new root over it.
  Future<bool> _recoverInterruptedImport({bool requireCleanup = false}) async {
    if (await _finishCommittedDeletion()) return true;
    await _recoverJournaledImports(requireCleanup: requireCleanup);
    if (_paths.profileExists) return true;
    final List<Directory> stages;
    try {
      stages = await _paths.interruptedImports();
    } on Object catch (e, st) {
      _logger.error(
        '[Identity] could not look for interrupted restores',
        e,
        st,
      );
      return false;
    }
    if (stages.isEmpty) return true;
    if (stages.length > 1) {
      // Ambiguous: never pick, never delete. Left for deleteIdentity.
      _logger.error(
        '[Identity] ${stages.length} interrupted restores found; not recovering',
      );
      return false;
    }
    final stage = stages.single;
    final previous = IdentityPaths(IdentityPaths.previousInStage(stage));
    try {
      _requireTeardownConfirmed();
      final old = await IdentityRecord.read(previous.identityFile);
      final staged = await IdentityRecord.read(
        IdentityPaths(p.join(stage.path, 'identity')).identityFile,
      );
      // Verifier first, tree second: the stage is the durable record that
      // recovery is still owed. Death or a secure-store failure here leaves
      // it in place, and the next start retries the whole thing; moving the
      // tree first would end recovery with a verifier nobody fixes.
      await _reconcileVerifier(previous, old, staged);
      await Directory(previous.root).rename(_paths.root);
      await stage.delete(recursive: true);
      _logger.info(
        '[Identity] recovered the previous identity after an interrupted restore',
      );
      return true;
    } on Object catch (e, st) {
      _logger.error(
        '[Identity] recovery of the previous identity failed',
        e,
        st,
      );
      return false;
    }
  }

  /// The restore had already written the incoming identity's verifier
  /// (`replacePassword` commits it before the swap). A different Tox ID
  /// leaves an orphan to remove. The same Tox ID now carries the backup's
  /// password state: an encrypted previous profile proves its own password
  /// and `_unlock` repairs the verifier, but a plaintext one would be
  /// reported locked behind a password it was never protected with.
  Future<void> _reconcileVerifier(
    IdentityPaths previous,
    IdentityRecord? old,
    IdentityRecord? staged,
  ) async {
    if (staged != null &&
        (old == null || !PasswordVerifier.sharesKey(staged.toxId, old.toxId))) {
      await _verifier.removePassword(staged.toxId);
      return;
    }
    if (old == null) return;
    final bytes = await File(previous.profileFile).readAsBytes();
    if (_crypto.isEncrypted(bytes)) return;
    await _verifier.removePassword(old.toxId);
    if (old.hasPassword) {
      // Its old verifier hash is gone with the overwrite; the file is plain.
      await old.copyWith(hasPassword: false).write(previous.identityFile);
    }
  }

  /// Nothing may snapshot, replace, rewrite or delete the profile tree while
  /// a stopped session's native instance might still write into it (see
  /// [ChatEngine.nativeTeardownConfirmed]). Checked after [_disconnectImpl]
  /// at every such site, because a stop that failed earlier is not retried
  /// when `_started` is already false.
  void _requireTeardownConfirmed() {
    if (_engine.nativeTeardownConfirmed) return;
    throw const ChatException(
      'teardown_unconfirmed',
      'The previous Tox session has not fully stopped',
    );
  }

  /// Encrypts `tox_profile.tox` in place when a session password is held and
  /// the file is the open identity's plaintext. No-op otherwise (another
  /// identity's file is never encrypted under this one's password). Atomic
  /// rename.
  Future<void> _encryptProfileAtRest() async {
    final password = _sessionPassword;
    if (password == null || password.isEmpty) return;
    final file = File(_paths.profileFile);
    if (!await file.exists()) return;
    final bytes = await file.readAsBytes();
    if (bytes.isEmpty || _crypto.isEncrypted(bytes)) return;
    if (!_ownsPlaintextProfile(bytes)) return;
    if (!_engine.nativeTeardownConfirmed) {
      // A zombie native save could overwrite the ciphertext with plaintext
      // behind our back; retried on the next disconnect or stop.
      _logger.error(
        '[Identity] profile left as is: native teardown unconfirmed',
      );
      return;
    }
    await _writeAtomic(file, _crypto.encrypt(bytes, password));
  }

  static Future<void> _writeAtomic(File target, Uint8List bytes) =>
      writeBytesAtomic(target, bytes);
}
