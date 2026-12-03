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
import 'test_live_location_gateway.dart';

const peer = 'bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb';
const target = ConversationTarget(
  id: 'c2c_$peer',
  title: 'Bob',
  kind: ConversationKind.c2c,
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late FakeIdentityService identity;
  late FakeChatService chat;
  late DeviceLocation device;
  late NearbyController nearby;
  late TestLocationGateway gateway;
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
    gateway = TestLocationGateway(
      roomFor: (id) => id == target.id ? (id: peer, group: false) : null,
      eligiblePeers: (_) => {peer},
    );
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

  test('an invalid watch selection preserves an existing view', () {
    final key = live.openView(target, {peer});
    final session = gateway.sessions.single;
    expect(key, isNotNull);
    final now = DateTime.now();
    session.publishLocations({
      peer: (
        fix: (
          latitude: 1,
          longitude: 2,
          accuracyMeters: 20,
          approximate: true,
          at: now,
        ),
        precise: false,
        receivedAt: now,
      ),
    });

    expect(live.openView(target, {'a' * 64}), isNull);
    expect(live.locations(key), contains(peer));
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

  test('reconnection announces the live location entry has returned', () async {
    var notifications = 0;
    live.addListener(() => notifications++);
    await identity.disconnect();
    await Future<void>.delayed(Duration.zero);
    expect(live.roomFor(target), isNull);
    final beforeReconnect = notifications;

    await identity.connect();
    await Future<void>.delayed(Duration.zero);

    expect(live.roomFor(target), isNotNull);
    expect(notifications, greaterThan(beforeReconnect));
  });
}
