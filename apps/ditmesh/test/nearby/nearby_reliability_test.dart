import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:ditmesh_chat_api/ditmesh_chat_api.dart';
import 'package:ditmesh/nearby/geohash.dart';
import 'package:ditmesh/nearby/location_source.dart';
import 'package:ditmesh/nearby/nearby_crypto.dart';
import 'package:ditmesh/nearby/nearby_records.dart';
import 'package:ditmesh/nearby/nearby_service.dart';

import 'nearby_service_test.dart' show FakeLocation, FakeTransport, settle;

void main() {
  const home = 'wx4g0';
  const elsewhere = '9q8yy';
  late DateTime now;
  late FakeTransport wire;
  late FakeLocation location;
  late NearbyService service;
  var name = '';
  var address = '';
  late String chat;
  int getEpoch(DateTime time) => time.millisecondsSinceEpoch ~/ 1000;

  void atCell(String cell) {
    final point = Geohash.decode(cell);
    location.fix = LocationFix(
      latitude: point.latitude,
      longitude: point.longitude,
      accuracyM: 20,
      at: now,
    );
  }

  Future<void> join() async {
    await service.start();
    wire.emit(RendezvousJoined(chat, founded: true));
    await settle();
  }

  Future<NearbySessionKeys> hearPeer({
    String cell = home,
    double longitudeOffset = 0,
  }) async {
    final keys = await NearbyCrypto.newSessionKeys();
    final point = Geohash.decode(home);
    final payload = await PresenceRecord.encode(
      PresenceRecord(
        skHex: keys.skHex,
        ekHex: keys.ekHex,
        seq: 1,
        exp: getEpoch(now) + 180,
        name: 'Peer',
        avatarHex: '',
        latE3: (point.latitude * 1000).round(),
        lonE3: ((point.longitude + longitudeOffset) * 1000).round(),
        cells: [cell],
      ),
      keys,
    );
    wire.emit(
      RendezvousPacket(
        chat,
        peerPkHex: 'a' * 64,
        isPrivate: false,
        payload: payload!,
      ),
    );
    await settle();
    return keys;
  }

  setUp(() async {
    now = DateTime.utc(2026, 12, 2, 12);
    name = 'Me';
    address = 'a' * 76;
    wire = FakeTransport();
    location = FakeLocation(null, now: () => now);
    atCell(home);
    chat = await NearbyService.chatIdForSeed(NearbyCrypto.seedForCell(home));
    service = NearbyService(
      transport: wire,
      location: location,
      selfAddress: () async => address,
      displayName: () => name,
      clock: () => now,
    );
  });

  tearDown(() {
    if (service.running || wire.leaveAllCalls == 0) service.dispose();
  });

  test(
    'broadcasts a valid short name even when the profile name exceeds wire limits',
    () async {
      name = '${'😀' * 26}\nLong name';
      await join();
      final record = await PresenceRecord.decode(
        wire.sends.single.payload,
        getEpoch(now),
      );
      expect(record?.name, '😀' * 24);
    },
  );

  test(
    'rounded longitude at the dateline has a valid canonical representation',
    () async {
      location.fix = LocationFix(
        latitude: 39,
        longitude: 179.9999,
        accuracyM: 20,
        at: now,
      );
      await service.start();
      final primary = await NearbyService.chatIdForSeed(wire.joins.first.seed);
      wire.emit(RendezvousJoined(primary, founded: true));
      await settle();
      final record = await PresenceRecord.decode(
        wire.sends.single.payload,
        getEpoch(now),
      );
      expect(record?.lonE3, -180000);
    },
  );

  test(
    'presence expiry is bounded by the age of the actual location fix',
    () async {
      location.fixAge = const Duration(seconds: 160);
      await join();
      final record = await PresenceRecord.decode(
        wire.sends.single.payload,
        getEpoch(now),
      );
      expect(record?.exp, getEpoch(now) + 20);
      now = now.add(const Duration(seconds: 25));
      location.fix = null;
      await service.refresh();
      expect(service.status, NearbyStatus.noLocation);
      expect(service.lastFix, isNull);
    },
  );

  test('a failed old cell can be joined again after moving away', () async {
    await join();
    wire.emit(RendezvousLeft(chat, reason: 'failed'));
    await settle();
    expect(service.status, NearbyStatus.cellUnavailable);
    atCell(elsewhere);
    await service.refresh();
    await service.refresh();
    expect(service.status, NearbyStatus.joining);
    atCell(home);
    await service.refresh();
    expect(
      wire.joins.where((join) => join.name.endsWith('/$home')),
      hasLength(2),
    );
  });

  test('retry updates its status when the DHT becomes ready', () async {
    wire.dht = 0;
    wire.joinRc = 0;
    await service.start();
    expect(service.status, NearbyStatus.dhtNotReady);
    wire.dht = 1;
    wire.joinRc = 1;
    await service.refresh();
    expect(service.status, NearbyStatus.joining);
  });

  test(
    'native completion of a previous leave allows rejoining the same cell',
    () async {
      await join();
      wire.emit(RendezvousLeft(chat, reason: 'left'));
      await settle();
      expect(service.status, NearbyStatus.joining);
      await service.refresh();
      expect(wire.joins, hasLength(2));
    },
  );

  test('an old native leave event cannot hide the accepted rejoin', () async {
    await join();
    await service.stop();
    await service.start();
    wire.emit(RendezvousLeft(chat, reason: 'left'));
    wire.emit(RendezvousJoined(chat, founded: true));
    await settle();
    expect(service.status, NearbyStatus.active);
    expect(service.joinedCells, {home});
  });

  test('a new position is not disclosed to previously visited areas', () async {
    await join();
    wire.sends.clear();
    atCell(elsewhere);
    await service.refresh();
    expect(service.joinedCells, contains(home));
    expect(service.status, NearbyStatus.joining);
    expect(wire.sends, isEmpty);

    final newChat = await NearbyService.chatIdForSeed(
      NearbyCrypto.seedForCell(elsewhere),
    );
    wire.emit(RendezvousJoined(newChat, founded: true));
    await settle();
    final packet = wire.sends.single;
    expect(packet.chat, newChat);
    final presence = await PresenceRecord.decode(packet.payload, getEpoch(now));
    expect(presence?.cells, [elsewhere]);
  });

  test(
    'a card retained during consent cannot send to an expired peer',
    () async {
      await join();
      await hearPeer();
      final card = service.peers.single;
      now = now.add(const Duration(seconds: 181));
      expect(
        await service.sendIntent(card, 'hello'),
        NearbyIntentFailure.peerGone,
      );
      expect(wire.sends.where((packet) => packet.peer != null), isEmpty);
    },
  );

  test('stopping and restarting invalidates old peer cards', () async {
    await join();
    await hearPeer();
    final card = service.peers.single;
    await service.stop();
    await join();
    expect(
      await service.sendIntent(card, 'hello'),
      NearbyIntentFailure.peerGone,
    );
    expect(wire.sends.where((packet) => packet.peer != null), isEmpty);
  });

  test('incoming cards expire even if the sender leaves the cell', () async {
    await join();
    final keys = await hearPeer();
    final Uint8List? data = await IntentRecord.encode(
      keys: keys,
      recipientEkHex: service.sessionKeys!.ekHex,
      body: IntentBody(
        address: address,
        nonceHex: 'b' * 32,
        message: 'hi',
        exp: getEpoch(now) + 60,
      ),
    );
    wire.emit(
      RendezvousPacket(
        chat,
        peerPkHex: 'a' * 64,
        isPrivate: true,
        payload: data!,
      ),
    );
    await settle();
    expect(service.incomingIntents, hasLength(1));
    now = now.add(const Duration(seconds: 60));
    expect(service.incomingIntents, isEmpty);
  });

  test('a presence outside the documented radius stays off the list', () async {
    await join();
    await hearPeer(longitudeOffset: 0.2);
    expect(service.peers, isEmpty);
  });

  test('intent encoding rejects an invalid recipient agreement key', () async {
    final keys = await NearbyCrypto.newSessionKeys();
    final bytes = await IntentRecord.encode(
      keys: keys,
      recipientEkHex: '0' * 64,
      body: IntentBody(
        address: address,
        nonceHex: 'b' * 32,
        message: 'hi',
        exp: getEpoch(now) + 60,
      ),
    );
    expect(bytes, isNull);
  });

  test(
    'dispose leaves the transport and a disposed service cannot restart',
    () async {
      await join();
      service.dispose();
      expect(wire.leaveAllCalls, 1);
      await service.start();
      expect(service.running, isFalse);
      expect(wire.joins, hasLength(1));
    },
  );
}
