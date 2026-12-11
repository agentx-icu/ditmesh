// Real launch + click-through smoke: runs the app's own `main()` on the real
// platform (desktop shell, notifications, settings file included) and walks
// the product the way a first-time user does. This is the top of the test
// pyramid; `test/` covers the same screens hermetically.
//
// Requires `--dart-define=DITMESH_FAKE_BACKEND=true`. The in-memory identity
// and a fresh support directory make this an onboarding run every time.
//
//   flutter test integration_test/app_launch_test.dart -d macos \
//       --dart-define=DITMESH_FAKE_BACKEND=true
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:ditmesh/l10n/generated/s.dart';
import 'package:ditmesh/ui/chat/conversation_screen.dart';
import 'package:ditmesh/ui/chat/message_bubble.dart';
import 'package:ditmesh/ui/contacts/add_friend_sheet.dart';
import 'package:ditmesh/ui/groups/create_group_sheet.dart';
import 'package:ditmesh/ui/reference/morse_pattern_text.dart';
import 'package:ditmesh/ui/reference/text_to_morse_view.dart';
import 'package:ditmesh/ui/reference/translator_screen.dart';
import 'package:ditmesh/ui/shell/app_shell.dart';
import 'package:ditmesh_chat_api/ditmesh_chat_api.dart';
import 'package:ditmesh_chat_api/testing.dart';
import 'package:provider/provider.dart';

import 'support/device_probe.dart';
import 'support/isolated_launch.dart';
import 'support/scene_walk.dart';
import 'support/shot_harness.dart';

/// A syntactically valid Tox ID that is not the hero's own.
final String kFriendToxId = '${'AB' * 32}${'0' * 12}';

