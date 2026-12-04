import 'package:flutter/material.dart';

import '../models/net_worth_state.dart';
import '../screens/millionaire_goal_screen.dart';
import '../screens/net_worth_calculator_screen.dart';
import '../screens/goals_screen.dart';
import '../screens/home_screen.dart';
import '../screens/what_if_screen.dart';
import '../screens/wealth_score_screen.dart';
import '../screens/financial_freedom_screen.dart';
import '../theme/app_theme.dart';

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int selectedIndex = 0;
  final NetWorthState netWorthState = NetWorthState();

  @override
  void dispose() {
    netWorthState.dispose();
    super.dispose();
  }

  List<Widget> get pages => [
        HomeScreen(
          netWorthState: netWorthState,
          onOpenCalculator: openCalculator,
          onOpenWealthScore: openWealthScore,
          onOpenFinancialFreedom: openFinancialFreedom,
        ),
        GoalsScreen(state: netWorthState, onEditGoal: openGoalEditor),
        WhatIfScreen(state: netWorthState),
      ];

  void openCalculator() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => NetWorthCalculatorScreen(state: netWorthState),
      ),
    );
  }

  void openGoalEditor() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => MillionaireGoalScreen(state: netWorthState),
      ),
    );
  }

  void openWealthScore() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => WealthScoreScreen(state: netWorthState),
      ),
    );
  }

  void openFinancialFreedom() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => FinancialFreedomScreen(state: netWorthState),
      ),
    );
  }

  void selectPage(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 250),
        switchInCurve: Curves.easeOut,
        switchOutCurve: Curves.easeIn,
        transitionBuilder: (child, animation) {
          return FadeTransition(
            opacity: animation,
            child: child,
          );
        },
        child: KeyedSubtree(
          key: ValueKey<int>(selectedIndex),
          child: pages[selectedIndex],
        ),
      ),
      bottomNavigationBar: ClipRRect(
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(22),
        ),
        child: BottomNavigationBar(
          currentIndex: selectedIndex,
          onTap: selectPage,
          type: BottomNavigationBarType.fixed,
          backgroundColor: AppColors.cardBlue,
          selectedItemColor: AppColors.accentYellow,
          unselectedItemColor: Colors.white70,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.flag),
              label: 'Goals',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.auto_graph),
              label: 'What If',
            ),
          ],
        ),
      ),
    );
  }
}
