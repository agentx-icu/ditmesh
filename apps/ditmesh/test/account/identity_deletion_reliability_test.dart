import 'dart:convert';
import 'dart:io';

import 'package:ditmesh/di/app_preferences.dart';
import 'package:ditmesh/di/portable_preferences.dart';
import 'package:ditmesh/i18n/key_value_store.dart' as app_store;
import 'package:ditmesh/startup/startup_controller.dart';
import 'package:ditmesh_chat/ditmesh_chat.dart';
import 'package:ditmesh_chat/src/chat/conversation_meta_store.dart';
import 'package:ditmesh_chat_api/ditmesh_chat_api.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;

import '../../../../packages/ditmesh_chat/test/helpers/fakes.dart';

final class ChatRemovalFault extends MemoryKeyValueStore {
  String? rejectRemovalOf;
  final List<String> removed = [];

  @override
  Future<void> remove(String key) async {
    if (key == rejectRemovalOf) {
      throw const FileSystemException('synthetic chat preference refusal');
    }
    await super.remove(key);
    removed.add(key);
  }
}

final class SettingsRemovalFault implements app_store.KeyValueStore {
  SettingsRemovalFault(this.disk);

  final app_store.KeyValueStore disk;
  String? rejectRemovalOf;
  int failures = 0;

  @override
  String? getString(String key) => disk.getString(key);

  @override
  Future<void> remove(String key) async {
    if (key == rejectRemovalOf) {
      failures += 1;
      throw const FileSystemException('synthetic settings disk refusal');
    }
    await disk.remove(key);
  }

  @override
  Future<void> setString(String key, String value) =>
      disk.setString(key, value);
}

