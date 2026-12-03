import 'dart:convert';
import 'dart:io';

import 'package:ditmesh_chat/ditmesh_chat.dart';
import 'package:ditmesh_chat_api/ditmesh_chat_api.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;

import 'helpers/fakes.dart';

class _RenameFault extends IdentityPaths {
  const _RenameFault(super.root, this.beforeRename);

  final Future<void> Function() beforeRename;

  @override
  Future<void> commitDeletion() async {
    await beforeRename();
    throw const FileSystemException('synthetic rename error');
  }
}

class _SecureStoreFault extends MemorySecureStore {
  bool rejectDelete = false;

  @override
  Future<void> delete(String key) async {
    if (rejectDelete) throw const FileSystemException('synthetic vault error');
    await super.delete(key);
  }
}

class _CleanupFault extends IdentityPaths {
  _CleanupFault(super.root);

  bool reject = true;

  @override
  Future<void> finishDeletion() {
    if (reject) throw const FileSystemException('synthetic cleanup error');
    return super.finishDeletion();
  }
}

void main() {
  late Directory temp;
  late IdentityPaths paths;
  late _SecureStoreFault secure;
  late MemoryKeyValueStore preferences;
  final groupsKey = 'groups_list_${kSelfKey.substring(0, 16)}';

  Tim2ToxIdentityService service() {
    final engine = FakeChatEngine();
    final identity = Tim2ToxIdentityService(
      paths: paths,
      engine: engine,
      crypto: engine.crypto,
      verifier: PasswordVerifier(secure, iterations: 10),
      store: preferences,
    );
    addTearDown(() async {
      await identity.dispose();
      await engine.dispose();
    });
    return identity;
  }

  setUp(() async {
    temp = await Directory.systemTemp.createTemp('ditmesh-deletion-boundary-');
    addTearDown(() => temp.delete(recursive: true));
    paths = IdentityPaths(p.join(temp.path, 'identity'));
    secure = _SecureStoreFault();
    preferences = MemoryKeyValueStore();
  });

  test(
    'a rename failure leaves durable preferences and verifier intact',
    () async {
      final verifier = PasswordVerifier(secure, iterations: 10);
      paths = _RenameFault(paths.root, () async {
        // Observe the persistent state before an exception handler can roll it
        // back, just as a restart would see it if the process died here.
        expect(preferences.getStringList(groupsKey), ['before']);
        expect(await verifier.hasPassword(kSelfToxId), isTrue);
      });
      final original = service();
      await original.create(displayName: 'Before', password: 'fixture');
      await preferences.setStringList(groupsKey, ['before']);

      await expectLater(
        original.deleteIdentity(),
        throwsA(isA<FileSystemException>()),
      );
      expect(await paths.deletionCommitted, isFalse);
      final reopened = service();
      expect(await reopened.inspect(), IdentityState.locked);
      expect((await reopened.unlock('fixture')).displayName, 'Before');
    },
  );

  test(
    'startup retries the verifier removal after identity isolation',
    () async {
      final original = service();
      await original.create(displayName: 'Before', password: 'fixture');
      await preferences.setStringList(groupsKey, ['before']);
      await paths.commitDeletion();
      final verifier = PasswordVerifier(secure, iterations: 10);
      final reopened = service();
      secure.rejectDelete = true;

      await expectLater(reopened.inspect(), throwsA(isA<ChatException>()));
      expect(await paths.deletionCommitted, isTrue);
      expect(paths.profileExists, isFalse);
      expect(await verifier.hasPassword(kSelfToxId), isTrue);
      await expectLater(
        reopened.create(displayName: 'Blocked'),
        throwsA(isA<ChatException>()),
      );

      secure.rejectDelete = false;
      final afterRecovery = service();
      expect(await afterRecovery.inspect(), IdentityState.none);
      expect(await paths.deletionCommitted, isFalse);
      expect(await verifier.hasPassword(kSelfToxId), isFalse);
      expect(preferences.getStringList(groupsKey), isNull);
    },
  );

  test(
    'startup finishes a committed deletion before inspecting restore leftovers',
    () async {
      await service().create(displayName: 'Synthetic identity');
      final stage = await temp.createTemp(IdentityPaths.importStagePrefix);
      final previous = IdentityPaths(IdentityPaths.previousInStage(stage));
      await previous.ensureDirectories();
      await File(paths.profileFile).copy(previous.profileFile);
      await File(paths.identityFile).copy(previous.identityFile);
      await File(
        p.join(paths.historyDirectory, 'old-row.json'),
      ).writeAsString('[]');
      final detached = await Directory(
        paths.root,
      ).rename('${paths.root}.deleting');

      final reopened = service();
      expect(await reopened.inspect(), IdentityState.none);
      expect(await detached.exists(), isFalse);
      expect(await stage.exists(), isFalse);
      await reopened.create(displayName: 'New synthetic identity');
      expect(
        await File(p.join(paths.historyDirectory, 'old-row.json')).exists(),
        isFalse,
      );
    },
  );

  test(
    'creating after an interrupted file removal does not inherit old data',
    () async {
      await service().create(displayName: 'Synthetic identity');
      final previous = File(p.join(paths.historyDirectory, 'old-row.json'));
      await previous.writeAsString('[]');
      await File(paths.profileFile).delete();

      final reopened = service();
      expect(await reopened.inspect(), IdentityState.none);
      await reopened.create(displayName: 'New synthetic identity');
      expect(await previous.exists(), isFalse);
    },
  );

  test(
    'a post-commit cleanup failure stays deleted and remains retryable',
    () async {
      final fault = _CleanupFault(paths.root);
      paths = fault;
      final original = service();
      await original.create(
        displayName: 'Synthetic identity',
        password: 'test',
      );

      await expectLater(
        original.deleteIdentity(),
        throwsA(
          isA<ChatException>().having(
            (error) => error.code,
            'code',
            'identity_deletion_pending',
          ),
        ),
      );
      expect(original.current, isNull);
      expect(original.identityRecoveryPending, isTrue);
      expect(await fault.deletionCommitted, isTrue);
      expect(paths.profileExists, isFalse);

      final reopened = service();
      await expectLater(reopened.inspect(), throwsA(isA<ChatException>()));
      await expectLater(
        reopened.create(displayName: 'Blocked'),
        throwsA(isA<ChatException>()),
      );
      fault.reject = false;
      expect(await reopened.inspect(), IdentityState.none);
      expect(await fault.deletionCommitted, isFalse);
    },
  );

  test(
    'deletion clears the credentials and scope of an old public-key identity',
    () async {
      await service().create(
        displayName: 'Synthetic identity',
        password: 'fixture',
      );
      final file = File(paths.identityFile);
      final meta =
          jsonDecode(await file.readAsString()) as Map<String, dynamic>;
      meta['toxId'] = kSelfKey;
      await file.writeAsString(jsonEncode(meta));
      final verifier = PasswordVerifier(secure, iterations: 10);
      await verifier.removePassword(kSelfToxId);
      await verifier.setPassword(kSelfKey, 'fixture');
      await preferences.setStringList(groupsKey, ['legacy group']);

      final reopened = service();
      expect((await reopened.unlock('fixture')).toxId, kSelfKey);
      await reopened.deleteIdentity();

      expect(await reopened.inspect(), IdentityState.none);
      expect(await verifier.hasPassword(kSelfKey), isFalse);
      expect(preferences.getStringList(groupsKey), isNull);
    },
  );
}
