// Drives the real UI from scene to scene and captures each one.
//
// Layout-aware: on a phone the shell has a bottom NavigationBar and
// conversations open as pushed routes; on desktop/tablet a NavigationRail
// and an inline detail pane. Every navigation goes through the same widgets
// a user taps, found by localized text/tooltip or by the app's stable keys.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:morse_core/morse_core.dart';
import 'package:ditmesh/l10n/generated/s.dart';
import 'package:ditmesh/startup/startup_controller.dart';
import 'package:ditmesh/startup/startup_gate.dart';
import 'package:ditmesh/startup/startup_screens.dart';
import 'package:ditmesh/ui/account/backup_wizard_page.dart';
import 'package:ditmesh/ui/account/create_identity_page.dart';
import 'package:ditmesh/ui/account/welcome_page.dart';
import 'package:ditmesh/ui/chat/conversation_list.dart';
import 'package:ditmesh/ui/chat/conversation_screen.dart';
import 'package:ditmesh/ui/chat/message_bubble.dart';
import 'package:ditmesh/ui/contacts/contacts_page.dart';
import 'package:ditmesh/ui/groups/group_list.dart';
import 'package:ditmesh/ui/listen/listen_screen.dart';
import 'package:ditmesh/ui/moderation/terms_gate_page.dart';
import 'package:ditmesh/ui/network/bootstrap_page.dart';
import 'package:ditmesh/ui/pages/me_page.dart';
import 'package:ditmesh/ui/pages/reference_page.dart';
import 'package:ditmesh/ui/reference/morse_pattern_text.dart';
import 'package:ditmesh/ui/reference/reference_screen.dart';
import 'package:ditmesh/ui/reference/text_to_morse_view.dart';
import 'package:ditmesh/ui/reference/translator_screen.dart';
import 'package:ditmesh/ui/shell/app_shell.dart';
import 'package:ditmesh/ui/tools/matching_tool.dart';
import 'package:ditmesh/ui/tools/power_tool.dart';
import 'package:ditmesh/ui/tools/radio_tools_screen.dart';
import 'package:ditmesh_chat_api/ditmesh_chat_api.dart';
import 'package:provider/provider.dart';

import 'seed_data.dart';
import 'shot_harness.dart';

/// Every scene the chat build's run must produce, in capture order.
/// `tool/screenshots/capture.sh` checks the same list.
const List<String> kScenes = <String>[
  'welcome',
  'create_identity',
  'backup_wizard',
  'chat_list',
  'conversation',
  'contacts',
  'groups',
  'group_conversation',
  'reference',
  'translator',
  'listen',
  'me',
  'network_bootstrap',
];

/// Index into [kShellDestinations].
enum ShellTab { chat, groups, reference, me }

Finder _navHost() =>
    find.byWidgetPredicate((w) => w is NavigationRail || w is NavigationBar);

/// Taps a shell destination by its icon (rail labels are hidden on desktop,
/// and the bar label text also appears as the page's app-bar title).
Future<void> selectTab(WidgetTester tester, ShellTab tab) async {
  final d = kShellDestinations[tab.index];
  var finder = find.descendant(of: _navHost(), matching: find.byIcon(d.icon));
  if (finder.evaluate().isEmpty) {
    finder = find.descendant(
      of: _navHost(),
      matching: find.byIcon(d.selectedIcon),
    );
  }
  await tapHittable(tester, finder, 'destination ${tab.name}');
}

Future<void> openContacts(WidgetTester tester) async {
  await tapHittable(
    tester,
    find.byKey(const ValueKey('chat-contacts-open')),
    'contacts button',
  );
  expectScreen(ContactsPage);
}

/// Accepts the consent pages presented by a fresh launch, in display order.
/// A previously accepted consent leaves no page to tap.
Future<void> acceptStartupConsents(WidgetTester tester) async {
  final privacyGate = find.byKey(const ValueKey('android-privacy-startup'));
  final privacyPage = find.descendant(
    of: privacyGate,
    matching: find.byType(Scaffold),
  );
  if (privacyPage.evaluate().isNotEmpty) {
    final s = S.of(tester.element(privacyPage));
    final accept = find.text(s.privacyConsentAccept);
    if (accept.evaluate().isNotEmpty) {
      await tapHittable(tester, accept, 'Android privacy consent');
      await _waitForConsentTransition(tester, privacyGate);
    }
  }

  final termsPage = find.byType(TermsGatePage);
  if (termsPage.evaluate().isNotEmpty) {
    final s = S.of(tester.element(termsPage));
    expect(find.text(s.termsGateRuleZero), findsOneWidget);
    expect(find.byType(WelcomePage), findsNothing);
    await tapHittable(
      tester,
      find.byKey(const ValueKey('terms-agree')),
      'community guidelines consent',
    );
    await _waitForConsentTransition(tester, termsPage);
  }
}

