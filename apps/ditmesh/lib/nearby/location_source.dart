import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:geoclue/geoclue.dart';
import 'package:geolocator/geolocator.dart';

/// One position fix.
class LocationFix {
  const LocationFix({
    required this.latitude,
    required this.longitude,
    required this.accuracyM,
    required this.at,
  });
  final double latitude;
  final double longitude;
  final double accuracyM;
  final DateTime at;

  bool get isValid =>
      latitude.isFinite &&
      longitude.isFinite &&
      latitude.abs() <= 90 &&
      longitude.abs() <= 180 &&
      accuracyM.isFinite &&
      accuracyM >= 0;
}

enum LocationPermissionState {
  granted,

  /// GeoClue decides access when an opted-in read starts.
  providerManaged,
  denied,
  deniedForever,

  /// The OS location service itself is off.
  serviceDisabled,

  /// The platform cannot tell (no provider, plugin error).
  unavailable;

  bool get canRead => this == granted || this == providerManaged;
}

/// The device-location seam. Everything above it (settings switch, location
/// tools, nearby) talks to this interface, so tests inject a fake and no
/// test ever touches the OS.
abstract class LocationSource {
  Future<LocationPermissionState> permissionState();

  /// Checks or requests access through the OS without reading a position.
  /// GeoClue manages its own consent when the first explicit read starts.
  Future<LocationPermissionState> requestPermission();

  Future<LocationFix?> currentFix({
    Duration timeout = const Duration(seconds: 15),
  });

  /// Opens the OS page where the user can grant the permission.
  Future<bool> openSettings();
}

/// A source able to tell whether the OS grants full-accuracy location.
abstract interface class LocationPrecisionSource {
  Future<bool> isPrecise();
}

