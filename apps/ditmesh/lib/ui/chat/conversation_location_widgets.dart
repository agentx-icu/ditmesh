import 'package:ditmesh_chat_api/ditmesh_chat_api.dart';
import 'package:flutter/material.dart';

import '../../i18n/l10n_extension.dart';
import 'live_location_actions.dart';
import 'member_location_map.dart';

class GroupMemberLocationMapPanel extends StatelessWidget {
  const GroupMemberLocationMapPanel({
    super.key,
    required this.points,
    required this.selectedId,
    required this.onSelected,
    required this.loading,
    required this.showEmpty,
    this.details,
  });

  final List<MemberMapPoint> points;
  final String? selectedId;
  final ValueChanged<MemberMapPoint> onSelected;
  final bool loading;
  final bool showEmpty;
  final Widget? details;

  @override
  Widget build(BuildContext context) {
    if (points.isEmpty) {
      return showEmpty && !loading
          ? Padding(
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: Text(context.s.chatMemberMapEmpty),
            )
          : const SizedBox.shrink();
    }
    final height = (MediaQuery.sizeOf(context).height * 0.43)
        .clamp(200.0, 360.0)
        .toDouble();
    final legendStyle = Theme.of(context).textTheme.bodySmall;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (points.any((point) => !point.live))
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Wrap(
              spacing: 8,
              children: [
                Text(context.s.chatMemberMapSnapshotLegend, style: legendStyle),
                Text(context.s.chatMemberMapChoosePin, style: legendStyle),
              ],
            ),
          ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: SizedBox(
              height: height,
              child: MemberLocationMap(
                key: const Key('chat-member-location-map'),
                points: points,
                selectedId: selectedId,
                onSelected: onSelected,
                fitLabel: context.s.chatMemberMapFit,
                semanticLabel: context.s.chatMemberMapAccessibility,
                zoomInLabel: context.s.chatMemberMapZoomIn,
                zoomOutLabel: context.s.chatMemberMapZoomOut,
              ),
            ),
          ),
        ),
        ?details,
      ],
    );
  }
}

class LiveLocationPoint extends StatelessWidget {
  const LiveLocationPoint({super.key, required this.sample});

  final ChatLiveLocationSample sample;

  @override
  Widget build(BuildContext context) {
    final local = sample.receivedAt.toLocal();
    final time = MaterialLocalizations.of(context).formatTimeOfDay(
      TimeOfDay.fromDateTime(local),
      alwaysUse24HourFormat: MediaQuery.alwaysUse24HourFormatOf(context),
    );
    final fix = sample.fix;
    final decimals = sample.precise ? 5 : 2;
    return Card(
      child: ListTile(
        leading: const Icon(Icons.location_searching),
        title: Text(context.s.chatLiveLocationReceived(time)),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${fix.latitude.toStringAsFixed(decimals)}, ${fix.longitude.toStringAsFixed(decimals)}',
            ),
            if (!sample.precise) Text(context.s.chatLiveLocationApproximate),
            if (fix.accuracyMeters case final accuracy?)
              Text(context.s.chatLocationAccuracy(accuracy.ceil())),
          ],
        ),
      ),
    );
  }
}

class LocationViewerAudience extends StatefulWidget {
  const LocationViewerAudience({super.key, required this.members});

  final Map<String, String> members;

  @override
  State<LocationViewerAudience> createState() => LocationViewerAudienceState();
}

class LocationViewerAudienceState extends State<LocationViewerAudience> {
  late final Set<String> _selected = widget.members.length <= 32
      ? widget.members.keys.toSet()
      : {};

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: Text(context.s.chatMemberLocations),
    content: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(context.s.chatLiveLocationAudienceLimit),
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
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(context),
        child: Text(context.s.actionCancel),
      ),
      FilledButton(
        onPressed: _selected.isEmpty
            ? null
            : () => Navigator.pop(context, Set<String>.of(_selected)),
        child: Text(context.s.chatLiveLocationView),
      ),
    ],
  );
}
