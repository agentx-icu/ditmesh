import 'dart:async';

import 'package:ditmesh_chat_api/ditmesh_chat_api.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../i18n/l10n_extension.dart';
import '../../nearby/nearby_controller.dart';
import '../../nearby/nearby_service.dart';
import '../account/account_widgets.dart';
import '../common/app_bar_title.dart';
import '../contacts/friend_request_inbox.dart';
import 'location_settings_page.dart';
import 'nearby_cards.dart';

class NearbyPage extends StatefulWidget {
  const NearbyPage({super.key});

  static Future<void> open(BuildContext context) => Navigator.of(context).push(
    MaterialPageRoute<void>(
      settings: const RouteSettings(name: 'nearby'),
      builder: (_) => const NearbyPage(),
    ),
  );

  @override
  State<NearbyPage> createState() => _NearbyPageState();
}

class _NearbyPageState extends State<NearbyPage> {
  late final NearbyController _controller;
  @override
  void initState() {
    super.initState();
    _controller = context.read<NearbyController>();
    _controller.pageOpened();
  }

  @override
  void dispose() {
    _controller.pageClosed();
    super.dispose();
  }

  Future<void> _refresh() async {
    final nearby = _controller.nearby;
    if (nearby == null) return;
    final wasRunning = nearby.running;
    if (await _controller.startIfEnabled() &&
        wasRunning &&
        mounted &&
        identical(nearby, _controller.nearby)) {
      await nearby.refresh();
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = context.s;
    final controller = context.watch<NearbyController>();
    final chat = context.read<ChatService>();
    final nearby = controller.nearby;
    final enabled = controller.locationEnabled && controller.nearbyVisible;
    final peers = nearby?.peers ?? [];
    final incoming = nearby?.incomingIntents ?? [];
    final status = switch (nearby?.status) {
      null || NearbyStatus.idle => s.nearbyPaused,
      NearbyStatus.locating => s.nearbyLocating,
      NearbyStatus.joining => s.nearbyJoining,
      NearbyStatus.active =>
        peers.isEmpty ? s.nearbyNobody : s.nearbyPeopleCount(peers.length),
      NearbyStatus.noLocation => s.nearbyNoLocation,
      NearbyStatus.dhtNotReady => s.nearbyDhtNotReady,
      NearbyStatus.cellUnavailable => s.nearbyCellUnavailable,
    };
    return Scaffold(
      appBar: AppBar(
        title: AppBarTitle(s.peopleNearby),
        actions: [
          IconButton(
            tooltip: s.actionSettings,
            icon: const Icon(Icons.settings_outlined),
            onPressed: () => LocationSettingsPage.open(context),
          ),
          if (enabled && nearby != null)
            IconButton(
              tooltip: s.bootstrapRefresh,
              icon: const Icon(Icons.refresh),
              onPressed: () => unawaited(_refresh()),
            ),
        ],
      ),
      body: AccountPageBody(
        key: const Key('nearby_peer_list'),
        maxWidth: 720,
        aside: [
          AccountPanel(
            children: [
              Text(
                s.nearbyPrivacyTitle,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              Text(s.nearbyPrivacyBody),
            ],
          ),
        ],
        children: [
          FriendRequestInbox(service: chat),
          AccountPanel(
            children: [
              if (!enabled || nearby == null) ...[
                Icon(
                  enabled ? Icons.cloud_off : Icons.location_off_outlined,
                  size: 40,
                ),
                const SizedBox(height: 12),
                Text(
                  enabled ? s.nearbyUnavailable : s.nearbyOff,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
                Center(
                  child: FilledButton(
                    key: const Key('nearby-open-settings'),
                    onPressed: () => LocationSettingsPage.open(context),
                    child: Text(s.actionSettings),
                  ),
                ),
              ] else ...[
                if (nearby.status == NearbyStatus.locating ||
                    nearby.status == NearbyStatus.joining)
                  const LinearProgressIndicator(),
                Text(status, style: Theme.of(context).textTheme.titleMedium),
                if (nearby.status == NearbyStatus.noLocation)
                  TextButton(
                    onPressed: () => LocationSettingsPage.open(context),
                    child: Text(s.actionSettings),
                  ),
                for (final intent in incoming)
                  NearbyIncomingCard(
                    key: ValueKey((intent.fromSkHex, intent.nonceHex)),
                    intent: intent,
                    nearby: nearby,
                    service: chat,
                  ),
                for (final peer in peers)
                  NearbyPeerCard(
                    key: ValueKey(peer.skHex),
                    peer: peer,
                    nearby: nearby,
                  ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}
