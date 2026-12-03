import 'package:ditmesh_chat_api/ditmesh_chat_api.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../i18n/chat_error_messages.dart';
import '../../i18n/l10n_extension.dart';
import '../../nearby/location_source.dart';
import '../../nearby/nearby_controller.dart';
import '../nearby/location_settings_page.dart';
import 'chat_layout.dart';
import 'chat_session_epoch.dart';
import 'conversation_target.dart';
import 'conversation_locations_sheet.dart';
import 'local_message_sends.dart';
import 'location_message_bubble.dart';

/// Explicit sharing and reading of individual history snapshots. Viewing a
/// peer's shared location never requests this device's position or permission.
abstract final class ConversationLocationActions {
  static final _active = Expando<Set<String>>();

  static Future<void> share(
    BuildContext context, {
    required ChatService service,
    required ConversationTarget target,
    bool Function()? isCurrent,
  }) async {
    final active = _active[service] ??= {};
    final operation = 'share:${target.id}';
    if (!active.add(operation)) return;
    final epoch = ChatSessionEpoch(service);
    final token = epoch.capture();
    final identity = context.read<IdentityService?>();
    final account = identity?.current?.publicKey;
    final controller = context.read<NearbyController?>();
    final route = ModalRoute.of(context);
    var leftForeground = _outsideForeground(
      WidgetsBinding.instance.lifecycleState,
    );
    final lifecycle = AppLifecycleListener(
      onStateChange: (state) {
        if (_outsideForeground(state)) leftForeground = true;
      },
    );
    bool current() =>
        context.mounted &&
        !leftForeground &&
        (route?.isCurrent ?? true) &&
        (isCurrent?.call() ?? true) &&
        token.isCurrent(service) &&
        account != null &&
        identity?.current?.publicKey == account;
    bool fresh(LocationFix fix) {
      final age = DateTime.now().difference(fix.at);
      return !age.isNegative && age <= const Duration(seconds: 30);
    }

    try {
      if (!current() || controller == null) {
        if (context.mounted) {
          showSnack(context, context.s.chatLocationSendFailed);
        }
        return;
      }
      if (!controller.locationEnabled) {
        await LocationSettingsPage.open(context);
        return;
      }
      showSnack(context, context.s.nearbyLocating);
      final fix = await controller.locate();
      if (!context.mounted || !current()) return;
      if (fix == null) {
        if (controller.issue case final issue?) {
          showSnack(context, locationIssueText(context.s, issue));
        }
        return;
      }
      if (!fresh(fix)) {
        showSnack(context, context.s.locationUnavailable);
        return;
      }
      final location = ChatLocation(
        latitude: fix.latitude,
        longitude: fix.longitude,
      );
      final s = context.s;
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (dialog) => AlertDialog(
          scrollable: true,
          title: Text(s.chatLocationShareTitle),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                target.kind == ConversationKind.group
                    ? s.chatLocationShareGroup(target.title)
                    : s.chatLocationShareBody(target.title),
              ),
              const SizedBox(height: 12),
              SelectableText(LocationMessageBubble.coordinates(location)),
              Text(s.chatLocationAccuracy(fix.accuracyM.ceil())),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialog).pop(false),
              child: Text(s.actionCancel),
            ),
            FilledButton(
              key: const Key('chat-location-share-confirm'),
              onPressed: () => Navigator.of(dialog).pop(true),
              child: Text(s.chatSend),
            ),
          ],
        ),
      );
      if (confirmed != true || !context.mounted || !current()) return;
      if (!controller.locationEnabled) {
        showSnack(context, context.s.locationDisabledHint);
        return;
      }
      final permission = await controller.location.permissionState();
      if (!context.mounted || !current()) return;
      if (!controller.locationEnabled ||
          !identical(controller.fix, fix) ||
          !fresh(fix) ||
          !permission.canRead) {
        showSnack(context, context.s.locationUnavailable);
        return;
      }
      final sent = await service.sendText(target.id, location.encode());
      if (!context.mounted || !current()) return;
      LocalMessageSends.forService(service).publish(sent);
      if (sent.status == MessageStatus.sent ||
          sent.status == MessageStatus.delivered) {
        showSnack(context, s.chatLocationSent);
      }
    } on Object catch (error) {
      if (context.mounted && current()) {
        showSnack(context, describeChatError(context.s, error));
      }
    } finally {
      lifecycle.dispose();
      epoch.dispose();
      active.remove(operation);
    }
  }

  static Future<void> view(
    BuildContext context, {
    required ChatService service,
    required ConversationTarget target,
    bool Function()? isCurrent,
  }) async {
    if (target.isSelf) return;
    final active = _active[service] ??= {};
    final operation = 'view:${target.id}';
    if (!active.add(operation)) return;
    final epoch = ChatSessionEpoch(service);
    final token = epoch.capture();
    final identity = context.read<IdentityService?>();
    final account = identity?.current?.publicKey;
    bool current() =>
        context.mounted &&
        (isCurrent?.call() ?? true) &&
        token.isCurrent(service) &&
        identity?.current?.publicKey == account;
    try {
      if (!current()) return;
      await showModalBottomSheet<void>(
        context: context,
        isScrollControlled: true,
        showDragHandle: true,
        builder: (_) => ConversationLocationsSheet(
          service: service,
          target: target,
          isCurrent: current,
        ),
      );
    } finally {
      epoch.dispose();
      active.remove(operation);
    }
  }

  static bool _outsideForeground(AppLifecycleState? state) =>
      state == AppLifecycleState.hidden ||
      state == AppLifecycleState.paused ||
      state == AppLifecycleState.detached;
}
