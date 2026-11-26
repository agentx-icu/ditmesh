import 'dart:io';

import 'package:ditmesh_chat/ditmesh_chat.dart';
import 'package:ditmesh_chat_api/ditmesh_chat_api.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;

import 'helpers/fakes.dart';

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
  late MemorySecureStore secure;

  Tim2ToxIdentityService service() {
    final engine = FakeChatEngine();
    final identity = Tim2ToxIdentityService(
      paths: paths,
      engine: engine,
      crypto: engine.crypto,
      verifier: PasswordVerifier(secure, iterations: 10),
      store: MemoryKeyValueStore(),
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
    secure = MemorySecureStore();
  });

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
}
