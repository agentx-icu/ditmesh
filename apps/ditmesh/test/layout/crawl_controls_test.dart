import 'dart:async';

import 'package:ditmesh/ui/chat/conversation_header.dart';
import 'package:ditmesh/ui/chat/conversation_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../account/test_app.dart' show settle;
import 'crawl_controls.dart';
import 'layout_profiles.dart';
import 'seeded_app.dart';

void main() {
  testWidgets('conversation routes scope identical controls by peer', (
    tester,
  ) async {
    final nav = GlobalKey<NavigatorState>();
    await tester.pumpWidget(
      MaterialApp(navigatorKey: nav, home: const SizedBox()),
    );
    final control = find.byKey(const ValueKey('more'));
    for (final target in ['self', 'direct', 'group']) {
      unawaited(
        nav.currentState!.push(
          MaterialPageRoute<void>(
            settings: RouteSettings(
              name: kConversationRouteName,
              arguments: target,
            ),
            builder: (_) =>
                const Scaffold(body: Text('More', key: ValueKey('more'))),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(crawlConversationId(tester.element(control)), target);
      nav.currentState!.pop();
      await tester.pumpAndSettle();
    }
  });

  testWidgets('a split-pane conversation scopes its own controls only', (
    tester,
  ) async {
    applyProfile(tester, profileNamed('desktop'));
    final seed = await pumpSeededApp(tester);
    final header = find.byType(ConversationTitle);
    for (final target in [seed.qsoConversationId, seed.unreadConversationId]) {
      final row = find.byKey(ValueKey(target));
      await tester.tap(row);
      await settle(tester);
      expect(
        ModalRoute.of(tester.element(header)),
        ModalRoute.of(tester.element(row)),
      );
      expect(crawlConversationId(tester.element(header)), target);
      expect(crawlConversationId(tester.element(row)), isNull);
    }
  });

  testWidgets(
    'a transient blocker is retried, but a persistent one is reported',
    (tester) async {
      var covered = true;
      var taps = 0;
      late StateSetter update;
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: StatefulBuilder(
              builder: (_, setState) {
                update = setState;
                return Stack(
                  fit: StackFit.expand,
                  children: [
                    Center(
                      child: TextButton(
                        onPressed: () => taps++,
                        child: const Text('Action'),
                      ),
                    ),
                    if (covered)
                      const AbsorbPointer(
                        child: ColoredBox(color: Colors.transparent),
                      ),
                  ],
                );
              },
            ),
          ),
        ),
      );
      final button = find.byType(TextButton);
      expect(button.hitTestable(), findsNothing);
      expect(await findCrawlHit(tester, button), isNull);
      expect(taps, 0);
      Timer(const Duration(seconds: 3), () => update(() => covered = false));
      final hit = await findCrawlHit(tester, button);
      expect(hit, isNotNull);
      await tester.tap(hit!);
      expect(taps, 1);
    },
  );

  testWidgets('the landscape keyboard consumes only bottom safe-area padding', (
    tester,
  ) async {
    final profile = profileNamed('phone-landscape-keyboard');
    applyProfile(tester, profile);
    expect(
      tester.view.viewPadding.bottom,
      profile.padding.bottom * profile.dpr,
    );
    expect(tester.view.viewInsets.bottom, profile.keyboard * profile.dpr);
    expect(tester.view.padding.bottom, 0);
    expect(tester.view.padding.left, tester.view.viewPadding.left);
    expect(tester.view.padding.right, tester.view.viewPadding.right);
  });
}