Future<void> _waitForConsentTransition(
  WidgetTester tester,
  Finder previousPage,
) async {
  final splash = find.byType(StartupSplash);
  final clock = tester.binding.clock;
  final deadline = clock.now().add(const Duration(seconds: 10));
  while (previousPage.evaluate().isNotEmpty || splash.evaluate().isNotEmpty) {
    if (clock.now().isAfter(deadline)) {
      fail('consent did not advance past $previousPage');
    }
    await tester.pump(const Duration(milliseconds: 100));
  }
}

/// Taps [finder] after asserting it resolves to exactly one widget that a
/// pointer can actually reach (not covered by a SnackBar, a sheet or an
/// offstage route), then settles. `tester.tap` alone only warns on a miss.
Future<void> tapHittable(
  WidgetTester tester,
  Finder finder,
  String what,
) async {
  expect(finder, findsOneWidget, reason: what);
  await tester.ensureVisible(finder);
  await tester.pump();
  // A soft keyboard still sliding in or out (a real device's IME, not the
  // test text input) resizes the page after the first scroll: scroll again
  // once the layout has settled.
  for (var i = 0; i < 4 && finder.hitTestable().evaluate().isEmpty; i++) {
    await settle(tester);
    await tester.ensureVisible(finder);
    await tester.pump();
  }
  if (finder.hitTestable().evaluate().isEmpty) {
    debugPrint(_hitDiagnostics(tester, finder, what));
  }
  expect(finder.hitTestable(), findsOneWidget, reason: '$what is hittable');
  await tester.tap(finder);
  await settle(tester);
}

/// Taps the widget [finder] names inside a lazily built list (a ListView
/// builds only what is near the viewport, so a row further down does not
/// exist until the list scrolls to it).
Future<void> scrollToAndTap(
  WidgetTester tester,
  Finder finder,
  String what, {
  Finder? scrollable,
}) async {
  if (finder.evaluate().isEmpty) {
    await tester.scrollUntilVisible(
      finder,
      200,
      scrollable: scrollable ?? find.byType(Scrollable).first,
    );
  }
  await tapHittable(tester, finder, what);
}

/// Where [finder] is and what the view looks like, for a failed tap.
String _hitDiagnostics(WidgetTester tester, Finder finder, String what) {
  final view = tester.view;
  final dpr = view.devicePixelRatio;
  final box = finder.evaluate().single.renderObject;
  final rect = box is RenderBox && box.hasSize
      ? box.localToGlobal(Offset.zero) & box.size
      : null;
  return '[tap] $what not hittable: rect=$rect '
      'view=${view.physicalSize / dpr} '
      'insets=${view.viewInsets.bottom / dpr} '
      'padding=${view.padding.top / dpr}/${view.padding.bottom / dpr} '
      'snackbars=${find.byType(SnackBar).evaluate().length} '
      'barriers=${find.byType(ModalBarrier).evaluate().length}';
}

/// Asserts the screen a scene is about to capture is on stage.
void expectScreen(Type screen) {
  expect(find.byType(screen), findsOneWidget, reason: '$screen on screen');
}

/// Asserts a chat bubble carrying [text] is on screen (by message, so it
/// holds in training mode where the text itself is hidden). Only lines in
/// the viewport are built, so check the newest line: the conversation opens
/// scrolled to the bottom.
void expectBubble(String text) {
  expect(
    find.byWidgetPredicate((w) => w is MessageBubble && w.message.text == text),
    findsOneWidget,
    reason: 'bubble "$text"',
  );
}

/// Pops the top route of the root navigator when there is one (a pushed
/// conversation on a phone); a no-op for an inline desktop pane.
Future<void> popIfCan(WidgetTester tester) async {
  final nav = tester.state<NavigatorState>(find.byType(Navigator).first);
  if (nav.canPop()) {
    nav.pop();
    await settle(tester);
  }
}

