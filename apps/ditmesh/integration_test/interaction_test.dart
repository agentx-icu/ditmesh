// Real input on the real platform: the app's own `main()` driven by pointer
// and hardware-keyboard events the way an operator keys, plus the flows a
// first-time user goes through after onboarding (a group, the appearance
// settings, deleting the identity). app_launch_test covers the first walk
// through the tabs; this file covers what only a real device proves: real
// pointer timing on the straight key against the wall clock, the platform's
// key events, the plugins behind the sidetone and the settings file.
//
//   flutter test integration_test/interaction_test.dart -d <device> \
//       --dart-define=DITMESH_FAKE_BACKEND=true
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:ditmesh/l10n/generated/s.dart';
import 'package:ditmesh/ui/account/welcome_page.dart';
import 'package:ditmesh/ui/appearance/appearance_page.dart';
import 'package:ditmesh/ui/chat/conversation_screen.dart';
import 'package:ditmesh/ui/chat/message_bubble.dart';
import 'package:ditmesh/ui/shell/app_shell.dart';
import 'package:morse_io/morse_io.dart';

import 'support/isolated_launch.dart';
import 'support/scene_walk.dart';
import 'support/shot_harness.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testLaunch('keying by touch and keyboard, a group, dark mode, delete', (
    tester,
    support,
  ) async {
    S s() => S.of(tester.element(find.byType(Scaffold).first));

    await _onboard(tester, s);
    await expectIsolatedIdentityStorage(tester, support);

    // 1. Note to self, keyed on the on-screen straight key with real
    //    pointer timing: one long press is a dah, a dah alone is T.
    await selectTab(tester, ShellTab.chat);
    await openContacts(tester);
    await tapHittable(
      tester,
      find.byKey(const ValueKey<String>('contacts_self')),
      'me row',
    );
    expect(find.byType(ConversationScreen), findsOneWidget);
    final straightKey = find.byType(StraightKeyButton);
    expect(straightKey, findsOneWidget, reason: 'straight key by default');
    await tester.ensureVisible(straightKey);
    await tester.pump();
    expect(_draft(tester), isEmpty);
    final gesture = await tester.startGesture(tester.getCenter(straightKey));
    await _realWait(tester, const Duration(milliseconds: 600));
    await gesture.up();
    await _expectKeyedWord(tester, before: '', expected: 'T', gesture: 'touch');

    // The same key from the hardware keyboard (Space, the default binding):
    // a second long press gives another T.
    final afterTouch = _draft(tester);
    await tester.sendKeyDownEvent(LogicalKeyboardKey.space);
    await _realWait(tester, const Duration(milliseconds: 600));
    await tester.sendKeyUpEvent(LogicalKeyboardKey.space);
    await _expectKeyedWord(
      tester,
      before: afterTouch,
      expected: 'TT',
      gesture: 'Space',
    );
    await tapTooltip(tester, s().chatSend);
    expect(
      find.byWidgetPredicate(
        (w) => w is MessageBubble && _normalizedKeying(w.message.text) == 'TT',
      ),
      findsOneWidget,
      reason: 'the two keyed Ts were sent',
    );
    expect(_draft(tester), isEmpty);
    await popIfCan(tester);

    // 2. A group: create it, open it, send a line.
    await selectTab(tester, ShellTab.groups);
    await tapTooltip(tester, s().chatCreateGroup);
    await tester.enterText(
      find.descendant(
        of: find.byType(BottomSheet),
        matching: find.byType(TextFormField),
      ),
      'NETS',
    );
    await settle(tester);
    await tapText(tester, s().chatCreate);
    if (find.byType(ConversationScreen).evaluate().isEmpty) {
      await tapHittable(tester, find.text('NETS').last, 'group row');
    }
    expect(find.byType(ConversationScreen), findsOneWidget);
    _setDraft(tester, 'QST NETS');
    await tester.pump();
    await tapTooltip(tester, s().chatSend);
    expect(
      find.byWidgetPredicate(
        (w) => w is MessageBubble && w.message.text == 'QST NETS',
      ),
      findsOneWidget,
    );
    await popIfCan(tester);

    // 3. Appearance: dark mode applies to the whole app, then back.
    await selectTab(tester, ShellTab.me);
    await tapText(tester, s().appearanceTitle);
    expect(find.byType(AppearancePage), findsOneWidget);
    await tapHittable(
      tester,
      find.byKey(const ValueKey('mode-dark')),
      'dark mode',
    );
    await tapHittable(
      tester,
      find.byKey(const ValueKey('appearance-apply')),
      'apply',
    );
    expect(
      Theme.of(tester.element(find.byType(AppearancePage))).brightness,
      Brightness.dark,
    );
    // The "applied" SnackBar sits over the controls on a phone.
    ScaffoldMessenger.of(
      tester.element(find.byType(AppearancePage)),
    ).clearSnackBars();
    await settle(tester);
    await tapHittable(
      tester,
      find.byKey(const ValueKey('mode-system')),
      'system mode',
    );
    await tapHittable(
      tester,
      find.byKey(const ValueKey('appearance-apply')),
      'apply',
    );
    await popIfCan(tester);

    // 4. Delete the identity: back to the welcome page, nothing left.
    await selectTab(tester, ShellTab.me);
    await tapText(tester, s().accountDeleteIdentity);
    await tester.enterText(
      find.descendant(
        of: find.byType(AlertDialog),
        matching: find.byType(TextField),
      ),
      s().accountDeleteConfirmWord,
    );
    await settle(tester);
    await tapText(tester, s().accountDeleteButton);
    await settle(tester, extra: const Duration(milliseconds: 500));
    expect(find.byType(AppShell), findsNothing);
    expect(find.byType(WelcomePage), findsOneWidget);
    expect(find.text(s().accountCreateIdentity), findsOneWidget);
  });
}

