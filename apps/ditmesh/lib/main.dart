import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';

import 'desktop/desktop_platform.dart';
import 'desktop/desktop_instance.dart';
import 'desktop/linux_tray_host.dart';
import 'desktop/desktop_shell_controller.dart';
import 'desktop/init_desktop_shell.dart';
import 'diagnostics/application_diagnostics.dart';
import 'di/app_features.dart';
import 'di/app_scope.dart';
import 'di/app_services.dart';
import 'di/app_settings.dart';
import 'di/backend_factory.dart';
import 'di/desktop_store_adapter.dart';
import 'i18n/current_strings.dart';
import 'i18n/key_value_store.dart';
import 'i18n/l10n_extension.dart';
import 'i18n/locale_controller.dart';
import 'lifecycle/background_task_api.dart';
import 'lifecycle/network_change_rebootstrapper.dart';
import 'nearby/location_source.dart';
import 'notifications/app_badge_plus_api.dart';
import 'notifications/flutter_local_notifications_api.dart';
import 'startup/android_privacy_startup.dart';
import 'startup/desktop_startup_recovery.dart';
import 'startup/initial_root_route.dart';
import 'startup/startup_gate.dart';
import 'startup/native_backend_startup.dart';
import 'ui/chat/live_location_banner.dart';
import 'ui/account/account_routes.dart';
import 'ui/account/backup_file_gateway.dart';
import 'ui/learn/settings/training_settings_entry.dart';
import 'ui/shell/app_shell.dart';
import 'ui/shell/ios_menu_host.dart';
import 'ui/theme.dart';
import 'training/guest_profile.dart';

/// Fake-backend smoke tests can stop the desktop shell and release its lock
/// before removing their disposable support directory.
Future<void> main({
  void Function(Future<void> Function())? onFakeDesktopCleanup,
}) async {
  applicationDiagnostics.installErrorHandlers();
  WidgetsFlutterBinding.ensureInitialized();

  if (requiresPrivacyConsent()) {
    runApp(
      AndroidPrivacyStartup(
        openStore: _openPersistentSettingsStore,
        ready: _nativeStartup,
      ),
    );
    return;
  }

  if (isDesktopTarget(defaultTargetPlatform)) {
    Future<Widget?> open() =>
        _openDesktopApp(kForceFakeBackend ? onFakeDesktopCleanup : null);
    try {
      final app = await open();
      if (app == null) exit(0);
      runApp(app);
    } on Object catch (error) {
      applicationDiagnostics.report(DiagnosticEvent.desktopStartup, error);
      runApp(DesktopStartupRecovery(open: open, onSecondary: () => exit(0)));
    }
    return;
  }

  runApp(_nativeStartup(await _openSettingsStore()));
}

Future<Widget?> _openDesktopApp(
  void Function(Future<void> Function())? onFakeDesktopCleanup,
) async {
  final root = await getApplicationSupportDirectory();
  // Acquire ownership before opening preferences or starting the native backend.
  final instance = await DesktopInstance.acquire(root);
  if (instance == null) return null;
  try {
    final settings = await _openPersistentSettingsStore(root);
    final shell = await initDesktopShell(
      DesktopShellConfig(
        store: DesktopStoreAdapter(settings),
        // Product name, never translated; resolved through S so the desktop
        // shell has no English literal of its own.
        appName: currentS().appName,
        trayHostAvailable: defaultTargetPlatform == TargetPlatform.linux
            ? linuxTrayHostAvailable
            : null,
        log: kDebugMode ? debugPrint : null,
      ),
    );
    instance.onActivate = shell.showWindow;
    onFakeDesktopCleanup?.call(() async {
      try {
        shell.dispose();
        await shell.flushTrayUpdates();
      } finally {
        await instance.close();
      }
    });
    return _nativeStartup(settings, desktopShell: shell);
  } on Object {
    await instance.close();
    rethrow;
  }
}

