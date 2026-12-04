import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import 'animated_card_entrance.dart';

class InfoCard extends StatelessWidget {
  final String title;
  final String value;
  final int animationDelay;
  final VoidCallback? onTap;
  final double width;

  const InfoCard({
    super.key,
    required this.title,
    required this.value,
    this.animationDelay = 0,
    this.onTap,
    this.width = 310,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedCardEntrance(
      delayMilliseconds: animationDelay,
      child: SizedBox(
        width: width,
        child: Card(
          color: AppColors.cardBlue,
          elevation: 6,
          shadowColor: Colors.black38,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(22),
          ),
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(22),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 22,
                vertical: 20,
              ),
              child: Column(
                children: [
                  Text(
                    title,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: AppColors.accentYellow,
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    value,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: AppColors.accentYellow,
                      fontSize: 42,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
