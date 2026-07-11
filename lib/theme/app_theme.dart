import 'package:flutter/material.dart';

class AppColors {
  static const Color backgroundBlue = Color(0xFF3F9CFF);
  static const Color cardBlue = Color(0xFF1976D2);
  static const Color accentYellow = Color(0xFFFFD54F);
  static const Color progressTrackBlue = Color(0xFFBBDEFB);
}

class AppTheme {
  static final ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: AppColors.backgroundBlue,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.backgroundBlue,
      brightness: Brightness.light,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.cardBlue,
      foregroundColor: AppColors.accentYellow,
      centerTitle: true,
      elevation: 0,
    ),
  );
}
