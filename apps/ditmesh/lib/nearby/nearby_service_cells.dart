part of 'nearby_service.dart';

extension _NearbyServiceCells on NearbyService {
  Future<void> _applyPlan(LocationFix fix, int gen) async {
    final plan = _planner.plan(fix.latitude, fix.longitude);
    _wantedCells = plan.wanted.toSet();
    for (final cell in plan.leave) {
      final chatId = _chatIdByCell[cell];
      if (chatId == null) continue;
      _forgetCell(chatId, cell);
      _transport.leave(chatId);
    }
    for (final cell in plan.join) {
      final seed = NearbyCrypto.seedForCell(cell);
      final chatId = await NearbyService.chatIdForSeed(seed);
      if (!_live(gen)) return;
      _cellByChatId[chatId] = cell;
      _chatIdByCell[cell] = chatId;
      _requestJoin(chatId, cell, seed);
    }
    _updateCellStatus();
  }

  bool _inWantedCell(String chatId) =>
      _wantedCells.contains(_cellByChatId[chatId]);

  bool _isWantedJoined(String chatId) =>
      _joinedChatIds.contains(chatId) && _inWantedCell(chatId);

  void _requestJoin(String chatId, String cell, Uint8List seed) {
    final rc = _transport.join(
      seed,
      name: 'toxee-nearby/v1/$cell',
      nick: _nick!,
    );
    if (rc == 0) _forgetCell(chatId, cell);
  }

  void _forgetCell(String chatId, String cell) {
    _cellByChatId.remove(chatId);
    _chatIdByCell.remove(cell);
    _joinedChatIds.remove(chatId);
    _publishedUntil.remove(chatId);
    _unavailableCells.remove(cell);
    _planner.dropped(cell);
    _dropPeersOfCell(chatId);
  }

  void _leaveCells() {
    if (_cellByChatId.isNotEmpty) _transport.leaveAll();
    _planner.reset();
    _wantedCells.clear();
    _joinedChatIds.clear();
    _publishedUntil.clear();
    _cellByChatId.clear();
    _chatIdByCell.clear();
    _unavailableCells.clear();
    _peers.clear();
  }

  void _updateCellStatus() {
    if (!_hasCurrentFix) return;
    if (_joinedChatIds.any(_inWantedCell)) {
      _setStatus(NearbyStatus.active);
    } else if (_unavailableCells.any(_wantedCells.contains)) {
      _setStatus(NearbyStatus.cellUnavailable);
    } else {
      _setStatus(
        _transport.dhtAnnounceCapableCount() == 0
            ? NearbyStatus.dhtNotReady
            : NearbyStatus.joining,
      );
    }
  }

  void _onEvent(RendezvousEvent e) {
    if (!running) return;
    final cell = _cellByChatId[e.chatIdHex];
    if (cell == null) return;
    if (!_hasCurrentFix) {
      _checkFixExpiry();
      return;
    }
    switch (e) {
      case RendezvousJoined():
        _joinedChatIds.add(e.chatIdHex);
        _planner.clearFull(cell);
        _unavailableCells.remove(cell);
        _updateCellStatus();
        unawaited(_broadcastPresence());
        _notify();
      case RendezvousLeft():
        _joinedChatIds.remove(e.chatIdHex);
        _publishedUntil.remove(e.chatIdHex);
        _dropPeersOfCell(e.chatIdHex);
        if (e.reason == 'left') {
          // A previous leave can complete after a rejoin has been accepted.
          // Keep tracking the desired cell for the new Joined event.
          _unavailableCells.remove(cell);
          if (_wantedCells.contains(cell)) {
            _requestJoin(e.chatIdHex, cell, NearbyCrypto.seedForCell(cell));
          } else {
            _forgetCell(e.chatIdHex, cell);
          }
        } else {
          _unavailableCells.add(cell);
          if (e.reason == 'full') _planner.markFull(cell);
        }
        _updateCellStatus();
        _notify();
      case RendezvousPeer():
        if (e.joined) {
          final last = _lastPeerJoinPresence;
          final now = _clock();
          if (last == null ||
              now.difference(last) >= NearbyService.presenceOnPeerJoinMinGap) {
            _lastPeerJoinPresence = now;
            unawaited(_broadcastPresence());
          }
        } else {
          _forgetNgcPeer(e.peerPkHex, e.chatIdHex);
          _notify();
        }
      case RendezvousPeersChanged():
        _notify();
      case RendezvousFull():
        _planner.markFull(cell);
      case RendezvousPacket():
        unawaited(_onPacket(e));
    }
  }
}
