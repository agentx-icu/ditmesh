import 'dart:async';

import 'package:flutter/material.dart';
import 'package:ditmesh_chat_api/ditmesh_chat_api.dart';

import '../../i18n/chat_error_messages.dart';
import '../../i18n/l10n_extension.dart';
import '../common/close_owned_route.dart';
import '../common/field_label.dart';
import '../contacts/tox_id.dart';

/// Join an NGC group by its 64-hex chat id (+ optional password). Resolves
/// to true when the join was requested; the group shows up in the list once
/// the DHT finds a peer.
Future<bool> showJoinGroupSheet(
  BuildContext context, {
  required ChatService service,
}) async {
  final bool? joined = await showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    showDragHandle: true,
    builder: (sheetContext) => Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.viewInsetsOf(sheetContext).bottom,
      ),
      child: JoinGroupForm(service: service),
    ),
  );
  return joined ?? false;
}

class JoinGroupForm extends StatefulWidget {
  const JoinGroupForm({super.key, required this.service, this.onJoined});

  /// When embedded in the groups page, report success without popping it.
  final VoidCallback? onJoined;

  final ChatService service;

  @override
  State<JoinGroupForm> createState() => _JoinGroupFormState();
}

class _JoinGroupFormState extends State<JoinGroupForm> {
  final GlobalKey<FormState> _form = GlobalKey<FormState>();
  final TextEditingController _chatId = TextEditingController();
  final TextEditingController _password = TextEditingController();
  bool _busy = false;

  /// Last backend failure, translated in [build].
  Object? _error;

  @override
  void dispose() {
    _chatId.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_busy) return;
    setState(() => _error = null);
    if (!(_form.currentState?.validate() ?? false)) return;
    setState(() => _busy = true);
    final route = ModalRoute.of(context);
    try {
      await widget.service.joinGroup(
        normalizeToxId(_chatId.text),
        password: _password.text.isEmpty ? null : _password.text,
      );
      if (!mounted) return;
      final onJoined = widget.onJoined;
      if (onJoined == null) {
        closeOwnedRoute(route, true);
      } else {
        _chatId.clear();
        _password.clear();
        onJoined();
      }
    } on Object catch (e) {
      if (mounted) setState(() => _error = e);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final S s = context.s;
    final Object? error = _error;
    final bool embedded = widget.onJoined != null;
    final bool pinAction =
        !embedded && MediaQuery.viewInsetsOf(context).bottom > 0;
    final Widget joinAction = FilledButton.icon(
      onPressed: !_busy && isValidChatIdInput(_chatId.text)
          ? () => unawaited(_submit())
          : null,
      icon: const Icon(Icons.login),
      label: Text(s.chatJoin),
    );
    final form = Form(
      key: _form,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(s.chatJoinGroup, style: theme.textTheme.titleLarge),
          const SizedBox(height: 16),
          TextFormField(
            controller: _chatId,
            autofocus: !embedded,
            minLines: 1,
            // Let the form scroll instead of hiding either end of the ID.
            maxLines: null,
            autocorrect: false,
            enableSuggestions: false,
            style: const TextStyle(fontFamily: 'monospace'),
            decoration: InputDecoration(
              label: FieldLabel(s.chatChatIdLabel),
              border: const OutlineInputBorder(),
              errorText: error == null ? null : describeChatError(s, error),
              errorMaxLines: 8,
            ),
            validator: (v) => validateChatIdInput(s, v),
            onChanged: (_) {
              setState(() => _error = null);
            },
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: _password,
            obscureText: true,
            decoration: InputDecoration(
              label: FieldLabel(s.chatPassword),
              border: const OutlineInputBorder(),
            ),
          ),
          if (!pinAction) ...[const SizedBox(height: 12), joinAction],
        ],
      ),
    );
    if (embedded) return form;
    return SafeArea(
      top: false,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Flexible(
            child: SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(24, 0, 24, pinAction ? 12 : 24),
              child: form,
            ),
          ),
          if (pinAction)
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 12),
              child: joinAction,
            ),
        ],
      ),
    );
  }
}