/// First-run consent → welcome → create → acknowledge the backup reminder.
Future<void> _onboard(WidgetTester tester, S Function() s) async {
  await acceptStartupConsents(tester);
  await tapText(tester, s().accountCreateIdentity);
  await tester.enterText(find.byType(TextField).first, 'Kim');
  await tapText(tester, s().accountCreateButton);
  await tapHittable(
    tester,
    find.byType(CheckboxListTile),
    'backup acknowledged',
  );
  await tapText(tester, s().accountBackupContinue);
  expect(find.byType(AppShell), findsOneWidget);
}

/// Lets [d] pass on the wall clock while frames keep being produced (the
/// keyer and decoder run on real timers and the system clock).
Future<void> _realWait(WidgetTester tester, Duration d) async {
  final end = DateTime.now().add(d);
  while (DateTime.now().isBefore(end)) {
    await tester.pump(const Duration(milliseconds: 20));
  }
}

TextField _draftField(WidgetTester tester) => tester.widget<TextField>(
  find
      .descendant(
        of: find.byType(ConversationScreen),
        matching: find.byType(TextField),
      )
      .last,
);

String _draft(WidgetTester tester) => _draftField(tester).controller!.text;

void _setDraft(WidgetTester tester, String text) =>
    _draftField(tester).controller!.value = TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );

String _normalizedKeying(String text) => text.replaceAll(RegExp(r'\s+'), '');

Future<void> _expectKeyedWord(
  WidgetTester tester, {
  required String before,
  required String expected,
  required String gesture,
}) async {
  // A word gap settles each gesture before the next one can contribute text.
  final end = DateTime.now().add(const Duration(seconds: 5));
  while (true) {
    final draft = _draft(tester);
    if (draft != before && draft.endsWith(' ')) {
      expect(_normalizedKeying(draft), expected, reason: 'decoded by $gesture');
      return;
    }
    if (DateTime.now().isAfter(end)) {
      fail('$gesture: no completed word, draft is "$draft"');
    }
    await _realWait(tester, const Duration(milliseconds: 100));
  }
}
