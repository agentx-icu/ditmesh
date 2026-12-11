import 'package:flutter/material.dart';
import 'package:path/path.dart' as p;
import 'package:ditmesh_chat_api/ditmesh_chat_api.dart';
import 'package:provider/provider.dart';

import '../../di/app_preferences.dart';
import '../../di/portable_preferences.dart';
import '../../i18n/chat_error_messages.dart';
import '../../i18n/l10n_extension.dart';
import '../../i18n/locale_controller.dart';
import '../common/app_bar_title.dart';
import '../common/close_owned_route.dart';
import 'account_widgets.dart';
import 'backup_actions.dart';
import 'backup_file_gateway.dart';
import 'backup_labels.dart';

/// Complete encrypted backup (F10): choose categories → preview sizes →
/// passphrase → one consistent, whole-file encrypted archive → save/share,
/// with the platform's actual outcome. Pops with a [BackupExportResult].
class EncryptedBackupPage extends StatefulWidget {
  const EncryptedBackupPage({
    super.key,
    this.showOutcomeSnackBar = true,
    this.onSavedPath,
  });

  final bool showOutcomeSnackBar;
  final ValueChanged<String>? onSavedPath;

  static const Key exportKey = ValueKey('backup-x-export');

  /// Minimum passphrase length the page accepts.
  static const int minPassphrase = 8;

  @override
  State<EncryptedBackupPage> createState() => _EncryptedBackupPageState();
}