/// The friend's public key: the first 64 hex digits of [kFriendToxId].
final String kFriendPublicKey = kFriendToxId.substring(0, 64);

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testLaunch('cold start: identity setup, four tabs, Morse chat, translator', (
    tester,
    support,
  ) async {
    // Strings in the locale resolved from the device.
    S s() => S.of(tester.element(find.byType(Scaffold).first));

    // Onboarding
    await acceptStartupConsents(tester);
    expect(find.text(s().accountCreateIdentity), findsOneWidget);
    await tapText(tester, s().accountCreateIdentity);
    await tester.enterText(find.byType(TextField).first, 'Ann');
    await tapText(tester, s().accountCreateButton);
    expect(find.text(s().accountBackupContinue), findsOneWidget);
    // On a small phone the checkbox sits below the fold.
    await tapHittable(
      tester,
      find.byType(CheckboxListTile),
      'backup acknowledged',
    );
    await tapText(tester, s().accountBackupContinue);
    expect(find.byType(AppShell), findsOneWidget);
    await expectIsolatedIdentityStorage(tester, support);

    // Chat is the initial destination on every platform.
    expect(find.byIcon(Icons.school_outlined), findsNothing);

    // Chat: the default "me" contact is a local notes conversation.
    await selectTab(tester, ShellTab.chat);
    await openContacts(tester);
    await tapHittable(
      tester,
      find.byKey(const ValueKey<String>('contacts_self')),
      'me row',
    );
    expect(find.byType(ConversationScreen), findsOneWidget);
    expect(find.text(s().chatSelfLocalOnly), findsOneWidget);
    await keyIntoComposer(tester, 'NOTE TO SELF');
    await settle(tester);
    await tapTooltip(tester, s().chatSend);
    expect(
      find.descendant(
        of: find.byType(MessageBubble),
        matching: find.text('NOTE TO SELF'),
      ),
      findsOneWidget,
    );
    expect(find.byIcon(Icons.schedule), findsNothing); // never queued
    await popIfCan(tester);

    // Chat: add a friend by Tox ID, open the conversation, send a line.
    await openContacts(tester);
    await tapTooltip(tester, s().chatAddFriend);
    await tester.enterText(find.byType(TextField).first, kFriendToxId);
    await settle(tester);
    await tapText(tester, s().chatSendRequest);
    // The sheet closes and the fake adds the friend immediately (offline).
    // Open the conversation from the friend's row by its stable key, so the
    // typed ID in a still-open sheet can never be what gets tapped.
    expect(find.byType(AddFriendForm), findsNothing);
    await tapHittable(
      tester,
      find.byKey(ValueKey<String>('friend_$kFriendPublicKey')),
      'friend row',
    );
    final conversation = find.byType(ConversationScreen);
    expect(conversation, findsOneWidget);
    final conversationId = 'c2c_$kFriendPublicKey';
    expect(
      tester.widget<ConversationScreen>(conversation).target.id,
      conversationId,
    );
    final chat =
        tester.element(conversation).read<ChatService>() as FakeChatService;
    expect(
      chat.friends.singleWhere((f) => f.publicKey == kFriendPublicKey).online,
      isFalse,
    );
    // The "request sent" SnackBar sits over the send button for 4 s; clear
    // it so the tap lands on the button and not on the toast.
    ScaffoldMessenger.of(tester.element(conversation)).clearSnackBars();
    await settle(tester);
    await keyIntoComposer(tester, 'CQ CQ DE ANN');
    await settle(tester);
    await tapTooltip(tester, s().chatSend);

    final bubble = find.descendant(
      of: conversation,
      matching: find.byType(MessageBubble),
    );
    expect(bubble, findsOneWidget);
    expect(
      find.descendant(of: bubble, matching: find.text('CQ CQ DE ANN')),
      findsOneWidget,
    );
    final queued = tester.widget<MessageBubble>(bubble).message;
    expect(queued.status, MessageStatus.pending);
    expect(
      find.descendant(of: bubble, matching: find.byIcon(Icons.schedule)),
      findsOneWidget,
    );
    expect(
      chat.pendingOutbox(conversationId: conversationId),
      PendingOutboxSummary(count: 1, oldest: queued.timestamp),
    );
    expect(
      tester.widget<TextField>(find.byType(TextField).last).controller?.text,
      isEmpty,
    );

    chat.setFriendOnline(kFriendPublicKey, true);
    await settle(tester);
    final sent = tester.widget<MessageBubble>(bubble).message;
    expect(sent.id, queued.id);
    expect(sent.status, MessageStatus.sent);
    expect(
      find.descendant(of: bubble, matching: find.byIcon(Icons.check)),
      findsOneWidget,
    );
    expect(
      chat.pendingOutbox(conversationId: conversationId),
      PendingOutboxSummary.empty,
    );

    // Opening the same peer is idempotent. A different peer must replace it
    // so subsequent device probe commands act on the requested conversation.
    final probe = DeviceProbe(tester);
    final otherPeer = 'CD' * 32;
    // Keep the other peer outside the first viewport on both the compact
    // layout and the desktop layout with separate requests and friends lists.
    for (var i = 0; i < 48; i++) {
      chat.addFakeFriend(
        Friend(
          publicKey: i.toRadixString(16).toUpperCase().padLeft(64, 'F'),
          displayName: 'A contact $i',
        ),
      );
    }
    await chat.addFriend('$otherPeer${'0' * 12}');
    chat.receiveFriendRequest('DC' * 32);
    expect(await probe.execute('open', [kFriendPublicKey]), 'already open');
    expect(await probe.execute('open', [otherPeer]), 'opened');
    expect(
      tester.widget<ConversationScreen>(conversation).target.peerId,
      otherPeer,
    );
    expect(await probe.execute('open', [otherPeer]), 'already open');
    await popIfCan(tester);

    // Both the compact labeled button and the desktop toolbar open creation.
    await selectTab(tester, ShellTab.groups);
    await tapTooltip(tester, s().chatCreateGroup);
    expect(find.byType(CreateGroupForm), findsOneWidget);
    await popIfCan(tester);

    // Reference: translator encodes SOS.
    await selectTab(tester, ShellTab.reference);
    await tapTooltip(tester, s().referenceTranslatorTitle);
    expect(find.byType(TranslatorScreen), findsOneWidget);
    await tester.enterText(find.byKey(TextToMorseView.inputKey), 'SOS');
    await settle(tester);
    expect(
      find.bySemanticsLabel(displayMorsePattern('... --- ...')),
      findsOneWidget,
    );
    await popIfCan(tester);

    // Reference: the radio tools calculate on the real platform.
    await walkRadioTools(tester, s());

    // Me: identity card and the backend label.
    await selectTab(tester, ShellTab.me);
    expect(find.text('Ann'), findsWidgets);
    expect(find.textContaining('fake'), findsOneWidget);
  });
}

/// The chat composer is keyed, not typed, and its draft field is read-only:
/// put [text] in it the way decoded keying does.
Future<void> keyIntoComposer(WidgetTester tester, String text) async {
  tester
      .widget<TextField>(find.byType(TextField).last)
      .controller!
      .value = TextEditingValue(
    text: text,
    selection: TextSelection.collapsed(offset: text.length),
  );
  await tester.pump();
}
