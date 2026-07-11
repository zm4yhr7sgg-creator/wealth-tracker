import 'package:flutter/material.dart';

import 'info_card.dart';

class WealthScoreCard extends StatelessWidget {
  const WealthScoreCard({super.key});

  @override
  Widget build(BuildContext context) {
    return const InfoCard(
      title: 'Wealth Score',
      value: '85',
      animationDelay: 0,
    );
  }
}
