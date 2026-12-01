import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:ditmesh/startup/startup_controller.dart';
import 'package:ditmesh/training/audio_material_store.dart';
import 'package:ditmesh/training/file_trainer_store.dart';
import 'package:ditmesh/training/guest_profile.dart';
import 'package:ditmesh/training/training_backup_source.dart';
import 'package:ditmesh/training/training_controller.dart';
import 'package:ditmesh/training/training_controller_host.dart';
import 'package:ditmesh_chat/ditmesh_chat.dart';
import 'package:ditmesh_chat_api/ditmesh_chat_api.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:morse_trainer/morse_trainer.dart';
import 'package:path/path.dart' as p;

import '../../../../packages/ditmesh_chat/test/helpers/fakes.dart';

Future<void> exercise(TrainingController controller, String id) async {
  final outcome = await controller.recordExercise(
    score: SessionScore.evaluate('K', 'K'),
    id: id,
    source: ExerciseSource.chat,
    assistance: const {},
  );
  expect(outcome.saved, isTrue);
  await controller.flush();
}

Uint8List smallWav() {
  final wav = ByteData(46);
  void textAt(int offset, String value) {
    for (final (index, byte) in value.codeUnits.indexed) {
      wav.setUint8(offset + index, byte);
    }
  }

  textAt(0, 'RIFF');
  wav.setUint32(4, 38, Endian.little);
  textAt(8, 'WAVEfmt ');
  wav.setUint32(16, 16, Endian.little);
  wav.setUint16(20, 1, Endian.little);
  wav.setUint16(22, 1, Endian.little);
  wav.setUint32(24, 8000, Endian.little);
  wav.setUint32(28, 16000, Endian.little);
  wav.setUint16(32, 2, Endian.little);
  wav.setUint16(34, 16, Endian.little);
  textAt(36, 'data');
  wav.setUint32(40, 2, Endian.little);
  return wav.buffer.asUint8List();
}

