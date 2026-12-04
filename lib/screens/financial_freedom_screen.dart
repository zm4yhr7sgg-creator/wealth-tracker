import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../models/net_worth_state.dart';
import '../services/financial_projection.dart';
import '../theme/app_theme.dart';
import '../widgets/net_worth_card.dart';

class FinancialFreedomScreen extends StatefulWidget {
  final NetWorthState state;

  const FinancialFreedomScreen({super.key, required this.state});

  @override
  State<FinancialFreedomScreen> createState() =>
      _FinancialFreedomScreenState();
}

class _FinancialFreedomScreenState extends State<FinancialFreedomScreen> {
  late final TextEditingController _ageController;
  late final TextEditingController _returnController;
  late final TextEditingController _investmentContributionController;
  late final TextEditingController _savingsContributionController;
  late final TextEditingController _mortgageBalanceController;
  late final TextEditingController _mortgageRateController;
  late final TextEditingController _mortgageTermController;
  String? _ageError;

  NetWorthState get state => widget.state;

  @override
  void initState() {
    super.initState();
    _ageController = TextEditingController(
      text: state.currentAge?.toString() ?? '',
    );
    _returnController = TextEditingController(
      text: _numberText(state.annualInvestmentReturnPercent),
    );
    _investmentContributionController = TextEditingController(
      text: _numberText(state.monthlyInvestmentContribution),
    );
    _savingsContributionController = TextEditingController(
      text: _numberText(state.monthlySavingsContribution),
    );
    _mortgageBalanceController = TextEditingController(
      text: _numberText(state.projectionMortgageBalance),
    );
    _mortgageRateController = TextEditingController(
      text: _numberText(state.mortgageAnnualInterestRatePercent),
    );
    _mortgageTermController = TextEditingController(
      text: state.remainingMortgageTermYears.toString(),
    );
  }

  @override
  void dispose() {
    _ageController.dispose();
    _returnController.dispose();
    _investmentContributionController.dispose();
    _savingsContributionController.dispose();
    _mortgageBalanceController.dispose();
    _mortgageRateController.dispose();
    _mortgageTermController.dispose();
    super.dispose();
  }

  void _saveCurrentAge() {
    final age = int.tryParse(_ageController.text);
    if (age == null || age < 1 || age > 100) {
      setState(() => _ageError = 'Enter your current age from 1 to 100.');
      return;
    }
    setState(() => _ageError = null);
    state.updateCurrentAge(age);
    FocusScope.of(context).unfocus();
  }

  void _updateDouble(
    String text,
    void Function(double value) update, {
    double fallback = 0,
  }) {
    update(double.tryParse(text) ?? fallback);
  }

