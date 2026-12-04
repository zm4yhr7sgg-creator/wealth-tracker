import 'package:flutter/material.dart';

import '../models/net_worth_state.dart';
import '../theme/app_theme.dart';
import '../widgets/goal_card.dart';
import '../widgets/millionaire_age_card.dart';
import '../widgets/net_worth_card.dart';
import '../widgets/progress_card.dart';
import '../widgets/wealth_score_card.dart';

class HomeScreen extends StatelessWidget {
  final NetWorthState netWorthState;
  final VoidCallback onOpenCalculator;
  final VoidCallback onOpenWealthScore;
  final VoidCallback onOpenFinancialFreedom;

  const HomeScreen({
    super.key,
    required this.netWorthState,
    required this.onOpenCalculator,
    required this.onOpenWealthScore,
    required this.onOpenFinancialFreedom,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundBlue,
      appBar: AppBar(
        title: const Text(
          'Wealth Tracker',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Center(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                WealthScoreCard(
                  state: netWorthState,
                  onTap: onOpenWealthScore,
                ),
                const SizedBox(height: 20),
                NetWorthCard(
                  state: netWorthState,
                  onTap: onOpenCalculator,
                ),
                const SizedBox(height: 20),
                ProgressCard(
                  state: netWorthState,
                  onTap: onOpenFinancialFreedom,
                ),
                const SizedBox(height: 24),
                const GoalCard(),
                const SizedBox(height: 30),
                MillionaireAgeCard(state: netWorthState),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
