import 'package:flutter/material.dart';

class AppTheme {
  static const Color primaryColor = Color(0xFF0C5143); // أخضر غامق
  static const Color secondaryColor = Color(0xFFF4B823); // ذهبي/أصفر
  static const Color backgroundColor = Color(0xFFFBF8EE); // بيج فاتح للخلفية

  static ThemeData get lightTheme {
    return ThemeData(
      primaryColor: primaryColor,
      scaffoldBackgroundColor: backgroundColor,
      fontFamily: 'Cairo', // أو أي خط عربي متوفر لديك
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryColor,
        secondary: secondaryColor,
      ),
    );
  }
}