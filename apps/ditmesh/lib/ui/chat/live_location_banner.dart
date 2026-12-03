import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../i18n/l10n_extension.dart';
import '../../nearby/chat_location_controller.dart';

/// Above the navigator so the sharing stop control follows the account across
/// conversations and main app tabs.
class LiveLocationOverlay extends StatelessWidget {
  const LiveLocationOverlay({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<ChatLocationController?>();
    if (controller == null || controller.sharing == null) return child;
    return Column(
      children: [
        SafeArea(
          bottom: false,
          child: _LiveLocationBanner(controller: controller),
        ),
        Expanded(
          child: MediaQuery.removePadding(
            context: context,
            removeTop: true,
            child: child,
          ),
        ),
      ],
    );
  }
}

class _LiveLocationBanner extends StatefulWidget {
  const _LiveLocationBanner({required this.controller});

  final ChatLocationController controller;

  @override
  State<_LiveLocationBanner> createState() => _LiveLocationBannerState();
}

class _LiveLocationBannerState extends State<_LiveLocationBanner> {
  Timer? _ticker;

  @override
  void initState() {
    super.initState();
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _ticker?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = widget.controller;
    final sharing = controller.sharing;
    if (sharing == null) return const SizedBox.shrink();
    final remaining = controller.remaining ?? Duration.zero;
    final seconds = remaining.inSeconds.clamp(0, sharing.duration.inSeconds);
    final minute = seconds ~/ 60;
    final second = (seconds % 60).toString().padLeft(2, '0');
    final s = context.s;
    final sent = controller.lastSentAt;
    final status = !controller.hasViewers
        ? s.chatLiveLocationWaitingForViewer
        : sent == null
        ? s.nearbyLocating
        : DateTime.now().difference(sent) > const Duration(seconds: 75)
        ? s.chatLiveLocationUpdateUnavailable
        : s.chatLiveLocationUpdateSent;
    return Material(
      color: Theme.of(context).colorScheme.secondaryContainer,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        child: Row(
          children: [
            const Icon(Icons.location_on_outlined),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    s.chatLiveLocationCurrent(
                      controller.shareTitle ?? s.chatLiveLocationTitle,
                      sharing.audience.length,
                      '$minute:$second',
                    ),
                  ),
                  Text(status, maxLines: 2, overflow: TextOverflow.ellipsis),
                ],
              ),
            ),
            TextButton(
              onPressed: controller.stopShare,
              child: Text(s.chatLiveLocationStop),
            ),
          ],
        ),
      ),
    );
  }
}
