import 'dart:async';
import 'dart:io';

import 'package:ditmesh/desktop/desktop.dart';
import 'package:ditmesh/desktop/testing/testing.dart';
import 'package:ditmesh/l10n/generated/s_en.dart';
import 'package:ditmesh/startup/desktop_startup_recovery.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

final class _WindowWithFailedFirstShow extends FakeWindowApi {
  final failure = StateError('window failed to show');
  bool _fail = true;

  @override
  Future<void> show() async {
    if (_fail) {
      _fail = false;
      throw failure;
    }
    await super.show();
  }
}

void main() {
  test(
    'failed shell startup releases close interception before retry',
    () async {
      final window = _WindowWithFailedFirstShow();
      Future<DesktopShellController> open() => initDesktopShell(
        DesktopShellConfig(
          store: InMemoryKeyValueStore(),
          platform: TargetPlatform.macOS,
        ),
        window: window,
        tray: FakeTrayApi(),
        screen: FakeScreenApi(),
        strings: SEn(),
      );

      await expectLater(open(), throwsA(same(window.failure)));
      expect(window.handler, isNull);
      expect(window.preventClose, isFalse);

      final recovered = await open();
      addTearDown(recovered.dispose);
      expect(window.handler, same(recovered));
      expect(window.preventClose, isTrue);
      expect(window.visible, isTrue);
    },
  );

  testWidgets('desktop startup retries storage failures', (tester) async {
    final strings = SEn();
    const content = Text('opened app');
    final recovered = Completer<Widget>();
    var attempts = 0;
    await tester.pumpWidget(
      DesktopStartupRecovery(
        open: () async {
          attempts++;
          if (attempts == 1) throw const FileSystemException('unavailable');
          return recovered.future;
        },
        onSecondary: () => fail('this process should acquire ownership'),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text(strings.learnStorageUnavailable), findsOneWidget);

    await tester.tap(find.text(strings.actionRetry));
    await tester.pumpAndSettle();
    expect(find.text(strings.learnStorageUnavailable), findsOneWidget);

    await tester.tap(find.text(strings.actionRetry));
    await tester.pump();
    expect(find.text(strings.accountStartupOpening), findsOneWidget);
    recovered.complete(const MaterialApp(home: content));
    await tester.pumpAndSettle();
    expect(attempts, 2);
    expect(find.byWidget(content), findsOneWidget);
    expect(find.text(strings.learnStorageUnavailable), findsNothing);
  });
}
