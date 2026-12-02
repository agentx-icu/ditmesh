import 'dart:io';

import 'package:ditmesh/di/backend_factory.dart';
import 'package:ditmesh/main.dart' as app;
import 'package:ditmesh/ui/shell/app_shell.dart';
import 'package:ditmesh_chat_api/ditmesh_chat_api.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';
import 'package:provider/provider.dart';

import 'shot_harness.dart';

void testLaunch(
  String description,
  Future<void> Function(WidgetTester, Directory) body,
) {
  testWidgets(description, (tester) async {
    expect(
      kForceFakeBackend,
      isTrue,
      reason: 'run with --dart-define=DITMESH_FAKE_BACKEND=true',
    );
    final support = await Directory.systemTemp.createTemp('ditmesh_launch_');
    final originalProvider = PathProviderPlatform.instance;
    Future<void> Function()? cleanupDesktop;
    try {
      PathProviderPlatform.instance = _LaunchPathProvider(support.path);
      await app.main(
        onFakeDesktopCleanup: (cleanup) => cleanupDesktop = cleanup,
      );
      if (Platform.isLinux || Platform.isMacOS || Platform.isWindows) {
        expect(cleanupDesktop, isNotNull);
      }
      await settle(tester, extra: const Duration(milliseconds: 500));
      await body(tester, support);
    } finally {
      try {
        await tester.pumpWidget(const SizedBox.shrink());
      } finally {
        try {
          // Windows holds the lock file open until the owning handle closes.
          await cleanupDesktop?.call();
        } finally {
          PathProviderPlatform.instance = originalProvider;
          await support.delete(recursive: true);
        }
      }
    }
  });
}

Future<void> expectIsolatedIdentityStorage(
  WidgetTester tester,
  Directory support,
) async {
  final shell = tester.element(find.byType(AppShell));
  final identity = shell.read<IdentityService>();
  final data = await identity.dataDirectory();
  expect(p.isWithin(support.path, data), isTrue, reason: data);
}

final class _LaunchPathProvider extends PathProviderPlatform {
  _LaunchPathProvider(this.support);

  final String support;

  @override
  Future<String> getApplicationSupportPath() async => support;

  @override
  Future<String> getTemporaryPath() async =>
      (await Directory(p.join(support, 'tmp')).create(recursive: true)).path;
}
