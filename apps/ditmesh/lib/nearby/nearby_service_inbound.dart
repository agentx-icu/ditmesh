part of 'nearby_service.dart';

/// Inbound half of [NearbyService]: presence records and intents received
/// over the cell, with the validation table of plan §3.4 (rates and the
/// sk/ek ↔ NGC-peer-key binding are keyed by the toxcore-authenticated NGC
/// peer key).
extension _NearbyServiceInbound on NearbyService {
  Future<void> _onPacket(RendezvousPacket e) async {
    if (!_isWantedJoined(e.chatIdHex) || !_hasCurrentFix) return;
    final now = _clock();
    final nowS = now.millisecondsSinceEpoch ~/ 1000;
    final gen = _gen;
    // Native per-peer budget already applied; this is the protocol-level
    // rate: 1 presence per 10 s per NGC peer key.
    if (!e.isPrivate) {
      // The sender broadcasts one record to every cell it is in: a copy of
      // the bytes we already verified from this key only adds the cell.
      final lastBytes = _lastPayloadByNgcPk[e.peerPkHex];
      if (lastBytes != null && _sameBytes(lastBytes, e.payload)) {
        final bound = _bindingByNgcPk[e.peerPkHex];
        final peer = bound == null ? null : _peers[bound.sk];
        if (peer != null &&
            peer.record.exp > nowS &&
            _sameBytes(peer.presencePayload, e.payload)) {
          peer.bindCell(e.chatIdHex, e.peerPkHex);
          _notify();
          return;
        }
      }
      // Copies can arrive before the first route has finished verification.
      final pending = _presenceInFlight[e.peerPkHex];
      if (pending != null && _sameBytes(pending.payload, e.payload)) {
        await _acceptVerifiedPresence(e, pending.record, gen);
        return;
      }
      final last = _lastRecordByNgcPk[e.peerPkHex];
      if (last != null && now.difference(last) < NearbyService.peerRateWindow) {
        _dropped++;
        return;
      }
      // Reserve the slot BEFORE the async verification so a burst from one
      // NGC key cannot pass the limit concurrently.
      _lastRecordByNgcPk[e.peerPkHex] = now;
      final verification = (
        payload: e.payload,
        record: PresenceRecord.decode(e.payload, nowS),
      );
      _presenceInFlight[e.peerPkHex] = verification;
      try {
        await _acceptVerifiedPresence(e, verification.record, gen);
      } finally {
        if (identical(
          _presenceInFlight[e.peerPkHex]?.record,
          verification.record,
        )) {
          _presenceInFlight.remove(e.peerPkHex);
        }
      }
      return;
    }
    final presence = _presenceInFlight[e.peerPkHex];
    final intent = await IntentRecord.decode(e.payload);
    // Presence and intent can arrive back-to-back while signature verification
    // is still running. Let the preceding record establish the sender binding.
    if (presence != null) await presence.record;
    if (intent == null || !_live(gen)) {
      _dropped++;
      return;
    }
    await _acceptIntent(e, intent, now, nowS, gen);
  }

  Future<void> _acceptVerifiedPresence(
    RendezvousPacket event,
    Future<PresenceRecord?> verification,
    int gen,
  ) async {
    final record = await verification;
    final now = _clock();
    final oldestAcceptedExpiry =
        now.millisecondsSinceEpoch ~/ 1000 -
        NearbyLimits.presenceAcceptPastSeconds;
    if (record == null ||
        record.exp <= oldestAcceptedExpiry ||
        !_live(gen) ||
        !_hasCurrentFix ||
        !_isWantedJoined(event.chatIdHex)) {
      _dropped++;
      return;
    }
    if (_acceptPresence(event, record, now)) {
      _lastPayloadByNgcPk[event.peerPkHex] = event.payload;
    }
  }

  static bool _sameBytes(Uint8List a, Uint8List b) {
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }

