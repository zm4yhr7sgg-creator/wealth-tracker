import 'package:flutter/material.dart';

import '../models/net_worth_state.dart';
import 'info_card.dart';

class NetWorthCard extends StatelessWidget {
  final NetWorthState state;
  final VoidCallback onTap;

  const NetWorthCard({
    super.key,
    required this.state,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: state,
      builder: (context, _) => InfoCard(
        title: 'Net Worth',
        value: formatCurrency(state.currentNetWorth),
        animationDelay: 90,
        onTap: onTap,
      ),
    );
  }
}

String formatCurrency(double amount) {
  final sign = amount < 0 ? '-\$' : '\$';
  final fixed = amount.abs().toStringAsFixed(2);
  final parts = fixed.split('.');
  final whole = parts.first;
  final grouped = whole.replaceAllMapped(
    RegExp(r'\B(?=(\d{3})+(?!\d))'),
    (_) => ',',
  );
  return '$sign$grouped.${parts.last}';
}
