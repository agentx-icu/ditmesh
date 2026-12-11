import 'dart:async';

import 'package:cryptography/cryptography.dart';
import 'package:flutter/foundation.dart';
import 'package:ditmesh_chat_api/ditmesh_chat_api.dart';

import 'geocell_planner.dart';
import 'geohash.dart';
import 'location_source.dart';
import 'nearby_crypto.dart';
import 'nearby_models.dart';
import 'nearby_records.dart';

export 'nearby_models.dart';

part 'nearby_service_inbound.dart';
part 'nearby_service_intents.dart';
part 'nearby_service_cells.dart';

/// The nearby state machine (plan §3.1–§3.4): cells ↔ transport, peer table,
/// budgets, intents, nonces. Owns nothing platform-specific: position comes
/// from a [LocationSource], the wire from a [NearbyTransport], time from
/// [clock]. Everything is foreground-only; [stop] leaves every cell.
class NearbyService extends ChangeNotifier {
  NearbyService({
    required NearbyTransport transport,
    required LocationSource location,
    required Future<String> Function() selfAddress,
    required String Function() displayName,
    String Function()? avatarHex,
    Future<bool> Function()? canRun,
    GeocellPlanner? planner,
    DateTime Function()? clock,
    this.fixInterval = const Duration(seconds: 60),
    this.moveThresholdM = 100,
  }) : _transport = transport,
       _location = location,
       _selfAddress = selfAddress,
       _displayName = displayName,
       _avatarHex = avatarHex ?? (() => ''),
       _canRun = canRun ?? (() async => true),
       _planner = planner ?? GeocellPlanner(),
       _clock = clock ?? DateTime.now;

  final NearbyTransport _transport;
  final LocationSource _location;
  final Future<String> Function() _selfAddress;
  final String Function() _displayName;
  final String Function() _avatarHex;

  /// The account's switches (Location master AND nearby visibility). Checked
  /// by [start] and before EVERY position read, so the "nothing reads the OS
  /// position while the switch is off" guarantee lives in the service itself,
  /// not in whoever started it.
  final Future<bool> Function() _canRun;
  final GeocellPlanner _planner;
  final DateTime Function() _clock;
  final Duration fixInterval;
  final double moveThresholdM;

  // --- limits (protocol / plan §3.4) ---
  static const int presenceIntervalSeconds = 180 ~/ 3; // 60 s cadence
  static const Duration presenceOnPeerJoinMinGap = Duration(seconds: 10);
  static const Duration peerRateWindow = Duration(seconds: 10);
  static const int maxRebindsPer10Min = 3;
  static const int maxIntentsInPerHour = 3;
  static const int maxIntentsOutPerHour = 5;
  static const int maxSeenNonces = 2048;
  static const double _discoveryRadiusM = 5000;

  NearbyStatus _status = NearbyStatus.idle;
  NearbyStatus get status => _status;
  bool _running = false;
  bool get running => _running;
  bool get sharingApproximateLocation {
    if (!_running || !_hasCurrentFix) return false;
    final now = _clock().millisecondsSinceEpoch ~/ 1000;
    return _joinedChatIds.any(
      (id) => _inWantedCell(id) && (_publishedUntil[id] ?? 0) > now,
    );
  }

  /// Session generation: bumped by every [start] and [stop]. Every async
  /// step re-checks `_live(gen)` afterwards, so work that was in flight when
  /// the session stopped (or a new one started) resumes into nothing: no
  /// join, no send, no timer, no OS read (plan §4.6 lifecycle).
  int _gen = 0;
  bool _live(int gen) => _running && gen == _gen;

  NearbySessionKeys? _keys;
  NearbySessionKeys? get sessionKeys => _keys;
  String? _nick;
  int _seq = 0;
  LocationFix? _lastFix;
  DateTime? _lastFixAt;
  LocationFix? get lastFix => _lastFix;
  Timer? _fixTimer;
  StreamSubscription<RendezvousEvent>? _sub;

  /// Generation of the refresh in flight (null when none): a stop() bumps
  /// the generation, so the next session's first refresh is never blocked
  /// by a read the old session still has outstanding.
  int? _fixingGen;

  final Map<String, String> _cellByChatId = <String, String>{};
  final Map<String, String> _chatIdByCell = <String, String>{};
  final Set<String> _joinedChatIds = <String>{};
  Set<String> _wantedCells = {};
  final Set<String> _unavailableCells = <String>{};
  Set<String> get joinedCells =>
      _joinedChatIds.map((c) => _cellByChatId[c] ?? c).toSet();