  void _useCalculatorMortgageBalance() {
    final balance = state.currentMortgageBalance;
    _mortgageBalanceController.text = _numberText(balance);
    state.useCalculatorMortgageBalance();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundBlue,
      appBar: AppBar(title: const Text('Financial Freedom Calculator')),
      body: SafeArea(
        child: AnimatedBuilder(
          animation: state,
          builder: (context, _) {
            final projection = state.financialFreedomProjection;
            return SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Center(
                child: SizedBox(
                  width: 760,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _GoalSummary(state: state, projection: projection),
                      const SizedBox(height: 18),
                      if (state.currentAge == null) ...[
                        _AgeInputCard(
                          controller: _ageController,
                          errorText: _ageError,
                          onChanged: (_) {
                            if (_ageError != null) {
                              setState(() => _ageError = null);
                            }
                          },
                          onSave: _saveCurrentAge,
                        ),
                        const SizedBox(height: 18),
                      ],
                      _InvestmentInputCard(
                        currentInvestmentBalance:
                            state.currentInvestmentBalance,
                        returnController: _returnController,
                        contributionController:
                            _investmentContributionController,
                        onReturnChanged: (text) => _updateDouble(
                          text,
                          state.updateAnnualInvestmentReturn,
                        ),
                        onContributionChanged: (text) => _updateDouble(
                          text,
                          state.updateMonthlyInvestmentContribution,
                        ),
                      ),
                      const SizedBox(height: 18),
                      _SavingsInputCard(
                        controller: _savingsContributionController,
                        onChanged: (text) => _updateDouble(
                          text,
                          state.updateMonthlySavingsContribution,
                        ),
                      ),
                      const SizedBox(height: 18),
                      _MortgageInputCard(
                        balanceController: _mortgageBalanceController,
                        rateController: _mortgageRateController,
                        termController: _mortgageTermController,
                        calculatorBalance: state.currentMortgageBalance,
                        estimatedPayment:
                            projection.estimatedMonthlyMortgagePayment,
                        onBalanceChanged: (text) => _updateDouble(
                          text,
                          state.updateMortgageBalanceOverride,
                        ),
                        onRateChanged: (text) => _updateDouble(
                          text,
                          state.updateMortgageAnnualInterestRate,
                        ),
                        onTermChanged: (text) {
                          final years = int.tryParse(text);
                          if (years != null) {
                            state.updateRemainingMortgageTerm(years);
                          }
                        },
                        onUseCalculatorBalance:
                            _useCalculatorMortgageBalance,
                      ),
                      const SizedBox(height: 18),
                      _ProjectionChartCard(points: projection.points),
                      const SizedBox(height: 18),
                      const _ProjectionExplanationCard(),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _GoalSummary extends StatelessWidget {
  final NetWorthState state;
  final FinancialFreedomProjection projection;

  const _GoalSummary({required this.state, required this.projection});

  @override
  Widget build(BuildContext context) {
    final months = projection.monthsToGoal;
    final currentProgress = state.millionaireProgressPercentage;
    final progressFraction = (currentProgress / 100).clamp(0, 1).toDouble();
    final currentAge = state.currentAge;
    final reachedText = months == 0
        ? 'You have already reached your \$1 million goal.'
        : months != null
            ? 'You could reach \$1 million in ${_formatDuration(months)}.'
            : 'The goal is not reached within 60 years under these assumptions.';
    final projectedAge = months == null
        ? 'Not reached within 60 years'
        : currentAge == null
            ? 'Enter your current age to show projected age'
            : 'Age ${currentAge + (months / 12).ceil()}';
    final projectedNetWorth = projection.netWorthAtGoal ??
        projection.netWorthAtProjectionLimit;
    final projectedLabel = projection.goalReached
        ? 'Projected net worth at goal date'
        : 'Projected net worth after 60 years';

    return Card(
      color: AppColors.cardBlue,
      elevation: 6,
      shadowColor: Colors.black38,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
      child: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Your Million-Dollar Goal',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColors.accentYellow,
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              reachedText,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 19,
                fontWeight: FontWeight.w600,
                height: 1.35,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              formatCurrency(state.currentNetWorth),
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: AppColors.accentYellow,
                fontSize: 40,
                fontWeight: FontWeight.bold,
              ),
            ),
            const Text(
              'Current net worth',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white70),
            ),
            const SizedBox(height: 18),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Progress to \$1,000,000',
                  style: TextStyle(color: Colors.white),
                ),
                Text(
                  '${currentProgress.toStringAsFixed(1)}%',
                  style: const TextStyle(
                    color: AppColors.accentYellow,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: LinearProgressIndicator(
                value: progressFraction,
                minHeight: 14,
                backgroundColor: AppColors.progressTrackBlue,
                valueColor:
                    const AlwaysStoppedAnimation<Color>(AppColors.accentYellow),
              ),
            ),
            const SizedBox(height: 18),
            _ProjectionMetric(label: 'Projected age', value: projectedAge),
            _ProjectionMetric(
              label: projectedLabel,
              value: formatCurrency(projectedNetWorth),
            ),
            _ProjectionMetric(
              label: 'Starting investments',
              value: formatCurrency(state.currentInvestmentBalance),
            ),
            _ProjectionMetric(
              label: 'Monthly investment contribution',
              value: formatCurrency(state.monthlyInvestmentContribution),
            ),
            _ProjectionMetric(
              label: 'Monthly savings contribution',
              value: formatCurrency(state.monthlySavingsContribution),
            ),
            _ProjectionMetric(
              label: 'Estimated monthly mortgage payment',
              value: formatCurrency(projection.estimatedMonthlyMortgagePayment),
            ),
            if (!projection.goalReached)
              const Padding(
                padding: EdgeInsets.only(top: 12),
                child: Text(
                  'This is an estimate based on the assumptions below, not a promise.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white70, fontSize: 13),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _ProjectionMetric extends StatelessWidget {
  final String label;
  final String value;

  const _ProjectionMetric({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Text(label, style: const TextStyle(color: Colors.white70)),
          ),
          const SizedBox(width: 12),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AgeInputCard extends StatelessWidget {
  final TextEditingController controller;
  final String? errorText;
  final ValueChanged<String> onChanged;
  final VoidCallback onSave;

  const _AgeInputCard({
    required this.controller,
    required this.errorText,
    required this.onChanged,
    required this.onSave,
  });

  @override
  Widget build(BuildContext context) {
    return _InputCard(
      title: 'Your Current Age',
      description:
          'Your current age is not saved yet. Enter it here; this is separate from your millionaire goal age.',
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: controller,
              keyboardType: TextInputType.number,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(3),
                _IntegerLimitFormatter(maximum: 100),
              ],
              style: const TextStyle(color: Colors.white),
              decoration: _inputDecoration('Age in years').copyWith(
                errorText: errorText,
              ),
              onChanged: onChanged,
              onSubmitted: (_) => onSave(),
            ),
          ),
          const SizedBox(width: 12),
          ElevatedButton(
            onPressed: onSave,
            style: _goldButtonStyle(),
            child: const Text('Save Age'),
          ),
        ],
      ),
    );
  }
}

class _InvestmentInputCard extends StatelessWidget {
  final double currentInvestmentBalance;
  final TextEditingController returnController;
  final TextEditingController contributionController;
  final ValueChanged<String> onReturnChanged;
  final ValueChanged<String> onContributionChanged;

  const _InvestmentInputCard({
    required this.currentInvestmentBalance,
    required this.returnController,
    required this.contributionController,
    required this.onReturnChanged,
    required this.onContributionChanged,
  });

  @override
  Widget build(BuildContext context) {
    return _InputCard(
      title: 'Investment Information',
      description:
          'Current investment account balances are taken from your Assets. Contributions are added at the end of each month.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _ProjectionMetric(
            label: 'Current investment balance',
            value: formatCurrency(currentInvestmentBalance),
          ),
          const SizedBox(height: 12),
          LayoutBuilder(
            builder: (context, constraints) {
              final returnField = _ProjectionTextField(
                label: 'Expected annual return',
                controller: returnController,
                suffix: '%',
                onChanged: onReturnChanged,
                maximum: 20,
                allowDecimal: true,
              );
              final contributionField = _ProjectionTextField(
                label: 'Monthly investment contribution',
                controller: contributionController,
                prefix: '\$',
                onChanged: onContributionChanged,
              );
              if (constraints.maxWidth < 480) {
                return Column(
                  children: [
                    returnField,
                    const SizedBox(height: 12),
                    contributionField,
                  ],
                );
              }
              return Row(
                children: [
                  Expanded(child: returnField),
                  const SizedBox(width: 12),
                  Expanded(child: contributionField),
                ],
              );
            },
          ),
          const SizedBox(height: 8),
          const Text(
            'A 0%–20% annual return is an assumption, not a guaranteed return.',
            style: TextStyle(color: Colors.white70, fontSize: 13),
          ),
        ],
      ),
    );
  }
}

class _SavingsInputCard extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String> onChanged;

  const _SavingsInputCard({required this.controller, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return _InputCard(
      title: 'Monthly Savings',
      description:
          'Additional cash savings outside your investment accounts. Future savings are added once per month and earn 0% interest in this estimate.',
      child: _ProjectionTextField(
        label: 'Monthly savings contribution',
        controller: controller,
        prefix: '\$',
        onChanged: onChanged,
      ),
    );
  }
}

class _MortgageInputCard extends StatelessWidget {
  final TextEditingController balanceController;
  final TextEditingController rateController;
  final TextEditingController termController;
  final double calculatorBalance;
  final double estimatedPayment;
  final ValueChanged<String> onBalanceChanged;
  final ValueChanged<String> onRateChanged;
  final ValueChanged<String> onTermChanged;
  final VoidCallback onUseCalculatorBalance;

  const _MortgageInputCard({
    required this.balanceController,
    required this.rateController,
    required this.termController,
    required this.calculatorBalance,
    required this.estimatedPayment,
    required this.onBalanceChanged,
    required this.onRateChanged,
    required this.onTermChanged,
    required this.onUseCalculatorBalance,
  });

  @override
  Widget build(BuildContext context) {
    return _InputCard(
      title: 'Mortgage',
      description:
          'Mortgage balance defaults to the balance in your Debts. Enter your mortgage rate; if it is left at 0%, the projection assumes no interest.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _ProjectionMetric(
            label: 'Mortgage balance in Net Worth Calculator',
            value: formatCurrency(calculatorBalance),
          ),
          const SizedBox(height: 10),
          _ProjectionTextField(
            label: 'Outstanding mortgage balance',
            controller: balanceController,
            prefix: '\$',
            onChanged: onBalanceChanged,
          ),
          const SizedBox(height: 12),
          LayoutBuilder(
            builder: (context, constraints) {
              final rateField = _ProjectionTextField(
                label: 'Annual mortgage rate',
                controller: rateController,
                suffix: '%',
                onChanged: onRateChanged,
                maximum: 20,
                allowDecimal: true,
              );
              final termField = _ProjectionTextField(
                label: 'Remaining term',
                controller: termController,
                suffix: 'years',
                onChanged: onTermChanged,
                maximum: 60,
                allowDecimal: false,
              );
              if (constraints.maxWidth < 480) {
                return Column(
                  children: [
                    rateField,
                    const SizedBox(height: 12),
                    termField,
                  ],
                );
              }
              return Row(
                children: [
                  Expanded(child: rateField),
                  const SizedBox(width: 12),
                  Expanded(child: termField),
                ],
              );
            },
          ),
          Align(
            alignment: Alignment.centerLeft,
            child: TextButton.icon(
              onPressed: onUseCalculatorBalance,
              icon: const Icon(Icons.sync),
              label: const Text('Use calculator balance'),
              style: TextButton.styleFrom(
                foregroundColor: AppColors.accentYellow,
              ),
            ),
          ),
          Text(
            'Estimated monthly principal and interest: ${formatCurrency(estimatedPayment)}',
            style: const TextStyle(
              color: AppColors.accentYellow,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'The term defaults to 30 years. Only principal reduction increases projected home equity; mortgage interest and property appreciation are excluded.',
            style: TextStyle(color: Colors.white70, fontSize: 13, height: 1.35),
          ),
        ],
      ),
    );
  }
}

