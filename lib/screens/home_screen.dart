import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../widgets/info_card.dart';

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
                const InfoCard(
                  title: 'Wealth Score',
                  value: '85',
                ),
                const SizedBox(height: 18),
                const InfoCard(
                  title: 'Net Worth',
                  value: '\$25,000',
                ),
                const SizedBox(height: 18),
                const InfoCard(
                  title: 'Financial Freedom Progress',
                  value: '15%',
                ),
                const SizedBox(height: 18),
                const Text(
                  'Next Goal',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: AppColors.accentYellow,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  '\$27,000',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: AppColors.accentYellow,
                    fontSize: 34,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                Center(
                  child: SizedBox(
                    width: 180,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: const LinearProgressIndicator(
                        value: 0.93,
                        minHeight: 12,
                        backgroundColor: AppColors.progressTrackBlue,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          AppColors.accentYellow,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 28),
                const InfoCard(
                  title: 'Projected Millionaire Age',
                  value: '45',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
