import 'dart:async';

import 'package:ditmesh/nearby/location_source.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:geoclue/geoclue.dart';
import 'package:geolocator/geolocator.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class _Platform extends GeolocatorPlatform with MockPlatformInterfaceMixin {
  Future<bool>? enabled;
  Future<LocationPermission>? permission;
  Future<Position>? position;
  final checkedPermissions = <LocationPermission>[];
  var permissionChecks = 0;
  var permissionRequests = 0;
  var positionRequests = 0;
  var overwritePositionCallback = false;
  Completer<Position>? latestPosition;
  @override
  Future<bool> isLocationServiceEnabled() => enabled ?? Future.value(true);
  @override
  Future<LocationPermission> checkPermission() async {
    permissionChecks++;
    return checkedPermissions.isEmpty
        ? LocationPermission.denied
        : checkedPermissions.removeAt(0);
  }

  @override
  Future<LocationPermission> requestPermission() {
    permissionRequests++;
    return permission ?? Future.value(LocationPermission.whileInUse);
  }

  @override
  Future<Position> getCurrentPosition({LocationSettings? locationSettings}) {
    positionRequests++;
    if (overwritePositionCallback) {
      latestPosition = Completer<Position>();
      return latestPosition!.future;
    }
    return position ?? Completer<Position>().future;
  }
}

class _GeoClueManager implements GeoClueManager {
  final cleanup = <String>[];
  late final client = _GeoClueClient(cleanup);
  Future<void>? connection;
  int clientRequests = 0;
  bool closed = false;

  @override
  Future<void> connect() async => await connection;

  @override
  Future<GeoClueClient> getClient() async {
    clientRequests++;
    return client;
  }

  @override
  Future<void> close() async {
    cleanup.add('close');
    closed = true;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _GeoClueClient implements GeoClueClient {
  _GeoClueClient(this.cleanup);

  final List<String> cleanup;
  final updates = StreamController<GeoClueLocation>.broadcast();
  bool? listenedAtStop;
  @override
  GeoClueLocation? location;
  @override
  String desktopId = '';

  @override
  Stream<GeoClueLocation> get locationUpdated => updates.stream;

  @override
  Future<void> setDesktopId(String id) async => desktopId = id;

  @override
  Future<void> setRequestedAccuracyLevel(GeoClueAccuracyLevel level) async {}

  @override
  Future<void> start() async {}

  @override
  Future<void> stop() async {
    listenedAtStop = updates.hasListener;
    cleanup.add('stop');
  }

  Future<void> dispose() async => await updates.close();

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

Position examplePosition() => Position(
  latitude: 0,
  longitude: -140,
  timestamp: DateTime.now(),
  accuracy: 5,
  altitude: 0,
  altitudeAccuracy: 0,
  heading: 0,
  headingAccuracy: 0,
  speed: 0,
  speedAccuracy: 0,
);

void main() {
  late _Platform platform;
  setUp(() {
    final previous = GeolocatorPlatform.instance;
    platform = _Platform();
    GeolocatorPlatform.instance = platform;
    addTearDown(() => GeolocatorPlatform.instance = previous);
  });

  for (final target in [TargetPlatform.macOS, TargetPlatform.iOS]) {
    test(
      'nearby and UI reads share the single Apple callback on $target',
      () async {
        debugDefaultTargetPlatformOverride = target;
        addTearDown(() => debugDefaultTargetPlatformOverride = null);
        platform.overwritePositionCallback = true;
        final nearby = const GeolocatorLocationSource().currentFix(
          timeout: const Duration(milliseconds: 200),
        );
        final ui = const GeolocatorLocationSource(
          statusTimeout: Duration(seconds: 1),
        ).currentFix(timeout: const Duration(milliseconds: 200));
        platform.latestPosition!.complete(examplePosition());
        final results = await Future.wait([nearby, ui]);
        expect(results.every((fix) => fix?.isValid == true), isTrue);
        expect(platform.positionRequests, 1);
      },
    );
  }

  test(
    'an Apple caller timeout does not cancel another active reader',
    () async {
      debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
      addTearDown(() => debugDefaultTargetPlatformOverride = null);
      platform.overwritePositionCallback = true;
      final short = const GeolocatorLocationSource().currentFix(
        timeout: const Duration(milliseconds: 10),
      );
      final long = const GeolocatorLocationSource().currentFix(
        timeout: const Duration(milliseconds: 200),
      );
      expect(await short, isNull);
      platform.latestPosition!.complete(examplePosition());
      expect((await long)?.isValid, isTrue);
      expect(platform.positionRequests, 1);
    },
  );

  test('a fresh Apple read can recover after every caller timed out', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    platform.overwritePositionCallback = true;
    expect(
      await const GeolocatorLocationSource().currentFix(
        timeout: const Duration(milliseconds: 10),
      ),
      isNull,
    );
    final retry = const GeolocatorLocationSource().currentFix();
    platform.latestPosition!.complete(examplePosition());
    expect((await retry)?.isValid, isTrue);
    expect(platform.positionRequests, 2);
  });

  test(
    'a granted callback is confirmed by the OS before reporting granted',
    () async {
      platform.checkedPermissions.addAll([
        LocationPermission.denied,
        LocationPermission.denied,
        LocationPermission.whileInUse,
      ]);
      expect(
        await const GeolocatorLocationSource(
          statusTimeout: Duration(milliseconds: 200),
        ).requestPermission(),
        LocationPermissionState.granted,
      );
      expect(platform.permissionChecks, 3);
    },
  );

  test('Linux defers access to GeoClue without prompting or reading', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.linux;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    platform.checkedPermissions.addAll([
      LocationPermission.unableToDetermine,
      LocationPermission.unableToDetermine,
    ]);
    const source = GeolocatorLocationSource();
    expect(
      await source.permissionState(),
      LocationPermissionState.providerManaged,
    );
    expect(
      await source.requestPermission(),
      LocationPermissionState.providerManaged,
    );
    expect(platform.permissionRequests, 0);
    expect(platform.positionRequests, 0);

    platform.enabled = Future.value(false);
    expect(
      await source.requestPermission(),
      LocationPermissionState.serviceDisabled,
    );
  });

  test('Linux gets the initial fix before subscribing to updates', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.linux;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    final manager = _GeoClueManager();
    addTearDown(manager.client.dispose);
    final at = DateTime.now().subtract(const Duration(seconds: 3));
    manager.client.location = GeoClueLocation(
      accuracy: 250,
      latitude: 39.9,
      longitude: 116.4,
      timestamp: at,
    );
    final source = GeolocatorLocationSource(linuxManager: () => manager);
    final fix = await source.currentFix();
    expect(fix?.at, at);
    expect(fix?.accuracyM, 250);
    expect(manager.client.desktopId, 'icu.agentx.ditmesh');
    expect(manager.closed, isTrue);
    expect(manager.cleanup, ['stop', 'close']);
    expect(platform.positionRequests, 0);
  });

