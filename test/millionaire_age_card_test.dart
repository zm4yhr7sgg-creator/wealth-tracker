import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wealth_tracker/models/net_worth_state.dart';
import 'package:wealth_tracker/screens/home_screen.dart';

void main() {
  testWidgets('projected age updates from shared financial inputs',
      (tester) async {
    final state = NetWorthState();
    addTearDown(state.dispose);
    state.updateCurrentAge(35);
    state.updateCategory(0, 'Property Value');
    state.updateAmount(0, '1021000');
    state.updateDebtCategory(0, 'Mortgage');
    state.updateDebtAmount(0, '120000');

    await tester.pumpWidget(
      MaterialApp(
        home: HomeScreen(
          netWorthState: state,
          onOpenCalculator: () {},
          onOpenWealthScore: () {},
          onOpenFinancialFreedom: () {},
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('60'), findsOneWidget);

    state.updateRemainingMortgageTerm(10);
    await tester.pumpAndSettle();
    expect(find.text('44'), findsOneWidget);

    state.updateAnnualInvestmentReturn(0);
    state.updateMonthlyInvestmentContribution(1000);
    await tester.pumpAndSettle();
    expect(find.text('40'), findsOneWidget);

    state.updateAmount(0, '1070000');
    await tester.pumpAndSettle();
    expect(find.text('38'), findsOneWidget);
  });
}
