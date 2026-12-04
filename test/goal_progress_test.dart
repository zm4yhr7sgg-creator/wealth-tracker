import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wealth_tracker/main.dart';
import 'package:wealth_tracker/models/net_worth_state.dart';

void main() {
  group('Goal progress', () {
    test('calculates 0, 25, 50, 75, and 100 percent', () {
      final state = NetWorthState();
      state.updateCategory(0, 'Vehicle');
      final testCases = <String, double>{
        '0': 0,
        '250000': 25,
        '500000': 50,
        '750000': 75,
        '1000000': 100,
      };

      for (final testCase in testCases.entries) {
        state.updateAmount(0, testCase.key);
        expect(state.goalProgressPercentage, testCase.value);
        expect(state.goalProgressFraction, testCase.value / 100);
      }
      state.dispose();
    });

    test('keeps actual progress above 100 and caps only the bar', () {
      final state = NetWorthState();
      state.updateCategory(0, 'Vehicle');
      state.updateAmount(0, '1250000');

      expect(state.goalProgressPercentage, 125);
      expect(state.goalProgressFraction, 1);
      state.dispose();
    });

    test('recalculates after adding, changing, and removing an asset', () {
      final state = NetWorthState();
      state.addEntry();
      state.updateCategory(1, 'Vehicle');
      state.updateAmount(1, '500000');
      expect(state.goalProgressPercentage, 50);

      state.updateAmount(1, '750000');
      expect(state.goalProgressPercentage, 75);

      state.removeEntry(1);
      expect(state.currentNetWorth, 0);
      expect(state.goalProgressPercentage, 0);
      state.dispose();
    });
  });

  testWidgets('Goals page reflects the latest calculator net worth',
      (tester) async {
    await tester.pumpWidget(const WealthTrackerApp());

    await tester.tap(find.text('Goals').last);
    await tester.pumpAndSettle();
    expect(find.text('Financial Goal Amount'), findsOneWidget);
    expect(find.text(r'$1,000,000.00'), findsOneWidget);
    expect(find.text(r'$0.00'), findsOneWidget);
    expect(find.text('0.0% complete'), findsOneWidget);

    await tester.tap(find.text('Home'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Net Worth'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField).first, '250000');
    await tester.tap(find.text('Select').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Vehicle').last);
    await tester.pumpAndSettle();
    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.tap(find.text('Goals').last);
    await tester.pumpAndSettle();

    expect(find.text(r'$250,000.00'), findsOneWidget);
    expect(find.text('25.0% complete'), findsOneWidget);
  });
}