  test('Linux timeout cancels the listener and disconnects GeoClue', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.linux;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    final manager = _GeoClueManager();
    addTearDown(manager.client.dispose);
    final source = GeolocatorLocationSource(linuxManager: () => manager);
    final locating = source.currentFix(
      timeout: const Duration(milliseconds: 40),
    );
    await Future<void>.delayed(Duration.zero);
    expect(manager.client.updates.hasListener, isTrue);
    expect(await locating, isNull);
    expect(manager.client.updates.hasListener, isFalse);
    expect(manager.closed, isTrue);
    expect(manager.client.listenedAtStop, isFalse);
    expect(manager.cleanup, ['stop', 'close']);
  });

  test('late GeoClue connection does not request a location client', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.linux;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    final connection = Completer<void>();
    final manager = _GeoClueManager()..connection = connection.future;
    addTearDown(manager.client.dispose);
    final source = GeolocatorLocationSource(linuxManager: () => manager);
    expect(
      await source.currentFix(timeout: const Duration(milliseconds: 30)),
      isNull,
    );
    connection.complete();
    await Future<void>.delayed(Duration.zero);
    expect(manager.closed, isTrue);
    expect(manager.clientRequests, 0);
  });

  test('a callback cannot override a persistent OS denial', () async {
    expect(
      await const GeolocatorLocationSource(
        statusTimeout: Duration(milliseconds: 20),
      ).requestPermission(),
      LocationPermissionState.denied,
    );
  });

  test(
    'a native permission callback that never arrives cannot leave settings busy forever',
    () async {
      final permission = Completer<LocationPermission>();
      platform.permission = permission.future;
      const source = GeolocatorLocationSource(
        permissionTimeout: Duration(milliseconds: 20),
      );
      expect(
        await source.requestPermission(),
        LocationPermissionState.unavailable,
      );
      permission.complete(LocationPermission.whileInUse);
      // A later callback cannot retroactively turn on an application switch.
    },
  );

  test(
    'service status that never arrives has a bounded unavailable result',
    () async {
      platform.enabled = Completer<bool>().future;
      const source = GeolocatorLocationSource(
        statusTimeout: Duration(milliseconds: 20),
      );
      expect(
        await source.permissionState(),
        LocationPermissionState.unavailable,
      );
    },
  );

  test(
    'a provider that ignores its timeLimit cannot hang a position read',
    () async {
      platform.position = Completer<Position>().future;
      expect(
        await const GeolocatorLocationSource().currentFix(
          timeout: const Duration(milliseconds: 20),
        ),
        isNull,
      );
    },
  );
}