  /// True when the record was taken (new or newer).
  bool _acceptPresence(RendezvousPacket e, PresenceRecord r, DateTime now) {
    if (_keys != null && r.skHex == _keys!.skHex) return false; // our own echo
    final existing = _peers[r.skHex];
    if (existing != null &&
        (r.seq < existing.record.seq ||
            (r.seq == existing.record.seq &&
                !_sameBytes(existing.presencePayload, e.payload)))) {
      _dropped++;
      return false; // stale or conflicting record, not a copy from another cell
    }
    final bound = _bindingByNgcPk[e.peerPkHex];
    if (bound == null) {
      _bindingByNgcPk[e.peerPkHex] = (sk: r.skHex, ek: r.ekHex);
    } else if (bound.sk != r.skHex || bound.ek != r.ekHex) {
      final rebinds = _rebindsByNgcPk.putIfAbsent(e.peerPkHex, () => []);
      rebinds.removeWhere(
        (t) => now.difference(t) > const Duration(minutes: 10),
      );
      if (rebinds.length >= NearbyService.maxRebindsPer10Min) {
        _dropped++;
        return false;
      }
      rebinds.add(now);
      final previous = _peers[bound.sk];
      previous?.forgetCell(e.chatIdHex, peerKey: e.peerPkHex);
      if (previous != null && previous.cells.isEmpty) _peers.remove(bound.sk);
      _bindingByNgcPk[e.peerPkHex] = (sk: r.skHex, ek: r.ekHex);
    }
    final peer = _peers[r.skHex];
    if (peer != null) {
      peer.record = r;
      peer.presencePayload = Uint8List.fromList(e.payload);
      peer.ekHex = r.ekHex;
      peer.lastSeen = now;
      peer.bindCell(e.chatIdHex, e.peerPkHex);
    } else {
      _peers[r.skHex] = NearbyPeer(
        skHex: r.skHex,
        ekHex: r.ekHex,
        record: r,
        presencePayload: Uint8List.fromList(e.payload),
        lastSeen: now,
      )..bindCell(e.chatIdHex, e.peerPkHex);
    }
    _pruneExpired(now);
    _notify();
    return true;
  }

  Future<void> _acceptIntent(
    RendezvousPacket e,
    IntentRecord intent,
    DateTime now,
    int nowS,
    int gen,
  ) async {
    final keys = _keys;
    if (keys == null) return;
    final bound = _bindingByNgcPk[e.peerPkHex];
    if (bound == null || bound.sk != intent.fromSkHex) {
      _dropped++;
      return; // the signed key is not the one this NGC peer published
    }
    if (_blockedSk.contains(intent.fromSkHex)) {
      _dropped++;
      return;
    }
    final inRate = _intentsInByNgcPk.putIfAbsent(e.peerPkHex, () => []);
    inRate.removeWhere((t) => now.difference(t) > const Duration(hours: 1));
    if (inRate.length >= NearbyService.maxIntentsInPerHour) {
      _dropped++;
      return;
    }
    inRate.add(now); // reserved before the async open (burst-safe)
    final body = await intent.open(keys, nowS);
    if (body == null || !_live(gen) || !_isWantedJoined(e.chatIdHex)) {
      _dropped++;
      return;
    }
    // Recheck the binding and block after the async decryption.
    if (_bindingByNgcPk[e.peerPkHex] != bound ||
        _blockedSk.contains(intent.fromSkHex) ||
        !_hasCurrentFix) {
      _dropped++;
      return;
    }
    final expiresAt = DateTime.fromMillisecondsSinceEpoch(
      body.exp * 1000,
      isUtc: true,
    );
    final replayKey = '${intent.fromSkHex}:${body.nonceHex}';
    final currentTime = _clock();
    _pruneIncoming(currentTime);
    if (!expiresAt.isAfter(currentTime) ||
        _seenIncomingNonces.containsKey(replayKey) ||
        _seenIncomingNonces.length >= NearbyService.maxSeenNonces) {
      _dropped++;
      return;
    }
    _seenIncomingNonces[replayKey] = expiresAt;
    final fromName = _peers[intent.fromSkHex]?.name ?? '';
    _incoming.add(
      IncomingIntent(
        fromSkHex: intent.fromSkHex,
        fromName: fromName,
        address: body.address,
        nonceHex: body.nonceHex,
        message: body.message,
        receivedAt: now,
        expiresAt: expiresAt,
      ),
    );
    _notify();
  }
}
