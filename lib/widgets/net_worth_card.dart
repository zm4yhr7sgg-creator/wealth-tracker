import 'package:flutter/material.dart';

import 'info_card.dart';

class NetWorthCard extends StatelessWidget {
  const NetWorthCard({super.key});

  @override
  Widget build(BuildContext context) {
    return const InfoCard(
      title: 'Net Worth',
      value: '\$25,000',
      animationDelay: 90,
    );
  }
}
