import 'package:flutter/material.dart';

import 'info_card.dart';

class ProgressCard extends StatelessWidget {
  const ProgressCard({super.key});

  @override
  Widget build(BuildContext context) {
    return const InfoCard(
      title: 'Financial Freedom Progress',
      value: '15%',
      animationDelay: 180,
    );
  }
}
