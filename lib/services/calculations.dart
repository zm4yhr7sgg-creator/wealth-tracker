import 'dart:math';

class Calculations {
  static const double millionaireTarget = 1000000;

  /// App-defined net worth targets used by the Wealth Score.
  static const Map<int, double> wealthBenchmarks = {
    20: 10000,
    25: 50000,
    30: 100000,
    35: 175000,
    40: 250000,
    45: 375000,
    50: 500000,
    55: 625000,
    60: 750000,
    65: 1000000,
  };

  static double benchmarkForAge(int age) {
    final ages = wealthBenchmarks.keys.toList()..sort();
    if (age <= ages.first) return wealthBenchmarks[ages.first]!;
    if (age >= ages.last) return wealthBenchmarks[ages.last]!;

    for (var index = 0; index < ages.length - 1; index++) {
      final lowerAge = ages[index];
      final upperAge = ages[index + 1];
      if (age <= upperAge) {
        final lowerBenchmark = wealthBenchmarks[lowerAge]!;
        final upperBenchmark = wealthBenchmarks[upperAge]!;
        final progress = (age - lowerAge) / (upperAge - lowerAge);
        return lowerBenchmark + (upperBenchmark - lowerBenchmark) * progress;
      }
    }
    return wealthBenchmarks[ages.last]!;
  }

  static int wealthScore({required double currentNetWorth, required int age}) {
    if (currentNetWorth <= 0) return 0;
    final benchmark = benchmarkForAge(age);
    final rawScore = 50 + 20 * (log(currentNetWorth / benchmark) / ln2);
    return rawScore.round().clamp(0, 100).toInt();
  }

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
