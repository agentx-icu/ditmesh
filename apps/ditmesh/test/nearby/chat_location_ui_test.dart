import 'package:ditmesh/l10n/generated/s.dart';
import 'package:ditmesh/ui/chat/location_message_bubble.dart';
import 'package:ditmesh_chat_api/ditmesh_chat_api.dart';
import 'package:ditmesh_chat_api/testing.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

ChatMessage locationMessage({
  String? text,
  bool isMine = false,
  MessageStatus status = MessageStatus.received,
}) => ChatMessage(
  id: 'location',
  conversationId: 'c2c_peer',
  senderId: 'peer',
  senderName: 'Station',
  text:
      text ??
      const ChatLocation(
        latitude: 39.9042,
        longitude: 116.4074,
        description: 'Station',
      ).encode(),
  timestamp: DateTime(2026, 11, 12, 12, 30),
  status: status,
  isMine: isMine,
);

void main() {
  Future<void> pump(
    WidgetTester tester,
    Widget child, {
    Locale locale = const Locale('en'),
    double scale = 1,
  }) async {
    await tester.pumpWidget(
      MaterialApp(
        locale: locale,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(
            context,
          ).copyWith(textScaler: TextScaler.linear(scale)),
          child: child!,
        ),
        localizationsDelegates: S.localizationsDelegates,
        supportedLocales: S.supportedLocales,
        home: Scaffold(body: SingleChildScrollView(child: child)),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets(
    'received position is a snapshot card with coordinates and locator',
    (tester) async {
      await pump(tester, LocationMessageBubble(message: locationMessage()));
      expect(find.text('39.90420, 116.40740'), findsOneWidget);
      expect(
        find.byKey(const Key('location_bubble_open_maps')),
        findsOneWidget,
      );
      expect(find.textContaining('__location__'), findsNothing);
      expect(find.textContaining('OM89'), findsOneWidget);
      expect(
        find.text(lookupS(const Locale('en')).chatLocationSnapshotType),
        findsOneWidget,
      );
      expect(find.byIcon(Icons.play_arrow), findsNothing);
    },
  );

  testWidgets('a snapshot separates its sharing time from its type', (
    tester,
  ) async {
    await pump(
      tester,
      LocationMessageBubble(message: locationMessage()),
      locale: const Locale('zh'),
    );
    expect(find.textContaining('12:30 分享'), findsOneWidget);
    expect(find.text('单次位置，不会实时更新'), findsOneWidget);
    expect(find.textContaining('· 单次位置'), findsNothing);
  });

  testWidgets(
    'only explicit map action launches and handles provider failure',
    (tester) async {
      final launched = <Uri>[];
      await pump(
        tester,
        LocationMessageBubble(
          message: locationMessage(),
          launcher: (uri) async {
            launched.add(uri);
            return false;
          },
        ),
      );
      expect(launched, isEmpty);
      await tester.tap(find.byKey(const Key('location_bubble_open_maps')));
      await tester.pumpAndSettle();
      expect(launched, isEmpty);
      await tester.tap(find.byKey(const Key('location_bubble_confirm_maps')));
      await tester.pumpAndSettle();
      expect(launched, isNotEmpty);
      expect(launched.last.host, 'www.openstreetmap.org');
      expect(
        find.text('Could not open a map for this location.'),
        findsOneWidget,
      );
    },
  );

  testWidgets(
    'the snapshot preview opens maps on tap and keyboard activation',
    (tester) async {
      final launched = <Uri>[];
      await pump(
        tester,
        LocationMessageBubble(
          message: locationMessage(),
          launcher: (uri) async {
            launched.add(uri);
            return true;
          },
        ),
      );
      final confirm = find.byKey(const Key('location_bubble_confirm_maps'));
      final disclosure = find.text(
        lookupS(const Locale('en')).chatLocationMapsConfirm,
      );

      await tester.tap(find.text('39.90420, 116.40740'));
      await tester.pumpAndSettle();
      expect(disclosure, findsOneWidget);
      expect(launched, isEmpty);
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      expect(launched, isEmpty);

      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pumpAndSettle();
      expect(disclosure, findsOneWidget);
      expect(launched, isEmpty);
      await tester.tap(confirm);
      await tester.pumpAndSettle();
      expect(launched, hasLength(1));
    },
  );

  testWidgets('a still-mounted bubble cannot launch an old account location', (
    tester,
  ) async {
    final identity = FakeIdentityService(connectDelay: Duration.zero);
    await identity.create(displayName: 'Old identity');
    addTearDown(identity.dispose);
    final launched = <Uri>[];

    await pump(
      tester,
      Provider<IdentityService>.value(
        value: identity,
        child: LocationMessageBubble(
          message: locationMessage(),
          launcher: (uri) async {
            launched.add(uri);
            return true;
          },
        ),
      ),
    );
    await tester.tap(find.text('39.90420, 116.40740'));
    await tester.pumpAndSettle();
    await identity.deleteIdentity();
    await identity.create(displayName: 'New identity');
    await tester.pump();
    await tester.tap(find.byKey(const Key('location_bubble_confirm_maps')));
    await tester.pumpAndSettle();
    expect(launched, isEmpty);
  });

  testWidgets('losing group member scope cancels an open map confirmation', (
    tester,
  ) async {
    var current = true;
    final launched = <Uri>[];
    await pump(
      tester,
      LocationMessageBubble(
        message: locationMessage(),
        isCurrent: () => current,
        launcher: (uri) async {
          launched.add(uri);
          return true;
        },
      ),
    );
    await tester.tap(find.byKey(const Key('location_bubble_open_maps')));
    await tester.pumpAndSettle();
    current = false;
    await tester.tap(find.byKey(const Key('location_bubble_confirm_maps')));
    await tester.pumpAndSettle();
    expect(launched, isEmpty);
  });

  testWidgets('malformed position has no map/copy actions or raw payload', (
    tester,
  ) async {
    await pump(
      tester,
      LocationMessageBubble(
        message: locationMessage(
          text: '__location__:{"latitude":91,"longitude":0}',
        ),
      ),
    );
    expect(find.text('This location message is invalid.'), findsOneWidget);
    expect(find.byKey(const Key('location_bubble_open_maps')), findsNothing);
    expect(find.textContaining('latitude'), findsNothing);
  });

  testWidgets('outgoing position shows the queue status only while pending', (
    tester,
  ) async {
    final pending = locationMessage(
      isMine: true,
      status: MessageStatus.pending,
    );
    await pump(tester, LocationMessageBubble(message: pending));
    final label = lookupS(const Locale('en')).messageStatusPending;
    expect(find.text(label), findsOneWidget);

    await pump(
      tester,
      LocationMessageBubble(
        message: pending.copyWith(status: MessageStatus.failed),
      ),
    );
    expect(find.text(label), findsNothing);
  });
  for (final locale in S.supportedLocales) {
    testWidgets(
      'location card fits a narrow phone with large text in $locale',
      (tester) async {
        tester.view.physicalSize = const Size(360, 800);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);
        await pump(
          tester,
          LocationMessageBubble(message: locationMessage()),
          locale: locale,
          scale: 2,
        );
        expect(tester.takeException(), isNull);
        expect(
          find.byKey(const Key('location_bubble_open_maps')),
          findsOneWidget,
        );
      },
    );
  }
}
