import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import 'animated_card_entrance.dart';

class GoalCard extends StatelessWidget {
  const GoalCard({super.key});

  @override
  Widget build(BuildContext context) {
    return AnimatedCardEntrance(
      delayMilliseconds: 220,
      child: Column(
        children: [
          const Text(
            'Next Goal',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: AppColors.accentYellow,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            '\$27,000',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: AppColors.accentYellow,
              fontSize: 34,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 14),
          Center(
            child: SizedBox(
              width: 180,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: const LinearProgressIndicator(
                  value: 0.93,
                  minHeight: 14,
                  backgroundColor: AppColors.progressTrackBlue,
                  valueColor: AlwaysStoppedAnimation<Color>(
                    AppColors.accentYellow,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
