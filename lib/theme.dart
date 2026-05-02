import 'package:flutter/material.dart';

class AppColors {
  static const Color homeBackground = Color(0xFFF7E3BD);
  static const Color cardBackground = Color(0xFFF5F5F5);
  static const Color gameBackground = Color(0xFFFCF5E2);
  static const Color textColor = Color(0xFF333333);
  static const Color grayTextColor = Color(0xFF666666);
  static const Color primaryTextColor = Color(0xFF000000);
  static const Color primaryColor = Color(0xFF8B4513);
  static const Color accentColor = Color(0xFFFF8C00);
  static const Color errorColor = Color(0xFFDC143C);
  static const Color successColor = Color(0xFF228B22);
  static const Color warningColor = Color(0xFFFFA500);
  static const Color gameCardBackground = Color(0xFFFFFFFF);
  static const Color gameCardShadow = Color(0x1A000000);
  static const Color gameCardBorder = Color(0xFFE0E0E0);
  static const Color easyColor = Color(0xFF32CD32);
  static const Color mediumColor = Color(0xFFFF8C00);
  static const Color hardColor = Color(0xFFDC143C);
  static const Color gradientStart = Color(0xFF8B4513);
  static const Color gradientEnd = Color(0xFFD2691E);
  static const Color glowColor = Color(0xFF8B4513);
  static const Color shimmerColor = Color(0xFFF0F0F0);
}

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      brightness: Brightness.light,
      primaryColor: AppColors.primaryColor,
      scaffoldBackgroundColor: AppColors.gameBackground,
      colorScheme: ColorScheme.light(
        primary: AppColors.primaryColor,
        secondary: AppColors.accentColor,
        surface: AppColors.gameCardBackground,
        surfaceContainerHighest: AppColors.gameBackground,
        error: AppColors.errorColor,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.homeBackground,
        elevation: 0,
        titleTextStyle: TextStyle(
          color: AppColors.primaryTextColor,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
        iconTheme: IconThemeData(color: AppColors.primaryTextColor),
      ),
      textTheme: const TextTheme(
        headlineLarge: TextStyle(color: AppColors.textColor, fontSize: 28, fontWeight: FontWeight.bold, letterSpacing: 0.5),
        headlineMedium: TextStyle(color: AppColors.textColor, fontSize: 22, fontWeight: FontWeight.bold, letterSpacing: 0.3),
        bodyLarge: TextStyle(color: AppColors.textColor, fontSize: 16, letterSpacing: 0.2),
        bodyMedium: TextStyle(color: AppColors.grayTextColor, fontSize: 14, letterSpacing: 0.1),
        bodySmall: TextStyle(color: AppColors.grayTextColor, fontSize: 12, letterSpacing: 0.1),
      ),
      cardTheme: CardThemeData(
        color: AppColors.gameCardBackground,
        elevation: 4,
        shadowColor: AppColors.gameCardShadow,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: AppColors.gameCardBorder, width: 1),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryColor,
          foregroundColor: Colors.white,
          elevation: 2,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),
    );
  }
}
