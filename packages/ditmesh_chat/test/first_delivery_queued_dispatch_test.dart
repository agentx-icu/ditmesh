import 'dart:io';

import 'package:ditmesh_chat/src/chat/message_mapper.dart';
import 'package:ditmesh_chat/src/chat/pending_message_status.dart';
import 'package:ditmesh_chat_api/ditmesh_chat_api.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:tim2tox_dart/service/ffi_chat_service.dart';
import 'package:tim2tox_dart/utils/offline_message_queue_persistence.dart';

import 'helpers/fakes.dart';

class _QueueWithRemovalFault extends OfflineMessageQueuePersistence {
  _QueueWithRemovalFault({required super.queueFilePath});

  bool reject = false;
  @override
  Future<void> removeItem(String peerId, OfflineMessageItem item) {
    if (reject) {
      throw const FileSystemException('synthetic queue cleanup refusal');
    }
    return super.removeItem(peerId, item);
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  for (final recoverBackup in [false, true]) {
    test(
      'refused post-send removal stays unconfirmed on cold open, backup=$recoverBackup',
      () async {
        final root = await Directory.systemTemp.createTemp('ditmesh-dispatch-');
        addTearDown(() => root.delete(recursive: true));
        final queuePath = '${root.path}/queue.json';
        final historyPath = '${root.path}/history';
        final ffi = FakeTim2ToxFfi()
          ..friends.add((userId: kPeerKey, nick: 'Synthetic', online: false));

        Future<(FfiChatService, _QueueWithRemovalFault)> open() async {
          final queue = _QueueWithRemovalFault(queueFilePath: queuePath);
          await queue.loadQueue(clearOnLoad: false);
          final service =
              FfiChatService(
                  offlineMessageQueuePersistence: queue,
                  historyDirectory: historyPath,
                  ffiForTesting: ffi,
                  publishTextAfterHistoryCommit: true,
                )
                ..debugBeginSessionForTest()
                ..debugSetSelfId(kSelfKey);
          addTearDown(service.dispose);
          await service.loadHistory(kPeerKey);
          return (service, queue);
        }

        final (first, queue) = await open();
        final sent = await first.sendTextWithResult(
          kPeerKey,
          'synthetic queued text',
          clientMessageID: 'dmt:synthetic-queue',
        );
        expect(sent.isPending, isTrue);
        first.debugSetFriendOnline(kPeerKey, true);
        await first.getFriendList();
        queue.reject = true;
        await first.retryPendingC2cMessages(kPeerKey);
        expect(ffi.sentTextPeers, [kPeerKey]);
        expect(queue.getMessages(kPeerKey), hasLength(1));
        await first.flushPendingHistory();

        if (recoverBackup) {
          await File(queuePath).writeAsString('{broken', flush: true);
        }
        final (reopened, recovered) = await open();
        expect(
          recovered.getMessages(kPeerKey).single.control,
          OfflineSendControl.dispatchUncertain,
        );
        final pending = PendingMessageStatus(recovered);
        final mapper = MessageMapper(
          selfKey: kSelfKey,
          selfName: 'Synthetic',
          nameOf: (_) => null,
          isQueued: pending.isQueued,
          tombstoneOf: pending.tombstoneOf,
        );
        expect(
          mapper
              .map(
                reopened.getHistory(kPeerKey).single,
                conversationId: 'c2c_$kPeerKey',
              )
              .status,
          MessageStatus.unconfirmed,
        );
        reopened.debugSetFriendOnline(kPeerKey, true);
        await reopened.getFriendList();
        await reopened.retryPendingC2cMessages(kPeerKey);
        expect(
          ffi.sentTextPeers,
          [kPeerKey],
          reason: 'a lost cleanup must never cause another send',
        );
      },
    );
  }

  for (final stagingSuffix in ['.bak.tmp', '.tmp']) {
    test(
      'dispatch write failure at $stagingSuffix keeps the primary retryable',
      () async {
        final root = await Directory.systemTemp.createTemp(
          'ditmesh-reserve-fault-',
        );
        addTearDown(() => root.delete(recursive: true));
        final queuePath = p.join(root.path, 'queue.json');
        final ffi = FakeTim2ToxFfi()
          ..friends.add((userId: kPeerKey, nick: 'Synthetic', online: false));

        Future<(FfiChatService, OfflineMessageQueuePersistence)> open() async {
          final queue = OfflineMessageQueuePersistence(
            queueFilePath: queuePath,
          );
          await queue.loadQueue(clearOnLoad: false);
          final service =
              FfiChatService(
                  offlineMessageQueuePersistence: queue,
                  historyDirectory: p.join(root.path, 'history'),
                  ffiForTesting: ffi,
                  publishTextAfterHistoryCommit: true,
                )
                ..debugBeginSessionForTest()
                ..debugSetSelfId(kSelfKey);
          addTearDown(service.dispose);
          await service.loadHistory(kPeerKey);
          return (service, queue);
        }

        final (first, _) = await open();
        final row = await first.sendTextWithResult(kPeerKey, 'queued');
        expect(row.isPending, isTrue);
        first.debugSetFriendOnline(kPeerKey, true);
        await first.getFriendList();
        final obstruction = await Directory(
          '$queuePath$stagingSuffix',
        ).create();
        await first.retryPendingC2cMessages(kPeerKey);
        expect(ffi.sentTextPeers, isEmpty);

        await obstruction.delete();
        await first.dispose();
        final (reopened, reopenedQueue) = await open();
        expect(
          OfflineSendControl.dispatchable(
            reopenedQueue.getMessages(kPeerKey).single.control,
          ),
          isTrue,
        );
        reopened.debugSetFriendOnline(kPeerKey, true);
        await reopened.getFriendList();
        await reopened.retryPendingC2cMessages(kPeerKey);
        expect(ffi.sentTextPeers, [kPeerKey]);
      },
    );
  }
}
