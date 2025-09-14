import 'package:flutter/material.dart';
import 'package:blu_app/res/colors.dart';

ThemeData lightTheme() {
  return ThemeData(
    brightness: Brightness.light,
    iconTheme: IconThemeData(color: Colors.black),
    primaryColor: AppColors.primaryColor,
    scaffoldBackgroundColor: AppColors.scaffoldBg,

  );
}

ThemeData darkTheme() {
  return ThemeData(
    brightness: Brightness.dark,
    iconTheme: IconThemeData(color: Colors.white),
    primaryColor: AppColors.primaryColor,
    scaffoldBackgroundColor: AppColors.darkMainBg,

  );
}