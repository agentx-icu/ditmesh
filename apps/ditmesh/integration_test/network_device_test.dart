// Opt-in real-network probe. Uses an isolated temporary identity and the
// packaged production native library. Reopens the actual disk profile in a
// new backend with fresh disposable stores in the same process.
//
// flutter test integration_test/network_device_test.dart -d <device> --no-pub \
//   --dart-define=DITMESH_NETWORK_DEVICE_TEST=true
import 'dart:convert';
import 'dart:io';

import 'package:ditmesh_chat/ditmesh_chat.dart';
import 'package:ditmesh_chat_api/ditmesh_chat_api.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  testWidgets(
    'real network: fresh identity and persisted native session reconnect',
    (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: Scaffold(body: SizedBox.shrink())),
      );
      final result = await tester.runAsync(() async {
        final root = await Directory.systemTemp.createTemp('ditmesh_network_');
        final report = <String, Object?>{
          'platform': defaultTargetPlatform.name,
          'connectionProvider': 'real native Tox session',
          'syntheticConnection': false,
          'stages': <Map<String, Object?>>[],
        };
        Future<DitmeshChatBackend> openBackend() => DitmeshChatBackend.create(
          paths: IdentityPaths('${root.path}/identity'),
          store: MemoryKeyValueStore(),
          secureStore: MemorySecureStore(),
        );

        Future<bool> connectAndReport(
          DitmeshChatBackend backend,
          String stage,
          Identity expected,
        ) async {
          final elapsed = Stopwatch()..start();
          await backend.identity.connect();
          while (backend.identity.connectionStatus != ConnectionStatus.online &&
              elapsed.elapsed < const Duration(seconds: 90)) {
            await Future<void>.delayed(const Duration(milliseconds: 250));
          }
          final online =
              backend.identity.connectionStatus == ConnectionStatus.online;
          final current = backend.identity.current;
          (report['stages']! as List<Map<String, Object?>>).add({
            'name': stage,
            'online': online,
            'elapsedMs': elapsed.elapsedMilliseconds,
            'identityPreserved':
                current?.toxId == expected.toxId &&
                current?.displayName == expected.displayName,
          });
          debugPrint('NETWORK_DEVICE_STAGE ${jsonEncode(report)}');
          return online;
        }

        try {
          final first = await openBackend();
          final Identity expected;
          try {
            expected = await first.identity.create(
              displayName: 'Network device probe',
            );
            if (!await connectAndReport(first, 'coldStart', expected)) {
              return report;
            }
            await (first.identity as PersistentIdentityService).persist();
          } finally {
            await first.dispose();
          }

          final reopened = await openBackend();
          try {
            expect(reopened.identity.current, isNull);
            expect(await reopened.identity.inspect(), IdentityState.ready);
            final fromDisk = await reopened.identity.open();
            expect(fromDisk.toxId, expected.toxId);
            expect(fromDisk.displayName, expected.displayName);
            await connectAndReport(reopened, 'savedSessionRestart', expected);
          } finally {
            await reopened.dispose();
          }
          return report;
        } finally {
          await root.delete(recursive: true);
        }
      });
      expect(result, isNotNull);
      binding.reportData = result;
      final stages = result!['stages']! as List<Map<String, Object?>>;
      expect(stages, hasLength(2));
      for (final stage in stages) {
        expect(stage['online'], isTrue, reason: jsonEncode(stage));
        expect(stage['identityPreserved'], isTrue);
      }
    },
    skip: !const bool.fromEnvironment('DITMESH_NETWORK_DEVICE_TEST'),
    timeout: const Timeout(Duration(minutes: 5)),
  );
}
