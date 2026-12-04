import 'package:flutter/material.dart';

import '../models/net_worth_state.dart';
import 'info_card.dart';

class MillionaireAgeCard extends StatelessWidget {
  final NetWorthState state;

  const MillionaireAgeCard({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: state,
      builder: (context, _) {
        final projection = state.financialFreedomProjection;
        final months = projection.monthsToGoal;
        final String value;
        if (months == 0) {
          value = 'Goal Reached';
        } else if (months == null) {
          value = 'Not Reached';
        } else if (state.currentAge == null) {
          value = 'Set Current Age';
        } else {
          value = '${state.currentAge! + (months / 12).ceil()}';
        }

        return InfoCard(
          title: 'Projected Millionaire Age',
          value: value,
          animationDelay: 270,
        );
      },
    );
  }
}
