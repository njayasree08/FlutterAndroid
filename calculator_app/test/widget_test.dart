// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/widgets.dart';

import 'package:calculator_app/main.dart';

void main() {
  testWidgets('calculator adds two numbers', (WidgetTester tester) async {
    await tester.pumpWidget(const CalculatorApp());

    await tester.enterText(find.byKey(const ValueKey('First number')), '12');
    await tester.enterText(find.byKey(const ValueKey('Second number')), '8');
    await tester.tap(find.text('+'));
    await tester.pump();

    expect(find.text('Result: 20'), findsOneWidget);
  });

  testWidgets('calculator prevents division by zero',
      (WidgetTester tester) async {
    await tester.pumpWidget(const CalculatorApp());

    await tester.enterText(find.byKey(const ValueKey('First number')), '12');
    await tester.enterText(find.byKey(const ValueKey('Second number')), '0');
    await tester.tap(find.text('÷'));
    await tester.pump();

    expect(find.text('Result: Cannot divide by 0'), findsOneWidget);
  });
}
