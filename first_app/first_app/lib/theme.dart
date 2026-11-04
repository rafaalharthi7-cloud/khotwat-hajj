import 'package:flutter/material.dart';

/// هوية خطوة حاج — كحلي داكن + ذهبي (نفس الموقع website/assets/css/style.css)
class AppTheme {
  static const Color primaryColor = Color(0xFFB8975F); // الذهبي: الأزرار والعناصر الأساسية
  static const Color primaryDark = Color(0xFF161D27); // أغمق كحلي
  static const Color primaryLight = Color(0xFF332F2A); // خلفية ذهبية خفيفة
  static const Color secondaryColor = Color(0xFFC9A86A);
  static const Color goldLight = Color(0xFF3A3426);
  static const Color backgroundColor = Color(0xFF1F2733);
  static const Color soft = Color(0xFF283141);
  static const Color card = Color(0xFF262F3D);
  static const Color text = Color(0xFFF1EEE6);
  static const Color muted = Color(0xFFA4ACB9);
  static const Color line = Color(0xFF3A4558);
  static const Color green = Color(0xFF5CC08A);
  static const Color red = Color(0xFFE57368);
  static const Color orange = Color(0xFFE0A24A);
  static const Color redBg = Color(0x26E57368);
  static const Color greenBg = Color(0x265CC08A);
  static const Color infoBg = Color(0x1F6EA8D6);
  static const Color greyBg = Color(0x24A4ACB9);

  static ThemeData get lightTheme => theme;

  static ThemeData get theme {
    final scheme = ColorScheme.fromSeed(
      seedColor: primaryColor,
      brightness: Brightness.dark,
      primary: primaryColor,
      onPrimary: Colors.white,
      secondary: secondaryColor,
      surface: card,
      onSurface: text,
    );
    final radius = BorderRadius.circular(14);
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: scheme,
      primaryColor: primaryColor,
      scaffoldBackgroundColor: backgroundColor,
      dividerColor: line,
      appBarTheme: const AppBarTheme(
        backgroundColor: backgroundColor,
        foregroundColor: text,
        centerTitle: true,
        elevation: 0,
        scrolledUnderElevation: 0,
        shape: Border(bottom: BorderSide(color: line)),
        titleTextStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: text),
      ),
      cardTheme: CardThemeData(color: card, elevation: 0, margin: const EdgeInsets.only(bottom: 12), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18))),
      dialogTheme: const DialogThemeData(backgroundColor: card),
      bottomSheetTheme: const BottomSheetThemeData(backgroundColor: card),
      snackBarTheme: const SnackBarThemeData(contentTextStyle: TextStyle(color: Colors.white)),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: soft,
        labelStyle: const TextStyle(color: muted),
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        border: OutlineInputBorder(borderRadius: radius, borderSide: const BorderSide(color: line)),
        enabledBorder: OutlineInputBorder(borderRadius: radius, borderSide: const BorderSide(color: line, width: 1.5)),
        focusedBorder: OutlineInputBorder(borderRadius: radius, borderSide: const BorderSide(color: primaryColor, width: 1.5)),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
          foregroundColor: Colors.white,
          disabledBackgroundColor: const Color(0xFF4A4436),
          minimumSize: const Size.fromHeight(52),
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: secondaryColor,
          minimumSize: const Size.fromHeight(48),
          side: const BorderSide(color: primaryColor, width: 1.5),
          textStyle: const TextStyle(fontWeight: FontWeight.w600),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        ),
      ),
      textButtonTheme: TextButtonThemeData(style: TextButton.styleFrom(foregroundColor: secondaryColor)),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: primaryDark,
        indicatorColor: primaryLight,
        iconTheme: WidgetStateProperty.resolveWith((s) => IconThemeData(color: s.contains(WidgetState.selected) ? secondaryColor : muted)),
        labelTextStyle: WidgetStateProperty.resolveWith(
            (s) => TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: s.contains(WidgetState.selected) ? secondaryColor : muted)),
      ),
    );
  }
}
