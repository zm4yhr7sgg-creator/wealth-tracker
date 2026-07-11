import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../widgets/goal_card.dart';
import '../widgets/millionaire_age_card.dart';
import '../widgets/net_worth_card.dart';
import '../widgets/progress_card.dart';
import '../widgets/wealth_score_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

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
                const WealthScoreCard(),
                const SizedBox(height: 20),
                const NetWorthCard(),
                const SizedBox(height: 20),
                const ProgressCard(),
                const SizedBox(height: 24),
                const GoalCard(),
                const SizedBox(height: 30),
                const MillionaireAgeCard(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