/// Prints the startup phase/error and every visible string, for the log of
/// a run that did not reach the shell.
Future<void> dumpStartupState(WidgetTester tester) async {
  final gate = find.byType(StartupGate);
  if (gate.evaluate().isNotEmpty) {
    final controller = tester.element(gate).read<StartupController>();
    debugPrint(
      '[shot] startup phase=${controller.phase} '
      'error=${controller.error} connection=${controller.connectionError}',
    );
  }
  final texts = find
      .byType(Text)
      .evaluate()
      .map((e) {
        final t = e.widget as Text;
        return t.data ?? t.textSpan?.toPlainText() ?? '';
      })
      .where((t) => t.isNotEmpty);
  debugPrint('[shot] visible text: ${texts.join(' | ')}');
}

Future<void> tapTooltip(WidgetTester tester, String tooltip) =>
    tapHittable(tester, find.byTooltip(tooltip), 'tooltip "$tooltip"');

Future<void> tapText(WidgetTester tester, String text) =>
    tapHittable(tester, find.text(text), 'text "$text"');

/// Welcome → create identity (name typed) → mandatory backup wizard.
Future<void> walkOnboarding(
  WidgetTester tester,
  ShotHarness shots,
  S s,
  SeedCopy copy, {
  required String locale,
}) async {
  await settle(tester, extra: const Duration(milliseconds: 300));
  await shots.applyTheme(tester);
  expectScreen(WelcomePage);
  expect(find.text(s.accountCreateIdentity), findsOneWidget);
  await shots.capture(tester, locale, 'welcome');

  await tapText(tester, s.accountCreateIdentity);
  expectScreen(CreateIdentityPage);
  await tester.enterText(find.byType(TextField).first, copy.heroName);
  await settle(tester);
  expect(find.text(copy.heroName), findsOneWidget);
  await shots.capture(tester, locale, 'create_identity');

  await tapText(tester, s.accountCreateButton);
  expectScreen(BackupWizardPage);
  expect(find.text(s.accountBackupContinue), findsOneWidget);
  await shots.capture(tester, locale, 'backup_wizard');
}

/// Every shell scene, from the seeded identity.
Future<void> walkShell(
  WidgetTester tester,
  ShotHarness shots,
  S s,
  SeededBackend seed, {
  required String locale,
}) async {
  await settle(tester, extra: const Duration(milliseconds: 500));
  await shots.applyTheme(tester);
  if (find.byType(AppShell).evaluate().isEmpty) {
    await dumpStartupState(tester);
  }
  expect(find.byType(AppShell), findsOneWidget);

  final copy = seed.copy;

  // Chat
  await selectTab(tester, ShellTab.chat);
  expectScreen(ConversationList);
  final qso = find.byKey(ValueKey<String>(seed.qsoConversationId));
  expect(qso, findsOneWidget, reason: 'seeded QSO in the list');
  expect(
    find.byKey(ValueKey<String>(seed.unreadConversationId)),
    findsOneWidget,
    reason: 'seeded unread conversation in the list',
  );
  await shots.capture(tester, locale, 'chat_list');
  await tapHittable(tester, qso, 'QSO conversation tile');
  await settle(tester, extra: const Duration(milliseconds: 300));
  expectScreen(ConversationScreen);
  expectBubble(copy.qso.last.text);
  await shots.capture(tester, locale, 'conversation');
  await popIfCan(tester);
  await openContacts(tester);
  expect(find.text(copy.requestMessage), findsOneWidget);
  await shots.capture(tester, locale, 'contacts');
  final rosterList = find
      .descendant(
        of: find.byType(ContactsPage),
        matching: find.byType(ListView),
      )
      .last;
  final roster = find
      .descendant(of: rosterList, matching: find.byType(Scrollable))
      .first;
  final rosterPosition = tester.state<ScrollableState>(roster).position;
  for (var i = 0; i < copy.friends.length; i++) {
    final row = find.byKey(ValueKey<String>('friend_${seedKey(i + 1)}'));
    if (row.evaluate().isEmpty) {
      // Contacts are lazily laid out. Seed order may differ from display sort.
      rosterPosition.jumpTo(rosterPosition.minScrollExtent);
      await tester.pump();
      await tester.scrollUntilVisible(row, 160, scrollable: roster);
    }
    expect(row, findsOneWidget, reason: 'friend ${copy.friends[i].name}');
  }
  await popIfCan(tester);

  // Groups
  await selectTab(tester, ShellTab.groups);
  expectScreen(GroupList);
  final group = find.byKey(ValueKey<String>('group_${seed.groupId}'));
  expect(group, findsOneWidget, reason: 'seeded group in the list');
  await shots.capture(tester, locale, 'groups');
  await tapHittable(tester, group, 'group tile');
  await settle(tester, extra: const Duration(milliseconds: 300));
  expectScreen(ConversationScreen);
  expectBubble(copy.net.last.text);
  await shots.capture(tester, locale, 'group_conversation');
  await popIfCan(tester);

  await walkReference(tester, shots, s, locale);

  // Me
  await selectTab(tester, ShellTab.me);
  expectScreen(MePage);
  expect(find.text(copy.heroName), findsWidgets);
  await shots.capture(tester, locale, 'me');

  await tapHittable(
    tester,
    find.byKey(const ValueKey('me-network-bootstrap')),
    'network settings',
  );
  expectScreen(BootstrapPage);
  expect(find.text(s.bootstrapServiceUnavailable), findsNothing);
  final network = tester
      .element(find.byType(BootstrapPage))
      .read<NetworkBootstrapService?>()!;
  final current = network.configuration.current!;
  expect(
    find.byWidgetPredicate(
      (widget) => widget is SelectableText && widget.data == current.endpoint,
    ),
    findsOneWidget,
    reason: 'configured automatic bootstrap endpoint',
  );
  expect(find.byKey(const ValueKey('bootstrap-open-nodes')), findsOneWidget);
  await shots.capture(tester, locale, 'network_bootstrap');
}

