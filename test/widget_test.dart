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
    // Pehle teen agents ke cards (baqi scroll ke neeche hain).
    expect(find.text('Jarvis'), findsOneWidget);
    expect(find.text('Editor'), findsOneWidget);
    expect(find.text('16 open threads'), findsOneWidget);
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
