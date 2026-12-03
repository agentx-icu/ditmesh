import 'dart:async';

import 'package:ditmesh_chat_api/ditmesh_chat_api.dart';

final class TestLocationGateway implements ChatLiveLocationProvider {
  TestLocationGateway({required this.roomFor, required this.eligiblePeers});

  final ChatLiveLocationRoom? Function(String) roomFor;
  final Set<String> Function(ChatLiveLocationRoom) eligiblePeers;
  final sessions = <TestLocationSession>[];

  @override
  ChatLiveLocationSession createLiveLocation({
    required Future<ChatLiveLocationFix?> Function() locate,
    required Future<bool> Function() canLocate,
  }) {
    final session = TestLocationSession(
      locate,
      canLocate,
      roomFor,
      eligiblePeers,
    );
    sessions.add(session);
    return session;
  }
}

final class TestLocationSession implements ChatLiveLocationSession {
  TestLocationSession(
    this.locate,
    this.canLocate,
    this._roomFor,
    this._eligiblePeers,
  );
  final Future<ChatLiveLocationFix?> Function() locate;
  final Future<bool> Function() canLocate;
  final _changes = StreamController<void>.broadcast();

  @override
  Stream<void> get changes => _changes.stream;

  @override
  ChatLiveLocationShare? sharing;
  ChatLiveLocationRoom? view;
  bool disposed = false;
  @override
  int membershipRevision = 0;

  @override
  bool get hasViewers => false;
  @override
  bool get isViewing => view != null;
  @override
  DateTime? get lastSentAt => null;
  @override
  Duration? get remaining => sharing?.duration;
  @override
  Map<String, ChatLiveLocationSample> locations = {};

  final ChatLiveLocationRoom? Function(String) _roomFor;
  final Set<String> Function(ChatLiveLocationRoom) _eligiblePeers;

  @override
  ChatLiveLocationRoom? roomFor(String conversationId) =>
      _roomFor(conversationId);

  @override
  Set<String> eligiblePeers(ChatLiveLocationRoom room) => _eligiblePeers(room);

  void publishLocations(Map<String, ChatLiveLocationSample> samples) {
    locations = Map.of(samples);
    _changes.add(null);
  }

  @override
  void startShare(
    ChatLiveLocationRoom room, {
    required Set<String> audience,
    required Duration duration,
    required bool precise,
  }) {
    sharing = (
      room: room,
      duration: duration,
      startedAt: DateTime.now(),
      audience: audience,
      precise: precise,
    );
  }

  @override
  void stopShare() => sharing = null;

  @override
  bool openView(ChatLiveLocationRoom room, {required Set<String> peers}) {
    if (peers.intersection(_eligiblePeers(room)).isEmpty) return false;
    closeView();
    view = room;
    return true;
  }

  @override
  void revokePeer(ChatLiveLocationRoom room, String key) =>
      locations.remove(key);

  @override
  void closeView() {
    view = null;
    locations.clear();
  }

  @override
  void dispose() {
    disposed = true;
    unawaited(_changes.close());
  }
}
