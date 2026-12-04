import 'package:flutter/material.dart';

import '../models/net_worth_state.dart';
import 'info_card.dart';

class ProgressCard extends StatelessWidget {
  final NetWorthState state;
  final VoidCallback onTap;

  const ProgressCard({
    super.key,
    required this.state,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: state,
      builder: (context, _) => InfoCard(
        title: 'Financial Freedom Progress',
        value: '${state.millionaireProgressPercentage.toStringAsFixed(1)}%',
        animationDelay: 180,
        onTap: onTap,
      ),
    );
  }
}