Widget _nativeStartup(
  KeyValueStore settingsStore, {
  DesktopShellController? desktopShell,
}) => NativeBackendStartup(
  prepare: () => resolveBackendFactory(AppFeatures.fromEnvironment),
  store: settingsStore,
  ready: (backend) => DitmeshApp(
    backend: backend,
    localeStore: settingsStore,
    desktopShell: desktopShell,
    notifications: NotificationApis(
      notifications: FlutterLocalNotificationsApi(),
      badge: AppBadgePlusApi(),
    ),
    backgroundTasks: BackgroundTaskApi.forPlatform(),
    networkSnapshots: NetworkChangeReBootstrapper.platformSnapshots(),
  ),
);

Future<KeyValueStore> _openPersistentSettingsStore([Directory? root]) async {
  final dir = root ?? await getApplicationSupportDirectory();
  return JsonFileKeyValueStore.open(File(p.join(dir.path, 'settings.json')));
}

/// `<application support>/settings.json`; falls back to memory if the
/// directory cannot be created (the app still runs, preferences just do not
/// survive a restart).
Future<KeyValueStore> _openSettingsStore() async {
  try {
    return await _openPersistentSettingsStore();
  } on Object catch (error) {
    debugLog(() => 'settings store unavailable, using memory: $error');
    return InMemoryKeyValueStore();
  }
}

/// Root widget: services from [backend] via [AppScope], then Material 3 with
/// light/dark following the system setting, and the [StartupGate] guarding
/// the responsive [AppShell].
class DitmeshApp extends StatelessWidget {
  const DitmeshApp({
    super.key,
    required this.backend,
    this.backupFiles,
    this.guestStore,
    this.localeStore,
    this.desktopShell,
    this.notifications,
    this.backgroundTasks,
    this.networkSnapshots,
    this.locationSource,
    this.features = AppFeatures.fromEnvironment,
  });

  final BackendFactory backend;

  /// Optional context for isolated learning-surface tests; chat stays enabled.
  final AppFeatures features;

  /// Test hook: replaces the native save/pick dialogs.
  final BackupFileGateway? backupFiles;

  /// Guest learning storage; defaults to app support storage.
  final GuestStore? guestStore;

  /// Persistence for app preferences; memory when null.
  final KeyValueStore? localeStore;

  /// Initialised desktop shell (window + tray); null on mobile and in tests.
  final DesktopShellController? desktopShell;

  /// Real notification plugins; null disables OS notifications (tests).
  final NotificationApis? notifications;

  /// OS background-task bridge (iOS); null in tests.
  final BackgroundTaskApi? backgroundTasks;
  final Stream<NetworkPathSnapshot>? networkSnapshots;
  final LocationSource? locationSource;

  @override
  Widget build(BuildContext context) {
    return AppScope(
      factory: backend,
      backupFiles: backupFiles,
      guestStore: guestStore,
      localeStore: localeStore,
      desktopShell: desktopShell,
      notificationApis: notifications,
      backgroundTasks: backgroundTasks,
      networkSnapshots: networkSnapshots,
      locationSource: locationSource,
      features: features,
      child: Builder(
        builder: (context) {
          final appearance = context.watch<AppSettings>();
          final locale = context.watch<LocaleController>().locale;
          Widget buildHome(BuildContext context) =>
              const IosMenuHost(child: StartupGate(child: AppShell()));
          return MaterialApp(
            // onGenerateTitle supersedes `title`; the window/task title is
            // the (untranslated) product name from the ARB.
            onGenerateTitle: (context) => S.of(context).appName,
            localizationsDelegates: S.localizationsDelegates,
            supportedLocales: S.supportedLocales,
            locale: locale,
            // Same rules as LocaleController.effectiveLocale and currentS():
            // the whole preferred list in order, script/region aware
            // (zh-TW/HK/MO -> Traditional when shipped), unknown -> English.
            localeListResolutionCallback: LocaleController.resolve,
            debugShowCheckedModeBanner: false,
            theme: DitmeshTheme.light(style: appearance.style),
            darkTheme: DitmeshTheme.dark(style: appearance.style),
            themeMode: appearance.themeMode,
            themeAnimationDuration: Duration.zero,
            builder: (context, child) => LiveLocationOverlay(child: child!),
            onGenerateInitialRoutes: (_) => initialRootRoute(buildHome),
            routes: {
              Navigator.defaultRouteName: buildHome,
              kTrainingSettingsRoute: (_) => const TrainingSettingsEntry(),
            },
          );
        },
      ),
    );
  }
}
