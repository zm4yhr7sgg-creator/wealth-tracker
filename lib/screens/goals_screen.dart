import 'package:flutter/material.dart';

import '../models/net_worth_state.dart';
import '../theme/app_theme.dart';
import '../widgets/animated_card_entrance.dart';
import '../widgets/net_worth_card.dart';

class GoalsScreen extends StatelessWidget {
  final NetWorthState state;
  final VoidCallback onEditGoal;

  const GoalsScreen({
    super.key,
    required this.state,
    required this.onEditGoal,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: state,
      builder: (context, _) => Scaffold(
      backgroundColor: AppColors.backgroundBlue,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Center(
            child: SizedBox(
              width: 310,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const SizedBox(height: 24),
                  const Icon(
                    Icons.flag,
                    color: AppColors.accentYellow,
                    size: 56,
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Goals',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: AppColors.accentYellow,
                      fontSize: 34,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 20),
                  AnimatedCardEntrance(
                    child: Card(
                      color: AppColors.cardBlue,
                      elevation: 6,
                      shadowColor: Colors.black38,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(22),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 22,
                          vertical: 24,
                        ),
                        child: Column(
                          children: [
                            GoalDetail(
                              label: 'Goal Name',
                              value:
                                  'Millionaire by Age ${state.targetMillionaireAge}',
                            ),
                            const SizedBox(height: 20),
                            GoalDetail(
                              label: 'Financial Goal Amount',
                              value: formatCurrency(
                                NetWorthState.financialGoalAmount,
                              ),
                            ),
                            const SizedBox(height: 20),
                            GoalDetail(
                              label: 'Current Net Worth',
                              value: formatCurrency(state.currentNetWorth),
                            ),
                            const SizedBox(height: 20),
                            Text(
                              '${state.goalProgressPercentage.toStringAsFixed(1)}% complete',
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 10),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(20),
                              child: LinearProgressIndicator(
                                value: state.goalProgressFraction,
                                minHeight: 14,
                                backgroundColor: AppColors.progressTrackBlue,
                                valueColor: const AlwaysStoppedAnimation<Color>(
                                  AppColors.accentYellow,
                                ),
                              ),
                            ),
                            const SizedBox(height: 20),
                            GoalDetail(
                              label: 'Projected Completion Date',
                              value: 'Age ${state.targetMillionaireAge}',
                            ),
                            const SizedBox(height: 24),
                            ElevatedButton(
                              onPressed: onEditGoal,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.accentYellow,
                                foregroundColor: AppColors.cardBlue,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 30,
                                  vertical: 15,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(22),
                                ),
                              ),
                              child: const Text(
                                'Edit Goal',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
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

class GoalDetail extends StatelessWidget {
  final String label;
  final String value;

  const GoalDetail({
    super.key,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          label,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: AppColors.accentYellow,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          value,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: AppColors.accentYellow,
            fontSize: 26,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