class _EncryptedBackupPageState extends State<EncryptedBackupPage> {
  final _passphrase = TextEditingController();
  final _confirm = TextEditingController();
  final _passphrasePanel = GlobalKey();
  late final Future<BackupInventory> _inventory;
  final Set<BackupCategory> _selected = {
    BackupCategory.training,
    BackupCategory.chatHistory,
    BackupCategory.conversationMeta,
    BackupCategory.preferences,
  };
  String? _outcome;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    final service = context.read<IdentityService>();
    _inventory = service is EncryptedBackupService
        ? (service as EncryptedBackupService).backupInventory()
        : Future.error(
            const ChatException('unsupported_backup_version', 'Unsupported'),
          );
  }

  @override
  void dispose() {
    _passphrase.dispose();
    _confirm.dispose();
    super.dispose();
  }

  bool get _validPassphrase =>
      _passphrase.text.length >= EncryptedBackupPage.minPassphrase;
  bool get _canExport =>
      !_busy && _validPassphrase && _passphrase.text == _confirm.text;

  Future<void> _export(BuildContext anchor, BackupInventory inventory) async {
    if (!_canExport) return;
    final s = context.s;
    final platform = Theme.of(context).platform;
    final pass = _passphrase.text;
    final origin = shareOriginOf(anchor);
    final identityService = context.read<IdentityService>();
    final service = identityService as EncryptedBackupService;
    final gateway = context.read<BackupFileGateway>();
    final prefs = context.read<AppPreferences>();
    final locale = context.read<LocaleController>();
    final route = ModalRoute.of(context);
    final identity = identityService.current;
    if (identity == null) return;
    setState(() {
      _outcome = null;
      _busy = true;
    });
    BackupExportResult result;
    String message;
    try {
      final bytes = await service.exportEncryptedBackup(
        EncryptedBackupRequest(
          passphrase: pass,
          categories: {
            for (final c in _selected)
              if (_available(c, inventory)) c,
          },
          preferences: _selected.contains(BackupCategory.preferences)
              ? prefs.exportPortable(locale: locale)
              : null,
        ),
      );
      if (!mounted) return;
      if (route?.isCurrent != true) {
        setState(() => _busy = false);
        return;
      }
      final saved = await gateway.saveBackup(
        bytes,
        fileName: backupFileName(identity),
        shareOrigin: origin,
      );
      if (saved.path case final path?) widget.onSavedPath?.call(path);
      result = saved.completed
          ? BackupExportResult.saved
          : BackupExportResult.cancelled;
      message = backupExportFeedback(
        s,
        platform,
        result,
        savedFileName: saved.path == null ? null : p.basename(saved.path!),
      );
    } on Object catch (e) {
      result = BackupExportResult.failed;
      message = '${s.accountBackupFailed}: ${backupErrorMessage(s, e)}';
    }
    if (!mounted) return;
    setState(() {
      _busy = false;
      _outcome = message;
    });
    if (widget.showOutcomeSnackBar) {
      ScaffoldMessenger.maybeOf(
        context,
      )?.showSnackBar(SnackBar(content: Text(message)));
    }
    if (result == BackupExportResult.saved) closeOwnedRoute(route, result);
  }

  bool _available(BackupCategory c, BackupInventory inv) => switch (c) {
    BackupCategory.identity => true,
    BackupCategory.preferences => true,
    BackupCategory.media =>
      inv.sizeOf(c).items > 0 && inv.sizeOf(c).bytes <= BackupMedia.maxBytes,
    _ => inv.sizeOf(c).items > 0,
  };

  @override
  Widget build(BuildContext context) {
    final s = context.s;
    return Scaffold(
      appBar: AppBar(title: AppBarTitle(s.backupXTitle)),
      body: FutureBuilder<BackupInventory>(
        future: _inventory,
        builder: (context, snap) {
          if (snap.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(backupErrorMessage(s, snap.error!)),
              ),
            );
          }
          final inv = snap.data;
          if (inv == null) {
            return const Center(child: CircularProgressIndicator());
          }
          return _body(context, inv);
        },
      ),
    );
  }

  Widget _body(BuildContext context, BackupInventory inv) {
    final s = context.s;
    final theme = Theme.of(context);
    var total = 0;
    for (final c in BackupCategory.values) {
      if (c == BackupCategory.identity ||
          (_selected.contains(c) && _available(c, inv))) {
        total += inv.sizeOf(c).bytes;
      }
    }
    final mediaSize = inv.sizeOf(BackupCategory.media);
    return AccountPageBody(
      maxWidth: 640,
      aside: [
        AccountPanel(
          key: _passphrasePanel,
          children: [
            Text(s.backupXPassphrase, style: theme.textTheme.titleSmall),
            const SizedBox(height: 8),
            PasswordField(
              key: const ValueKey('backup-x-passphrase'),
              controller: _passphrase,
              label: s.backupXPassphrase,
              showStrength: true,
              errorText: _passphrase.text.isNotEmpty && !_validPassphrase
                  ? s.backupXPassphraseTooShort
                  : null,
              onChanged: (_) => setState(() {}),
              textInputAction: TextInputAction.next,
            ),
            const SizedBox(height: 8),
            PasswordField(
              key: const ValueKey('backup-x-confirm'),
              controller: _confirm,
              label: s.backupXPassphraseConfirm,
              errorText:
                  _confirm.text.isNotEmpty && _confirm.text != _passphrase.text
                  ? s.backupXPassphraseMismatch
                  : null,
              onChanged: (_) => setState(() {}),
              textInputAction: TextInputAction.done,
            ),
            const SizedBox(height: 4),
            Text(s.backupXPassphraseHint, style: theme.textTheme.bodySmall),
            const SizedBox(height: 16),
            Text(
              s.backupXMigrationNote,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.error,
              ),
            ),
            const SizedBox(height: 16),
            Builder(
              builder: (button) => FilledButton.icon(
                key: EncryptedBackupPage.exportKey,
                onPressed: _canExport ? () => _export(button, inv) : null,
                icon: _busy
                    ? const SizedBox.square(
                        dimension: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.lock_outline),
                label: Text(_busy ? s.backupXExporting : s.backupXExport),
              ),
            ),
            if (_outcome case final String text) ...[
              const SizedBox(height: 8),
              Text(text, key: const ValueKey('backup-x-outcome')),
            ],
          ],
        ),
      ],
      children: [
        AccountPanel(
          children: [
            Text(s.backupXIntro, style: theme.textTheme.bodyMedium),
            if (MediaQuery.sizeOf(context).width < 840)
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: TextButton.icon(
                  key: const ValueKey('backup-x-passphrase-jump'),
                  onPressed: () {
                    final panel = _passphrasePanel.currentContext;
                    if (panel != null) {
                      Scrollable.ensureVisible(
                        panel,
                        duration: const Duration(milliseconds: 250),
                      );
                    }
                  },
                  icon: const Icon(Icons.arrow_downward),
                  label: Text(s.backupXGoToPassphrase),
                ),
              ),
            const SizedBox(height: 8),
            for (final c in BackupCategory.values)
              if (c != BackupCategory.pendingMessages ||
                  inv.pendingMessages > 0)
                CheckboxListTile(
                  key: ValueKey('backup-x-${c.name}'),
                  contentPadding: EdgeInsets.zero,
                  value:
                      c == BackupCategory.identity ||
                      (_selected.contains(c) && _available(c, inv)),
                  onChanged:
                      c == BackupCategory.identity ||
                          !_available(c, inv) ||
                          _busy
                      ? null
                      : (v) => setState(
                          () => v == true
                              ? _selected.add(c)
                              : _selected.remove(c),
                        ),
                  title: Text(backupCategoryLabel(s, c)),
                  subtitle: Text(
                    [
                      if (c == BackupCategory.identity) s.backupXRequired,
                      if (c == BackupCategory.media &&
                          mediaSize.bytes > BackupMedia.maxBytes)
                        s.backupXMediaTooLarge(
                          formatBackupSize(s, mediaSize.bytes),
                        )
                      else if (c != BackupCategory.preferences)
                        s.backupXSizeLine(
                          inv.sizeOf(c).items,
                          formatBackupSize(s, inv.sizeOf(c).bytes),
                        ),
                      if (backupCategoryHint(s, c) case final String hint) hint,
                      if (c == BackupCategory.chatHistory &&
                          _selected.contains(c) &&
                          inv.unconfirmedMessages > 0)
                        s.backupXUnconfirmedNote(inv.unconfirmedMessages),
                    ].join('\n'),
                  ),
                ),
            if (inv.queuedInvites > 0)
              Text(s.backupXInvitesNote(inv.queuedInvites)),
            if (inv.profileHasPassword) ...[
              const SizedBox(height: 8),
              Text(s.backupXIdentityPasswordNote),
            ],
            const SizedBox(height: 16),
            Text(
              s.backupXTotal(formatBackupSize(s, total)),
              style: theme.textTheme.titleSmall,
            ),
            const SizedBox(height: 16),
          ],
        ),
      ],
    );
  }
}

/// Localized message for backup / restore errors, including the codes only
/// backups use; everything else goes through the chat error table.
String backupErrorMessage(S s, Object error) => switch (error) {
  ChatException(code: 'wrong_passphrase') => s.restoreXWrongPassphrase,
  ChatException(code: 'unsupported_backup_version') => s.restoreXUnsupported,
  ChatException(code: 'invalid_backup') => s.accountRestoreInvalidFile,
  ChatException(code: 'backup_busy') => s.backupXBusy,
  ChatException(code: 'backup_too_large' || 'backup_media_too_large') =>
    s.backupXTooLarge,
  _ => describeChatError(s, error),
};
