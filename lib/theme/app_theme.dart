import 'package:flutter/material.dart';

class AppColors {
  static const background = Color(0xFFFFFCF8),
      cream = Color(0xFFF8F0E5),
      nude = Color(0xFFEAD8C5);
  static const lightBrown = Color(0xFFC8A98B),
      primary = Color(0xFF714F3A),
      dark = Color(0xFF3F2A20);
  static const sage = Color(0xFFDDE5D5),
      text = Color(0xFF332620),
      secondary = Color(0xFF76665D);
  static const border = Color(0xFFE8DED4),
      success = Color(0xFF718363),
      error = Color(0xFFB65C5C);
}

class AppTheme {
  static ThemeData get light => ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: AppColors.background,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      surface: AppColors.background,
    ),
    textTheme: const TextTheme(
      bodyMedium: TextStyle(color: AppColors.text, fontSize: 15),
      headlineMedium: TextStyle(
        color: AppColors.dark,
        fontWeight: FontWeight.w800,
      ),
      titleLarge: TextStyle(color: AppColors.dark, fontWeight: FontWeight.w800),
      titleMedium: TextStyle(
        color: AppColors.dark,
        fontWeight: FontWeight.w700,
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.all(16),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppColors.border),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppColors.border),
      ),
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: Colors.white,
      surfaceTintColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: Colors.white,
      surfaceTintColor: Colors.white,
      modalBackgroundColor: Colors.white,
    ),
  );
}
