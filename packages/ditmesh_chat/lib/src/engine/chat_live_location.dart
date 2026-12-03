import 'dart:async';

import 'package:ditmesh_chat_api/ditmesh_chat_api.dart';
import 'package:tim2tox_dart/live_location/live_location.dart';
import 'package:tim2tox_dart/service/ffi_chat_service.dart';

import '../chat/message_mapper.dart';

final class Tim2ToxLiveLocationSession implements ChatLiveLocationSession {
  Tim2ToxLiveLocationSession(
    this._service, {
    required bool Function() isCurrent,
    required bool Function(String) hasFriend,
    required bool Function(String) friendOnline,
    required bool Function(String) knowsGroup,
    required bool Function(String) isBlocked,
    required Future<ChatLiveLocationFix?> Function() locate,
    required Future<bool> Function() canLocate,
  }) : _isCurrent = isCurrent,
       _hasFriend = hasFriend,
       _friendOnline = friendOnline,
       _knowsGroup = knowsGroup,
       _isBlocked = isBlocked {
    _controller = LiveLocationController(
      transport: _service.liveLocation,
      locate: () async {
        final fix = await locate();
        return fix == null
            ? null
            : LiveLocationFix(
                latitude: fix.latitude,
                longitude: fix.longitude,
                accuracyMeters: fix.accuracyMeters,
                approximate: fix.approximate,
                at: fix.at,
              );
      },
      canLocate: () async => _isCurrent() && await canLocate(),
      isAllowed: (target, key) =>
          _allows((id: target.id, group: target.group), key),
    );
    _revocations = _service.liveLocationRevocations.listen((event) {
      _membershipRevision++;
      final target = event.target;
      if (target == null) {
        stopShare();
        closeView();
      } else if (event.peer case final peer?) {
        revokePeer((id: target.id.toLowerCase(), group: target.group), peer);
      } else {
        _controller.revokeTarget(target);
        if (_view case final view? when _target(view.room) == target) {
          _view = null;
        }
      }
      _changes.add(null);
    });
    _updates = _controller.changes.listen((_) {
      if (!_service.liveLocation.available) _view = null;
      _changes.add(null);
    });
  }

  final FfiChatService _service;
  final bool Function() _isCurrent;
  final bool Function(String) _hasFriend;
  final bool Function(String) _friendOnline;
  final bool Function(String) _knowsGroup;
  final bool Function(String) _isBlocked;
  final _groupIds = <String, String>{};
  late final LiveLocationController _controller;
  late final StreamSubscription<Object?> _revocations;
  late final StreamSubscription<void> _updates;
  final _changes = StreamController<void>.broadcast();
  ({ChatLiveLocationRoom room, Set<String> peers})? _view;
  int _membershipRevision = 0;

  static LiveLocationTarget _target(ChatLiveLocationRoom room) =>
      LiveLocationTarget(id: room.id, group: room.group);

  @override
  ChatLiveLocationRoom? roomFor(String conversationId) {
    if (!_isCurrent() || !_service.liveLocation.available) return null;
    final id = ConversationIds.peerOf(conversationId);
    if (!ConversationIds.isGroup(conversationId)) {
      final key = id.toLowerCase();
      return _hasFriend(key) && !_isBlocked(key)
          ? (id: key, group: false)
          : null;
    }
    if (!_knowsGroup(id)) return null;
    final canonical = _service.liveLocationGroupChatId(id)?.toLowerCase();
    if (canonical == null) return null;
    _groupIds[canonical] = id;
    return (id: canonical, group: true);
  }

  bool _allows(ChatLiveLocationRoom room, String key) {
    if (!_isCurrent() || _isBlocked(key)) return false;
    if (!room.group) {
      return room.id.toLowerCase() == key.toLowerCase() && _hasFriend(key);
    }
    final local = _groupIds[room.id.toLowerCase()];
    return local != null && _knowsGroup(local);
  }

  @override
  Set<String>? eligiblePeers(ChatLiveLocationRoom room) {
    if (!_isCurrent()) return null;
    if (!room.group) {
      return _allows(room, room.id) && _friendOnline(room.id)
          ? {room.id}
          : const {};
    }
    final native = _service.liveLocationGroupRoster(room.id);
    return native == null
        ? null
        : {
            for (final key in native)
              if (_allows(room, key)) key.toLowerCase(),
          };
  }

  @override
  Stream<void> get changes => _changes.stream;

  @override
  int get membershipRevision => _membershipRevision;

  @override
  DateTime? get lastSentAt => _controller.lastSentAt;

  @override
  Duration? get remaining => _controller.remaining;

  @override
  bool get hasViewers => _controller.hasViewers;
  @override
  bool get isViewing => _isCurrent() && _view != null;

  @override
  ChatLiveLocationShare? get sharing {
    final value = _controller.sharing;
    if (value == null || !_isCurrent()) return null;
    return (
      room: (id: value.target.id, group: value.target.group),
      duration: value.duration,
      startedAt: value.startedAt,
      audience: value.audience,
      precise: value.precise,
    );
  }

  @override
  Map<String, ChatLiveLocationSample> get locations {
    if (!_isCurrent()) return const {};
    return {
      for (final entry in _controller.locations.entries)
        entry.key.toLowerCase(): (
          fix: (
            latitude: entry.value.fix.latitude,
            longitude: entry.value.fix.longitude,
            accuracyMeters: entry.value.fix.accuracyMeters,
            approximate: entry.value.fix.approximate,
            at: entry.value.fix.at,
          ),
          precise: entry.value.precise,
          receivedAt: entry.value.receivedAt,
        ),
    };
  }

  @override
  void startShare(
    ChatLiveLocationRoom room, {
    required Set<String> audience,
    required Duration duration,
    required bool precise,
  }) {
    final peers = eligiblePeers(room);
    if (peers == null || audience.isEmpty || !peers.containsAll(audience)) {
      return;
    }
    _controller.startShare(
      _target(room),
      audience: audience,
      duration: duration,
      precise: precise,
    );
  }

  @override
  bool openView(ChatLiveLocationRoom room, {required Set<String> peers}) {
    if (!_service.liveLocation.available || peers.length > 32) return false;
    final eligible = eligiblePeers(room);
    if (eligible == null) return false;
    final selected = peers.intersection(eligible);
    if (selected.isEmpty) return false;
    _view = (room: room, peers: selected);
    _controller.openView(_target(room), peers: selected);
    return true;
  }

  @override
  void revokePeer(ChatLiveLocationRoom room, String key) {
    _controller.revokePeer(_target(room), key);
    final view = _view;
    if (view != null &&
        view.room == room &&
        view.peers.remove(key.toLowerCase()) &&
        view.peers.isEmpty) {
      closeView();
    }
  }

  @override
  void stopShare() => _controller.stopShare();
  @override
  void closeView() {
    _view = null;
    _controller.closeView();
  }

  @override
  void dispose() {
    _view = null;
    unawaited(_revocations.cancel());
    unawaited(_updates.cancel());
    _controller.dispose();
    unawaited(_changes.close());
  }
}