void main() {
  late Directory root;
  late MemorySecureStore secure;
  late MemoryKeyValueStore store;
  late FakeProfileCrypto crypto;
  late List<FakeChatEngine> engines;
  late List<Tim2ToxIdentityService> identities;

  setUp(() async {
    root = await Directory.systemTemp.createTemp('ditmesh-first-delivery-');
    secure = MemorySecureStore();
    store = MemoryKeyValueStore();
    crypto = FakeProfileCrypto();
    engines = [];
    identities = [];
  });

  tearDown(() async {
    for (final identity in identities.reversed) {
      await identity.dispose();
    }
    for (final engine in engines.reversed) {
      await engine.dispose();
    }
    await root.delete(recursive: true);
  });

  Tim2ToxIdentityService openService(String path) {
    final engine = FakeChatEngine(crypto: crypto);
    engines.add(engine);
    final identity = Tim2ToxIdentityService(
      paths: IdentityPaths(path),
      engine: engine,
      crypto: crypto,
      verifier: PasswordVerifier(secure, iterations: 10),
      store: store,
      trainingBackupSource: trainingBackupSource,
    );
    identities.add(identity);
    return identity;
  }

  test(
    'first delivery: guest conversion retains practice after a cold reopen',
    () async {
      final identity = openService(p.join(root.path, 'identity'));
      final guest = GuestStore(root: () async => p.join(root.path, 'guest'));
      TrainingController? guestController;
      final startup = StartupController(
        identity,
        guest: GuestHooks(
          store: guest,
          releaseGuestController: () async {
            await guestController?.flush();
            guestController?.dispose();
            guestController = null;
          },
        ),
      );
      addTearDown(startup.dispose);
      await startup.ensureStarted();
      expect(startup.phase, StartupPhase.onboarding);
      await startup.enterGuest();
      guestController = await guest.openController();
      await exercise(guestController!, 'first-practice');
      await startup.createIdentity(displayName: 'Synthetic operator');
      expect(startup.migrationError, isNull);
      expect(await guest.hasProgress(), isFalse);
      final reopened = openService(identity.paths.root);
      await reopened.open();
      final progress = await FileTrainerStore.inDataDirectory(
        await reopened.dataDirectory(),
      ).load();
      expect(progress?.committedIds, ['first-practice']);
    },
  );

  test(
    'startup finishes a committed guest migration before accepting new practice',
    () async {
      final guest = GuestStore(root: () async => p.join(root.path, 'guest'));
      await guest.setActive(true);
      final guestDir = await guest.directory();
      final guestBefore = await guest.openController();
      await exercise(guestBefore, 'before-conversion');
      guestBefore.dispose();

      final first = openService(p.join(root.path, 'identity'));
      final savedIdentity = await first.create(
        displayName: 'Synthetic operator',
      );
      final identityDir = await first.dataDirectory();
      final generation = await guest.generation();
      await File(
        p.join(guestDir, 'pending-${savedIdentity.publicKey}'),
      ).writeAsString('1', flush: true);
      await File(p.join(guestDir, 'migration-journal.json')).writeAsString(
        jsonEncode({
          'state': 'committing',
          'key': savedIdentity.publicKey,
          'generation': generation,
        }),
        flush: true,
      );
      final guestProgress = FileTrainerStore.inDataDirectory(guestDir).file;
      final destination = FileTrainerStore.inDataDirectory(identityDir).file;
      final stage = Directory('${destination.parent.path}.guest-staging');
      await stage.create(recursive: true);
      await guestProgress.copy(
        p.join(stage.path, p.basename(destination.path)),
      );
      await stage.rename(destination.parent.path);
      // This is precisely the durable state after the directory rename and
      // before GuestMigration writes its completion marker or clears the guest.
      expect(await GuestMigration.hasJournal(guestDir), isTrue);
      expect(await guest.isActive(), isTrue);

      final rebooted = openService(first.paths.root);
      final startup = StartupController(
        rebooted,
        guest: GuestHooks(store: guest, releaseGuestController: () async {}),
      );
      addTearDown(startup.dispose);
      await startup.ensureStarted();
      await startup.completeBackupWizard();
      expect(startup.phase, StartupPhase.ready);
      expect(rebooted.current?.publicKey, savedIdentity.publicKey);
      expect(await GuestMigration.hasJournal(guestDir), isFalse);
      expect(await guest.isActive(), isFalse);
      final learner = await TrainingControllerHost.controllerForIdentity(
        rebooted,
      );
      await exercise(learner, 'after-restart');
      learner.dispose();

      final fresh = openService(first.paths.root);
      await fresh.open();
      final fromIdentity = await FileTrainerStore.inDataDirectory(
        await fresh.dataDirectory(),
      ).load();
      final fromGuest = await FileTrainerStore.inDataDirectory(guestDir).load();
      final observed = {
        'identity': fromIdentity?.committedIds ?? <String>[],
        'guest': fromGuest?.committedIds ?? <String>[],
      };
      stdout.writeln('GUEST_INTERRUPTION_OBSERVED ${jsonEncode(observed)}');
      expect(
        {...observed['identity']!, ...observed['guest']!},
        containsAll(['before-conversion', 'after-restart']),
        reason:
            'Both durably acknowledged exercises must exist after recovery.',
      );
    },
  );

  for (final fixture in ['healthy', 'backup-only', 'corrupt-primary']) {
    test(
      'first delivery: selected training and audio round-trip with $fixture',
      () async {
        final source = openService(p.join(root.path, 'source'));
        final identity = await source.create(displayName: 'Synthetic operator');
        final controller = await TrainingControllerHost.controllerForIdentity(
          source,
        );
        await exercise(controller, 'practice-1');
        const relative = 'media/recordings/synthetic.wav';
        final wav = File(p.join(source.paths.root, relative));
        await wav.parent.create(recursive: true);
        await wav.writeAsBytes(smallWav(), flush: true);
        await controller.upsertAudioMaterial(
          AudioMaterial(
            id: 'synthetic',
            title: 'Synthetic clip',
            file: relative,
            originalName: 'synthetic.wav',
            start: Duration.zero,
            end: const Duration(microseconds: 125),
            sampleRate: 8000,
            channels: 1,
            createdAt: DateTime.utc(2026, 11, 26),
          ),
        );
        await controller.flush();
        controller.dispose();

        final sourceData = await source.dataDirectory();
        final progress = FileTrainerStore.inDataDirectory(sourceData).file;
        final materials = File(p.join(sourceData, BackupMedia.materialsDoc));
        if (fixture != 'healthy') {
          for (final file in [progress, materials]) {
            await file.rename('${file.path}.bak');
            if (fixture == 'corrupt-primary') {
              await file.writeAsString('{"truncated":', flush: true);
            }
          }
        }

        final cold = openService(source.paths.root);
        await cold.open();
        final loaded = await TrainingControllerHost.controllerForIdentity(cold);
        expect(loaded.progress.committedIds, ['practice-1']);
        expect((await loaded.loadAudioMaterials()).single.file, relative);
        loaded.dispose();
        if (fixture == 'corrupt-primary') {
          // The runtime loader moved the corrupt primary aside. Recreate the
          // same pre-recovery disk state for the independent exporter.
          for (final file in [progress, materials]) {
            await file.writeAsString('{"truncated":', flush: true);
          }
        }

        const passphrase = 'synthetic-test-passphrase';
        final inventory = await cold.backupInventory();
        expect(inventory.sizeOf(BackupCategory.media).items, 1);
        expect(inventory.sizeOf(BackupCategory.training).items, 2);
        final bytes = await cold.exportEncryptedBackup(
          const EncryptedBackupRequest(
            passphrase: passphrase,
            categories: {BackupCategory.training, BackupCategory.media},
          ),
        );
        final target = openService(p.join(root.path, 'restored'));
        final preview = await target.previewEncryptedBackup(bytes, passphrase);
        await target.restoreEncryptedBackup(bytes, passphrase);
        final restored = openService(target.paths.root);
        expect((await restored.open()).publicKey, identity.publicKey);

        final recovered = await TrainingControllerHost.controllerForIdentity(
          restored,
        );
        final observed = {
          'previewTraining': preview.includes(BackupCategory.training),
          'previewMedia': preview.includes(BackupCategory.media),
          'exerciseIds': recovered.progress.committedIds,
          'audioReferences': (await recovered.loadAudioMaterials())
              .map((m) => m.file)
              .toList(),
          'wavExists': await File(
            p.join(restored.paths.root, relative),
          ).exists(),
        };
        recovered.dispose();
        stdout.writeln(
          'ENCRYPTED_BACKUP_OBSERVED $fixture ${jsonEncode(observed)}',
        );
        expect(observed, {
          'previewTraining': true,
          'previewMedia': true,
          'exerciseIds': ['practice-1'],
          'audioReferences': [relative],
          'wavExists': true,
        });
      },
    );
  }
}
