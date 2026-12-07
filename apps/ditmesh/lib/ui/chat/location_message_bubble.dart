import 'dart:async';

import 'package:ditmesh_chat_api/ditmesh_chat_api.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:radio_tools/radio_tools.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../i18n/l10n_extension.dart';
import '../account/account_widgets.dart';
import '../appearance/style_tokens.dart';
import 'chat_layout.dart';
import 'chat_session_epoch.dart';
import 'message_status_icon.dart';

/// A user-shared position, with no map/network request until the map action.
class LocationMessageBubble extends StatelessWidget {
  const LocationMessageBubble({
    super.key,
    required this.message,
    this.showSender = false,
    this.launcher,
    this.isCurrent,
    this.onRetry,
    this.onCancelSend,
    this.onBookmark,
    this.bookmarked = false,
  });
  final ChatMessage message;
  final bool showSender;
  final Future<bool> Function(Uri uri)? launcher;
  final bool Function()? isCurrent;
  final VoidCallback? onRetry;
  final VoidCallback? onCancelSend;
  final VoidCallback? onBookmark;
  final bool bookmarked;

  static String coordinates(ChatLocation location) =>
      '${location.latitude.toStringAsFixed(5)}, ${location.longitude.toStringAsFixed(5)}';

  static Uri mapsUri(ChatLocation location, {TargetPlatform? platform}) {
    final lat = location.latitude.toStringAsFixed(6);
    final lon = location.longitude.toStringAsFixed(6);
    final target = platform ?? defaultTargetPlatform;
    if (target == TargetPlatform.android) {
      return Uri.parse('geo:$lat,$lon?q=$lat,$lon');
    }
    if (target == TargetPlatform.iOS || target == TargetPlatform.macOS) {
      return Uri.parse('maps://?ll=$lat,$lon&q=$lat,$lon');
    }
    return webMapsUri(location);
  }

  static Uri webMapsUri(ChatLocation location) {
    final lat = location.latitude.toStringAsFixed(6);
    final lon = location.longitude.toStringAsFixed(6);
    return Uri.parse(
      'https://www.openstreetmap.org/?mlat=$lat&mlon=$lon#map=16/$lat/$lon',
    );
  }

  Future<void> _open(BuildContext context, ChatLocation location) async {
    final route = ModalRoute.of(context);
    final identity = context.read<IdentityService?>();
    final account = identity?.current?.publicKey;
    final chat = context.read<ChatService?>();
    final epoch = chat == null ? null : ChatSessionEpoch(chat);
    final token = epoch?.capture();
    bool current() =>
        context.mounted &&
        (route?.isActive ?? true) &&
        identity?.current?.publicKey == account &&
        (chat == null ||
            token!.isCurrent(chat) &&
                !chat.blockedPeers.contains(message.senderId.toUpperCase())) &&
        (isCurrent?.call() ?? true);
    try {
      if (current()) await _confirmAndOpen(context, location, current);
    } finally {
      epoch?.dispose();
    }
  }

