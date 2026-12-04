import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wealth_tracker/main.dart';
import 'package:wealth_tracker/services/calculations.dart';

void main() {
  group('Wealth score calculations', () {
    test('uses benchmark values and linear interpolation', () {
      expect(Calculations.benchmarkForAge(20), 10000);
      expect(Calculations.benchmarkForAge(22), 26000);
      expect(Calculations.benchmarkForAge(40), 250000);
      expect(Calculations.benchmarkForAge(10), 10000);
      expect(Calculations.benchmarkForAge(80), 1000000);
    });

    test('maps benchmark ratios to the requested scores', () {
      expect(Calculations.wealthScore(currentNetWorth: 100000, age: 30), 50);
      expect(Calculations.wealthScore(currentNetWorth: 200000, age: 30), 70);
      expect(Calculations.wealthScore(currentNetWorth: 50000, age: 30), 30);
      expect(Calculations.wealthScore(currentNetWorth: 400000, age: 30), 90);
      expect(Calculations.wealthScore(currentNetWorth: 0, age: 30), 0);
      expect(Calculations.wealthScore(currentNetWorth: -100, age: 30), 0);
      expect(Calculations.wealthScore(currentNetWorth: 1e12, age: 30), 100);
      expect(Calculations.wealthScore(currentNetWorth: 0.01, age: 30), 0);
    });
  });

  testWidgets('opens Wealth Score information from the gauge', (tester) async {
    await tester.pumpWidget(const WealthTrackerApp());
    await tester.tap(find.text('Wealth Score').first);
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('How your score works'));
    await tester.pumpAndSettle();

    expect(find.text('How Your Wealth Score Works'), findsOneWidget);
    expect(find.text('What Is Your Wealth Score?'), findsOneWidget);
    expect(find.text('Age-Based Benchmarks'), findsOneWidget);
    expect(find.text('Understanding Your Score'), findsOneWidget);
    expect(find.text('Important Note'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('YOUR WEALTH SCORE'), findsOneWidget);
  });

  testWidgets('net worth changes update the score page and Home card',
      (tester) async {
    await tester.pumpWidget(const WealthTrackerApp());

    await tester.tap(find.text('Wealth Score').first);
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField), '30');
    await tester.tap(find.text('Save Current Age'));
    await tester.pumpAndSettle();
    await tester.pageBack();
    await tester.pumpAndSettle();

    await tester.tap(find.text('Net Worth'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField).first, '100000');
    await tester.tap(find.text('Select').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Vehicle').last);
    await tester.pumpAndSettle();
    expect(find.text('Current Net Worth'), findsOneWidget);
    expect(find.text(r'$100,000.00'), findsNWidgets(2));
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text(r'$100,000.00'), findsOneWidget);
    expect(find.text('50'), findsOneWidget);

    await tester.tap(find.text('Wealth Score').first);
    await tester.pumpAndSettle();
    expect(find.text('Your score: 50'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();

    await tester.tap(find.text('Net Worth'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Add Debt'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField).at(1), '50000');
    await tester.tap(find.text('Select').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Mortgage').last);
    await tester.pumpAndSettle();
    expect(find.text(r'$50,000.00'), findsNWidgets(2));
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text(r'$50,000.00'), findsOneWidget);
    expect(find.text('30'), findsOneWidget);

    await tester.tap(find.text('Wealth Score').first);
    await tester.pumpAndSettle();
    expect(find.text('Your score: 30'), findsOneWidget);
  });
}
