part of 'tim2tox_chat_service.dart';

mixin _NearbyCapability
    implements NearbyTransportProvider, ChatLiveLocationProvider {
  FfiChatService? get _service;
  ChatEngine get _engine;
  bool get _disposed;
  bool get _replacing;
  _FriendsPart get _friendsPart;
  _GroupsPart get _groupsPart;
  _BlockingPart get _blockingPart;

  FfiChatService? _nearbySession;
  NearbyTransport? _nearbyTransport;

  @override
  NearbyTransport? get nearbyTransport {
    final service = _service;
    if (service == null || _disposed || _replacing) return null;
    if (!identical(service, _nearbySession)) {
      _nearbySession = service;
      _nearbyTransport = Tim2ToxNearbyTransport(
        service.rendezvous,
        isCurrent: () =>
            !_disposed &&
            !_replacing &&
            identical(_service, service) &&
            identical(_engine.service, service),
      );
    }
    return _nearbyTransport;
  }

  @override
  ChatLiveLocationSession? createLiveLocation({
    required Future<ChatLiveLocationFix?> Function() locate,
    required Future<bool> Function() canLocate,
  }) {
    final service = _service;
    if (service == null ||
        _disposed ||
        _replacing ||
        !service.liveLocation.available) {
      return null;
    }
    return Tim2ToxLiveLocationSession(
      service,
      isCurrent: () =>
          !_disposed &&
          !_replacing &&
          _engine.isConnected &&
          identical(_service, service) &&
          identical(_engine.service, service),
      hasFriend: (key) => _friendsPart.friends.value.any(
        (friend) => friend.publicKey.toLowerCase() == key.toLowerCase(),
      ),
      friendOnline: (key) => _friendsPart.friends.value.any(
        (friend) =>
            friend.online &&
            friend.publicKey.toLowerCase() == key.toLowerCase(),
      ),
      knowsGroup: (id) => _groupsPart.groups.value.any(
        (group) => group.id == id && group.kind == GroupKind.group,
      ),
      isBlocked: _blockingPart.isBlocked,
      locate: locate,
      canLocate: canLocate,
    );
  }
}