  final Map<String, NearbyPeer> _peers = <String, NearbyPeer>{};
  List<NearbyPeer> get peers {
    _pruneExpired(_clock());
    final nearby = <({NearbyPeer peer, double distance})>[];
    for (final peer in _peers.values) {
      if (_blockedSk.contains(peer.skHex) || !_hasPeerRoute(peer)) {
        continue;
      }
      final distance = distanceTo(peer);
      if (distance != null && distance <= _discoveryRadiusM) {
        nearby.add((peer: peer, distance: distance));
      }
    }
    nearby.sort((a, b) => a.distance.compareTo(b.distance));
    return nearby.map((entry) => entry.peer).toList();
  }

  // Bindings and rates are keyed by the toxcore-authenticated NGC peer key.
  final Map<String, ({String sk, String ek})> _bindingByNgcPk = {};
  final Map<String, List<DateTime>> _rebindsByNgcPk = {};
  final Map<String, DateTime> _lastRecordByNgcPk = {};
  final Map<String, ({Uint8List payload, Future<PresenceRecord?> record})>
  _presenceInFlight = {};
  // The last accepted presence bytes per NGC key: the same record arrives
  // once per shared cell (identical bytes and seq); copies only add a cell.
  final Map<String, Uint8List> _lastPayloadByNgcPk = {};
  final Map<String, List<DateTime>> _intentsInByNgcPk = {};
  final List<DateTime> _intentsOut = <DateTime>[];
  Future<Set<String>>? _intentAnnouncement;
  DateTime? _lastPeerJoinPresence;

  final Map<String, PendingIntent> _pendingByNonce = <String, PendingIntent>{};
  final Map<String, DateTime> _consumedNonces = <String, DateTime>{};
  // Nonces of intents we RECEIVED (replay protection, plan §3.4).
  final Map<String, DateTime> _seenIncomingNonces = <String, DateTime>{};
  final Set<String> _blockedSk = <String>{};
  final List<IncomingIntent> _incoming = <IncomingIntent>[];
  List<IncomingIntent> get incomingIntents {
    final now = _clock();
    _pruneIncoming(now);
    return List.unmodifiable(_incoming);
  }

  Map<String, PendingIntent> get pendingIntents =>
      Map.unmodifiable(_pendingByNonce);

  int _dropped = 0;
  int get droppedRecords => _dropped;

  // --- lifecycle --------------------------------------------------------------

  /// Concurrent callers share one start; a [stop] in between cancels it
  /// (the cancelled start exits at its next generation check) and lets the
  /// next [start] begin its own session at once.
  Future<void> start() {
    if (_startFuture != null) return _startFuture!;
    if (_disposed || running) return Future<void>.value();
    late final Future<void> mine;
    mine = _startImpl().whenComplete(() {
      if (identical(_startFuture, mine)) _startFuture = null;
    });
    return _startFuture = mine;
  }

  Future<void>? _startFuture;

  Future<void> _startImpl() async {
    final before = _gen;
    final allowed = await _canRun();
    if (running || before != _gen || !allowed) return; // stopped / restarted
    final gen = ++_gen;
    _running = true;
    final keys = await NearbyCrypto.newSessionKeys();
    if (!_live(gen)) return;
    _keys = keys;
    _nick = NearbyCrypto.hex(NearbyCrypto.randomBytes(4));
    _seq = 0;
    _setStatus(NearbyStatus.locating);
    _sub ??= _transport.events.listen(_onEvent);
    await _refreshFix();
    if (!_live(gen)) return; // never arm a timer for a stopped session
    _fixTimer?.cancel();
    _fixTimer = Timer.periodic(fixInterval, (_) => unawaited(_refreshFix()));
  }

  /// Leaves every cell, forgets peers, cancels intents. Idempotent.
  Future<void> stop() async {
    _stop();
  }

  void _stop() {
    _running = false;
    ++_gen;
    _startFuture = null; // a start in flight is cancelled; the next one is new
    _fixTimer?.cancel();
    _fixTimer = null;
    _leaveCells();
    _lastPresenceAt = null;
    _lastPeerJoinPresence = null;
    _bindingByNgcPk.clear();
    _rebindsByNgcPk.clear();
    _lastRecordByNgcPk.clear();
    _presenceInFlight.clear();
    _lastPayloadByNgcPk.clear();
    _intentsInByNgcPk.clear();
    _pendingByNonce.clear();
    _intentAnnouncement = null;
    _incoming.clear();
    _keys = null;
    _lastFix = null;
    _lastFixAt = null;
    _seenIncomingNonces.clear();
    if (_status != NearbyStatus.idle) _setStatus(NearbyStatus.idle);
  }

