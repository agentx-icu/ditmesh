import 'package:ditmesh/i18n/key_value_store.dart';
import 'package:ditmesh/l10n/generated/s.dart';
import 'package:ditmesh/nearby/chat_location_controller.dart';
import 'package:ditmesh/nearby/nearby_controller.dart';
import 'package:ditmesh/ui/chat/conversation_location_actions.dart';
import 'package:ditmesh/ui/chat/conversation_target.dart';
import 'package:ditmesh/ui/chat/location_message_bubble.dart';
import 'package:ditmesh/ui/chat/member_location_map.dart';
import 'package:ditmesh_chat_api/ditmesh_chat_api.dart';
import 'package:ditmesh_chat_api/testing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'nearby_controller_test.dart' show DeviceLocation;
import 'test_live_location_gateway.dart';

void main() {
  late FakeIdentityService identity;
  late FakeChatService chat;
  late NearbyController controller;
  late DeviceLocation location;
  const peer =
      'BBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBB';
  const target = ConversationTarget(
    id: 'c2c_$peer',
    title: 'Bob',
    kind: ConversationKind.c2c,
  );

  const groupTarget = ConversationTarget(
    id: 'group_1',
    title: 'Field team',
    kind: ConversationKind.group,
  );
  const member =
      'CCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCC';
  const nonmember =
      'DDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDD';

  Future<void> pump(
    WidgetTester tester, {
    ConversationTarget opened = target,
    TestLocationGateway? gateway,
  }) async {
    identity = FakeIdentityService(connectDelay: Duration.zero);
    await identity.create(displayName: 'Alice');
    chat = FakeChatService(identity: identity)
      ..addFakeFriend(
        const Friend(publicKey: peer, displayName: 'Bob', online: true),
      );
    chat.addFakeGroup(
      const Group(id: '1', name: 'Field team', kind: GroupKind.group),
      members: const [
        GroupMember(publicKey: member, displayName: 'Group member'),
      ],
    );
    await identity.connect();
    location = DeviceLocation();
    controller = NearbyController(
      identity: identity,
      chat: chat,
      store: InMemoryKeyValueStore(),
      location: location,
    );
    final live = gateway == null
        ? null
        : ChatLocationController(
            chat: chat,
            identity: identity,
            nearby: controller,
            provider: gateway,
          );
    addTearDown(() async {
      live?.dispose();
      controller.dispose();
      await chat.dispose();
      await identity.dispose();
    });
    await controller.setLocationEnabled(true);
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          Provider<IdentityService>.value(value: identity),
          Provider<ChatService>.value(value: chat),
          ChangeNotifierProvider<NearbyController>.value(value: controller),
          if (live != null)
            ChangeNotifierProvider<ChatLocationController>.value(value: live),
        ],
        child: MaterialApp(
          locale: const Locale('en'),
          localizationsDelegates: S.localizationsDelegates,
          supportedLocales: S.supportedLocales,
          home: Scaffold(
            body: Builder(
              builder: (context) => Column(
                children: [
                  TextButton(
                    onPressed: () => ConversationLocationActions.share(
                      context,
                      service: chat,
                      target: opened,
                    ),
                    child: const Text('share'),
                  ),
                  TextButton(
                    onPressed: () => ConversationLocationActions.view(
                      context,
                      service: chat,
                      target: opened,
                    ),
                    child: const Text('view'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets(
    'cancel preview sends nothing; explicit confirmation sends one snapshot',
    (tester) async {
      await pump(tester);
      await tester.tap(find.text('share'));
      await tester.pumpAndSettle();
      expect(find.byType(AlertDialog), findsOneWidget);
      expect(await chat.loadHistory(target.id), isEmpty);
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      expect(await chat.loadHistory(target.id), isEmpty);
      await tester.tap(find.text('share'));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('chat-location-share-confirm')));
      await tester.pumpAndSettle();
      final rows = await chat.loadHistory(target.id);
      expect(rows, hasLength(1));
      expect(rows.single.status, MessageStatus.sent);
      expect(
        find.text(lookupS(const Locale('en')).chatLocationSent),
        findsOneWidget,
      );
      expect(rows.single.location!.latitude, 39.9);
      expect(rows.single.location!.longitude, 116.4);
    },
  );

  testWidgets('sharing a queued position does not report it was sent', (
    tester,
  ) async {
    await pump(tester);
    chat.setFriendOnline(peer, false);
    await tester.tap(find.text('share'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('chat-location-share-confirm')));
    await tester.pumpAndSettle();

    final row = (await chat.loadHistory(target.id)).single;
    expect(row.status, MessageStatus.pending);
    expect(
      find.text(lookupS(const Locale('en')).chatLocationSent),
      findsNothing,
    );
  });

  testWidgets('disabling location while confirming prevents disclosure', (
    tester,
  ) async {
    await pump(tester);
    await tester.tap(find.text('share'));
    await tester.pumpAndSettle();
    await controller.setLocationEnabled(false);
    await tester.tap(find.byKey(const Key('chat-location-share-confirm')));
    await tester.pumpAndSettle();
    expect(await chat.loadHistory(target.id), isEmpty);
    expect(
      find.text('Turn on Location in settings to use your current position.'),
      findsOneWidget,
    );
  });

  testWidgets('changing identities while confirming prevents disclosure', (
    tester,
  ) async {
    await pump(tester);
    await tester.tap(find.text('share'));
    await tester.pumpAndSettle();
    await identity.deleteIdentity();
    await identity.create(displayName: 'Other');
    chat.addFakeGroup(
      const Group(id: '1', name: 'Field team', kind: GroupKind.group),
      members: const [
        GroupMember(publicKey: member, displayName: 'Group member'),
      ],
    );
    await identity.connect();
    await tester.pump();
    await tester.tap(find.byKey(const Key('chat-location-share-confirm')));
    await tester.pumpAndSettle();
    expect(await chat.loadHistory(target.id), isEmpty);
  });

  testWidgets(
    'group positions include only current members and valid snapshots',
    (tester) async {
      await pump(tester, opened: groupTarget);
      chat.receiveMessage(
        groupTarget.id,
        const ChatLocation(latitude: 1, longitude: 2).encode(),
        senderId: member,
      );
      chat.receiveMessage(
        groupTarget.id,
        '__location__:{"latitude":91,"longitude":2}',
        senderId: member,
      );
      chat.receiveMessage(
        groupTarget.id,
        const ChatLocation(latitude: 3, longitude: 4).encode(),
        senderId: nonmember,
      );
      await controller.setLocationEnabled(false);
      await tester.tap(find.text('view'));
      await tester.pumpAndSettle();
      final finder = find.byKey(const Key('chat-member-location-map'));
      expect(finder, findsOneWidget);
      final map = tester.widget<MemberLocationMap>(finder);
      expect(map.points, hasLength(1));
      final point = map.points.single;
      expect(point.id, member);
      expect(point.latitude, 1);
      expect(point.longitude, 2);
      expect(point.live, isFalse);
      expect(find.byType(LocationMessageBubble), findsNothing);
      map.onSelected!(point);
      await tester.pumpAndSettle();
      expect(find.byType(LocationMessageBubble), findsOneWidget);
      await tester.tap(find.byKey(const Key('chat-member-location-list-view')));
      await tester.pumpAndSettle();
      expect(find.text('Group member'), findsOneWidget);
      expect(find.text('1.00000, 2.00000'), findsOneWidget);
      expect(find.text('3.00000, 4.00000'), findsNothing);
      expect(location.reads, 0);
    },
  );

  testWidgets('member map prefers live data and falls back when it expires', (
    tester,
  ) async {
    final gateway = TestLocationGateway(
      roomFor: (id) =>
          id == groupTarget.id ? (id: peer.toLowerCase(), group: true) : null,
      eligiblePeers: (_) => {member.toLowerCase(), nonmember.toLowerCase()},
    );
    await pump(tester, opened: groupTarget, gateway: gateway);
    chat.receiveMessage(
      groupTarget.id,
      const ChatLocation(latitude: 1, longitude: 2).encode(),
      senderId: member,
    );
    await controller.setLocationEnabled(false);
    final originalPrompts = location.prompts;
    await tester.tap(find.text('view'));
    await tester.pumpAndSettle();
    final session = gateway.sessions.single;
    expect(session.view?.group, isTrue);
    final now = DateTime(2026, 12, 3, 9);
    session.publishLocations({
      for (final user in [member, nonmember])
        user.toLowerCase(): (
          fix: (
            latitude: 8.0,
            longitude: 9.0,
            accuracyMeters: 1000.0,
            approximate: true,
            at: now,
          ),
          receivedAt: now,
          precise: false,
        ),
    });
    await tester.pumpAndSettle();

    final finder = find.byKey(const Key('chat-member-location-map'));
    MemberLocationMap map() => tester.widget<MemberLocationMap>(finder);
    final point = map().points.single;
    expect(point.id, member);
    expect(point.latitude, 8);
    expect(point.live, isTrue);
    map().onSelected!(point);
    await tester.pumpAndSettle();
    expect(find.text('8.00, 9.00'), findsOneWidget);
    expect(find.byType(LocationMessageBubble), findsNothing);

    session.publishLocations({});
    await tester.pumpAndSettle();
    expect(map().points.single.latitude, 1);
    expect(map().points.single.live, isFalse);
    expect(find.byType(LocationMessageBubble), findsOneWidget);
    expect(location.prompts, originalPrompts);
    expect(location.reads, 0);
  });

  testWidgets(
    'view uses latest valid received snapshot without reading device location',
    (tester) async {
      await pump(tester);
      chat.receiveMessage(
        target.id,
        const ChatLocation(latitude: 1, longitude: 2).encode(),
      );
      chat.receiveMessage(
        target.id,
        '__location__:{"latitude":91,"longitude":2}',
      );
      await tester.tap(find.text('view'));
      await tester.pumpAndSettle();
      expect(find.byType(LocationMessageBubble), findsOneWidget);
      expect(find.text('1.00000, 2.00000'), findsOneWidget);
      expect(location.reads, 0);
    },
  );
}
