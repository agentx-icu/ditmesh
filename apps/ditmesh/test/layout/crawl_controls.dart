import 'package:ditmesh/ui/chat/conversation_route.dart';
import 'package:ditmesh/ui/chat/conversation_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

/// The inline conversation owns controls in its pane; a pushed conversation
/// owns its whole route. A dialog inherits the conversation of its opener.
String? crawlConversationId(Element element, {String? inherited}) {
  final settings = ModalRoute.of(element)?.settings;
  if (settings?.name == kConversationRouteName) {
    return settings!.arguments as String;
  }
  String? id;
  element.visitAncestorElements((ancestor) {
    if (ancestor.widget case final ConversationScreen screen) {
      id = screen.target.id;
      return false;
    }
    return true;
  });
  return id ?? inherited;
}

/// Scroll into view and give a transient overlay such as a snackbar one
/// bounded opportunity to move out of the way.
Future<Finder?> findCrawlHit(WidgetTester tester, Finder control) async {
  for (var attempt = 0; attempt < 2; attempt++) {
    if (control.evaluate().isEmpty) return null;
    await tester.ensureVisible(control);
    await tester.pump();
    final hit = control.hitTestable();
    if (hit.evaluate().isNotEmpty) return hit.first;
    if (attempt == 0) {
      await tester.pump(const Duration(seconds: 5));
      await tester.pump(const Duration(milliseconds: 300));
    }
  }
  return null;
}