class GeolocatorLocationSource
    implements LocationSource, LocationPrecisionSource {
  const GeolocatorLocationSource({
    this.statusTimeout = const Duration(seconds: 5),
    this.permissionTimeout = const Duration(seconds: 45),
    this.linuxManager = GeoClueManager.new,
  });

  final Duration statusTimeout;
  final Duration permissionTimeout;
  final GeoClueManager Function() linuxManager;
  static final _appleReads = Expando<_PendingPosition>();
  static bool get _isLinux =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.linux;

  @override
  Future<LocationPermissionState> permissionState() async {
    try {
      if (!await Geolocator.isLocationServiceEnabled().timeout(statusTimeout)) {
        return LocationPermissionState.serviceDisabled;
      }
      return _map(await Geolocator.checkPermission().timeout(statusTimeout));
    } catch (_) {
      return LocationPermissionState.unavailable;
    }
  }

  @override
  Future<bool> isPrecise() async {
    try {
      return await Geolocator.getLocationAccuracy().timeout(statusTimeout) ==
          LocationAccuracyStatus.precise;
    } catch (_) {
      return false;
    }
  }

  @override
  Future<LocationPermissionState> requestPermission() async {
    try {
      if (!await Geolocator.isLocationServiceEnabled().timeout(statusTimeout)) {
        return LocationPermissionState.serviceDisabled;
      }
      final current = _map(
        await Geolocator.checkPermission().timeout(statusTimeout),
      );
      if (current.canRead || current == LocationPermissionState.deniedForever) {
        return current;
      }
      final requested = _map(
        await Geolocator.requestPermission().timeout(permissionTimeout),
      );
      if (requested != LocationPermissionState.granted) return requested;
      // A newly created CoreLocation manager can initially report
      // notDetermined (mapped to denied) before its registration completes.
      // Confirm the current OS status instead of trusting the grant callback
      // or caching it across revocation. Persistent denial stays denied.
      final watch = Stopwatch()..start();
      var confirmed = LocationPermissionState.denied;
      while (watch.elapsed < statusTimeout) {
        confirmed = _map(
          await Geolocator.checkPermission().timeout(
            statusTimeout - watch.elapsed,
          ),
        );
        if (confirmed != LocationPermissionState.denied) return confirmed;
        final remaining = statusTimeout - watch.elapsed;
        if (remaining <= Duration.zero) break;
        const pause = Duration(milliseconds: 50);
        await Future<void>.delayed(remaining < pause ? remaining : pause);
      }
      return confirmed;
    } catch (_) {
      return LocationPermissionState.unavailable;
    }
  }

  @override
  Future<LocationFix?> currentFix({
    Duration timeout = const Duration(seconds: 15),
  }) async {
    try {
      if (_isLinux) return await _linuxFix(timeout);
      final settings = defaultTargetPlatform == TargetPlatform.android
          // No Play Services: the framework LocationManager works on every
          // Android build DitMesh targets, GMS or not.
          ? AndroidSettings(
              accuracy: LocationAccuracy.medium,
              forceLocationManager: true,
              timeLimit: timeout,
            )
          : LocationSettings(
              accuracy: LocationAccuracy.medium,
              timeLimit: timeout,
            );
      final apple =
          defaultTargetPlatform == TargetPlatform.macOS ||
          defaultTargetPlatform == TargetPlatform.iOS;
      final p = apple
          ? await _applePosition(timeout)
          : await Geolocator.getCurrentPosition(
              locationSettings: settings,
            ).timeout(timeout);
      return LocationFix(
        latitude: p.latitude,
        longitude: p.longitude,
        accuracyM: p.accuracy,
        at: p.timestamp,
      );
    } catch (_) {
      return null;
    }
  }

  Future<LocationFix?> _linuxFix(Duration timeout) async {
    final manager = linuxManager();
    StreamIterator<GeoClueLocation>? positions;
    GeoClueClient? startedClient;
    var expired = false;

    Future<GeoClueLocation?> read() async {
      await manager.connect();
      if (expired) return null;
      final client = await manager.getClient();
      if (expired) return null;
      // Match the installed desktop entry so GeoClue can authorize this app.
      await client.setDesktopId('icu.agentx.ditmesh');
      await client.setRequestedAccuracyLevel(GeoClueAccuracyLevel.neighborhood);
      if (expired) return null;
      startedClient = client;
      await client.start();
      if (expired) return null;
      if (client.location case final cached?) return cached;
      final updates = positions = StreamIterator(client.locationUpdated);
      return await updates.moveNext() ? updates.current : null;
    }

    Future<void> release(Future<void> Function()? action) async {
      if (action == null) return;
      try {
        await action().timeout(statusTimeout);
      } on Object {
        // A failed cleanup step must not prevent the remaining steps.
      }
    }

    try {
      final fix = await read().timeout(timeout);
      if (fix == null || fix.timestamp == null) return null;
      return LocationFix(
        latitude: fix.latitude,
        longitude: fix.longitude,
        accuracyM: fix.accuracy,
        at: fix.timestamp!,
      );
    } finally {
      expired = true;
      await release(positions?.cancel);
      await release(startedClient?.stop);
      await release(manager.close);
    }
  }

  static Future<Position> _applePosition(Duration timeout) async {
    // The pinned Apple plugin has one one-shot native callback. Nearby's
    // periodic refresh and a chat/grid read must share it even when they use
    // different source objects. Each caller keeps its own deadline; once all
    // callers leave, a later read can retry a provider that never answered.
    final platform = GeolocatorPlatform.instance;
    final pending =
        _appleReads[platform] ??
        _PendingPosition(
          Geolocator.getCurrentPosition(
            locationSettings: const LocationSettings(
              accuracy: LocationAccuracy.medium,
            ),
          ),
        );
    _appleReads[platform] = pending;
    pending.readers++;
    try {
      return await pending.future.timeout(timeout);
    } finally {
      pending.readers--;
      if (pending.readers == 0 && identical(_appleReads[platform], pending)) {
        _appleReads[platform] = null;
      }
    }
  }

  @override
  Future<bool> openSettings() async {
    try {
      if (_isLinux ||
          !await Geolocator.isLocationServiceEnabled().timeout(statusTimeout)) {
        return await Geolocator.openLocationSettings().timeout(statusTimeout);
      }
      return await Geolocator.openAppSettings().timeout(statusTimeout);
    } catch (_) {
      return false;
    }
  }

  static LocationPermissionState _map(LocationPermission p) {
    switch (p) {
      case LocationPermission.always:
      case LocationPermission.whileInUse:
        return LocationPermissionState.granted;
      case LocationPermission.denied:
        return LocationPermissionState.denied;
      case LocationPermission.deniedForever:
        return LocationPermissionState.deniedForever;
      case LocationPermission.unableToDetermine:
        return _isLinux
            ? LocationPermissionState.providerManaged
            : LocationPermissionState.unavailable;
    }
  }
}

class _PendingPosition {
  _PendingPosition(this.future);
  final Future<Position> future;
  int readers = 0;
}