  Future<void> _confirmAndOpen(
    BuildContext context,
    ChatLocation location,
    bool Function() current,
  ) async {
    final s = context.s;
    final uri = mapsUri(location);
    final provider = switch (uri.scheme) {
      'maps' => s.chatLocationMapsAppleProviders,
      'geo' => s.chatLocationMapsSystemProviders,
      _ => s.chatLocationMapsWebProvider,
    };
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialog) => AlertDialog(
        title: Text(s.chatOpenMaps),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(s.chatLocationMapsConfirm),
            const SizedBox(height: 8),
            Text(provider),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialog, false),
            child: Text(s.actionCancel),
          ),
          FilledButton(
            key: const Key('location_bubble_confirm_maps'),
            onPressed: () => Navigator.pop(dialog, true),
            child: Text(s.chatOpenMaps),
          ),
        ],
      ),
    );
    if (!current() || confirmed != true) return;
    final launch =
        launcher ??
        (Uri uri) => launchUrl(uri, mode: LaunchMode.externalApplication);
    Future<bool> attempt(Uri uri) async {
      try {
        return await launch(uri);
      } on Object {
        return false;
      }
    }

    var opened = await attempt(uri);
    if (!opened && current() && uri.scheme != 'https') {
      opened = await attempt(webMapsUri(location));
    }
    if (!opened && current() && context.mounted) {
      showSnack(context, context.s.chatOpenMapsFailed);
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = context.s;
    final theme = Theme.of(context);
    final location = message.location;
    final radius = StyleTokens.of(context)?.bubbleRadius ?? 16;
    final local = message.timestamp.toLocal();
    final material = MaterialLocalizations.of(context);
    final time =
        '${material.formatShortDate(local)} ${material.formatTimeOfDay(TimeOfDay.fromDateTime(local), alwaysUse24HourFormat: MediaQuery.alwaysUse24HourFormatOf(context))}';
    final double gutter = conversationSidePadding(context);
    final preview = Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (showSender && !message.isMine)
            Text(
              message.senderName ?? message.senderId,
              style: theme.textTheme.labelSmall,
            ),
          Row(
            children: [
              const Icon(Icons.location_on_outlined, size: 20),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  s.chatLocationLabel,
                  style: theme.textTheme.titleSmall,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          if (location == null)
            Text(s.chatLocationInvalid)
          else ...[
            if (location.description.isNotEmpty) Text(location.description),
            Text(coordinates(location)),
            Text(
              Maidenhead.fromPoint(
                GeoPoint(location.latitude, location.longitude),
                length: 8,
              ),
            ),
          ],
          Text(s.chatLocationSnapshot(time), style: theme.textTheme.labelSmall),
          Text(s.chatLocationSnapshotType, style: theme.textTheme.labelSmall),
          if (location != null)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Row(
                children: [
                  const Icon(Icons.map_outlined, size: 20),
                  const SizedBox(width: 8),
                  Flexible(
                    child: Text(
                      s.chatOpenMaps,
                      style: theme.textTheme.labelLarge,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
    return Align(
      alignment: message.isMine ? Alignment.centerRight : Alignment.centerLeft,
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          message.isMine ? 48 : gutter,
          4,
          message.isMine ? gutter : 48,
          4,
        ),
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: kConversationBubbleMaxWidth,
          ),
          child: Material(
            color: message.isMine
                ? theme.colorScheme.primaryContainer
                : theme.colorScheme.surfaceContainerHigh,
            borderRadius: BorderRadius.circular(radius),
            clipBehavior: Clip.antiAlias,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (location == null)
                  preview
                else
                  InkWell(
                    key: const Key('location_bubble_open_maps'),
                    onTap: () => unawaited(_open(context, location)),
                    child: preview,
                  ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Wrap(
                    spacing: 8,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      if (location != null)
                        TextButton.icon(
                          key: const Key('location_bubble_copy_coordinates'),
                          onPressed: () =>
                              copyToClipboard(context, coordinates(location)),
                          icon: const Icon(Icons.copy),
                          label: Text(s.chatCopyCoordinates),
                        ),
                      if (message.isMine)
                        MessageStatusIcon(
                          message.status,
                          message: message,
                          showPendingLabel: true,
                        ),
                      if (onBookmark != null)
                        IconButton(
                          tooltip: bookmarked
                              ? s.chatRemoveBookmark
                              : s.chatAddBookmark,
                          onPressed: onBookmark,
                          icon: Icon(
                            bookmarked ? Icons.bookmark : Icons.bookmark_border,
                          ),
                        ),
                      if (onRetry != null)
                        TextButton(
                          onPressed: onRetry,
                          child: Text(s.chatRetrySend),
                        ),
                      if (onCancelSend != null)
                        TextButton(
                          onPressed: onCancelSend,
                          child: Text(s.chatCancelSend),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
