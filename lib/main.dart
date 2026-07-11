import 'package:flutter/material.dart';

import 'navigation/main_navigation_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const WealthTrackerApp());
}

class WealthTrackerApp extends StatelessWidget {
  const WealthTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Wealth Tracker',
      theme: AppTheme.lightTheme,
      home: const MainNavigationScreen(),
    );
  }
}
