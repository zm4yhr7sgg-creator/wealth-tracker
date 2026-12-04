import 'package:flutter/foundation.dart';

import '../services/calculations.dart';
import '../services/financial_projection.dart';

class AssetEntry {
  AssetEntry({this.category, this.amount = ''});

  String? category;
  String amount;
}

class DebtEntry {
  DebtEntry({this.category, this.amount = ''});

  String? category;
  String amount;
}

class NetWorthState extends ChangeNotifier {
  static const double financialGoalAmount =
      FinancialFreedomProjection.millionaireGoal;

  static const List<String> categories = [
    'Vehicle',
    'Property Value',
    'Cash Accounts',
    'Investment Account',
    'Other',
  ];

  static const List<String> debtCategories = [
    'Mortgage',
    'Vehicle',
    'Student Debt',
    'Personal Loan',
    'Medical Debt',
    'Other',
  ];

  final List<AssetEntry> entries = [AssetEntry()];
  final List<DebtEntry> debtEntries = [DebtEntry()];
  int targetMillionaireAge = 45;
  int? currentAge;
  double annualInvestmentReturnPercent = 7;
  double monthlyInvestmentContribution = 0;
  double monthlySavingsContribution = 0;
  double mortgageAnnualInterestRatePercent = 0;
  int remainingMortgageTermYears = 30;
  double? mortgageBalanceOverride;
  String whatIfCurrentAge = '25';
  String whatIfCurrentInvestments = '25000';
  String whatIfMonthlyContribution = '500';
  String whatIfExpectedReturn = '7';
  String whatIfTargetAge = '45';

  int get wealthScore => currentAge == null
      ? 0
      : Calculations.wealthScore(
          currentNetWorth: currentNetWorth,
          age: currentAge!,
        );

  double get totalAssets => entries.fold(0, (total, entry) {
        return total + _completedEntryAmount(entry.category, entry.amount);
      });

  double get totalDebts => debtEntries.fold(0, (total, entry) {
        return total + _completedEntryAmount(entry.category, entry.amount);
      });

  double get currentNetWorth => totalAssets - totalDebts;

  double get millionaireProgressPercentage {
    final percentage = currentNetWorth / financialGoalAmount * 100;
    return percentage < 0 ? 0 : percentage;
  }

  double get currentInvestmentBalance => entries.fold(0, (total, entry) {
        if (entry.category != 'Investment Account') return total;
        return total + _completedEntryAmount(entry.category, entry.amount);
      });

  double get currentMortgageBalance => debtEntries.fold(0, (total, entry) {
        if (entry.category != 'Mortgage') return total;
        return total + _completedEntryAmount(entry.category, entry.amount);
      });

  double get projectionMortgageBalance =>
      mortgageBalanceOverride ?? currentMortgageBalance;

  FinancialFreedomProjection get financialFreedomProjection =>
      FinancialFreedomProjection.calculate(
        currentNetWorth: currentNetWorth,
        currentInvestmentBalance: currentInvestmentBalance,
        monthlyInvestmentContribution: monthlyInvestmentContribution,
        annualInvestmentReturnPercent: annualInvestmentReturnPercent,
        monthlySavingsContribution: monthlySavingsContribution,
        mortgageBalance: projectionMortgageBalance,
        annualMortgageInterestRatePercent:
            mortgageAnnualInterestRatePercent,
        remainingMortgageTermYears: remainingMortgageTermYears,
      );

  double _completedEntryAmount(String? category, String amount) {
    if (category == null) return 0;
    final cleanedAmount = amount.replaceAll(',', '').trim();
    return double.tryParse(cleanedAmount) ?? 0;
  }

  double get goalProgressPercentage {
    if (financialGoalAmount <= 0) return 0;
    final percentage = currentNetWorth / financialGoalAmount * 100;
    return percentage < 0 ? 0 : percentage;
  }

  double get goalProgressFraction =>
      (goalProgressPercentage / 100).clamp(0, 1).toDouble();

  void addEntry() {
    if (entries.length >= 10) return;
    entries.add(AssetEntry());
    notifyListeners();
  }

  void updateCategory(int index, String category) {
    entries[index].category = category;
    notifyListeners();
  }

  void updateAmount(int index, String amount) {
    entries[index].amount = amount;
    notifyListeners();
  }

  void removeEntry(int index) {
    entries.removeAt(index);
    notifyListeners();
  }

  void addDebtEntry() {
    if (debtEntries.length >= 10) return;
    debtEntries.add(DebtEntry());
    notifyListeners();
  }

  void updateDebtCategory(int index, String? category) {
    debtEntries[index].category = category;
    notifyListeners();
  }

  void updateDebtAmount(int index, String amount) {
    debtEntries[index].amount = amount;
    notifyListeners();
  }

  void removeDebtEntry(int index) {
    debtEntries.removeAt(index);
    notifyListeners();
  }

  void updateTargetMillionaireAge(int age) {
    if (age < 1 || age > 100) return;
    targetMillionaireAge = age;
    notifyListeners();
  }

  void updateCurrentAge(int age) {
    if (age < 1 || age > 100) return;
    currentAge = age;
    notifyListeners();
  }

  void updateAnnualInvestmentReturn(double percent) {
    if (percent < 0 || percent > 20) return;
    annualInvestmentReturnPercent = percent;
    notifyListeners();
  }

  void updateMonthlyInvestmentContribution(double amount) {
    if (amount < 0) return;
    monthlyInvestmentContribution = amount;
    notifyListeners();
  }

  void updateMonthlySavingsContribution(double amount) {
    if (amount < 0) return;
    monthlySavingsContribution = amount;
    notifyListeners();
  }

  void updateMortgageBalanceOverride(double amount) {
    if (amount < 0) return;
    mortgageBalanceOverride = amount;
    notifyListeners();
  }

  void useCalculatorMortgageBalance() {
    mortgageBalanceOverride = null;
    notifyListeners();
  }

  void updateMortgageAnnualInterestRate(double percent) {
    if (percent < 0 || percent > 20) return;
    mortgageAnnualInterestRatePercent = percent;
    notifyListeners();
  }

  void updateRemainingMortgageTerm(int years) {
    if (years < 1 || years > 60) return;
    remainingMortgageTermYears = years;
    notifyListeners();
  }

  void updateWhatIfInputs({
    required String currentAge,
    required String currentInvestments,
    required String monthlyContribution,
    required String expectedReturn,
    required String targetAge,
  }) {
    whatIfCurrentAge = currentAge;
    whatIfCurrentInvestments = currentInvestments;
    whatIfMonthlyContribution = monthlyContribution;
    whatIfExpectedReturn = expectedReturn;
    whatIfTargetAge = targetAge;
    notifyListeners();
  }
}
