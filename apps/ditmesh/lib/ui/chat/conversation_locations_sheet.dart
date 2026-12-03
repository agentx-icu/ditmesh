import 'dart:async';

import 'package:ditmesh_chat_api/ditmesh_chat_api.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../i18n/chat_error_messages.dart';
import '../../i18n/l10n_extension.dart';
import '../../nearby/chat_location_controller.dart';
import 'chat_layout.dart';
import 'conversation_location_widgets.dart';
import 'conversation_target.dart';
import 'live_location_actions.dart';
import 'local_message_sends.dart';
import 'location_message_bubble.dart';
import 'member_location_map.dart';

/// Only reads the current conversation. Position history never consults the
/// device's location provider.
class ConversationLocationsSheet extends StatefulWidget {
  const ConversationLocationsSheet({
    super.key,
    required this.service,
    required this.target,
    required this.isCurrent,
  });

  final ChatService service;
  final ConversationTarget target;
  final bool Function() isCurrent;

  @override
  State<ConversationLocationsSheet> createState() =>
      _ConversationLocationsSheetState();
}

class _ConversationLocationsSheetState
    extends State<ConversationLocationsSheet> {
  final _subscriptions = <StreamSubscription<Object?>>[];
  final _subjects = <String, String>{};
  final _snapshots = <String, ChatMessage>{};
  MessageSearchCancel? _search;
  Object? _error;
  bool _loading = true;
  ChatLocationController? _live;
  Object? _viewKey;
  int _watchGeneration = 0;
  bool _hadLive = false;
  int? _membershipRevision;
  bool _showMap = true;
  String? _selectedMember;

  ChatService get _service => widget.service;
  ConversationTarget get _target => widget.target;
  bool get _isGroup => _target.kind == ConversationKind.group;
  bool get _current => mounted && widget.isCurrent();
  bool get _onTop => _current && (ModalRoute.of(context)?.isCurrent ?? true);

  @override
  void initState() {
    super.initState();
    _live = context.read<ChatLocationController?>();
    _membershipRevision = _live?.membershipRevision;
    _live?.addListener(_onLiveChanged);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_current) _observeLive().ignore();
    });
    _subscriptions.addAll([
      _service.sessionChanges.listen((_) {
        if (_current) return;
        _search?.cancel();
        _live?.closeView(_viewKey);
        if (mounted) setState(_snapshots.clear);
      }),
      _service.blockedPeerChanges.listen((_) => _refresh().ignore()),
      _service.messageEvents.listen(_onMessage),
      LocalMessageSends.forService(_service).historyClears.listen((id) {
        if (id == _target.id) _refresh().ignore();
      }),
    ]);
    if (_isGroup) {
      _subscriptions.add(
        _service.groupChanges.listen((_) => _refresh().ignore()),
      );
    }
    final identity = context.read<IdentityService?>();
    if (identity != null) {
      _subscriptions.add(
        identity.identityChanges.listen((_) {
          if (_current) return;
          _search?.cancel();
          if (mounted) setState(_snapshots.clear);
        }),
      );
    }
    _refresh().ignore();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (ModalRoute.isCurrentOf(context) ?? true) return;
    _watchGeneration++;
    _live?.closeView(_viewKey);
    _viewKey = null;
  }

  void _onMessage(ChatMessage message) {
    if (!_current || message.conversationId != _target.id) {
      return;
    }
    final key = message.senderId.toUpperCase();
    if (!_subjects.containsKey(key) || _service.blockedPeers.contains(key)) {
      return;
    }
    final previous = _snapshots[key];
    if (message.location == null) {
      if (previous?.id == message.id) _refresh().ignore();
      return;
    }
    if (message.isMine || !message.isLocation) return;
    if (previous == null || MessageOrder.newestFirst(message, previous) < 0) {
      setState(() => _snapshots[key] = message);
    }
  }

  Future<void> _refresh() async {
    if (!_current) return;
    _search?.cancel();
    final search = _search = MessageSearchCancel();
    bool current() => _current && identical(search, _search);
    setState(() {
      _loading = true;
      _error = null;
      _subjects.clear();
      _snapshots.clear();
    });
    try {
      final blocked = _service.blockedPeers;
      final subjects = _isGroup
          ? {
              for (final member in await _service.groupMembers(_target.peerId))
                if (!member.isSelf &&
                    !blocked.contains(member.publicKey.toUpperCase()))
                  member.publicKey.toUpperCase(): member.displayName,
            }
          : {
              if (!blocked.contains(_target.peerId.toUpperCase()))
                _target.peerId.toUpperCase(): _target.title,
            };
      if (!current()) return;
      setState(() => _subjects.addAll(subjects));
      final service = _service;
      if (service is ChatLocationHistoryProvider) {
        final matches = await (service as ChatLocationHistoryProvider)
            .latestSharedLocations(
              _target.id,
              subjects.keys.toSet(),
              cancel: search,
            );
        if (current()) {
          setState(() {
            for (final entry in matches.entries) {
              final previous = _snapshots[entry.key];
              if (previous == null ||
                  MessageOrder.newestFirst(entry.value, previous) < 0) {
                _snapshots[entry.key] = entry.value;
              }
            }
          });
        }
        return;
      }
      MessageSearchCursor? cursor;
      while (_snapshots.length < subjects.length) {
        final page = await _service.searchMessages(
          _target.id,
          MessageSearchQuery(
            text: ChatLocation.prefix,
            senderId: _isGroup ? null : _target.peerId,
            statuses: const {MessageStatus.received, MessageStatus.delivered},
          ),
          cursor: cursor,
          limit: 100,
          cancel: search,
        );
        if (!current()) return;
        setState(() {
          for (final message in page.results) {
            final sender = message.senderId.toUpperCase();
            if (message.isMine ||
                !subjects.containsKey(sender) ||
                message.location == null) {
              continue;
            }
            _snapshots.putIfAbsent(sender, () => message);
          }
        });
        cursor = page.next;
        if (cursor == null) break;
      }
    } on MessageSearchCancelled {
      return;
    } on Object catch (error) {
      if (current()) setState(() => _error = error);
    } finally {
      if (current()) setState(() => _loading = false);
    }
  }

  Future<void> _observeLive({bool choose = false}) async {
    final live = _live;
    if (live == null || !_onTop) return;
    final eligible = live.eligible(_target);
    if (eligible == null || eligible.isEmpty) {
      if (choose) showSnack(context, context.s.chatLiveLocationNoPeers);
      return;
    }
    Set<String> selected = eligible;
    if (eligible.length > 32 || choose && _isGroup) {
      if (!choose) return;
      final generation = _watchGeneration;
      final members = await LiveLocationActions.memberNames(
        _service,
        _target,
        eligible,
      );
      if (!mounted || !_onTop || generation != _watchGeneration) return;
      final choice = await showDialog<Set<String>>(
        context: context,
        builder: (_) => LocationViewerAudience(members: members),
      );
      if (choice == null) return;
      selected = choice;
    }
    if (!_onTop) return;
    final key = live.openView(_target, selected);
    if (key == null) return;
    setState(() {
      _viewKey = key;
      _hadLive = false;
    });
  }

  void _onLiveChanged() {
    if (!_current) return;
    final revision = _live?.membershipRevision;
    if (_isGroup && revision != _membershipRevision) {
      _membershipRevision = revision;
      _refresh().ignore();
    }
    setState(() {
      if (_live?.locations(_viewKey).isNotEmpty ?? false) _hadLive = true;
    });
  }

  @override
  void dispose() {
    _live?.removeListener(_onLiveChanged);
    _live?.closeView(_viewKey);
    _search?.cancel();
    for (final subscription in _subscriptions) {
      unawaited(subscription.cancel());
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = context.s;
    final live =
        _live?.locations(_viewKey) ?? const <String, ChatLiveLocationSample>{};
    final supported = _current && _live?.roomFor(_target) != null;
    final watching = _live?.isViewing(_viewKey) ?? false;
    final blocked = _service.blockedPeers;
    final entries = _subjects.entries
        .where((entry) => !blocked.contains(entry.key))
        .toList(growable: false);
    final commonNames = <String, int>{};
    if (_isGroup) {
      for (final entry in entries) {
        commonNames.update(
          entry.value,
          (count) => count + 1,
          ifAbsent: () => 1,
        );
      }
    }
    final onMap = _isGroup && _showMap;
    final points = onMap
        ? _mapPoints(entries, live, commonNames)
        : const <MemberMapPoint>[];
    final selected = points
        .where((point) => point.id == _selectedMember)
        .firstOrNull;
    return SafeArea(
      child: FractionallySizedBox(
        heightFactor: 0.82,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: !_current
              ? const SizedBox.shrink()
              : ListView.builder(
                  itemCount: onMap ? 2 : entries.length + 1,
                  itemBuilder: (context, index) => index == 0
                      ? Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _isGroup
                                  ? s.chatMemberLocations
                                  : s.chatLocationLabel,
                              style: Theme.of(context).textTheme.titleLarge,
                            ),
                            if (_isGroup)
                              Wrap(
                                spacing: 8,
                                children: [
                                  ChoiceChip(
                                    key: const Key(
                                      'chat-member-location-map-view',
                                    ),
                                    label: Text(s.chatMemberMapView),
                                    selected: onMap,
                                    onSelected: (_) =>
                                        setState(() => _showMap = true),
                                  ),
                                  ChoiceChip(
                                    key: const Key(
                                      'chat-member-location-list-view',
                                    ),
                                    label: Text(s.chatMemberListView),
                                    selected: !onMap,
                                    onSelected: (_) =>
                                        setState(() => _showMap = false),
                                  ),
                                ],
                              ),
                            if (_loading) const LinearProgressIndicator(),
                            if (_error case final error?)
                              Text(describeChatError(s, error)),
                            if (supported) ...[
                              if (live.isEmpty && (_hadLive || watching))
                                Text(
                                  _hadLive
                                      ? s.chatLiveLocationEnded
                                      : s.chatLiveLocationWaiting,
                                ),
                              TextButton(
                                onPressed: () => _observeLive(choose: true),
                                child: Text(s.chatLiveLocationView),
                              ),
                            ] else if (_isGroup)
                              Text(s.chatLiveLocationUnsupported),
                            if (!onMap &&
                                entries.isEmpty &&
                                !_loading &&
                                _error == null)
                              Text(s.chatLocationNotShared),
                          ],
                        )
                      : onMap
                      ? GroupMemberLocationMapPanel(
                          points: points,
                          selectedId: selected?.id,
                          loading: _loading,
                          showEmpty: _error == null,
                          onSelected: (point) =>
                              setState(() => _selectedMember = point.id),
                          details: selected == null
                              ? null
                              : _mapDetails(context, selected, live),
                        )
                      : _entry(context, entries[index - 1], live, commonNames),
                ),
        ),
      ),
    );
  }

  List<MemberMapPoint> _mapPoints(
    List<MapEntry<String, String>> entries,
    Map<String, ChatLiveLocationSample> live,
    Map<String, int> commonNames,
  ) {
    final points = <MemberMapPoint>[];
    for (final subject in entries) {
      final sample = live[subject.key.toLowerCase()];
      final snapshot = _snapshots[subject.key]?.location;
      final lat = sample?.fix.latitude ?? snapshot?.latitude;
      final lon = sample?.fix.longitude ?? snapshot?.longitude;
      if (lat == null || lon == null) continue;
      points.add(
        MemberMapPoint(
          id: subject.key,
          label: _memberName(subject, commonNames),
          latitude: lat,
          longitude: lon,
          live: sample != null,
        ),
      );
    }
    return points;
  }

  Widget _mapDetails(
    BuildContext context,
    MemberMapPoint selected,
    Map<String, ChatLiveLocationSample> live,
  ) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(selected.label, style: Theme.of(context).textTheme.titleMedium),
      if (live[selected.id.toLowerCase()] case final sample?)
        LiveLocationPoint(sample: sample)
      else if (_snapshots[selected.id] case final message?)
        _snapshotBubble(selected.id, message),
    ],
  );

  Widget _snapshotBubble(String key, ChatMessage message) =>
      LocationMessageBubble(
        message: message,
        isCurrent: () =>
            _current &&
            _subjects.containsKey(key) &&
            !_service.blockedPeers.contains(key) &&
            _snapshots[key]?.id == message.id,
      );

  static String _memberName(
    MapEntry<String, String> subject,
    Map<String, int> commonNames,
  ) {
    final key = subject.key.toLowerCase();
    return (commonNames[subject.value] ?? 0) > 1 && key.length > 8
        ? '${subject.value} · …${key.substring(key.length - 8)}'
        : subject.value;
  }

  Widget _entry(
    BuildContext context,
    MapEntry<String, String> subject,
    Map<String, ChatLiveLocationSample> live,
    Map<String, int> commonNames,
  ) {
    final s = context.s;
    final key = subject.key.toLowerCase();
    final sample = live[key];
    final name = _memberName(subject, commonNames);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (_isGroup)
          Text(name, style: Theme.of(context).textTheme.titleMedium),
        if (sample != null) LiveLocationPoint(sample: sample),
        if (_snapshots[subject.key] case final message?)
          _snapshotBubble(subject.key, message)
        else if (sample == null && !_loading && _error == null)
          Text(s.chatLocationNotShared),
        const SizedBox(height: 8),
      ],
    );
  }
}