class _ProjectionTextField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final String? prefix;
  final String? suffix;
  final double? maximum;
  final bool allowDecimal;

  const _ProjectionTextField({
    required this.label,
    required this.controller,
    required this.onChanged,
    this.prefix,
    this.suffix,
    this.maximum,
    this.allowDecimal = true,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: TextInputType.numberWithOptions(decimal: allowDecimal),
      inputFormatters: [
        _ProjectionNumberFormatter(
          maximum: maximum,
          allowDecimal: allowDecimal,
        ),
      ],
      style: const TextStyle(color: Colors.white),
      decoration: _inputDecoration(label).copyWith(
        prefixText: prefix == null ? null : '$prefix ',
        suffixText: suffix,
        prefixStyle: const TextStyle(color: Colors.white70),
        suffixStyle: const TextStyle(color: Colors.white70),
      ),
      onChanged: onChanged,
    );
  }
}

class _InputCard extends StatelessWidget {
  final String title;
  final String description;
  final Widget child;

  const _InputCard({
    required this.title,
    required this.description,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.cardBlue,
      elevation: 6,
      shadowColor: Colors.black38,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              title,
              style: const TextStyle(
                color: AppColors.accentYellow,
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              description,
              style: const TextStyle(color: Colors.white70, height: 1.35),
            ),
            const SizedBox(height: 14),
            child,
          ],
        ),
      ),
    );
  }
}

