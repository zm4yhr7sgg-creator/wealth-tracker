import 'dart:math';

class ProjectionPoint {
  final int month;
  final double netWorth;

  const ProjectionPoint({required this.month, required this.netWorth});
}

class FinancialFreedomProjection {
  static const double millionaireGoal = 1000000;
  static const int maximumProjectionMonths = 60 * 12;

  final int? monthsToGoal;
  final double? netWorthAtGoal;
  final double netWorthAtProjectionLimit;
  final double estimatedMonthlyMortgagePayment;
  final List<ProjectionPoint> points;

  const FinancialFreedomProjection({
    required this.monthsToGoal,
    required this.netWorthAtGoal,
    required this.netWorthAtProjectionLimit,
    required this.estimatedMonthlyMortgagePayment,
    required this.points,
  });

  bool get goalReached => monthsToGoal != null;

  static double monthlyMortgagePayment({
    required double balance,
    required double annualInterestRatePercent,
    required int remainingTermYears,
  }) {
    if (balance <= 0 || remainingTermYears <= 0) return 0;
    final months = remainingTermYears * 12;
    final monthlyRate = annualInterestRatePercent / 100 / 12;
    if (monthlyRate == 0) return balance / months;
    final discountFactor = pow(1 + monthlyRate, -months).toDouble();
    return balance * monthlyRate / (1 - discountFactor);
  }

  static FinancialFreedomProjection calculate({
    required double currentNetWorth,
    required double currentInvestmentBalance,
    required double monthlyInvestmentContribution,
    required double annualInvestmentReturnPercent,
    required double monthlySavingsContribution,
    required double mortgageBalance,
    required double annualMortgageInterestRatePercent,
    required int remainingMortgageTermYears,
  }) {
    final investmentBalance = max(0, currentInvestmentBalance).toDouble();
    final investmentContribution =
        max(0, monthlyInvestmentContribution).toDouble();
    final savingsContribution = max(0, monthlySavingsContribution).toDouble();
    final startingMortgageBalance = max(0, mortgageBalance).toDouble();
    final startingNonInvestmentNetWorth =
        currentNetWorth - investmentBalance;
    final annualReturn = annualInvestmentReturnPercent.clamp(0, 20) / 100;
    final monthlyInvestmentReturn = pow(1 + annualReturn, 1 / 12).toDouble() - 1;
    final mortgagePayment = monthlyMortgagePayment(
      balance: startingMortgageBalance,
      annualInterestRatePercent: annualMortgageInterestRatePercent,
      remainingTermYears: remainingMortgageTermYears,
    );

    final points = <ProjectionPoint>[
      ProjectionPoint(month: 0, netWorth: currentNetWorth),
    ];
    if (currentNetWorth >= millionaireGoal) {
      return FinancialFreedomProjection(
        monthsToGoal: 0,
        netWorthAtGoal: currentNetWorth,
        netWorthAtProjectionLimit: currentNetWorth,
        estimatedMonthlyMortgagePayment: mortgagePayment,
        points: points,
      );
    }

    var investments = investmentBalance;
    var remainingMortgage = startingMortgageBalance;
    var cumulativeMortgagePrincipal = 0.0;
    var projectedNetWorth = currentNetWorth;

    for (var month = 1; month <= maximumProjectionMonths; month++) {
      investments = investments * (1 + monthlyInvestmentReturn) +
          investmentContribution;

      if (remainingMortgage > 0 && mortgagePayment > 0) {
        final interest = remainingMortgage *
            (annualMortgageInterestRatePercent / 100 / 12);
        final principalPaid = min(
          remainingMortgage,
          max(0, mortgagePayment - interest),
        ).toDouble();
        remainingMortgage -= principalPaid;
        cumulativeMortgagePrincipal += principalPaid;
      }

      projectedNetWorth = startingNonInvestmentNetWorth +
          investments +
          (savingsContribution * month) +
          cumulativeMortgagePrincipal;

      final reachedGoal = projectedNetWorth >= millionaireGoal;
      points.add(ProjectionPoint(month: month, netWorth: projectedNetWorth));
      if (reachedGoal) {
        return FinancialFreedomProjection(
          monthsToGoal: month,
          netWorthAtGoal: projectedNetWorth,
          netWorthAtProjectionLimit: projectedNetWorth,
          estimatedMonthlyMortgagePayment: mortgagePayment,
          points: points,
        );
      }
    }

    return FinancialFreedomProjection(
      monthsToGoal: null,
      netWorthAtGoal: null,
      netWorthAtProjectionLimit: projectedNetWorth,
      estimatedMonthlyMortgagePayment: mortgagePayment,
      points: points,
    );
  }
}