  bool _disposed = false;

  @override
  void dispose() {
    _disposed = true;
    _stop();
    unawaited(_sub?.cancel());
    _sub = null;
    super.dispose();
  }

  /// Triggers a position fix now (page opened, resume).
  Future<void> refresh() => _refreshFix();

  Future<void> _refreshFix() async {
    if (!running || _fixingGen == _gen) return;
    final gen = _gen;
    _fixingGen = gen;
    try {
      // The switches may have been turned off since the last tick: no read.
      final allowed = await _canRun();
      if (!_live(gen)) return; // stopped while the switches were read
      if (!allowed) {
        await stop();
        return;
      }
      _pruneExpired(_clock());
      final permission = await _location.permissionState();
      if (!_live(gen)) return;
      if (!permission.canRead) {
        _stop();
        _setStatus(NearbyStatus.noLocation);
        return;
      }
      final fix = await _location.currentFix();
      if (!_live(gen)) return;
      if (fix == null || !fix.isValid) {
        // A revoked permission or a disabled location service ends the
        // session (checklist P2); a transient GPS failure keeps the last fix
        // but stops broadcasting it once it is older than its presence TTL.
        final permission = await _location.permissionState();
        if (!_live(gen)) return;
        if (!permission.canRead) {
          _stop();
          _setStatus(NearbyStatus.noLocation);
          return;
        }
        _checkFixExpiry();
        _notify();
        return;
      }
      // A cached provider fix is only as fresh as its own timestamp.
      final now = _clock();
      if (_fixExpiration(fix.at) <= now.millisecondsSinceEpoch ~/ 1000) {
        _checkFixExpiry();
        _notify();
        return;
      }
      final previous = _lastFix;
      _lastFix = fix;
      _lastFixAt = fix.at.isAfter(now) ? now : fix.at;
      final moved =
          previous == null ||
          Geohash.distanceM(
                previous.latitude,
                previous.longitude,
                fix.latitude,
                fix.longitude,
              ) >=
              moveThresholdM;
      await _applyPlan(fix, gen);
      if (!_live(gen)) return;
      if (moved || _dueForPresence()) await _broadcastPresence();
      if (!_live(gen)) return;
      _notify();
    } finally {
      if (_fixingGen == gen) _fixingGen = null;
    }
  }

  static int _fixExpiration(DateTime at) =>
      at.millisecondsSinceEpoch ~/ 1000 + NearbyLimits.presenceTtlSeconds;

  bool get _hasCurrentFix {
    final at = _lastFixAt;
    return at != null &&
        _fixExpiration(at) > _clock().millisecondsSinceEpoch ~/ 1000;
  }

  void _checkFixExpiry() {
    if (_hasCurrentFix) return;
    _lastFix = null;
    _lastFixAt = null;
    _leaveCells();
    _setStatus(NearbyStatus.noLocation);
  }

  DateTime? _lastPresenceAt;
  final _publishedUntil = <String, int>{};
  bool _dueForPresence() {
    final last = _lastPresenceAt;
    return last == null ||
        _clock().difference(last).inSeconds >= presenceIntervalSeconds;
  }

  /// The Chat ID (ed25519 public key) of a seed — what the transport reports.
  static Future<String> chatIdForSeed(Uint8List seed) async {
    final kp = await Ed25519().newKeyPairFromSeed(seed);
    final pk = await kp.extractPublicKey();
    return NearbyCrypto.hex(Uint8List.fromList(pk.bytes));
  }

  // --- presence --------------------------------------------------------------

  Future<Set<String>> _broadcastPresence() async {
    final keys = _keys;
    final fix = _lastFix;
    final fixAt = _lastFixAt;
    if (keys == null ||
        fix == null ||
        fixAt == null ||
        _joinedChatIds.isEmpty) {
      return const {};
    }
    final now = _clock();
    final gen = _gen;
    final exp = _fixExpiration(fixAt);
    if (exp <= now.millisecondsSinceEpoch ~/ 1000) return const {};
    final chats = _joinedChatIds.where(_inWantedCell).toList();
    if (chats.isEmpty) return const {};
    final avatar = _avatarHex().toLowerCase();
    final record = PresenceRecord(
      skHex: keys.skHex,
      ekHex: keys.ekHex,
      seq: ++_seq,
      exp: exp,
      name: NearbyLimits.presenceName(_displayName()),
      avatarHex: NearbyCrypto.isLowerHex(avatar, length: 32) ? avatar : '',
      latE3: (fix.latitude * 1000).round(),
      lonE3: ((fix.longitude * 1000).round() + 180000) % 360000 - 180000,
      cells: chats.map((chat) => _cellByChatId[chat]!).toList()..sort(),
    );
    final bytes = await PresenceRecord.encode(record, keys);
    if (bytes == null ||
        !_live(gen) ||
        !_hasCurrentFix ||
        !identical(fix, _lastFix)) {
      return const {};
    }
    final sent = <String>{};
    final wasSharing = sharingApproximateLocation;
    for (final chatId in chats) {
      if (!_joinedChatIds.contains(chatId) || !_inWantedCell(chatId)) continue;
      if (_transport.send(chatId, bytes) == 1) {
        _publishedUntil[chatId] = exp;
        sent.add(chatId);
      }
    }
    if (sent.isNotEmpty) _lastPresenceAt = now;
    if (wasSharing != sharingApproximateLocation) _notify();
    return sent;
  }

