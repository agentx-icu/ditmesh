import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ditmesh/ui/chat/conversation_screen.dart';
import 'package:ditmesh/ui/chat/conversation_target.dart';
import 'package:ditmesh/ui/pages/groups_page.dart';
import 'package:ditmesh/ui/groups/join_group_sheet.dart';
import 'package:ditmesh_chat_api/ditmesh_chat_api.dart';

import 'test_support.dart';

void main() {
  for (final locale in const [Locale('en'), Locale('de')]) {
    for (final scale in [2.0, 3.0]) {
      testWidgets(
        'group actions scroll at 320 px in ${locale.languageCode} at ${scale}x',
        (tester) async {
          await pumpChat(
            tester,
            (_) => const Scaffold(
              body: GroupsPage(),
              bottomNavigationBar: SizedBox(height: 128),
            ),
            size: const Size(320, 568),
            locale: locale,
            textScaler: TextScaler.linear(scale),
          );
          final strings = S.of(tester.element(find.byType(GroupsPage)));
          expect(tester.takeException(), isNull);
          final join = find.byTooltip(strings.chatJoinGroup);
          await tester.ensureVisible(join);
          await tester.tap(join);
          await tester.pumpAndSettle();
          await tester.scrollUntilVisible(find.byType(JoinGroupForm), 140);
          final form = find.byType(TextFormField).first;
          await tester.ensureVisible(form);
          await tester.pumpAndSettle();
          expect(form.hitTestable(), findsOneWidget);
          expect(tester.takeException(), isNull);
        },
      );
    }
  }

  testWidgets('the Chinese join form uses the localized group ID term', (
    tester,
  ) async {
    await pumpChat(
      tester,
      (_) => const GroupsPage(),
      locale: const Locale('zh'),
    );
    final zh = S.of(tester.element(find.byType(GroupsPage)));
    await tester.tap(find.byTooltip(zh.chatJoinGroup));
    await tester.pumpAndSettle();

    expect(find.text('群聊 ID（64 位十六进制字符）'), findsOneWidget);
    await tester.enterText(find.byType(TextFormField).first, 'abc');
    await tester.pump();
    expect(find.text('群聊 ID 必须正好是 64 位十六进制字符'), findsOneWidget);
  });

  testWidgets('create group flow: NGC by default, opens the conversation', (
    tester,
  ) async {
    final ChatHarness h = await pumpChat(
      tester,
      (_) => const GroupsPage(),
      size: kPhone,
    );
    expect(find.text(s.chatNoGroups), findsOneWidget);
    expect(find.text(s.chatCreateGroup), findsOneWidget);
    expect(find.text(s.chatJoinGroup), findsOneWidget);

    await tester.tap(find.byTooltip(s.chatCreateGroup));
    await tester.pumpAndSettle();
    // Advanced toggle is collapsed by default.
    expect(find.text(s.chatLegacyConference), findsNothing);
    await tester.tap(find.text(s.chatAdvanced));
    await tester.pumpAndSettle();
    expect(find.text(s.chatLegacyConference), findsOneWidget);

    await tester.tap(find.text(s.chatCreate));
    await tester.pumpAndSettle();
    expect(find.text(s.chatGroupNameRequired), findsOneWidget);

    await tester.enterText(find.byType(TextFormField), 'Net 40m');
    await tester.tap(find.text(s.chatCreate));
    await tester.pumpAndSettle();

    final Group g = h.service.groups.single;
    expect(g.name, 'Net 40m');
    expect(g.kind, GroupKind.group);
    expect(g.chatId, hasLength(64));
    // Phone: the group conversation was pushed.
    expect(find.byType(ConversationScreen), findsOneWidget);
    expect(find.text(s.chatConferenceNote), findsNothing);
    expect(find.text(s.chatMemberCount(1)), findsOneWidget);
  });

  testWidgets('legacy conference shows the metadata note', (tester) async {
    await pumpChat(tester, (h) {
      final Group g = h.service.addFakeGroup(
        const Group(id: 'tox_9', name: 'Old net', kind: GroupKind.conference),
      );
      return ConversationScreen(target: ConversationTarget.fromGroup(g));
    });
    expect(find.text(s.chatConferenceNote), findsOneWidget);
    expect(find.textContaining(s.chatConferenceBadge), findsOneWidget);
  });

  testWidgets('long group ID stays visible after typing on a 402 dp phone', (
    tester,
  ) async {
    await pumpChat(
      tester,
      (_) => const GroupsPage(),
      size: const Size(402, 874),
    );
    await tester.tap(find.byTooltip(s.chatJoinGroup));
    await tester.pumpAndSettle();
    final field = find.byType(TextFormField).first;
    final editable = find.descendant(
      of: field,
      matching: find.byType(EditableText),
    );
    final id = '0123456789abcdef' * 4;
    await tester.enterText(field, id);
    await tester.pump();
    final input = tester.widget<EditableText>(editable);
    final render = tester.state<EditableTextState>(editable).renderEditable;
    expect(input.controller.text, id);
    final start = render.getLocalRectForCaret(const TextPosition(offset: 0));
    final end = render.getLocalRectForCaret(TextPosition(offset: id.length));
    expect(
      start.top,
      greaterThanOrEqualTo(0),
      reason: 'the prefix stays above the first line',
    );
    expect(
      end.bottom,
      lessThanOrEqualTo(render.size.height),
      reason: 'the suffix also fits',
    );
  });

  testWidgets('join by chat id validates then joins', (tester) async {
    final ChatHarness h = await pumpChat(
      tester,
      (_) => const GroupsPage(),
      size: kPhone,
    );
    await tester.tap(find.byTooltip(s.chatJoinGroup));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextFormField).first, 'abc');
    await tester.pump();
    expect(find.text(s.chatChatIdInvalid), findsOneWidget);
    expect(
      tester
          .widget<FilledButton>(find.widgetWithText(FilledButton, s.chatJoin))
          .onPressed,
      isNull,
    );
    await tester.pumpAndSettle();
    expect(h.service.groups, isEmpty);

    await tester.enterText(find.byType(TextFormField).first, 'c' * 64);
    await tester.pump();
    await tester.tap(find.text(s.chatJoin));
    await tester.pumpAndSettle();
    expect(h.service.groups.single.chatId, 'C' * 64);
    expect(find.text(s.chatJoinRequested), findsOneWidget);
    expect(find.text('Group CCCCCCCC'), findsOneWidget);
  });

  testWidgets('invites inbox accepts an invite and lists the group', (
    tester,
  ) async {
    final ChatHarness h = await pumpChat(tester, (h) {
      h.service.receiveGroupInvite(fromPublicKey: kPeerKey, groupName: 'DX');
      return const GroupsPage();
    });
    expect(find.text('DX'), findsOneWidget);
    expect(find.text(s.chatGroupInvitesCount(1)), findsOneWidget);
    expect(
      find.textContaining(s.chatInvitedByName('AAAAAAAAAAAA…')),
      findsOneWidget,
    );
    await tester.tap(find.byTooltip(s.chatAccept));
    await tester.pumpAndSettle();
    expect(h.service.groupInvites, isEmpty);
    expect(h.service.groups.single.name, 'DX');
    expect(find.text('DX'), findsOneWidget);
    expect(find.text(s.chatGroupInvitesCount(1)), findsNothing);
  });

  testWidgets('leave from the conversation menu pops and removes the group', (
    tester,
  ) async {
    final ChatHarness h = await pumpChat(tester, (h) {
      h.service.addFakeGroup(
        const Group(id: 'tox_1', name: 'Net', kind: GroupKind.group),
      );
      return const GroupsPage();
    }, size: kPhone);
    await tester.tap(find.text('Net'));
    await tester.pumpAndSettle();
    expect(find.byType(ConversationScreen), findsOneWidget);

    await tester.tap(find.byType(PopupMenuButton<String>).last);
    await tester.pumpAndSettle();
    await tester.tap(find.text(s.chatLeaveGroup));
    await tester.pumpAndSettle();
    await tester.tap(find.text(s.chatLeave));
    await tester.pumpAndSettle();

    expect(h.service.groups, isEmpty);
    expect(find.byType(ConversationScreen), findsNothing);
    expect(find.text(s.chatNoGroups), findsOneWidget);
  });

  testWidgets('group messages show the sender and send as sent', (
    tester,
  ) async {
    await pumpChat(tester, (h) {
      final Group g = h.service.addFakeGroup(
        const Group(id: 'tox_1', name: 'Net', kind: GroupKind.group),
      );
      h.service.receiveMessage(
        'group_${g.id}',
        'CQ NET',
        senderId: kPeerKey,
        senderName: 'Ann',
      );
      return ConversationScreen(target: ConversationTarget.fromGroup(g));
    });
    expect(find.text('Ann'), findsOneWidget);
    await keyIn(tester, 'K');
    await tester.pump();
    await tester.tap(find.byTooltip(s.chatSend));
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.check), findsOneWidget);
  });
}
