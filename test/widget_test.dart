import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:calculator/main.dart';

void main() {
  testWidgets('Calculator button press test', (WidgetTester tester) async {
    // Build the calculator app
    await tester.pumpWidget(CalculatorApp());

    // Verify that output starts with 0 (เฉพาะ outputText เท่านั้น)
    final outputFinder = find.byKey(const ValueKey("outputText"));
    expect(outputFinder, findsOneWidget);
    expect(tester.widget<Text>(outputFinder).data, "0");

    // Tap the "1" button
    await tester.tap(find.text('1'));
    await tester.pump();

    // Verify that output updates to 1
    expect(tester.widget<Text>(outputFinder).data, "1");

    // Tap the "2" button
    await tester.tap(find.text('2'));
    await tester.pump();

    // Verify that output updates to 12
    expect(tester.widget<Text>(outputFinder).data, "12");

    // Tap the "C" button (clear)
    await tester.tap(find.text('C'));
    await tester.pump();

    // Verify that output resets to 0
    expect(tester.widget<Text>(outputFinder).data, "0");
  });
}