  // --- events -----------------------------------------------------------------

  /// Bounded state: everything keyed by a peer or a nonce is dropped once
  /// its window passed, so churn and key rotation cannot grow the maps.
  void _pruneExpired(DateTime now) {
    final nowS = now.millisecondsSinceEpoch ~/ 1000;
    _peers.removeWhere((_, p) => p.record.exp <= nowS);
    // A binding outlives the displayed record: an intent may follow a
    // presence that just expired. It goes once the key was silent for an
    // hour (the intent rate window) and has no peer on display.
    _bindingByNgcPk.removeWhere(
      (pk, b) =>
          !_peers.containsKey(b.sk) &&
          now.difference(_lastRecordByNgcPk[pk] ?? now) >
              const Duration(hours: 1),
    );
    _lastPayloadByNgcPk.removeWhere(
      (pk, _) => !_bindingByNgcPk.containsKey(pk),
    );
    _rebindsByNgcPk.removeWhere((_, l) {
      l.removeWhere((t) => now.difference(t) > const Duration(minutes: 10));
      return l.isEmpty;
    });
    _intentsInByNgcPk.removeWhere((_, l) {
      l.removeWhere((t) => now.difference(t) > const Duration(hours: 1));
      return l.isEmpty;
    });
    _lastRecordByNgcPk.removeWhere(
      (pk, t) =>
          now.difference(t) > const Duration(hours: 1) &&
          !_bindingByNgcPk.containsKey(pk),
    );
    _consumedNonces.removeWhere((_, exp) => !exp.isAfter(now));
    _pruneIncoming(now);
    _pendingByNonce.removeWhere((_, p) => !p.expiresAt.isAfter(now));
  }

  void _pruneIncoming(DateTime now) {
    _incoming.removeWhere((intent) => !intent.expiresAt.isAfter(now));
    _seenIncomingNonces.removeWhere((_, exp) => !exp.isAfter(now));
  }

  /// notifyListeners for the inbound part file (protected member).
  void _notify() {
    if (!_disposed) notifyListeners();
  }

  /// A cell is gone for us: peers heard only there disappear, peers also
  /// heard on another joined cell stay (and are addressed there).
  void _dropPeersOfCell(String chatIdHex) {
    _peers.removeWhere((_, p) {
      p.forgetCell(chatIdHex);
      if (p.cells.isEmpty) return true;
      return false;
    });
  }

  /// An NGC peer left one cell; the same key may still be in another.
  void _forgetNgcPeer(String ngcPk, String chatIdHex) {
    final bound = _bindingByNgcPk[ngcPk];
    if (bound == null) return;
    final peer = _peers[bound.sk];
    if (peer != null) {
      peer.forgetCell(chatIdHex, peerKey: ngcPk);
      if (peer.cells.isEmpty) _peers.remove(bound.sk);
      if (peer.cells.any((cell) => peer.peerKeyForCell(cell) == ngcPk)) return;
    }
    _bindingByNgcPk.remove(ngcPk);
    _lastRecordByNgcPk.remove(ngcPk);
    _lastPayloadByNgcPk.remove(ngcPk);
  }

  /// Coarse distance in metres from our last fix to [peer]'s reported cell
  /// position, or null without a fix.
  double? distanceTo(NearbyPeer peer) {
    final fix = _lastFix;
    if (fix == null || !_hasCurrentFix) return null;
    return Geohash.distanceM(
      fix.latitude,
      fix.longitude,
      peer.record.latitude,
      peer.record.longitude,
    );
  }

  void _setStatus(NearbyStatus s) {
    if (_status == s) return;
    _status = s;
    _notify();
  }
}
