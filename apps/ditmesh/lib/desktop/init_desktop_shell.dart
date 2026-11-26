import '../l10n/generated/s.dart';
import 'desktop_platform.dart';
import 'desktop_shell_controller.dart';
import 'real/screen_retriever_api.dart';
import 'real/tray_manager_api.dart';
import 'real/window_manager_api.dart';
import 'screen_api.dart';
import 'tray_api.dart';
import 'window_api.dart';

/// Builds the [DesktopShellController] on the real plugins and runs its
/// startup. Call it after `WidgetsFlutterBinding.ensureInitialized()` and
/// before `runApp` (see `lib/desktop/README.md`).
///
/// On Android / iOS / web nothing is initialised and no plugin channel is
/// touched; the returned controller is inert state that still tracks the
/// unread count so callers need no platform branches of their own.
///
/// The optional API parameters exist for tests and for the orchestrator's
/// own fakes; production passes only [config]. [strings] pins the initial
/// language (default: the platform locale via `currentS()`); `AppServices`
/// re-labels the shell through `updateStrings` once the user's choice loads.
Future<DesktopShellController> initDesktopShell(
  DesktopShellConfig config, {
  WindowApi? window,
  TrayApi? tray,
  ScreenApi? screen,
  S? strings,
}) async {
  final windowApi = window ?? WindowManagerApi();
  final controller = DesktopShellController(
    config: config,
    window: windowApi,
    tray: tray ?? TrayManagerApi(),
    screen: screen ?? ScreenRetrieverApi(),
    strings: strings,
  );
  try {
    await controller.initialize();
    return controller;
  } on Object {
    // Initialization can fail after installing the native close interceptor.
    // Return control to the runner before a recovery screen offers another try.
    try {
      windowApi.setEventHandler(null);
      controller.dispose();
    } on Object catch (error) {
      config.logger('[DesktopShell] release window listener failed: $error');
    }
    try {
      await windowApi.setPreventClose(false);
    } on Object catch (error) {
      config.logger('[DesktopShell] release close interception failed: $error');
    }
    rethrow;
  }
}
