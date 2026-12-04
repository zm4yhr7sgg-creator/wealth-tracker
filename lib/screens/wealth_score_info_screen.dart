import 'package:flutter/material.dart';

import '../models/net_worth_state.dart';
import '../services/calculations.dart';
import '../theme/app_theme.dart';
import '../widgets/net_worth_card.dart';

class WealthScoreInfoScreen extends StatelessWidget {
  final NetWorthState state;

  const WealthScoreInfoScreen({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundBlue,
      appBar: AppBar(
        title: const Text(
          'How Your Wealth Score Works',
          style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
        ),
      ),
      body: SafeArea(
        child: AnimatedBuilder(
          animation: state,
          builder: (context, _) => SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Center(
              child: SizedBox(
                width: 720,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _InformationSection(
                      title: 'What Is Your Wealth Score?',
                      child: const Text(
                        'Your Wealth Score is a measure from 0 to 100 that compares your current net worth with an age-based financial benchmark.',
                        style: TextStyle(color: Colors.white, height: 1.45),
                      ),
                    ),
                    const SizedBox(height: 16),
                    _InformationSection(
                      title: 'How Is It Calculated?',
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: const Color(0x403F9CFF),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: const Text(
                              'Score = 50 + 20 \u00D7 log\u2082(Current Net Worth / Age-Based Benchmark)',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: AppColors.accentYellow,
                                fontSize: 17,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          const SizedBox(height: 14),
                          const Text(
                            'The benchmark is the net worth target for your age. The ratio compares your net worth with that target. The log base 2 measures how many times above or below the target you are. A score of 50 means you are at the benchmark; each doubling adds 20 points and each halving subtracts 20 points. The result is rounded to a whole number and kept between 0 and 100. A zero or negative net worth has a score of 0.',
                            style: TextStyle(color: Colors.white, height: 1.45),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    _CurrentComparison(state: state),
                    const SizedBox(height: 16),
                    _InformationSection(
                      title: 'Age-Based Benchmarks',
                      child: Column(
                        children: [
                          const _BenchmarkRow(
                            age: 'Age',
                            amount: 'Benchmark Net Worth',
                            heading: true,
                          ),
                          const Divider(color: Colors.white30, height: 16),
                          for (final benchmark
                              in Calculations.wealthBenchmarks.entries)
                            _BenchmarkRow(
                              age: benchmark.key.toString(),
                              amount: _formatBenchmark(benchmark.value),
                            ),
                          const SizedBox(height: 10),
                          const Text(
                            'Benchmarks between these ages are calculated using linear interpolation.',
                            style: TextStyle(
                              color: Colors.white70,
                              height: 1.4,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    _InformationSection(
                      title: 'Understanding Your Score',
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const _ScoreBand(
                            color: Color(0xFFE53935),
                            text: '0\u201333: Red \u2014 Below the benchmark.',
                          ),
                          const SizedBox(height: 10),
                          const _ScoreBand(
                            color: AppColors.accentYellow,
                            text:
                                '34\u201366: Yellow \u2014 Building toward or around the benchmark.',
                          ),
                          const SizedBox(height: 10),
                          const _ScoreBand(
                            color: Color(0xFF43A047),
                            text: '67\u2013100: Green \u2014 Ahead of the benchmark.',
                          ),
                          const SizedBox(height: 16),
                          const _ExampleRow(
                            score: '50',
                            meaning: 'At the age-based benchmark.',
                          ),
                          const _ExampleRow(
                            score: '70',
                            meaning: 'Twice the benchmark.',
                          ),
                          const _ExampleRow(
                            score: '30',
                            meaning: 'Half the benchmark.',
                          ),
                          const _ExampleRow(
                            score: '90',
                            meaning: 'Four times the benchmark.',
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    _InformationSection(
                      title: 'Important Note',
                      child: const Text(
                        'These benchmarks are app-defined estimates intended to help you track progress. They are not official financial standards or a guarantee of future financial success.',
                        style: TextStyle(color: Colors.white, height: 1.45),
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _CurrentComparison extends StatelessWidget {
  final NetWorthState state;

  const _CurrentComparison({required this.state});

  @override
  Widget build(BuildContext context) {
    final age = state.currentAge;
    final benchmark = age == null ? null : Calculations.benchmarkForAge(age);
    final variance = benchmark == null
        ? null
        : ((state.currentNetWorth / benchmark) - 1) * 100;
    final String comparison;
    if (variance == null) {
      comparison = 'Benchmark unavailable';
    } else if (variance == 0) {
      comparison = 'At the benchmark';
    } else {
      comparison = '${variance.abs().toStringAsFixed(1)}% '
          '${variance > 0 ? 'above' : 'below'} the benchmark';
    }

    return _InformationSection(
      title: 'Your Current Comparison',
      child: Column(
        children: [
          _MetricRow(label: 'Current age', value: age?.toString() ?? 'Not set'),
          _MetricRow(
            label: 'Current net worth',
            value: formatCurrency(state.currentNetWorth),
          ),
          _MetricRow(
            label: 'Age-based benchmark',
            value: benchmark == null
                ? 'Not available'
                : formatCurrency(benchmark),
          ),
          _MetricRow(label: 'Compared with benchmark', value: comparison),
        ],
      ),
    );
  }
}

class _InformationSection extends StatelessWidget {
  final String title;
  final Widget child;

  const _InformationSection({required this.title, required this.child});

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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                color: AppColors.accentYellow,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            child,
          ],
        ),
      ),
    );
  }
}

class _BenchmarkRow extends StatelessWidget {
  final String age;
  final String amount;
  final bool heading;

  const _BenchmarkRow({
    required this.age,
    required this.amount,
    this.heading = false,
  });

  @override
  Widget build(BuildContext context) {
    final textStyle = TextStyle(
      color: heading ? AppColors.accentYellow : Colors.white,
      fontWeight: heading ? FontWeight.bold : FontWeight.w500,
    );
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          SizedBox(width: 70, child: Text(age, style: textStyle)),
          Expanded(
            child: Text(amount, textAlign: TextAlign.right, style: textStyle),
          ),
        ],
      ),
    );
  }
}

class _ScoreBand extends StatelessWidget {
  final Color color;
  final String text;

  const _ScoreBand({required this.color, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 14,
          height: 14,
          margin: const EdgeInsets.only(top: 3, right: 10),
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(color: Colors.white, height: 1.35),
          ),
        ),
      ],
    );
  }
}

class _ExampleRow extends StatelessWidget {
  final String score;
  final String meaning;

  const _ExampleRow({required this.score, required this.meaning});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          SizedBox(
            width: 42,
            child: Text(
              score,
              style: const TextStyle(
                color: AppColors.accentYellow,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Expanded(
            child: Text(meaning, style: const TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}

class _MetricRow extends StatelessWidget {
  final String label;
  final String value;

  const _MetricRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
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
                color: AppColors.accentYellow,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

String _formatBenchmark(double amount) =>
    formatCurrency(amount).replaceFirst(RegExp(r'\.00$'), '');