void main() {
  late Directory root;
  late IdentityPaths paths;
  late MemorySecureStore secure;
  late ChatRemovalFault chatPrefs;
  late List<Tim2ToxIdentityService> services;
  late List<FakeChatEngine> engines;

  Tim2ToxIdentityService service() {
    final engine = FakeChatEngine();
    final identity = Tim2ToxIdentityService(
      paths: paths,
      engine: engine,
      crypto: engine.crypto,
      verifier: PasswordVerifier(secure, iterations: 10),
      store: chatPrefs,
    );
    engines.add(engine);
    services.add(identity);
    return identity;
  }

  StartupController startupFor(
    Tim2ToxIdentityService identity,
    AppPreferences prefs,
  ) => StartupController(
    identity,
    clearRestoredIdentityPreferences: (owner, publicKey) async {
      await prefs.waitForIdentity(owner);
      await prefs.clearRestoredIdentityPreferences(publicKey);
    },
    applyBackupPreferences: (owner, document) async {
      await prefs.waitForIdentity(owner);
      return prefs.applyPortable(document);
    },
  );

  setUp(() async {
    root = await Directory.systemTemp.createTemp('ditmesh-deletion-check-');
    paths = IdentityPaths(p.join(root.path, 'identity'));
    secure = MemorySecureStore();
    chatPrefs = ChatRemovalFault();
    services = [];
    engines = [];
  });

  tearDown(() async {
    for (final identity in services.reversed) {
      await identity.dispose();
    }
    for (final engine in engines.reversed) {
      await engine.dispose();
    }
    await root.delete(recursive: true);
  });

  const conversation = 'c2c_$kPeerKey';
  final accountScope = kSelfKey.substring(0, 16);

  test(
    'failed deletion preserves prior draft when the original identity reopens',
    () async {
      final original = service();
      final owned = await original.create(
        displayName: 'Synthetic operator',
        password: 'isolated-fixture-password',
      );
      final originalMeta = ConversationMetaStore(
        chatPrefs,
        accountPrefix: accountScope,
      );
      await originalMeta.setDraft(conversation, 'saved synthetic draft');
      final groupsKey = 'groups_list_$accountScope';
      await chatPrefs.setStringList(groupsKey, ['synthetic-group']);
      expect(originalMeta.draft(conversation), 'saved synthetic draft');

      chatPrefs.rejectRemovalOf = groupsKey;
      await expectLater(
        original.deleteIdentity(),
        throwsA(isA<FileSystemException>()),
      );
      expect(paths.profileExists, isTrue);
      expect(original.current?.publicKey, owned.publicKey);

      final reopened = service();
      expect(await reopened.inspect(), IdentityState.locked);
      final recovered = await reopened.unlock('isolated-fixture-password');
      final reopenedMeta = ConversationMetaStore(
        chatPrefs,
        accountPrefix: accountScope,
      );
      final observed = {
        'identityReopened': recovered.publicKey == owned.publicKey,
        'groupPrefsSurvived':
            chatPrefs.getStringList(groupsKey)?.single == 'synthetic-group',
        'draftSurvived':
            reopenedMeta.draft(conversation) == 'saved synthetic draft',
        'committedRemovals': chatPrefs.removed.length,
      };
      stdout.writeln('DELETE_BACKEND_FAILURE_OBSERVED ${jsonEncode(observed)}');
      expect(
        observed['draftSurvived'],
        isTrue,
        reason:
            'A failed deletion that returned the original identity must preserve previous data.',
      );
    },
  );

  for (final failPersistence in [false, true]) {
    test(
      'same-key restore after successful delete with settings I/O fault=$failPersistence',
      () async {
        final original = service();
        final owner = await original.create(displayName: 'Synthetic operator');
        final backupWithoutAppSettings = await original.exportBackup();
        final settingsFile = File(p.join(root.path, 'settings.json'));
        final fault = SettingsRemovalFault(
          await app_store.JsonFileKeyValueStore.open(settingsFile),
        );
        final originalPrefs = AppPreferences(
          fault,
          backendLabel: 'isolated',
          identity: original,
        );
        final originalStartup = startupFor(original, originalPrefs);
        addTearDown(originalStartup.dispose);
        var previousClosed = false;
        addTearDown(() {
          if (!previousClosed) originalPrefs.dispose();
        });

        final muteKey = 'notifications.muted.${owner.publicKey}';
        await originalStartup.ensureStarted();
        await originalStartup.completeBackupWizard();
        expect(originalStartup.phase, StartupPhase.ready);
        originalPrefs.notifications.replaceMuted([conversation]);
        await originalPrefs.flush();
        expect(
          (await app_store.JsonFileKeyValueStore.open(
            settingsFile,
          )).getString(muteKey),
          isNotNull,
        );

        if (failPersistence) fault.rejectRemovalOf = muteKey;
        if (failPersistence) {
          await expectLater(originalStartup.deleteIdentity(), throwsStateError);
          expect(fault.failures, greaterThan(0));
          expect(originalStartup.phase, StartupPhase.ready);
          expect(paths.profileExists, isTrue);
          expect(
            (await app_store.JsonFileKeyValueStore.open(
              settingsFile,
            )).getString(muteKey),
            isNotNull,
          );
          fault.rejectRemovalOf = null;
        }
        await originalStartup.deleteIdentity();
        expect(originalStartup.phase, StartupPhase.onboarding);
        expect(paths.profileExists, isFalse);
        originalPrefs.dispose();
        previousClosed = true;

        // Force the next read through the preexisting settings recovery file.
        await settingsFile.writeAsString('{"invalid":42}', flush: true);
        final reopenedStore = await app_store.JsonFileKeyValueStore.open(
          settingsFile,
        );
        final remaining = reopenedStore.getString(muteKey);
        final reopened = service();
        final freshPrefs = AppPreferences(
          reopenedStore,
          backendLabel: 'isolated',
          identity: reopened,
        );
        addTearDown(freshPrefs.dispose);
        final freshStartup = startupFor(reopened, freshPrefs);
        addTearDown(freshStartup.dispose);
        await freshStartup.ensureStarted();
        expect(freshStartup.phase, StartupPhase.onboarding);
        final restored = await freshStartup.restoreFromBackup(
          backupWithoutAppSettings,
        );
        expect(restored.publicKey, owner.publicKey);
        await freshPrefs.waitForIdentity(reopened.current!);

        final observed = {
          'deleteReportedSuccess': true,
          'profileDeleted': true,
          'settingsRemoveFailures': fault.failures,
          'muteStillOnDisk': remaining != null,
          'sameKeyRestoreResumedOldMute': freshPrefs.notifications.isMuted(
            conversation,
          ),
        };
        stdout.writeln(
          'DELETE_SETTINGS_OBSERVED fault=$failPersistence ${jsonEncode(observed)}',
        );
        expect(
          observed['sameKeyRestoreResumedOldMute'],
          isFalse,
          reason:
              'Deletion must not leave preferences reloadable by a later restore that did not include them.',
        );
      },
    );
  }
}
