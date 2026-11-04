import 'package:flutter/material.dart';

/// نفس هوية الموقع (website/assets/css/style.css)
class AppTheme {
  static const Color primaryColor = Color(0xFF0C5143); // أخضر
  static const Color primaryDark = Color(0xFF06291F);
  static const Color primaryLight = Color(0xFFE3EFE9);
  static const Color secondaryColor = Color(0xFFF4B823); // ذهبي
  static const Color goldLight = Color(0xFFFDF3D6);
  static const Color backgroundColor = Color(0xFFFBF8EE); // بيج
  static const Color soft = Color(0xFFF1F0E6);
  static const Color muted = Color(0xFF6B7570);
  static const Color line = Color(0xFFE6E2D4);
  static const Color green = Color(0xFF1F8A57);
  static const Color red = Color(0xFFC0392B);
  static const Color orange = Color(0xFFC77800);

  static ThemeData get lightTheme {
    final scheme = ColorScheme.fromSeed(seedColor: primaryColor, primary: primaryColor, secondary: secondaryColor, surface: Colors.white);
    final radius = BorderRadius.circular(14);
    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      primaryColor: primaryColor,
      scaffoldBackgroundColor: backgroundColor,
      appBarTheme: const AppBarTheme(
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        centerTitle: true,
        elevation: 0,
        titleTextStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
      ),
      cardTheme: CardThemeData(
        color: Colors.white,
        elevation: 0,
        margin: const EdgeInsets.only(bottom: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        border: OutlineInputBorder(borderRadius: radius, borderSide: const BorderSide(color: line)),
        enabledBorder: OutlineInputBorder(borderRadius: radius, borderSide: const BorderSide(color: line, width: 1.5)),
        focusedBorder: OutlineInputBorder(borderRadius: radius, borderSide: const BorderSide(color: primaryColor, width: 1.5)),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
          foregroundColor: Colors.white,
          minimumSize: const Size.fromHeight(52),
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: primaryColor,
          minimumSize: const Size.fromHeight(48),
          side: const BorderSide(color: primaryColor, width: 1.5),
          textStyle: const TextStyle(fontWeight: FontWeight.w600),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: Colors.white,
        indicatorColor: primaryLight,
        labelTextStyle: WidgetStateProperty.all(const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
      ),
    );
  }
}
