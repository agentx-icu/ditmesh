part of 'tim2tox_identity_service.dart';

/// The export preview of a complete encrypted backup (F10): what the open
/// identity holds per category. Snapshot and restore: `identity_backup_v2.dart`.
extension _BackupInventory on Tim2ToxIdentityService {
  Future<BackupInventory> _backupInventory() async {
    final record = _requireRecord();
    await _persist();
    final sizes = <BackupCategory, BackupCategorySize>{};
    void add(BackupCategory c, int bytes) {
      final was = sizes[c] ?? BackupCategorySize.zero;
      sizes[c] = BackupCategorySize(
        items: was.items + 1,
        bytes: was.bytes + bytes,
      );
    }

    add(BackupCategory.identity, await File(_paths.profileFile).length());
    final queue = await BackupSnapshot.readQueue(
      _paths,
      requireReadable: false,
    );
    var restoredPending = 0;
    final training = await _trainingBackupFiles(requiresReadable: (_) => false);
    for (final (rel, file) in training) {
      if (rel == BackupSnapshot.bookmarksFile) {
        add(BackupCategory.conversationMeta, await file.length());
      } else if (rel == BackupSnapshot.restoredPendingFile) {
        restoredPending = BackupSnapshot.pendingItems(
          await file.readAsBytes(),
        ).length;
      } else {
        add(BackupCategory.training, await file.length());
      }
    }
    final uncertain = queue.where((row) => row.deliveryUnconfirmed).toList();
    final delivered = <QueuedRow>{};
    for (final (relative, file) in await BackupSnapshot.historyFiles(
      _paths.historyDirectory,
    )) {
      add(BackupCategory.chatHistory, await file.length());
      if (queue.isNotEmpty) {
        BackupSnapshot.withoutQueued(
          relative,
          await file.readAsBytes(),
          queue,
          delivered: delivered,
        );
      }
    }
    final meta = _metaFor(record.toxId);
    if (meta != null) {
      final doc = meta.exportPortable();
      final count =
          (doc['pinned']! as List).length +
          (doc['hidden']! as List).length +
          (doc['drafts']! as Map).length;
      if (count > 0) {
        final was = sizes[BackupCategory.conversationMeta];
        sizes[BackupCategory.conversationMeta] = BackupCategorySize(
          items: (was?.items ?? 0) + count,
          bytes: (was?.bytes ?? 0) + BackupSnapshot.encodeJson(doc).length,
        );
      }
    }
    for (final name in await _referencedMedia(training)) {
      final file = File(p.join(_mediaDirectory, name));
      if (await file.exists()) add(BackupCategory.media, await file.length());
    }
    // Withdrawn rows are not exported for review (identity_backup_v2.dart).
    final reviewable = BackupSnapshot.withoutWithdrawn(
      queue,
      meta?.withdrawals ?? const {},
    );
    final pending =
        reviewable.where((row) => !delivered.contains(row)).length +
        restoredPending;
    if (pending > 0) {
      sizes[BackupCategory.pendingMessages] = BackupCategorySize(
        items: pending,
        bytes: 0,
      );
    }
    return BackupInventory(
      sizes: sizes,
      pendingMessages: pending,
      unconfirmedMessages: uncertain
          .where((row) => !delivered.contains(row))
          .length,
      queuedInvites: meta?.queuedInvites.length ?? 0,
      profileHasPassword: _crypto.isEncrypted(
        await File(_paths.profileFile).readAsBytes(),
      ),
    );
  }

  Future<List<(String, File)>> _trainingBackupFiles({
    bool Function(String)? includes,
    bool Function(String)? requiresReadable,
  }) => BackupSnapshot.versionedFiles(
    _paths.trainingDirectory,
    resolveSource: _trainingBackupSource,
    includes: includes,
    requiresReadable: requiresReadable,
  );

  Future<List<String>> _referencedMedia(
    Iterable<(String, File)> training,
  ) async {
    for (final (relative, source) in training) {
      if (relative == BackupMedia.materialsDoc) {
        return BackupMedia.referenced(await source.readAsString()).toList()
          ..sort();
      }
    }
    return const [];
  }
}