/// Reference: the handbook, the translator, Listen and the radio tools. The
/// chat app exposes these as secondary Morse tools.
Future<void> walkReference(
  WidgetTester tester,
  ShotHarness shots,
  S s,
  String locale,
) async {
  // Reference
  await selectTab(tester, ShellTab.reference);
  expectScreen(ReferencePage);
  await shots.capture(tester, locale, 'reference');
  await tapTooltip(tester, s.referenceTranslatorTitle);
  expectScreen(TranslatorScreen);
  const plain = 'CQ CQ DE DITMESH K';
  await tester.enterText(find.byKey(TextToMorseView.inputKey), plain);
  FocusManager.instance.primaryFocus?.unfocus();
  await settle(tester);
  final pattern = MorseEncoder.toPattern(plain);
  expect(
    find.byWidgetPredicate(
      (w) => w is MorsePatternText && w.pattern == pattern,
    ),
    findsOneWidget,
    reason: 'translator output for "$plain"',
  );
  await shots.capture(tester, locale, 'translator');
  await popIfCan(tester);
  await tapTooltip(tester, s.listenTitle);
  expectScreen(ListenScreen);
  await shots.capture(tester, locale, 'listen');
  await popIfCan(tester);
  await walkRadioTools(tester, s);
}

/// Radio tools, from the Reference app bar: the power tool converts 100 W
/// and the L-network tool matches a 25 Ω antenna, so the pure-Dart maths
/// and the localized labels render on the real platform. Ends back on
/// Reference. Not a capture scene: the 13-scene contract is shared by six
/// platform galleries and the CI imports.
Future<void> walkRadioTools(WidgetTester tester, S s) async {
  await tester.tap(find.byKey(ReferenceScreen.radioToolsKey));
  await settle(tester);
  expectScreen(RadioToolsScreen);
  for (final tool in RadioTool.values) {
    await tester.ensureVisible(find.byKey(tool.tileKey));
    expect(find.text(tool.title(s)), findsOneWidget, reason: tool.name);
  }

  await tester.ensureVisible(find.byKey(RadioTool.power.tileKey));
  await tester.tap(find.byKey(RadioTool.power.tileKey));
  await settle(tester);
  expectScreen(PowerTool);
  await tester.enterText(find.byKey(PowerTool.valueKey), '100');
  await settle(tester);
  expect(
    find.text('50.0 dBm · 20.0 dBW'),
    findsOneWidget,
    reason: '100 W as a level',
  );
  expect(
    find.text('S9+123'),
    findsOneWidget,
    reason: '100 W on the HF S-meter',
  );
  await popIfCan(tester);

  await tester.ensureVisible(find.byKey(RadioTool.matching.tileKey));
  await tester.tap(find.byKey(RadioTool.matching.tileKey));
  await settle(tester);
  expectScreen(MatchingTool);
  await tester.enterText(find.byKey(MatchingTool.frequencyKey), '7.1');
  await tester.enterText(find.byKey(MatchingTool.resistanceKey), '25');
  await settle(tester);
  expect(
    find.text(s.toolsMatchSolution(1, s.toolsMatchLowPass)),
    findsOneWidget,
    reason: 'low-pass L-network for 25 Ω',
  );
  expect(find.text('L 560 nH · 25.0 Ω'), findsOneWidget);
  expect(find.text('C 448 pF · 50.0 Ω'), findsOneWidget);
  await popIfCan(tester);
  await popIfCan(tester);
}
