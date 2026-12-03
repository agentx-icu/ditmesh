import 'package:ditmesh_chat_api/ditmesh_chat_api.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../i18n/l10n_extension.dart';
import '../../nearby/chat_location_controller.dart';
import '../../nearby/nearby_controller.dart';
import '../nearby/location_settings_page.dart';
import 'chat_layout.dart';
import 'chat_session_epoch.dart';
import 'conversation_target.dart';

abstract final class LiveLocationActions {
  static Future<void> share(
    BuildContext context, {
    required ChatService service,
    required ConversationTarget target,
    required bool Function() isCurrent,
  }) async {
    final locations = context.read<ChatLocationController?>();
    final nearby = context.read<NearbyController?>();
    final pendingConsent = locations?.captureConsent(target);
    if (locations == null || nearby == null || pendingConsent == null) {
      showSnack(context, context.s.chatLiveLocationUnsupported);
      return;
    }
    if (locations.sharing != null) {
      showSnack(context, context.s.chatLiveLocationShareOther);
      return;
    }
    if (!nearby.locationEnabled) {
      await LocationSettingsPage.open(context);
      return;
    }

    final eligible = locations.eligible(target);
    if (eligible == null || eligible.isEmpty) {
      showSnack(context, context.s.chatLiveLocationNoPeers);
      return;
    }

    final epoch = ChatSessionEpoch(service);
    final token = epoch.capture();
    final identity = context.read<IdentityService?>();
    final account = identity?.current?.publicKey;
    final route = ModalRoute.of(context);
    bool current() =>
        context.mounted &&
        (route?.isCurrent ?? true) &&
        isCurrent() &&
        token.isCurrent(service) &&
        identity?.current?.publicKey == account;
    try {
      final names = await memberNames(service, target, eligible);
      if (!current() || !context.mounted) return;
      final consent = await showDialog<_ShareConsent>(
        context: context,
        builder: (_) => _LiveShareDialog(target: target, members: names),
      );
      if (consent == null || !current() || !context.mounted) return;
      final started = await locations.startShare(
        target,
        consent: pendingConsent,
        audience: consent.peers,
        duration: Duration(minutes: consent.minutes),
        precise: consent.precise,
        stillCurrent: current,
      );
      if (!started && context.mounted && current()) {
        showSnack(context, context.s.chatLiveLocationUpdateUnavailable);
      }
    } finally {
      epoch.dispose();
    }
  }

  static Future<Map<String, String>> memberNames(
    ChatService service,
    ConversationTarget target,
    Set<String> eligible,
  ) async {
    if (target.kind == ConversationKind.c2c) {
      return {target.peerId.toLowerCase(): target.title};
    }
    final names = <String, String>{
      for (final key in eligible) key: '…${key.substring(key.length - 8)}',
    };
    try {
      for (final member in await service.groupMembers(target.peerId)) {
        final key = member.publicKey.toLowerCase();
        if (!member.isSelf && names.containsKey(key)) {
          names[key] =
              '${PeerText.singleLine(member.displayName)} · …${key.substring(key.length - 8)}';
        }
      }
    } on Object {
      // Names are labels only. Eligibility comes from the native NGC roster.
    }
    return names;
  }
}

typedef _ShareConsent = ({Set<String> peers, int minutes, bool precise});

class _LiveShareDialog extends StatefulWidget {
  const _LiveShareDialog({required this.target, required this.members});

  final ConversationTarget target;
  final Map<String, String> members;

  @override
  State<_LiveShareDialog> createState() => _LiveShareDialogState();
}

class _LiveShareDialogState extends State<_LiveShareDialog> {
  late final Set<String> _selected = widget.members.length <= 32
      ? widget.members.keys.toSet()
      : {};
  int _minutes = 15;
  bool _precise = false;

  @override
  Widget build(BuildContext context) {
    final s = context.s;
    final group = widget.target.kind == ConversationKind.group;
    return AlertDialog(
      scrollable: true,
      title: Text(s.chatLiveLocationShare),
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(widget.target.title),
          const SizedBox(height: 8),
          Text(s.chatLiveLocationDetails),
          if (group) ...[
            const SizedBox(height: 8),
            Text(s.chatLiveLocationGroupAudience),
            Text(s.chatLiveLocationAudienceLimit),
            LiveLocationAudience(
              members: widget.members,
              selected: _selected,
              onChange: (key, value) => setState(() {
                if (value) {
                  _selected.add(key);
                } else {
                  _selected.remove(key);
                }
              }),
            ),
          ],
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            children: [
              for (final minutes in const [5, 15, 30])
                ChoiceChip(
                  label: Text(s.chatLiveLocationMinutes(minutes)),
                  selected: _minutes == minutes,
                  onSelected: (_) => setState(() => _minutes = minutes),
                ),
            ],
          ),
          if (!_precise) Text(s.chatLiveLocationApproximate),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(s.chatLiveLocationPrecise),
            value: _precise,
            onChanged: (value) => setState(() => _precise = value),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(s.actionCancel),
        ),
        FilledButton(
          onPressed: _selected.isEmpty
              ? null
              : () => Navigator.pop(context, (
                  peers: Set<String>.of(_selected),
                  minutes: _minutes,
                  precise: _precise,
                )),
          child: Text(s.chatLiveLocationStart),
        ),
      ],
    );
  }
}

/// Same bounded member selector for a send confirmation and a large view.
class LiveLocationAudience extends StatelessWidget {
  const LiveLocationAudience({
    super.key,
    required this.members,
    required this.selected,
    required this.onChange,
  });

  final Map<String, String> members;
  final Set<String> selected;
  final void Function(String, bool) onChange;

  @override
  Widget build(BuildContext context) {
    final entries = members.entries.toList(growable: false);
    return SizedBox(
      height: (entries.length * 54).clamp(54, 220).toDouble(),
      width: 360,
      child: ListView.builder(
        primary: false,
        itemCount: entries.length,
        itemBuilder: (_, i) {
          final row = entries[i];
          final checked = selected.contains(row.key);
          return CheckboxListTile(
            dense: true,
            title: Text(row.value),
            value: checked,
            onChanged: checked || selected.length < 32
                ? (value) => onChange(row.key, value ?? false)
                : null,
          );
        },
      ),
    );
  }
}
