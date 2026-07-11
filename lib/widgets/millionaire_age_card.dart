import 'package:flutter/material.dart';

import 'info_card.dart';

class MillionaireAgeCard extends StatelessWidget {
  const MillionaireAgeCard({super.key});

  @override
  Widget build(BuildContext context) {
    return const InfoCard(
      title: 'Projected Millionaire Age',
      value: '45',
      animationDelay: 270,
    );
  }
}
