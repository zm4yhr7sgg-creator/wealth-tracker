import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../widgets/animated_card_entrance.dart';

class GoalsScreen extends StatelessWidget {
  const GoalsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
                            const GoalDetail(
                              label: 'Goal Name',
                              value: 'Millionaire by Age 45',
                            ),
                            const SizedBox(height: 20),
                            const GoalDetail(
                              label: 'Target Amount',
                              value: '\$1,000,000',
                            ),
                            const SizedBox(height: 20),
                            const GoalDetail(
                              label: 'Current Progress',
                              value: '\$25,000',
                            ),
                            const SizedBox(height: 20),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(20),
                              child: const LinearProgressIndicator(
                                value: 0.025,
                                minHeight: 14,
                                backgroundColor: AppColors.progressTrackBlue,
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  AppColors.accentYellow,
                                ),
                              ),
                            ),
                            const SizedBox(height: 10),
                            const Text(
                              '2.5% complete',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 20),
                            const GoalDetail(
                              label: 'Projected Completion Date',
                              value: 'Age 45',
                            ),
                            const SizedBox(height: 24),
                            ElevatedButton(
                              onPressed: () {},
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
