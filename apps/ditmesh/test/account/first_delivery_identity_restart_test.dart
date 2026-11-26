import 'dart:io';

import 'package:ditmesh/di/app_preferences.dart';
import 'package:ditmesh/i18n/key_value_store.dart' as app_store;
import 'package:ditmesh/startup/startup_controller.dart';
import 'package:ditmesh/ui/contacts/tox_id.dart';
import 'package:ditmesh_chat/ditmesh_chat.dart';
import 'package:ditmesh_chat_api/ditmesh_chat_api.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;

import '../../../../packages/ditmesh_chat/test/helpers/fakes.dart';

void main() {
  late Directory temp;
  late IdentityPaths paths;
  late MemorySecureStore secure;
  late MemoryKeyValueStore chatPreferences;

  Tim2ToxIdentityService service() {
    final engine = FakeChatEngine();
    final identity = Tim2ToxIdentityService(
      paths: paths,
      engine: engine,
      crypto: engine.crypto,
      verifier: PasswordVerifier(secure, iterations: 10),
      store: chatPreferences,
    );
    addTearDown(() async {
      await identity.dispose();
      await engine.dispose();
    });
    return identity;
  }

  setUp(() async {
    temp = await Directory.systemTemp.createTemp('ditmesh-release-id-');
    addTearDown(() => temp.delete(recursive: true));
    paths = IdentityPaths(p.join(temp.path, 'identity'));
    secure = MemorySecureStore();
    chatPreferences = MemoryKeyValueStore();
  });

  test(
    'profile without metadata opens with its complete 76-hex address',
    () async {
      final profile = FakeProfileCrypto.plainProfile(kSelfKey, 'Synthetic');
      await paths.ensureDirectories();
      await File(paths.profileFile).writeAsBytes(profile, flush: true);
      expect(await File(paths.identityFile).exists(), isFalse);
      final runtime = service();
      expect(await runtime.inspect(), IdentityState.ready);
      final identity = await runtime.open();
      expect(identity.toxId.length, 76);
      expect(isValidToxId(identity.toxId), isTrue);
      expect(isValidToxId(FakeProfileCrypto().extractAddress(profile)), isTrue);
    },
  );

  test(
    'cold restore of locked same key preserves cleared local mutes through settings .bak',
    () async {
      const syntheticPassword = 'fixture-only';
      const conversation = 'c2c_$kPeerKey';
      final original = service();
      final owner = await original.create(
        displayName: 'Synthetic',
        password: syntheticPassword,
      );
      final archiveWithoutSettings = await original.exportBackup();

      final settingsFile = File(p.join(temp.path, 'settings.json'));
      final store = await app_store.JsonFileKeyValueStore.open(settingsFile);
      final muteKey = 'notifications.muted.${owner.publicKey}';
      await store.setString(muteKey, '["$conversation"]');

      final locked = service();
      final prefs = AppPreferences(
        store,
        backendLabel: 'synthetic',
        identity: locked,
      );
      addTearDown(prefs.dispose);
      final c = StartupController(
        locked,
        clearRestoredIdentityPreferences: (owner, key) async {
          await prefs.waitForIdentity(owner);
          await prefs.clearRestoredIdentityPreferences(key);
        },
        applyBackupPreferences: (owner, _) async => true,
      );
      addTearDown(c.dispose);
      await c.ensureStarted();
      expect(c.phase, StartupPhase.locked);
      await c.restoreFromBackup(
        archiveWithoutSettings,
        password: syntheticPassword,
      );
      expect(c.phase, StartupPhase.ready);
      expect(prefs.notifications.isMuted(conversation), isFalse);
      expect(store.getString(muteKey), isNull);
      await settingsFile.writeAsString('{"invalid":42}', flush: true);

      final cold = await app_store.JsonFileKeyValueStore.open(settingsFile);
      expect(cold.getString(muteKey), isNull);
      final reopened = service();
      final restartedPrefs = AppPreferences(
        cold,
        backendLabel: 'synthetic',
        identity: reopened,
      );
      addTearDown(restartedPrefs.dispose);
      await reopened.unlock(syntheticPassword);
      await restartedPrefs.waitForIdentity(reopened.current!);
      expect(restartedPrefs.notifications.isMuted(conversation), isFalse);
    },
  );

  for (final password in <String?>[null, 'synthetic-password']) {
    test(
      'unfinished backup acknowledgement survives a cold startup, protected=${password != null}',
      () async {
        final first = StartupController(service());
        addTearDown(first.dispose);
        await first.ensureStarted();
        await first.createIdentity(
          displayName: 'Synthetic',
          password: password,
        );
        expect(first.phase, StartupPhase.backupRequired);

        final restarted = StartupController(service());
        addTearDown(restarted.dispose);
        await restarted.ensureStarted();
        if (password != null) {
          expect(restarted.phase, StartupPhase.locked);
          await restarted.unlock(password);
        }
        expect(restarted.phase, StartupPhase.backupRequired);
        // wait accepts both the original void implementation and the durable future
        // via a microtask, so this RED fails only at the product's phase.
        await Future<void>.microtask(restarted.completeBackupWizard);

        final acknowledged = StartupController(service());
        addTearDown(acknowledged.dispose);
        await acknowledged.ensureStarted();
        if (password != null) await acknowledged.unlock(password);
        expect(acknowledged.phase, StartupPhase.ready);
      },
    );
  }
}
