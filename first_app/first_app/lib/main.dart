import 'package:flutter/material.dart';
import 'theme.dart';
import 'lang.dart';
import 'screens/welcome_screen.dart';

void main() {
  runApp(const KhotwatHajApp());
}

class KhotwatHajApp extends StatelessWidget {
  const KhotwatHajApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'خطوة حاج',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      locale: const Locale('ar'),
      builder: (context, child) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: child!,
        );
      },
      home: const WelcomeScreen(),
    );
  }
}