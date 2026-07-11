import 'dart:math';

class Calculations {
  static const double millionaireTarget = 1000000;

  static double projectedPortfolioValue({
    required int currentAge,
    required double currentInvestments,
    required double monthlyContribution,
    required double expectedAnnualReturn,
    required int targetAge,
  }) {
    final int months = max(0, (targetAge - currentAge) * 12);
    final double monthlyReturn = expectedAnnualReturn / 100 / 12;

    if (monthlyReturn == 0) {
      return currentInvestments + (monthlyContribution * months);
    }

    final double growthMultiplier = pow(1 + monthlyReturn, months).toDouble();
    final double currentMoneyGrowth = currentInvestments * growthMultiplier;
    final double contributionGrowth =
        monthlyContribution * ((growthMultiplier - 1) / monthlyReturn);

    return currentMoneyGrowth + contributionGrowth;
  }

  static int millionaireAge({
    required int currentAge,
    required double currentInvestments,
    required double monthlyContribution,
    required double expectedAnnualReturn,
  }) {
    double portfolioValue = currentInvestments;
    final double monthlyReturn = expectedAnnualReturn / 100 / 12;
    int monthsPassed = 0;

    while (portfolioValue < millionaireTarget && monthsPassed < 100 * 12) {
      portfolioValue =
          (portfolioValue * (1 + monthlyReturn)) + monthlyContribution;
      monthsPassed++;
    }

    return currentAge + (monthsPassed / 12).ceil();
  }

  static int yearsUntilFinancialFreedom({
    required int currentAge,
    required double currentInvestments,
    required double monthlyContribution,
    required double expectedAnnualReturn,
  }) {
    final int projectedMillionaireAge = millionaireAge(
      currentAge: currentAge,
      currentInvestments: currentInvestments,
      monthlyContribution: monthlyContribution,
      expectedAnnualReturn: expectedAnnualReturn,
    );

    return max(0, projectedMillionaireAge - currentAge);
  }
}
