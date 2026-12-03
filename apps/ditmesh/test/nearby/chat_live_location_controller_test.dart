import 'dart:async';

import 'package:ditmesh/i18n/key_value_store.dart';
import 'package:ditmesh/nearby/chat_location_controller.dart';
import 'package:ditmesh/nearby/location_source.dart';
import 'package:ditmesh/nearby/nearby_controller.dart';
import 'package:ditmesh/ui/chat/conversation_target.dart';
import 'package:ditmesh_chat_api/ditmesh_chat_api.dart';
import 'package:ditmesh_chat_api/testing.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import 'nearby_controller_test.dart' show DeviceLocation;

const peer = 'bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb';
const target = ConversationTarget(
  id: 'c2c_$peer',
  title: 'Bob',
  kind: ConversationKind.c2c,
);

final class _LocationGateway implements ChatLiveLocationProvider {
  final sessions = <_LocationSession>[];

  @override
  ChatLiveLocationSession createLiveLocation({
    required Future<ChatLiveLocationFix?> Function() locate,
    required Future<bool> Function() canLocate,
  }) {
    final session = _LocationSession(locate, canLocate);
    sessions.add(session);
    return session;
  }
}

final class _LocationSession implements ChatLiveLocationSession {
  _LocationSession(this.locate, this.canLocate);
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
  DateTime? get lastSentAt => null;
  @override
  Duration? get remaining => sharing?.duration;
  @override
  Map<String, ChatLiveLocationSample> locations = {};

  @override
  ChatLiveLocationRoom? roomFor(String conversationId) =>
      conversationId == target.id ? (id: peer, group: false) : null;
  @override
  Set<String> eligiblePeers(ChatLiveLocationRoom room) => {peer};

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
  void openView(ChatLiveLocationRoom room, {required Set<String> peers}) {
    view = room;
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

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late FakeIdentityService identity;
  late FakeChatService chat;
  late DeviceLocation device;
  late NearbyController nearby;
  late _LocationGateway gateway;
  late ChatLocationController live;

  setUp(() async {
    identity = FakeIdentityService(connectDelay: Duration.zero);
    await identity.create(displayName: 'Ann');
    chat = FakeChatService(identity: identity);
    await identity.connect();
    device = DeviceLocation();
    nearby = NearbyController(
      identity: identity,
      chat: chat,
      store: InMemoryKeyValueStore(),
      location: device,
    );
    gateway = _LocationGateway();
    live = ChatLocationController(
      chat: chat,
      identity: identity,
      nearby: nearby,
      provider: gateway,
    );
  });

  tearDown(() async {
    live.dispose();
    nearby.dispose();
    await chat.dispose();
    await identity.dispose();
  });

  Future<bool> share() async {
    final consent = live.captureConsent(target);
    return consent != null &&
        await live.startShare(
          target,
          consent: consent,
          audience: {peer},
          duration: const Duration(minutes: 15),
          precise: false,
          stillCurrent: () => true,
        );
  }

  test('viewing never prompts for permission or reads this device', () {
    final view = live.openView(target, {peer});
    expect(view, isNotNull);
    expect(gateway.sessions.single.view, isNotNull);
    expect(device.prompts, 0);
    expect(device.reads, 0);
    live.closeView(view);
    expect(gateway.sessions.single.view, isNull);
  });

  test(
    'backgrounding retires the view and discards an in-flight fix',
    () async {
      await nearby.setLocationEnabled(true);
      expect(await share(), isTrue);
      final view = live.openView(target, {peer});
      final session = gateway.sessions.single;
      device.pending = Completer<LocationFix?>();
      final fix = session.locate();
      await Future<void>.delayed(Duration.zero);
      expect(device.reads, 1);
      live.didChangeAppLifecycleState(AppLifecycleState.hidden);
      expect(session.disposed, isTrue);
      expect(session.view, isNull);
      expect(session.sharing, isNull);
      expect(live.locations(view), isEmpty);
      device.pending!.complete(
        LocationFix(
          latitude: 1,
          longitude: 2,
          accuracyM: 10,
          at: DateTime.now(),
        ),
      );
      expect(await fix, isNull);
      live.didChangeAppLifecycleState(AppLifecycleState.resumed);
      expect(live.sharing, isNull);
      expect(gateway.sessions, hasLength(1));
    },
  );

  test(
    'an OS permission result cannot restart a share after the app hid',
    () async {
      await nearby.setLocationEnabled(true);
      final permission = device.pendingPermission = Completer();
      final sharing = share();
      await Future<void>.delayed(Duration.zero);
      live.didChangeAppLifecycleState(AppLifecycleState.hidden);
      live.didChangeAppLifecycleState(AppLifecycleState.resumed);
      permission.complete(LocationPermissionState.granted);
      expect(await sharing, isFalse);
      expect(live.sharing, isNull);
      expect(device.reads, 0);
    },
  );

  test('a group membership boundary invalidates pending consent', () async {
    await nearby.setLocationEnabled(true);
    final permission = device.pendingPermission = Completer();
    final sharing = share();
    await Future<void>.delayed(Duration.zero);
    gateway.sessions.single.membershipRevision++;
    permission.complete(LocationPermissionState.granted);
    expect(await sharing, isFalse);
    expect(live.sharing, isNull);
    expect(device.reads, 0);
  });

  test('turning off location synchronously retires an active share', () async {
    await nearby.setLocationEnabled(true);
    expect(await share(), isTrue);
    final save = nearby.setLocationEnabled(false);
    expect(gateway.sessions.single.sharing, isNull);
    expect(await save, isTrue);
    expect(device.reads, 0);
  });

  test(
    'account replacement disposes the old session and leaves consent off',
    () async {
      await nearby.setLocationEnabled(true);
      expect(await share(), isTrue);
      final old = gateway.sessions.single;
      await identity.deleteIdentity();
      await identity.create(displayName: 'New account');
      await identity.connect();
      expect(old.disposed, isTrue);
      expect(live.sharing, isNull);
      expect(nearby.locationEnabled, isFalse);
      expect(await share(), isFalse);
      expect(device.reads, 0);
    },
  );
}
