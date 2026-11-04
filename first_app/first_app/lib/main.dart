import 'package:flutter/material.dart';

import 'api.dart';
import 'router.dart';
import 'theme.dart';

final navigatorKey = GlobalKey<NavigatorState>();

void main() {
  runApp(const KhotwatHajApp());
}

class KhotwatHajApp extends StatelessWidget {
  const KhotwatHajApp({super.key});

  @override
  Widget build(BuildContext context) {
    // الجلسة انتهت (401) → نرجع للشاشة الرئيسية
    Api.I.onSessionExpired = () => navigatorKey.currentState?.pushAndRemoveUntil(
          MaterialPageRoute(builder: (_) => homeFor(null)),
          (_) => false,
        );
    return MaterialApp(
      title: 'خطوة حاج',
      navigatorKey: navigatorKey,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      locale: const Locale('ar'),
      builder: (context, child) => Directionality(textDirection: TextDirection.rtl, child: child!),
      home: const SplashScreen(),
    );
  }
}

/// يفتح الجلسة المحفوظة ويوجّه كل مستخدم لصفحته
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _start();
  }

  Future<void> _start() async {
    try {
      await Api.I.loadSession();
    } catch (_) {
      // بدون إنترنت أو انتهت الجلسة: نعرض الصفحة الرئيسية
    }
    if (!mounted) return;
    Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_) => homeFor(Api.I.user)));
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: AppTheme.primaryColor,
        body: Center(
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24)),
              child: Image.asset('assets/logo.png', width: 90, height: 90),
            ),
            const SizedBox(height: 18),
            const Text('خطوة حاج', style: TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.bold)),
            const SizedBox(height: 24),
            const CircularProgressIndicator(color: AppTheme.secondaryColor),
          ]),
        ),
      );
}
