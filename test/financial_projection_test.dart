import 'package:flutter_test/flutter_test.dart';
import 'package:wealth_tracker/models/net_worth_state.dart';
import 'package:wealth_tracker/services/financial_projection.dart';

FinancialFreedomProjection project({
  double currentNetWorth = 0,
  double currentInvestmentBalance = 0,
  double monthlyInvestmentContribution = 0,
  double annualInvestmentReturnPercent = 0,
  double monthlySavingsContribution = 0,
  double mortgageBalance = 0,
  double annualMortgageInterestRatePercent = 0,
  int remainingMortgageTermYears = 30,
}) =>
    FinancialFreedomProjection.calculate(
      currentNetWorth: currentNetWorth,
      currentInvestmentBalance: currentInvestmentBalance,
      monthlyInvestmentContribution: monthlyInvestmentContribution,
      annualInvestmentReturnPercent: annualInvestmentReturnPercent,
      monthlySavingsContribution: monthlySavingsContribution,
      mortgageBalance: mortgageBalance,
      annualMortgageInterestRatePercent:
          annualMortgageInterestRatePercent,
      remainingMortgageTermYears: remainingMortgageTermYears,
    );

void main() {
  group('Financial freedom projection', () {
    test('no mortgage and 0% return use end-of-month contributions', () {
      final result = project(
        currentNetWorth: 100000,
        currentInvestmentBalance: 25000,
        monthlyInvestmentContribution: 1000,
      );

      expect(result.estimatedMonthlyMortgagePayment, 0);
      expect(result.points.first.netWorth, 100000);
      expect(result.points[12].month, 12);
      expect(result.points[12].netWorth, 112000);
    });

    test('positive investment returns compound monthly with no contributions', () {
      final result = project(
        currentNetWorth: 100000,
        currentInvestmentBalance: 100000,
        annualInvestmentReturnPercent: 12,
      );

      expect(result.points[12].month, 12);
      expect(result.points[12].netWorth, closeTo(112000, 0.01));
    });

    test('monthly savings add to net worth without investment return', () {
      final result = project(
        currentNetWorth: 500000,
        monthlySavingsContribution: 1000,
      );

      expect(result.points.first.netWorth, 500000);
      expect(result.points[12].netWorth, 512000);
    });

    test('30-year mortgage payment uses fixed-rate amortization', () {
      expect(
        FinancialFreedomProjection.monthlyMortgagePayment(
          balance: 120000,
          annualInterestRatePercent: 0,
          remainingTermYears: 30,
        ),
        closeTo(333.3333, 0.001),
      );
      expect(
        FinancialFreedomProjection.monthlyMortgagePayment(
          balance: 120000,
          annualInterestRatePercent: 6,
          remainingTermYears: 30,
        ),
        closeTo(719.46, 0.02),
      );
    });

    test('mortgage principal, not full payment, increases net worth', () {
      final payment = FinancialFreedomProjection.monthlyMortgagePayment(
        balance: 400000,
        annualInterestRatePercent: 6,
        remainingTermYears: 30,
      );
      final result = project(
        currentNetWorth: 300000,
        currentInvestmentBalance: 100000,
        mortgageBalance: 400000,
        annualMortgageInterestRatePercent: 6,
      );

      expect(
        result.points.first.netWorth,
        300000,
      ); // Existing mortgage debt is already reflected in net worth.
      expect(
        result.points[1].netWorth,
        closeTo(300000 + payment - 2000, 0.01),
      );
    });

    test('a mortgage with less than 30 years remaining pays down sooner', () {
      final result = project(
        currentNetWorth: 100000,
        mortgageBalance: 12000,
        remainingMortgageTermYears: 10,
      );

      expect(result.estimatedMonthlyMortgagePayment, 100);
      expect(result.points[120].netWorth, 112000);
      expect(result.points[120].month, 120);
    });

    test('does not count current investments twice', () {
      final result = project(
        currentNetWorth: 200000,
        currentInvestmentBalance: 50000,
      );

      expect(result.points.first.netWorth, 200000);
      expect(result.points[12].netWorth, 200000);
    });

    test('adds future investments, savings, and principal reduction', () {
      const currentNetWorth = 250000.0;
      const currentInvestmentBalance = 50000.0;
      const monthlyInvestmentContribution = 1000.0;
      const monthlySavingsContribution = 500.0;
      const mortgageBalance = 120000.0;
      const remainingMortgageTermYears = 30;
      final result = project(
        currentNetWorth: currentNetWorth,
        currentInvestmentBalance: currentInvestmentBalance,
        monthlyInvestmentContribution: monthlyInvestmentContribution,
        monthlySavingsContribution: monthlySavingsContribution,
        mortgageBalance: mortgageBalance,
        remainingMortgageTermYears: remainingMortgageTermYears,
      );

      final expectedNetWorth = currentNetWorth - currentInvestmentBalance +
          (currentInvestmentBalance + monthlyInvestmentContribution) +
          monthlySavingsContribution +
          (mortgageBalance / (remainingMortgageTermYears * 12));

      expect(result.points[1].netWorth, closeTo(expectedNetWorth, 0.01));
    });

    test('shared calculator balances feed investment and mortgage inputs', () {
      final state = NetWorthState();
      state.updateCategory(0, 'Investment Account');
      state.updateAmount(0, '50000');
      state.updateDebtCategory(0, 'Mortgage');
      state.updateDebtAmount(0, '100000');

      expect(state.currentInvestmentBalance, 50000);
      expect(state.currentMortgageBalance, 100000);
      expect(state.projectionMortgageBalance, 100000);
      expect(state.currentNetWorth, -50000);

      state.updateDebtAmount(0, '125000');
      expect(state.currentNetWorth, -75000);
      expect(state.projectionMortgageBalance, 125000);
      state.dispose();
    });

    test('net worth calculator changes automatically refresh the projection', () {
      final state = NetWorthState();
      state.updateCategory(0, 'Investment Account');
      state.updateAmount(0, '100000');
      final firstProjection = state.financialFreedomProjection;

      state.updateAmount(0, '200000');
      final updatedProjection = state.financialFreedomProjection;

      expect(updatedProjection.points.first.netWorth, 200000);
      expect(
        updatedProjection.monthsToGoal!,
        lessThan(firstProjection.monthsToGoal!),
      );
      state.dispose();
    });

    test('reports already reached and unreachable goals', () {
      final reached = project(currentNetWorth: 1200000);
      expect(reached.monthsToGoal, 0);
      expect(reached.netWorthAtGoal, 1200000);

      final unreachable = project();
      expect(unreachable.monthsToGoal, isNull);
      expect(unreachable.netWorthAtProjectionLimit, 0);
      expect(unreachable.points.last.month, 720);
    });
  });
}
