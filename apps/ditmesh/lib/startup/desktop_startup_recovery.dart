import 'package:flutter/material.dart';

import '../diagnostics/application_diagnostics.dart';
import '../i18n/locale_controller.dart';
import '../l10n/generated/s.dart';
import 'startup_screens.dart';

/// Keeps storage and ownership failures visible while startup can be retried.
class DesktopStartupRecovery extends StatefulWidget {
  const DesktopStartupRecovery({
    super.key,
    required this.open,
    required this.onSecondary,
  });

  final Future<Widget?> Function() open;
  final VoidCallback onSecondary;

  @override
  State<DesktopStartupRecovery> createState() => _DesktopStartupRecoveryState();
}

class _DesktopStartupRecoveryState extends State<DesktopStartupRecovery> {
  Widget? _ready;
  bool _opening = false;

  Future<void> _retry() async {
    if (_opening) return;
    setState(() => _opening = true);
    Widget? next;
    try {
      next = await widget.open();
      if (mounted && next == null) widget.onSecondary();
    } on Object catch (error) {
      applicationDiagnostics.report(DiagnosticEvent.desktopStartup, error);
    }
    if (!mounted) return;
    setState(() {
      _ready = next;
      _opening = false;
    });
  }

  @override
  Widget build(BuildContext context) =>
      _ready ??
      MaterialApp(
        debugShowCheckedModeBanner: false,
        onGenerateTitle: (context) => S.of(context).appName,
        localizationsDelegates: S.localizationsDelegates,
        supportedLocales: S.supportedLocales,
        localeListResolutionCallback: LocaleController.resolve,
        home: Builder(
          builder: (context) {
            final strings = S.of(context);
            if (_opening) {
              return StartupSplash(message: strings.accountStartupOpening);
            }
            return StartupErrorPage(
              message: strings.learnStorageUnavailable,
              error: null,
              onRetry: _retry,
            );
          },
        ),
      );
}
