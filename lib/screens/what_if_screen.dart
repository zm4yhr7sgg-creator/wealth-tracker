import 'package:flutter/material.dart';

import '../models/net_worth_state.dart';
import '../services/calculations.dart';
import '../theme/app_theme.dart';
import '../widgets/animated_card_entrance.dart';
import '../widgets/info_card.dart';

class WhatIfScreen extends StatefulWidget {
  final NetWorthState state;

  const WhatIfScreen({super.key, required this.state});

  @override
  State<WhatIfScreen> createState() => _WhatIfScreenState();
}

class _WhatIfScreenState extends State<WhatIfScreen> {
  late final TextEditingController currentAgeController;
  late final TextEditingController currentInvestmentsController;
  late final TextEditingController monthlyContributionController;
  late final TextEditingController expectedReturnController;
  late final TextEditingController targetAgeController;

  @override
  void initState() {
    super.initState();
    currentAgeController =
        TextEditingController(text: widget.state.whatIfCurrentAge);
    currentInvestmentsController =
        TextEditingController(text: widget.state.whatIfCurrentInvestments);
    monthlyContributionController =
        TextEditingController(text: widget.state.whatIfMonthlyContribution);
    expectedReturnController =
        TextEditingController(text: widget.state.whatIfExpectedReturn);
    targetAgeController =
        TextEditingController(text: widget.state.whatIfTargetAge);
  }

  @override
  void dispose() {
    currentAgeController.dispose();
    currentInvestmentsController.dispose();
    monthlyContributionController.dispose();
    expectedReturnController.dispose();
    targetAgeController.dispose();
    super.dispose();
  }

  int get currentAge => int.tryParse(currentAgeController.text) ?? 0;
  double get currentInvestments =>
      double.tryParse(currentInvestmentsController.text) ?? 0;
  double get monthlyContribution =>
      double.tryParse(monthlyContributionController.text) ?? 0;
  double get expectedAnnualReturn =>
      double.tryParse(expectedReturnController.text) ?? 0;
  int get targetAge => int.tryParse(targetAgeController.text) ?? currentAge;

  @override
  Widget build(BuildContext context) {
    final double projectedValue = Calculations.projectedPortfolioValue(
      currentAge: currentAge,
      currentInvestments: currentInvestments,
      monthlyContribution: monthlyContribution,
      expectedAnnualReturn: expectedAnnualReturn,
      targetAge: targetAge,
    );

    final int millionaireAge = Calculations.millionaireAge(
      currentAge: currentAge,
      currentInvestments: currentInvestments,
      monthlyContribution: monthlyContribution,
      expectedAnnualReturn: expectedAnnualReturn,
    );

    final int freedomYears = Calculations.yearsUntilFinancialFreedom(
      currentAge: currentAge,
      currentInvestments: currentInvestments,
      monthlyContribution: monthlyContribution,
      expectedAnnualReturn: expectedAnnualReturn,
    );

    final inputPanel = AnimatedCardEntrance(
      child: Card(
        color: AppColors.cardBlue,
        elevation: 6,
        shadowColor: Colors.black38,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 22),
          child: Column(
            children: [
              WhatIfInput(
                label: 'Current Age',
                controller: currentAgeController,
                onChanged: _onInputChanged,
              ),
              WhatIfInput(
                label: 'Current Investments',
                controller: currentInvestmentsController,
                onChanged: _onInputChanged,
              ),
              WhatIfInput(
                label: 'Monthly Contribution',
                controller: monthlyContributionController,
                onChanged: _onInputChanged,
              ),
              WhatIfInput(
                label: 'Expected Annual Return',
                controller: expectedReturnController,
                onChanged: _onInputChanged,
              ),
              WhatIfInput(
                label: 'Target Retirement Age',
                controller: targetAgeController,
                onChanged: _onInputChanged,
              ),
            ],
          ),
        ),
      ),
    );
    final resultCards = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        InfoCard(
          title: 'Projected Portfolio Value',
          value: formatMoney(projectedValue),
          animationDelay: 90,
          width: double.infinity,
        ),
        const SizedBox(height: 20),
        InfoCard(
          title: 'Millionaire Age',
          value: '$millionaireAge',
          animationDelay: 180,
          width: double.infinity,
        ),
        const SizedBox(height: 20),
        InfoCard(
          title: 'Years Until Financial Freedom',
          value: '$freedomYears',
          animationDelay: 270,
          width: double.infinity,
        ),
      ],
    );

    return Scaffold(
      backgroundColor: AppColors.backgroundBlue,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final isWide = constraints.maxWidth >= 850;
              final contentWidth = constraints.maxWidth > 1200
                  ? 1200.0
                  : constraints.maxWidth;

              return Center(
                child: SizedBox(
                  width: contentWidth,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const SizedBox(height: 20),
                      const Icon(
                        Icons.auto_graph,
                        color: AppColors.accentYellow,
                        size: 56,
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'What If',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: AppColors.accentYellow,
                          fontSize: 34,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 20),
                      if (isWide)
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(child: inputPanel),
                            const SizedBox(width: 20),
                            Expanded(child: resultCards),
                          ],
                        )
                      else ...[
                        inputPanel,
                        const SizedBox(height: 20),
                        resultCards,
                      ],
                      const SizedBox(height: 24),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  void refreshCalculations(String value) {
    setState(() {});
  }

  void _onInputChanged(String value) {
    widget.state.updateWhatIfInputs(
      currentAge: currentAgeController.text,
      currentInvestments: currentInvestmentsController.text,
      monthlyContribution: monthlyContributionController.text,
      expectedReturn: expectedReturnController.text,
      targetAge: targetAgeController.text,
    );
    refreshCalculations(value);
  }

  String formatMoney(double amount) {
    final int roundedAmount = amount.round();
    final String digits = roundedAmount.toString();
    final StringBuffer formatted = StringBuffer();

    for (int index = 0; index < digits.length; index++) {
      final int digitsLeft = digits.length - index;
      formatted.write(digits[index]);

      if (digitsLeft > 1 && digitsLeft % 3 == 1) {
        formatted.write(',');
      }
    }

    return '\$$formatted';
  }
}

class WhatIfInput extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final ValueChanged<String> onChanged;

  const WhatIfInput({
    super.key,
    required this.label,
    required this.controller,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        textAlign: TextAlign.center,
        style: const TextStyle(
          color: AppColors.accentYellow,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: const TextStyle(
            color: AppColors.accentYellow,
            fontWeight: FontWeight.w600,
          ),
          filled: true,
          fillColor: AppColors.backgroundBlue,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18),
            borderSide: const BorderSide(
              color: AppColors.progressTrackBlue,
              width: 2,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18),
            borderSide: const BorderSide(
              color: AppColors.accentYellow,
              width: 2,
            ),
          ),
        ),
      ),
    );
  }
}
