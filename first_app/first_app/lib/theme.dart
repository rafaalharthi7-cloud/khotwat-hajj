import 'package:flutter/material.dart';

/// هوية خطوة حاج — فحمي #292A27 · بني رمادي #655D54 · زيتي #3F4935 · نحاسي #A87552 · عاجي #F3EDE3 · حجري #B9AC9A
class AppTheme {
  static const Color primaryColor = Color(0xFF655D54); // بني رمادي: الأزرار
  static const Color olive = Color(0xFF3F4935); // زيتي: لمسة بسيطة (إطار المختار، حالة «متاحة/مكتمل»)
  static const Color primaryDark = Color(0xFF292A27); // فحمي: الشريط العلوي والواجهة
  static const Color primaryLight = Color(0xFFE6E0D6); // خلفية العناصر المختارة
  static const Color secondaryColor = Color(0xFFA87552); // نحاسي: اللمسات والأرقام
  static const Color goldLight = Color(0xFFEEDFD2);
  static const Color backgroundColor = Color(0xFFF3EDE3); // عاجي
  static const Color soft = Color(0xFFEAE2D5);
  static const Color card = Color(0xFFFAF7F1);
  static const Color text = Color(0xFF292A27);
  static const Color muted = Color(0xFF655D54);
  static const Color line = Color(0xFFD9CFC1); // حجري
  static const Color green = Color(0xFF3F4935);
  static const Color red = Color(0xFFB5483D);
  static const Color orange = Color(0xFFA8742A);
  static const Color redBg = Color(0xFFF5E3DE);
  static const Color greenBg = Color(0xFFE4E6DA);
  static const Color infoBg = Color(0xFFE8E4DC);
  static const Color greyBg = Color(0xFFE9E3D6);

  static ThemeData get lightTheme => theme;

  static ThemeData get theme {
    final scheme = ColorScheme.fromSeed(
      seedColor: primaryColor,
      brightness: Brightness.light,
      primary: primaryColor,
      onPrimary: Colors.white,
      secondary: secondaryColor,
      surface: card,
      onSurface: text,
    );
    final radius = BorderRadius.circular(14);
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: scheme,
      primaryColor: primaryColor,
      scaffoldBackgroundColor: backgroundColor,
      dividerColor: line,
      appBarTheme: const AppBarTheme(
        backgroundColor: primaryDark,
        foregroundColor: backgroundColor,
        centerTitle: true,
        elevation: 0,
        scrolledUnderElevation: 0,
        shape: Border(bottom: BorderSide(color: secondaryColor, width: 2)),
        titleTextStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: backgroundColor),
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
          disabledBackgroundColor: const Color(0xFFCFC5B6),
          minimumSize: const Size.fromHeight(52),
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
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
      textButtonTheme: TextButtonThemeData(style: TextButton.styleFrom(foregroundColor: const Color(0xFF8C5E3F))),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: card,
        indicatorColor: primaryLight,
        iconTheme: WidgetStateProperty.resolveWith((s) => IconThemeData(color: s.contains(WidgetState.selected) ? primaryColor : muted)),
        labelTextStyle: WidgetStateProperty.resolveWith(
            (s) => TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: s.contains(WidgetState.selected) ? primaryColor : muted)),
      ),
    );
  }
}
