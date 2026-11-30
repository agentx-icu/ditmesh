import 'dart:ui' show AppLifecycleState;

import 'package:ditmesh/di/fake_backend_factory.dart';
import 'package:ditmesh/i18n/key_value_store.dart';
import 'package:ditmesh/main.dart';
import 'package:ditmesh/ui/account/backup_file_gateway.dart';
import 'package:ditmesh/ui/moderation/terms_gate_page.dart';
import 'package:ditmesh_chat_api/ditmesh_chat_api.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'test_app.dart' show kPhoneSize, seededIdentityService;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets(
    'chat only connects after terms acceptance, including after resume',
    (tester) async {
      tester.view.physicalSize = kPhoneSize;
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      final identity = seededIdentityService(
        connectDelay: const Duration(milliseconds: 20),
      );
      final settings = InMemoryKeyValueStore();
      await tester.pumpWidget(
        DitmeshApp(
          backend: FakeBackendFactory(identityService: identity),
          localeStore: settings,
        ),
      );
      await tester.pumpAndSettle();
      expect(find.byType(TermsGatePage), findsOneWidget);
      expect(settings.getString('community.termsVersion'), isNull);
      expect(identity.connectionStatus, ConnectionStatus.offline);
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      await tester.pumpAndSettle();
      expect(identity.connectionStatus, ConnectionStatus.offline);
      await tester.tap(find.byKey(const ValueKey('terms-agree')));
      await tester.pumpAndSettle();
      expect(settings.getString('community.termsVersion'), isNotNull);
      expect(identity.connectionStatus, ConnectionStatus.online);
    },
  );

  test('mobile backup leaves OS share completion unconfirmed', () async {
    const channel = MethodChannel('dev.fluttercommunity.plus/share');
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    messenger.setMockMethodCallHandler(channel, (call) async {
      expect(call.method, 'share');
      return 'dev.fluttercommunity.plus/share/unavailable';
    });
    addTearDown(() {
      debugDefaultTargetPlatformOverride = null;
      messenger.setMockMethodCallHandler(channel, null);
    });
    final result = await const PlatformBackupFileGateway().saveBackup(
      Uint8List.fromList([0, 1, 2]),
      fileName: 'synthetic.mcqbackup',
    );
    expect(result.completed, isFalse);
    expect(result.path, isNull);
  });
}
