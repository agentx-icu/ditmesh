part of 'nearby_service.dart';

/// Initiator half of [NearbyService]: sending a friend-request intent to a
/// peer, matching the Tox friend application that answers it, and the
/// per-session block list.
extension NearbyServiceIntents on NearbyService {
  // --- intents (initiator) --------------------------------------------------

  /// Sends a friend-request intent to [peer]. Returns the pending record, or
  /// a [NearbyIntentFailure].
  Future<Object> sendIntent(NearbyPeer peer, String message) async {
    final keys = _keys;
    if (keys == null || !running) return NearbyIntentFailure.notRunning;
    if (!IntentBody.validMessage(message)) {
      return NearbyIntentFailure.messageTooLong;
    }
    if (!_hasLivePeer(peer)) return NearbyIntentFailure.peerGone;
    final now = _clock();
    _intentsOut.removeWhere(
      (t) => now.difference(t) > const Duration(hours: 1),
    );
    if (_intentsOut.length >= NearbyService.maxIntentsOutPerHour) {
      return NearbyIntentFailure.rateLimited;
    }
    // Reserve the slot before the async work (concurrent taps), give it
    // back on every failure path.
    final slot = now;
    _intentsOut.add(slot);
    final gen = _gen;
    Object fail(NearbyIntentFailure f) {
      _intentsOut.remove(slot);
      return f;
    }

    final String address;
    try {
      address = (await _selfAddress()).toLowerCase();
    } on Object {
      return fail(NearbyIntentFailure.notRunning);
    }
    if (!_live(gen)) return fail(NearbyIntentFailure.notRunning);
    if (!_hasLivePeer(peer)) return fail(NearbyIntentFailure.peerGone);
    if (!NearbyCrypto.isLowerHex(
      address,
      length: NearbyLimits.addressHexLength ~/ 2,
    )) {
      return fail(NearbyIntentFailure.notRunning);
    }
    final nonceHex = NearbyCrypto.hex(
      NearbyCrypto.randomBytes(NearbyLimits.nonceBytes),
    );
    final body = IntentBody(
      address: address,
      nonceHex: nonceHex,
      message: message,
      exp: now.millisecondsSinceEpoch ~/ 1000 + NearbyLimits.intentTtlSeconds,
    );
    final recipient = peer.ekHex;
    final Uint8List? bytes;
    try {
      bytes = await IntentRecord.encode(
        keys: keys,
        recipientEkHex: recipient,
        body: body,
      );
    } on Object {
      return fail(NearbyIntentFailure.peerGone);
    }
    if (bytes == null) return fail(NearbyIntentFailure.messageTooLong);
    // A newly discovered peer may not have seen our periodic presence yet.
    final announced = await _announceForIntent();
    if (!_live(gen)) return fail(NearbyIntentFailure.notRunning);
    if (!_hasLivePeer(peer) || peer.ekHex != recipient) {
      return fail(NearbyIntentFailure.peerGone);
    }
    if (!_sendToPeer(peer, bytes, announced)) {
      return fail(NearbyIntentFailure.peerGone);
    }
    final pending = PendingIntent(
      nonceHex: nonceHex,
      expiresAt: now.add(
        const Duration(seconds: NearbyLimits.intentTtlSeconds),
      ),
      targetSkHex: peer.skHex,
      targetEkHex: peer.ekHex,
      targetName: peer.name,
    );
    _pendingByNonce[nonceHex] = pending;
    _notify();
    return pending;
  }

  Future<Set<String>> _announceForIntent() {
    if (_intentAnnouncement case final current?) return current;
    late final Future<Set<String>> announcement;
    announcement = _broadcastPresence().whenComplete(() {
      if (identical(_intentAnnouncement, announcement)) {
        _intentAnnouncement = null;
      }
    });
    return _intentAnnouncement = announcement;
  }

  bool _hasLivePeer(NearbyPeer peer) {
    if (_blockedSk.contains(peer.skHex) ||
        !_hasPeerRoute(peer) ||
        !identical(_peers[peer.skHex], peer) ||
        peer.record.exp <= _clock().millisecondsSinceEpoch ~/ 1000) {
      return false;
    }
    final distance = distanceTo(peer);
    return distance != null && distance <= NearbyService._discoveryRadiusM;
  }

  bool _hasPeerRoute(NearbyPeer peer) =>
      peer.cells.any((chatId) => _routeKey(peer, chatId) != null);

  String? _routeKey(NearbyPeer peer, String chatId) {
    if (!_isWantedJoined(chatId)) return null;
    final key = peer.peerKeyForCell(chatId);
    return _bindingByNgcPk[key] == (sk: peer.skHex, ek: peer.ekHex)
        ? key
        : null;
  }

  bool _sendToPeer(NearbyPeer peer, Uint8List bytes, Set<String> announced) {
    final preferred = peer.cellChatIdHex;
    final routes = {?preferred, ...peer.cells};
    for (final chatId in routes) {
      if (!announced.contains(chatId)) continue;
      final key = _routeKey(peer, chatId);
      if (key == null) continue;
      final result = _transport.send(chatId, bytes, peerPkHex: key);
      if (result == 1) return true;
      if (result != -2 && result != -3) return false;
    }
    return false;
  }

  /// A friend application arrived; if its wording carries one of our pending
  /// nonces the intent is consumed and returned (the UI shows the confirm
  /// card). Anything else returns null and stays an ordinary application.
  PendingIntent? matchFriendApplication(String? wording) {
    final n = IntentBody.nonceFromWording(wording);
    if (n == null) return null;
    final now = _clock();
    _pruneExpired(now);
    if (_consumedNonces.containsKey(n)) return null;
    final pending = _pendingByNonce.remove(n);
    if (pending == null) return null;
    _consumedNonces[n] = pending.expiresAt;
    _notify();
    return pending;
  }

  /// Cancels every pending intent (rotate my Tox ID, stop, account switch).
  void cancelPendingIntents() {
    _pendingByNonce.clear();
    _notify();
  }

  void dismissIncoming(IncomingIntent intent) {
    _incoming.remove(intent);
    _notify();
  }

  void block(NearbyPeer peer) {
    _blockedSk.add(peer.skHex);
    _peers.remove(peer.skHex);
    _incoming.removeWhere((i) => i.fromSkHex == peer.skHex);
    _notify();
  }

  bool isBlocked(String skHex) => _blockedSk.contains(skHex);
}
