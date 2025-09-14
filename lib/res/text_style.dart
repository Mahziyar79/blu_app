import 'package:blu_app/res/colors.dart';
import 'package:flutter/material.dart';
import 'package:blu_app/gen/fonts.gen.dart';

class LightAppTextStyle {
  LightAppTextStyle._();

  static const TextStyle title = TextStyle(
    fontFamily: FontFamily.dana,
    fontWeight: FontWeight.w400,
    fontSize: 14,
    color: AppColors.title,
  );
  static const TextStyle caption = TextStyle(
    fontFamily: FontFamily.dana,
    fontWeight: FontWeight.w400,
    fontSize: 12,
    color: AppColors.caption,
  );
    static const TextStyle whiteTitle = TextStyle(
    fontFamily: FontFamily.dana,
    fontWeight: FontWeight.w400,
    fontSize: 14,
    color: AppColors.white,
  );

}