class _ProjectionChartCard extends StatelessWidget {
  final List<ProjectionPoint> points;

  const _ProjectionChartCard({required this.points});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.cardBlue,
      elevation: 6,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Projected Net Worth',
              style: TextStyle(
                color: AppColors.accentYellow,
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              height: 230,
              width: double.infinity,
              child: CustomPaint(
                painter: _ProjectionChartPainter(points: points),
              ),
            ),
            const Text(
              'The gold line marks the \$1,000,000 goal.',
              style: TextStyle(color: Colors.white70, fontSize: 13),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProjectionChartPainter extends CustomPainter {
  final List<ProjectionPoint> points;

  const _ProjectionChartPainter({required this.points});

  @override
  void paint(Canvas canvas, Size size) {
    const left = 48.0;
    const rightInset = 12.0;
    const top = 28.0;
    const bottomInset = 28.0;
    final right = size.width - rightInset;
    final bottom = size.height - bottomInset;
    final plotHeight = bottom - top;
    final plotWidth = right - left;
    if (plotWidth <= 0 || plotHeight <= 0) return;

    final minValue = math.min(
      0.0,
      points
          .map((point) => point.netWorth)
          .reduce((a, b) => math.min(a, b).toDouble()),
    ).toDouble();
    final maxValue = math.max(
      FinancialFreedomProjection.millionaireGoal,
      points
          .map((point) => point.netWorth)
          .reduce((a, b) => math.max(a, b).toDouble()),
    ).toDouble();
    final valueRange = math.max(1.0, maxValue - minValue).toDouble();
    final maxMonth = math.max(1, points.last.month).toDouble();
    final goalY = bottom -
        ((FinancialFreedomProjection.millionaireGoal - minValue) / valueRange) *
            plotHeight;

    final axisPaint = Paint()
      ..color = Colors.white30
      ..strokeWidth = 1;
    canvas.drawLine(Offset(left, top), Offset(left, bottom), axisPaint);
    canvas.drawLine(Offset(left, bottom), Offset(right, bottom), axisPaint);
    _drawDashedLine(
      canvas,
      Offset(left, goalY),
      Offset(right, goalY),
      Paint()
        ..color = AppColors.accentYellow
        ..strokeWidth = 2,
    );
    _drawText(canvas, '\$1M goal', Offset(left + 5, goalY - 19),
        color: AppColors.accentYellow, fontSize: 12);
    _drawText(canvas, 'Now', Offset(left, bottom + 7), fontSize: 11);
    _drawText(
      canvas,
      '${(maxMonth / 12).ceil()} years',
      Offset(right - 52, bottom + 7),
      fontSize: 11,
    );

    final path = Path();
    for (var index = 0; index < points.length; index++) {
      final point = points[index];
      final x = left + (point.month / maxMonth) * plotWidth;
      final y = bottom - ((point.netWorth - minValue) / valueRange) * plotHeight;
      if (index == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    canvas.drawPath(
      path,
      Paint()
        ..color = Colors.white
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );
    final last = points.last;
    final lastX = left + (last.month / maxMonth) * plotWidth;
    final lastY = bottom - ((last.netWorth - minValue) / valueRange) * plotHeight;
    canvas.drawCircle(
      Offset(lastX, lastY),
      5,
      Paint()..color = AppColors.accentYellow,
    );
  }

  void _drawDashedLine(Canvas canvas, Offset start, Offset end, Paint paint) {
    const dashLength = 7.0;
    const gapLength = 5.0;
    final distance = (end - start).distance;
    final direction = (end - start) / distance;
    var drawn = 0.0;
    while (drawn < distance) {
      final segmentEnd = math.min(drawn + dashLength, distance).toDouble();
      canvas.drawLine(
        start + direction * drawn,
        start + direction * segmentEnd,
        paint,
      );
      drawn += dashLength + gapLength;
    }
  }

  void _drawText(
    Canvas canvas,
    String text,
    Offset position, {
    Color color = Colors.white70,
    double fontSize = 12,
  }) {
    final painter = TextPainter(
      text: TextSpan(
        text: text,
        style: TextStyle(color: color, fontSize: fontSize),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    painter.paint(canvas, position);
  }

  @override
  bool shouldRepaint(covariant _ProjectionChartPainter oldDelegate) =>
      oldDelegate.points != points;
}

class _ProjectionExplanationCard extends StatelessWidget {
  const _ProjectionExplanationCard();

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.cardBlue,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
      child: ExpansionTile(
        iconColor: AppColors.accentYellow,
        collapsedIconColor: AppColors.accentYellow,
        title: const Text(
          'How This Projection Works',
          style: TextStyle(
            color: AppColors.accentYellow,
            fontWeight: FontWeight.bold,
          ),
        ),
        childrenPadding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
        children: const [
          Text(
            'Investments grow through monthly compounding, and monthly contributions are added at the end of each month. Monthly savings add cash to net worth without investment returns. Mortgage principal payments increase home equity, while mortgage interest does not. The projection assumes no property appreciation and is an estimate based on your inputs, not a guarantee.',
            style: TextStyle(color: Colors.white, height: 1.45),
          ),
        ],
      ),
    );
  }
}

class _ProjectionNumberFormatter extends TextInputFormatter {
  final double? maximum;
  final bool allowDecimal;

  _ProjectionNumberFormatter({required this.maximum, required this.allowDecimal});

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final pattern = allowDecimal ? r'^\d*\.?\d{0,2}$' : r'^\d*$';
    if (!RegExp(pattern).hasMatch(newValue.text)) return oldValue;
    final parsed = double.tryParse(newValue.text);
    final limit = maximum;
    if (limit != null && parsed != null && parsed > limit) {
      return oldValue;
    }
    return newValue;
  }
}

class _IntegerLimitFormatter extends TextInputFormatter {
  final int maximum;

  _IntegerLimitFormatter({required this.maximum});

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final value = int.tryParse(newValue.text);
    if (value != null && value > maximum) return oldValue;
    return newValue;
  }
}

InputDecoration _inputDecoration(String label) => InputDecoration(
      labelText: label,
      labelStyle: const TextStyle(color: Colors.white70),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Colors.white54),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppColors.accentYellow, width: 2),
      ),
    );

ButtonStyle _goldButtonStyle() => ElevatedButton.styleFrom(
      backgroundColor: AppColors.accentYellow,
      foregroundColor: AppColors.cardBlue,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    );

String _numberText(double value) =>
    value == value.roundToDouble() ? value.toStringAsFixed(0) : value.toString();

String _formatDuration(int months) {
  final years = months ~/ 12;
  final remainingMonths = months % 12;
  if (years == 0) return '$remainingMonths ${remainingMonths == 1 ? 'month' : 'months'}';
  if (remainingMonths == 0) return '$years ${years == 1 ? 'year' : 'years'}';
  return '$years ${years == 1 ? 'year' : 'years'}, '
      '$remainingMonths ${remainingMonths == 1 ? 'month' : 'months'}';
}
