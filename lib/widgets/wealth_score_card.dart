import 'package:flutter/material.dart';

import '../models/net_worth_state.dart';
import 'info_card.dart';

class WealthScoreCard extends StatelessWidget {
  final NetWorthState state;
  final VoidCallback onTap;

  const WealthScoreCard({
    super.key,
    required this.state,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: state,
      builder: (context, _) => InfoCard(
        title: 'Wealth Score',
        value: '${state.wealthScore}',
        animationDelay: 0,
        onTap: onTap,
      ),
    );
  }
}
