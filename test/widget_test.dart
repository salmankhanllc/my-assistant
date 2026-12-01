// widget_test.dart — My Assistant ke bunyadi widget tests.
//
// Maqsad: app khulti hai, Home par saat agents aur imandari wala
// note dikhta hai, aur Meeting Room par "Ready" pills dikhte hain
// ("Live" kahin nahi — app khud baat nahi karti).

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:my_assistant/main.dart';

void main() {
  // Home screen: title, note aur pehle agents ke naam.
  testWidgets('Home shows the team and the honest note',
      (WidgetTester tester) async {
    // App chalao.
    await tester.pumpWidget(const MyAssistantApp());
    await tester.pumpAndSettle();

    // Title bar mein app ka naam.
    expect(find.text('My Assistant'), findsWidgets);
    // Imandari wala note Home par hai.
    expect(find.textContaining('team ka HQ hai'), findsOneWidget);
    // Pehle agents ke cards Playbook card ke neeche hain — scroll karke
    // Jarvis ka card aur us ka key number dekho.
    await tester.scrollUntilVisible(find.text('Jarvis'), 100);
    expect(find.text('Jarvis'), findsOneWidget);
    expect(find.text('16 open threads'), findsOneWidget);
    // Editor ka card us ke foran baad hai.
    await tester.scrollUntilVisible(find.text('Editor'), 100);
    expect(find.text('Editor'), findsOneWidget);
  });

  // Meeting Room: host tile aur Ready pills; "Live" kahin nahi.
  testWidgets('Meeting Room shows Ready, never Live',
      (WidgetTester tester) async {
    // App chalao aur Meeting Room tab par jao.
    await tester.pumpWidget(const MyAssistantApp());
    await tester.pumpAndSettle();
    await tester.tap(find.text('Meeting Room'));
    await tester.pumpAndSettle();

    // Host tile maujood hai.
    expect(find.text('Sal — Host'), findsOneWidget);
    expect(find.text('Host · Ready'), findsOneWidget);
    // Kam az kam ek agent ki Ready pill dikh rahi hai.
    expect(find.text('Ready'), findsWidgets);
    // "Live" ka jhoota dawa kahin nahi (steps wale text ke siwa
    // jahan wazahat hai ke Live NAHI likha).
    expect(find.widgetWithText(Chip, 'Live'), findsNothing);
  });

  // Playbook card: Home par teeno lock usool + standing note dikhte hain.
  testWidgets('Home shows the Demo-First Playbook rules',
      (WidgetTester tester) async {
    // App chalao.
    await tester.pumpWidget(const MyAssistantApp());
    await tester.pumpAndSettle();

    // Playbook ki heading tak scroll karo (note ke foran baad hai).
    await tester.scrollUntilVisible(find.text('Demo-First Playbook'), 100);
    expect(find.text('Demo-First Playbook'), findsOneWidget);
    // Manager ke dono usool aur Scout ka filter.
    expect(find.textContaining('Demo first, pitch later'), findsWidgets);
    expect(find.textContaining('One monthly number'), findsWidgets);
    await tester.scrollUntilVisible(find.textContaining('No-system filter'), 100);
    expect(find.textContaining('No-system filter'), findsWidgets);
    // Standing hadd: outreach sal ke kahe baghair nahi.
    expect(find.textContaining('sal ke kahe baghair nahi jayegi'),
        findsOneWidget);
  });

  // Agent sheets: Manager par usool 1+3, Scout par usool 2 dikhta hai.
  testWidgets('Manager and Scout sheets carry their playbook rules',
      (WidgetTester tester) async {
    // Lambi phone wali screen rakho taake cards navigation bar ke
    // kinare par atke baghair aaram se tap hon.
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    // App chalao aur Manager ka card kholo (poora card tap karo —
    // sirf naam ka text viewport ke kinare par miss ho sakta hai).
    await tester.pumpWidget(const MyAssistantApp());
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(find.widgetWithText(Card, 'Manager'), 100);
    await tester.tap(find.widgetWithText(Card, 'Manager'));
    await tester.pumpAndSettle();

    // Manager ki sheet mein dono usool.
    expect(find.text('Playbook usool'), findsOneWidget);
    expect(find.textContaining('us ke apne Page ka demo tayyar'), findsWidgets);
    expect(find.textContaining('ek hi monthly bundle number'), findsWidgets);

    // Sheet band karke Scout ka card kholo.
    await tester.tapAt(const Offset(20, 20));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(find.widgetWithText(Card, 'Scout'), 100);
    await tester.tap(find.widgetWithText(Card, 'Scout'));
    await tester.pumpAndSettle();

    // Scout ki sheet mein no-system filter.
    expect(find.text('Playbook usool'), findsOneWidget);
    expect(find.textContaining('wohi prime target hain'), findsWidgets);
  });

  // Meeting screen: saat reports mein se pehli dikhti hai.
  testWidgets('Meeting shows the first reports', (WidgetTester tester) async {
    // App chalao aur Meeting tab par jao.
    await tester.pumpWidget(const MyAssistantApp());
    await tester.pumpAndSettle();
    await tester.tap(find.text('Meeting'));
    await tester.pumpAndSettle();

    // Meeting ki heading aur Jarvis ki report.
    expect(find.text('Pehli meeting — 1 Dec 2026'), findsOneWidget);
    expect(find.textContaining('identity verification is most urgent'),
        findsOneWidget);
  });
}
