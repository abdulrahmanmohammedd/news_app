import 'package:flutter/material.dart';
import 'app_colors.dart'; // تأكد من مسار استدعاء ملف الألوان عندك

class AppStyles {
  // Gray Styles
  static TextStyle medium12Gray = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    color: AppColors.grayColor, // تأكد من اسم اللون الرمادي في AppColors
  );

  // Black Styles (Light Theme)
  static TextStyle medium14Black = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: AppColors.blackColor,
  );

  static TextStyle bold16Black = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.bold,
    color: AppColors.blackColor,
  );

  static TextStyle medium20Black = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w500,
    color: AppColors.blackColor,
  );

  static TextStyle medium24Black = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w500,
    color: AppColors.blackColor,
  );

  // White Styles (Dark Theme)
  static TextStyle medium14White = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: AppColors.whiteColor,
  );

  static TextStyle bold16White = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.bold,
    color: AppColors.whiteColor,
  );

  static TextStyle medium20White = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w500,
    color: AppColors.whiteColor,
  );

  static TextStyle medium24White = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w500,
    color: AppColors.whiteColor,
  );
}