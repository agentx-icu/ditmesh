import 'dart:async';

import 'package:ditmesh_chat_api/ditmesh_chat_api.dart';
import 'package:flutter/widgets.dart';

import '../desktop/desktop_shell_controller.dart';
import '../ui/chat/conversation_target.dart';
import 'location_source.dart';
import 'nearby_controller.dart';

/// The audience was confirmed against one exact transport and roster revision.
typedef ChatLocationConsent = ({
  ChatLiveLocationSession session,
  ChatLiveLocationRoom room,
  int epoch,
  int membershipRevision,
});

/// Owns one account's live sharing session and foreground consent. The chat
/// service owns the protocol so the App depends only on the neutral gateway.
final class ChatLocationController extends ChangeNotifier
    with WidgetsBindingObserver {
  ChatLocationController({
    required ChatService chat,
    required IdentityService identity,
    required NearbyController nearby,
    DesktopShellController? desktopShell,
    ChatLiveLocationProvider? provider,
  }) : _chat = chat,
       _identity = identity,
       _nearby = nearby,
       _desktopShell = desktopShell,
       _provider =
           provider ??
           (chat is ChatLiveLocationProvider
               ? chat as ChatLiveLocationProvider
               : null) {
    _foreground = !_outside(WidgetsBinding.instance.lifecycleState);
    _account = _identity.current?.publicKey;
    _consent = _nearby.locationEnabled;
    WidgetsBinding.instance.addObserver(this);
    _desktopShell?.addListener(_onWindowChanged);
    _nearby.addListener(_onConsentChanged);
    _subscriptions = [
      _chat.sessionChanges.listen((_) => _onIdentityChanged()),
      _identity.identityChanges.listen((_) => _onIdentityChanged()),
      _identity.connectionChanges.listen((_) => _onIdentityChanged()),
      _chat.blockedPeerChanges.listen(_onBlocked),
      _chat.friendChanges.listen((_) => _onRosterChanged()),
      _chat.groupChanges.listen((_) => _onRosterChanged()),
    ];
  }

  final ChatService _chat;
  final IdentityService _identity;
  final NearbyController _nearby;
  final DesktopShellController? _desktopShell;
  final ChatLiveLocationProvider? _provider;
  late final List<StreamSubscription<Object?>> _subscriptions;
  StreamSubscription<void>? _changes;
  ChatLiveLocationSession? _session;
  ConversationTarget? _shareConversation;
  ({Object key, ConversationTarget conversation, ChatLiveLocationRoom room})?
  _view;
  String? _account;
  bool _foreground = true;
  late bool _consent;
  bool _disposed = false;
  int _epoch = 0;

  bool get _visible => _foreground && (_desktopShell?.isWindowVisible ?? true);
  bool get _connected =>
      _account != null &&
      _account == _identity.current?.publicKey &&
      _identity.connectionStatus == ConnectionStatus.online &&
      _chat.hasSession;
  bool get _active => !_disposed && _connected && _visible;

  ChatLiveLocationSession? get _current {
    if (!_active) return null;
    final existing = _session;
    if (existing != null) return existing;
    final created = _provider?.createLiveLocation(
      locate: _locate,
      canLocate: _canLocate,
    );
    if (created == null) return null;
    _session = created;
    _changes = created.changes.listen((_) => _publish());
    return created;
  }

  ChatLiveLocationShare? get sharing => _active ? _session?.sharing : null;
  String? get shareTitle => _shareConversation?.title;
  DateTime? get lastSentAt => _session?.lastSentAt;
  Duration? get remaining => _session?.remaining;
  int? get membershipRevision => _session?.membershipRevision;
  bool get hasViewers => _session?.hasViewers ?? false;

  ChatLiveLocationRoom? roomFor(ConversationTarget target) =>
      target.isSelf ? null : _current?.roomFor(target.id);

  Set<String>? eligible(ConversationTarget target) {
    final room = roomFor(target);
    return room == null ? null : _current?.eligiblePeers(room);
  }

  ChatLocationConsent? captureConsent(ConversationTarget target) {
    final room = roomFor(target);
    final session = _session;
    if (room == null || session == null) return null;
    return (
      session: session,
      room: room,
      epoch: _epoch,
      membershipRevision: session.membershipRevision,
    );
  }

  Future<bool> startShare(
    ConversationTarget target, {
    required ChatLocationConsent consent,
    required Set<String> audience,
    required Duration duration,
    required bool precise,
    required bool Function() stillCurrent,
  }) async {
    final session = consent.session;
    final room = consent.room;
    bool currentConsent() =>
        _active &&
        consent.epoch == _epoch &&
        identical(_session, session) &&
        consent.membershipRevision == session.membershipRevision &&
        session.roomFor(target.id) == room;
    if (!currentConsent() ||
        !_nearby.locationEnabled ||
        session.sharing != null ||
        audience.isEmpty) {
      return false;
    }
    final permission = await _nearby.location.requestPermission();
    if (!currentConsent() ||
        !stillCurrent() ||
        !_nearby.locationEnabled ||
        session.sharing != null ||
        !permission.canRead) {
      return false;
    }
    _shareConversation = target;
    session.startShare(
      room,
      audience: audience,
      duration: duration,
      precise: precise,
    );
    _publish();
    return session.sharing != null;
  }

  Object? openView(ConversationTarget target, Set<String> peers) {
    final room = roomFor(target);
    final session = _session;
    if (room == null || session == null) return null;
    if (!session.openView(room, peers: peers)) return null;
    final key = Object();
    _view = (key: key, conversation: target, room: room);
    return key;
  }

  bool isViewing(Object? key) =>
      _active &&
      key != null &&
      identical(key, _view?.key) &&
      (_session?.isViewing ?? false);

  Map<String, ChatLiveLocationSample> locations(Object? key) =>
      isViewing(key) ? _session!.locations : const {};

  void closeView(Object? key) {
    if (key == null || !identical(key, _view?.key)) return;
    _view = null;
    _session?.closeView();
  }

  void stopShare() {
    _epoch++;
    _session?.stopShare();
    _publish();
  }

  Future<bool> _canLocate() async {
    final epoch = _epoch;
    if (!_active || !_nearby.locationEnabled || sharing == null) return false;
    final permission = await _nearby.location.permissionState();
    if (_epoch != epoch || !_active || !_nearby.locationEnabled) return false;
    if (permission.canRead) return true;
    stopShare();
    return false;
  }

  Future<ChatLiveLocationFix?> _locate() async {
    final epoch = _epoch;
    if (!await _canLocate()) return null;
    final location = _nearby.location;
    final fix = await location.currentFix();
    if (fix == null ||
        !fix.isValid ||
        _epoch != epoch ||
        !_active ||
        !_nearby.locationEnabled) {
      return null;
    }
    final precise =
        location is LocationPrecisionSource &&
        await (location as LocationPrecisionSource).isPrecise();
    if (_epoch != epoch || !_active || !_nearby.locationEnabled) return null;
    return (
      latitude: fix.latitude,
      longitude: fix.longitude,
      accuracyMeters: fix.accuracyM,
      approximate: !precise,
      at: fix.at,
    );
  }

  void _publish() {
    if (sharing == null) _shareConversation = null;
    if (_session?.isViewing != true) _view = null;
    if (!_disposed) notifyListeners();
  }

  void _onIdentityChanged() {
    final next = _identity.current?.publicKey;
    if (next != _account || !_connected) _retire();
    _account = next;
    if (_active) _publish();
  }

  void _onConsentChanged() {
    final consent = _nearby.locationEnabled;
    if (consent == _consent) return;
    _consent = consent;
    if (!consent) stopShare();
  }

  void _onRosterChanged() {
    final session = _session;
    if (session == null) return;
    if (_shareConversation case final target?) {
      if (session.roomFor(target.id) != sharing?.room) stopShare();
    }
    if (_view case final view?) {
      if (session.roomFor(view.conversation.id) != view.room) {
        closeView(view.key);
        _publish();
      }
    }
  }

  void _onBlocked(Set<String> blocked) {
    final session = _session;
    if (session == null) return;
    final targets = {
      if (sharing case final value?) value.room,
      if (_view case final value?) value.room,
    };
    for (final target in targets) {
      for (final key in blocked) {
        session.revokePeer(target, key.toLowerCase());
      }
    }
  }

  void _onWindowChanged() {
    if (!_visible) {
      _retire();
    } else {
      _publish();
    }
  }

  void _retire() {
    _epoch++;
    final session = _session;
    _session = null;
    _view = null;
    _shareConversation = null;
    unawaited(_changes?.cancel());
    _changes = null;
    session?.stopShare();
    session?.closeView();
    session?.dispose();
    if (session != null) _publish();
  }

  static bool _outside(AppLifecycleState? state) =>
      state == AppLifecycleState.hidden ||
      state == AppLifecycleState.paused ||
      state == AppLifecycleState.detached;

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _foreground = true;
      _publish();
    } else if (_outside(state)) {
      _foreground = false;
      _retire();
    }
  }

  @override
  void dispose() {
    _disposed = true;
    WidgetsBinding.instance.removeObserver(this);
    _desktopShell?.removeListener(_onWindowChanged);
    _nearby.removeListener(_onConsentChanged);
    for (final subscription in _subscriptions) {
      unawaited(subscription.cancel());
    }
    _retire();
    super.dispose();
  }
}
