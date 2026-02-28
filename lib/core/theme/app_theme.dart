import 'package:flutter/material.dart';
import 'package:scalex_rfid_scanner/core/theme/app_colors.dart';


class AppTheme {
  AppTheme._();

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.mainBlack,
        brightness: Brightness.light,
      ),
      scaffoldBackgroundColor: AppColors.mainBlack,
      textTheme: const TextTheme(
        displayLarge: TextStyle(color: AppColors.mainWhite, fontSize: 28, fontWeight: FontWeight.bold),
        displayMedium: TextStyle(color: AppColors.mainWhite, fontSize: 24, fontWeight: FontWeight.bold),
        displaySmall: TextStyle(color: AppColors.mainWhite, fontSize: 20, fontWeight: FontWeight.w600),
        headlineMedium: TextStyle(color: AppColors.mainWhite, fontSize: 18, fontWeight: FontWeight.w600),
        headlineSmall: TextStyle(color: AppColors.mainWhite, fontSize: 16, fontWeight: FontWeight.w600),
        titleLarge: TextStyle(color: AppColors.mainWhite, fontSize: 16, fontWeight: FontWeight.w600),
        titleMedium: TextStyle(color: AppColors.mainWhite, fontSize: 14, fontWeight: FontWeight.w500),
        bodyLarge: TextStyle(color: AppColors.mainWhite, fontSize: 16),
        bodyMedium: TextStyle(color: AppColors.mainWhite, fontSize: 14),
        labelLarge: TextStyle(color: AppColors.mainWhite, fontSize: 14, fontWeight: FontWeight.w600),
      ),
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.mainBlack,
        brightness: Brightness.dark,
      ),
      scaffoldBackgroundColor: AppColors.mainBlack,
      textTheme: const TextTheme(
        displayLarge: TextStyle(color: AppColors.mainWhite, fontSize: 28, fontWeight: FontWeight.bold),
        displayMedium: TextStyle(color: AppColors.mainWhite, fontSize: 24, fontWeight: FontWeight.bold),
        displaySmall: TextStyle(color: AppColors.mainWhite, fontSize: 20, fontWeight: FontWeight.w600),
        headlineMedium: TextStyle(color: AppColors.mainWhite, fontSize: 18, fontWeight: FontWeight.w600),
        headlineSmall: TextStyle(color: AppColors.mainWhite, fontSize: 16, fontWeight: FontWeight.w600),
        titleLarge: TextStyle(color: AppColors.mainWhite, fontSize: 16, fontWeight: FontWeight.w600),
        titleMedium: TextStyle(color: AppColors.mainWhite, fontSize: 14, fontWeight: FontWeight.w500),
        bodyLarge: TextStyle(color: AppColors.mainWhite, fontSize: 16),
        bodyMedium: TextStyle(color: AppColors.mainWhite, fontSize: 14),
        labelLarge: TextStyle(color: AppColors.mainWhite, fontSize: 14, fontWeight: FontWeight.w600),
      ),
    );
  }
}
