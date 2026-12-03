part of 'tim2tox_chat_service.dart';

/// Message management over Tim2Tox (functional spec F07): history search,
/// deep jumps, and single-message retry / cancel. A mixin in a part file so
/// [Tim2ToxChatService] stays under the 500-line gate; the abstract members
/// are the service's own.
mixin _MessageManagement implements ChatService, ChatLocationHistoryProvider {
  FfiChatService _requireService();
  void _ensureCurrent(FfiChatService svc);
  MessageMapper get _mapper;
  _ConversationsPart get _conversationsPart;

  /// Whether a row is shown (chat text, not from a blocked peer).
  bool _shows(t2t.ChatMessage m);

  /// A mapped row from a peer blocked now (re-checked at the end of a scan:
  /// a block during one of its yields must not leak earlier rows).
  bool _hiddenNow(ChatMessage m);

  /// Rows mapped between yields while scanning a long history, so a search
  /// never blocks the UI isolate for long.
  static const int _scanChunk = 500;

  /// One event-loop turn between scan chunks ([phase]: `map` / `filter`).
  static Future<void> _yield(String phase) =>
      Tim2ToxChatService.debugScanYield?.call(phase) ??
      Future<void>.delayed(Duration.zero);

  Future<List<t2t.ChatMessage>> _rawRows(
    FfiChatService svc,
    String conversationId,
    MessageSearchCancel? cancel,
  ) async {
    final peer = ConversationIds.peerOf(conversationId);
    final rows = List<t2t.ChatMessage>.of(svc.getHistory(peer));
    final hasArchive = await svc.hasArchivedHistory(peer);
    _ensureCurrent(svc);
    if (cancel?.isCancelled ?? false) throw const MessageSearchCancelled();
    if (hasArchive) {
      final archived = await svc.getArchivedHistory(peer);
      _ensureCurrent(svc);
      if (cancel?.isCancelled ?? false) throw const MessageSearchCancelled();
      final seen = rows.map((r) => r.msgID).whereType<String>().toSet();
      rows.addAll(archived.where((r) => !seen.contains(r.msgID)));
    }
    return rows;
  }

  /// Every persisted row of [conversationId] (live window plus archive) in
  /// [svc]'s session, mapped, in no particular order. Scanned in chunks.
  Future<List<ChatMessage>> _allRows(
    FfiChatService svc,
    String conversationId, {
    MessageSearchCancel? cancel,
  }) async {
    final rows = await _rawRows(svc, conversationId, cancel);
    _ensureCurrent(svc);
    final mapper = _mapper;
    final out = <ChatMessage>[];
    for (var i = 0; i < rows.length; i++) {
      // Files, media and custom rows are not chat messages, and blocked
      // peers' rows are hidden (as in history).
      if (_shows(rows[i])) {
        out.add(mapper.map(rows[i], conversationId: conversationId));
      }
      if (i % _scanChunk == _scanChunk - 1) {
        await _yield('map');
        _ensureCurrent(svc);
        if (cancel?.isCancelled ?? false) throw const MessageSearchCancelled();
      }
    }
    if (cancel?.isCancelled ?? false) throw const MessageSearchCancelled();
    out.removeWhere(_hiddenNow);
    return out;
  }

  @override
  Future<MessageSearchPage> searchMessages(
    String conversationId,
    MessageSearchQuery query, {
    MessageSearchCursor? cursor,
    int limit = 20,
    MessageSearchCancel? cancel,
  }) async {
    // The whole search belongs to the session it started in.
    final svc = _requireService();
    final rows = await _allRows(svc, conversationId, cancel: cancel);
    // Filter in chunks, yielding and honouring cancellation, so a long
    // history never blocks the UI isolate; only the matches are sorted.
    final hits = <ChatMessage>[];
    for (var i = 0; i < rows.length; i += _scanChunk) {
      if (cancel?.isCancelled ?? false) throw const MessageSearchCancelled();
      final end = i + _scanChunk < rows.length ? i + _scanChunk : rows.length;
      hits.addAll(rows.sublist(i, end).where(query.matches));
      await _yield('filter');
      // A detach or rebind during the yield: no rows of the old session.
      _ensureCurrent(svc);
    }
    if (cancel?.isCancelled ?? false) throw const MessageSearchCancelled();
    // A peer blocked during a yield must not surface in this page.
    hits.removeWhere(_hiddenNow);
    // [hits] already match: paging only orders and cuts them.
    return MessageOrder.page(
      hits,
      const MessageSearchQuery(),
      cursor: cursor,
      limit: limit,
    );
  }

  @override
  Future<Map<String, ChatMessage>> latestSharedLocations(
    String conversationId,
    Set<String> senders, {
    required MessageSearchCancel cancel,
  }) async {
    final svc = _requireService();
    final targets = {for (final key in senders) key.toUpperCase()};
    if (targets.isEmpty) return const {};
    await svc.loadHistory(ConversationIds.peerOf(conversationId));
    _ensureCurrent(svc);
    if (cancel.isCancelled) throw const MessageSearchCancelled();
    final rows = await _rawRows(svc, conversationId, cancel);
    final latest = <String, ChatMessage>{};
    final mapper = _mapper;
    for (var i = 0; i < rows.length; i++) {
      if (i > 0 && i % _scanChunk == 0) {
        await _yield('location');
        _ensureCurrent(svc);
        if (cancel.isCancelled) throw const MessageSearchCancelled();
      }
      final raw = rows[i];
      if (raw.isSelf ||
          !raw.text.startsWith(ChatLocation.prefix) ||
          !targets.contains(ConversationIds.normalizeKey(raw.fromUserId)) ||
          !_shows(raw)) {
        continue;
      }
      final message = mapper.map(raw, conversationId: conversationId);
      if (message.location == null) continue;
      final previous = latest[message.senderId];
      if (previous == null || MessageOrder.newestFirst(message, previous) < 0) {
        latest[message.senderId] = message;
      }
    }
    _ensureCurrent(svc);
    if (cancel.isCancelled) throw const MessageSearchCancelled();
    latest.removeWhere((_, message) => _hiddenNow(message));
    return Map.unmodifiable(latest);
  }

  @override
  Future<List<ChatMessage>> loadAround(
    String conversationId,
    String messageId, {
    int before = 25,
    int after = 25,
  }) async {
    final svc = _requireService();
    final rows = await _allRows(svc, conversationId);
    _ensureCurrent(svc);
    rows.removeWhere(_hiddenNow);
    return MessageOrder.around(rows, messageId, before: before, after: after);
  }

  @override
  bool get supportsSendControl => true;

  @override
  Future<MessageActionResult> retryMessage(
    String conversationId,
    String messageId,
  ) => _control(
    conversationId,
    messageId,
    (svc, peer, isGroup) =>
        svc.retryFailedMessage(peer, messageId, isGroup: isGroup),
  );

  @override
  Future<MessageActionResult> cancelPendingMessage(
    String conversationId,
    String messageId,
  ) => _control(
    conversationId,
    messageId,
    (svc, peer, isGroup) =>
        svc.cancelQueuedMessage(peer, messageId, isGroup: isGroup),
  );

  Future<MessageActionResult> _control(
    String conversationId,
    String messageId,
    Future<SendControlResult> Function(
      FfiChatService svc,
      String peer,
      bool isGroup,
    )
    action,
  ) async {
    if (conversationId == selfConversationId) {
      return MessageActionResult.unavailable;
    }
    final svc = _requireService();
    final peer = ConversationIds.peerOf(conversationId);
    final result = await _conversationsPart.trackSend(
      svc,
      conversationId,
      () => action(svc, peer, ConversationIds.isGroup(conversationId)),
    );
    _ensureCurrent(svc);
    switch (result) {
      case SendControlResult.success:
        return MessageActionResult.success;
      case SendControlResult.alreadyClaimed:
        return MessageActionResult.stateChanged;
      case SendControlResult.persistFailed:
        return MessageActionResult.failure;
      case SendControlResult.notApplicable:
        // Our own row that simply moved on (sent, already cancelled, no
        // longer failed) is a state change; anything else is unavailable.
        final own = svc
            .getHistory(peer)
            .any((r) => r.isSelf && r.msgID == messageId);
        return own
            ? MessageActionResult.stateChanged
            : MessageActionResult.unavailable;
    }
  }
}
