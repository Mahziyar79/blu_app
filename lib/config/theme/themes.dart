import 'package:flutter/material.dart';
import 'package:blu_app/res/colors.dart';

ThemeData lightTheme() {
  return ThemeData(
    brightness: Brightness.light,
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.primaryColor,
      brightness: Brightness.light,
    ),
    scaffoldBackgroundColor: AppColors.scaffoldBg,
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.scaffoldBg,
      foregroundColor: AppColors.title,
      elevation: 0,
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: AppColors.white,
      selectedItemColor: AppColors.primaryColor,
      unselectedItemColor: AppColors.caption,
      type: BottomNavigationBarType.fixed,
    ),

    textTheme: const TextTheme(
      headlineLarge: TextStyle(color: AppColors.title),
      headlineMedium: TextStyle(color: AppColors.title),
      headlineSmall: TextStyle(color: AppColors.title),
      bodyLarge: TextStyle(color: AppColors.body),
      bodyMedium: TextStyle(color: AppColors.body),
      bodySmall: TextStyle(color: AppColors.caption),
    ),
  );
}

ThemeData darkTheme() {
  return ThemeData(
    brightness: Brightness.dark,
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.darkPrimaryColor,
      brightness: Brightness.dark,
    ),
    scaffoldBackgroundColor: AppColors.darkScaffoldBg,
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.darkScaffoldBg,
      foregroundColor: AppColors.darkTitle,
      elevation: 0,
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: AppColors.darkSurface,
      selectedItemColor: AppColors.darkPrimaryColor,
      unselectedItemColor: AppColors.darkCaption,
      type: BottomNavigationBarType.fixed,
    ),

    textTheme: const TextTheme(
      headlineLarge: TextStyle(color: AppColors.darkTitle),
      headlineMedium: TextStyle(color: AppColors.darkTitle),
      headlineSmall: TextStyle(color: AppColors.darkTitle),
      bodyLarge: TextStyle(color: AppColors.darkBody),
      bodyMedium: TextStyle(color: AppColors.darkBody),
      bodySmall: TextStyle(color: AppColors.darkCaption),
    ),
  );
}
