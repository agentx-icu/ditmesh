import 'dart:async';

import 'package:ditmesh_chat/src/engine/chat_live_location.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tim2tox_dart/live_location/live_location.dart';
import 'package:tim2tox_dart/service/ffi_chat_service.dart';

final _group = 'a' * 64;
final _watched = 'b' * 64;
final _recipient = 'c' * 64;

class _Transport implements LiveLocationTransport {
  @override
  bool get available => true;

  @override
  Stream<LiveLocationPacket> get packets => const Stream.empty();

  @override
  bool send(LiveLocationTarget target, String peer, String wire) => true;
}

class _Engine implements FfiChatService {
  final revocations = StreamController<LiveLocationRevocation>.broadcast();

  @override
  final LiveLocationTransport liveLocation = _Transport();

  @override
  Stream<LiveLocationRevocation> get liveLocationRevocations =>
      revocations.stream;

  @override
  String? liveLocationGroupChatId(String groupId) => _group;

  @override
  Set<String>? liveLocationGroupRoster(String chatId) => {_watched, _recipient};

  Future<void> close() async => await revocations.close();

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  test(
    'revoking the last watcher keeps the same-room share to another peer',
    () async {
      final engine = _Engine();
      final session = Tim2ToxLiveLocationSession(
        engine,
        isCurrent: () => true,
        hasFriend: (_) => false,
        friendOnline: (_) => false,
        knowsGroup: (id) => id == 'tox_7',
        isBlocked: (_) => false,
        locate: () async => null,
        canLocate: () async => true,
      );
      addTearDown(() async {
        session.dispose();
        await engine.close();
      });
      final room = session.roomFor('group_tox_7')!;
      session.startShare(
        room,
        audience: {_recipient},
        duration: const Duration(minutes: 5),
        precise: false,
      );
      expect(session.openView(room, peers: {_watched}), isTrue);
      expect(session.openView(room, peers: {'d' * 64}), isFalse);
      expect(session.isViewing, isTrue);

      engine.revocations.add(
        LiveLocationRevocation(
          target: LiveLocationTarget(id: _group, group: true),
          peer: _watched,
        ),
      );
      await pumpEventQueue();
      expect(session.isViewing, isFalse);
      expect(session.sharing?.audience, {_recipient});
    },
  );
}
