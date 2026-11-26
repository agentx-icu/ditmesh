import 'dart:io';

import 'package:ditmesh_chat/src/engine/ditmesh_ffi_chat_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tim2tox_dart/utils/message_history_persistence.dart';
import 'package:tim2tox_dart/service/ffi_chat_service.dart'
    show TextHistoryCommitFailure;

import 'helpers/fakes.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('successful online text is already durable when it returns', () async {
    final root = await Directory.systemTemp.createTemp('ditmesh-plain-write-');
    addTearDown(() => root.delete(recursive: true));
    final engine = FakeTim2ToxFfi()
      ..friends.add((userId: kPeerKey, nick: 'Fixture', online: true));
    final service =
        DitmeshFfiChatService(
            ffiForTesting: engine,
            historyDirectory: root.path,
          )
          ..debugBeginSessionForTest()
          ..debugSetSelfId(kSelfKey);
    addTearDown(service.dispose);
    final cold = MessageHistoryPersistence(historyDirectory: root.path);
    addTearDown(cold.dispose);
    final message = await service.sendTextWithResult(
      kPeerKey,
      'synthetic outbound text',
      clientMessageID: 'dmt:synthetic-outbound',
    );
    expect(message.isPending, isFalse);
    expect(engine.sentTextPeers, [kPeerKey]);
    expect(service.getHistory(kPeerKey), hasLength(1));
    expect(
      (await cold.loadHistory(kPeerKey)).single.text,
      'synthetic outbound text',
    );
  });

  test(
    'normal incoming group text is already durable when published',
    () async {
      const group = 'DRAFTGROUP';
      final root = await Directory.systemTemp.createTemp(
        'ditmesh-plain-receive-',
      );
      addTearDown(() => root.delete(recursive: true));
      final engine = FakeTim2ToxFfi();
      final service =
          DitmeshFfiChatService(
              ffiForTesting: engine,
              historyDirectory: root.path,
            )
            ..debugBeginSessionForTest()
            ..debugSetSelfId(kSelfKey);
      addTearDown(service.dispose);
      final arrived = service.messages.first;
      final cold = MessageHistoryPersistence(historyDirectory: root.path);
      addTearDown(cold.dispose);
      final accepted = service.ingestInboundGroupText(
        gid: group,
        from: kPeerKey,
        text: 'synthetic incoming text',
        forceEmit: true,
      );
      expect(accepted, isTrue);
      expect((await arrived).text, 'synthetic incoming text');
      expect(
        (await cold.loadHistory(group)).single.text,
        'synthetic incoming text',
      );
    },
  );

  test(
    'failed history write reports uncertainty and publishes only after recovery',
    () async {
      final root = await Directory.systemTemp.createTemp(
        'ditmesh-plain-failure-',
      );
      addTearDown(() => root.delete(recursive: true));
      final blocked = File('${root.path}/history');
      await blocked.writeAsString('not a directory');
      final engine = FakeTim2ToxFfi()
        ..friends.add((userId: kPeerKey, nick: 'Fixture', online: true));
      final service =
          DitmeshFfiChatService(
              ffiForTesting: engine,
              historyDirectory: blocked.path,
            )
            ..debugBeginSessionForTest()
            ..debugSetSelfId(kSelfKey);
      addTearDown(service.dispose);
      final published = service.messages.first;
      await expectLater(
        service.sendTextWithResult(kPeerKey, 'synthetic outbound'),
        throwsA(
          isA<TextHistoryCommitFailure>().having(
            (failure) => failure.sentToTransport,
            'may have been sent',
            isTrue,
          ),
        ),
      );
      expect(engine.sentTextPeers, [kPeerKey]);
      expect(service.getHistory(kPeerKey), isEmpty);

      await blocked.delete();
      await Directory(blocked.path).create();
      await service.messageHistoryPersistence.flushPendingSaves();
      expect((await published).text, 'synthetic outbound');
      expect(engine.sentTextPeers, [kPeerKey]);
    },
  );
}
