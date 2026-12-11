import 'dart:async';

import 'package:geoclue/geoclue.dart';

class FakeGeoClueManager implements GeoClueManager {
  final cleanup = <String>[];
  late final client = FakeGeoClueClient(cleanup);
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

class FakeGeoClueClient implements GeoClueClient {
  FakeGeoClueClient(this.cleanup);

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
