import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:law_assistant/features/support/screens/legal_info_screens.dart';

void main() {
  testWidgets('Legal search shows topics and filters', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: LegalSearchScreen()),
    );
    expect(find.text('Legal Search'), findsOneWidget);
    expect(find.text('Registering an FIR'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'khula');
    await tester.pump();
    expect(find.text('Khula and divorce'), findsOneWidget);
    expect(find.text('Registering an FIR'), findsNothing);
  });

  testWidgets('Disclaimer explains general-information limits',
      (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: DisclaimerScreen()),
    );
    expect(find.text('Legal Disclaimer'), findsOneWidget);
    expect(find.textContaining('not a substitute'), findsOneWidget);
  });
}
