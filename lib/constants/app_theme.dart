import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTheme {
  // We can use a clean Urdu/Arabic font from Google Fonts like 'Amiri' or 'Noto Nastaliq Urdu' if available,
  // or fallback to Arial as requested until custom fonts are loaded.
  // For 'Mihrab' feel, typical Arabic fonts work best.

  static const TextStyle arabicTextStyle = TextStyle(
    fontFamily: 'AlMushaf',
    fontFamilyFallback: ['Noorehira', 'Arial', 'sans-serif'],
    fontSize: 28,
    height: 1.6,
  );

  static const TextStyle urduTextStyle = TextStyle(
    fontFamily: 'Jameel Noori Nastaleeq',
    fontFamilyFallback: ['Noto Nastaliq Urdu', 'Arial', 'sans-serif'],
    fontSize: 22,
    height: 2.0,
  );

  static ThemeData darkTheme(String fontFamily) {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.primaryBackground,
      primaryColor: AppColors.goldAccent,
      colorScheme: ColorScheme.dark(
        primary: AppColors.goldAccent,
        surface: AppColors.surfaceColor,
        onSurface: AppColors.textPrimary,
      ),
      fontFamily: fontFamily.isEmpty ? 'Jameel Noori Nastaleeq' : fontFamily,
      textTheme: TextTheme(
        headlineLarge: TextStyle(
          fontSize: 32,
          fontWeight: FontWeight.bold,
          color: AppColors.goldAccent,
          fontFamily: fontFamily.isEmpty ? 'Jameel Noori Nastaleeq' : fontFamily,
        ),
        bodyLarge: TextStyle(
          fontSize: 20,
          color: AppColors.textPrimary,
          height: 1.8,
          fontFamily: fontFamily.isEmpty ? 'Jameel Noori Nastaleeq' : fontFamily,
        ),
      ),
      useMaterial3: true,
    );
  }

  static ThemeData lightTheme(String fontFamily) {
    return ThemeData(
      brightness: Brightness.light,
      scaffoldBackgroundColor: AppColors.lightBackground,
      primaryColor: AppColors.goldAccent,
      colorScheme: ColorScheme.light(
        primary: AppColors.goldAccent,
        surface: AppColors.lightSurface,
        onSurface: AppColors.lightTextPrimary,
      ),
      fontFamily: fontFamily.isEmpty ? 'Jameel Noori Nastaleeq' : fontFamily,
      textTheme: TextTheme(
        headlineLarge: TextStyle(
          fontSize: 32,
          fontWeight: FontWeight.bold,
          color: AppColors.goldAccent,
          fontFamily: fontFamily.isEmpty ? 'Jameel Noori Nastaleeq' : fontFamily,
        ),
        bodyLarge: TextStyle(
          fontSize: 20,
          color: AppColors.lightTextPrimary,
          height: 1.8,
          fontFamily: fontFamily.isEmpty ? 'Jameel Noori Nastaleeq' : fontFamily,
        ),
      ),
      useMaterial3: true,
    );
  }
}

