import 'package:flutter/material.dart';

import 'a11y.dart';
import 'api.dart';
import 'router.dart';
import 'screens/accessibility_screen.dart';
import 'theme.dart';

final navigatorKey = GlobalKey<NavigatorState>();

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AppA11y.I.load(); // حجم الخط المحفوظ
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
    return ListenableBuilder(
      listenable: AppA11y.I,
      builder: (context, _) => MaterialApp(
        title: 'خطوة حاج',
        navigatorKey: navigatorKey,
        debugShowCheckedModeBanner: false,
        theme: AppTheme.theme,
        locale: const Locale('ar'),
        // سهولة الوصول: تكبير الخط والخط العريض لكل الشاشات
        builder: (context, child) {
          final mq = MediaQuery.of(context);
          return MediaQuery(
            data: mq.copyWith(
              textScaler: TextScaler.linear(mq.textScaler.scale(1) * AppA11y.I.textScale),
              boldText: mq.boldText || AppA11y.I.boldText,
            ),
            child: Directionality(
            textDirection: TextDirection.rtl,
            // زر سهولة الوصول الدائري في الزاوية (نفس الموقع)
            child: Stack(children: [
              child!,
              Positioned(
                right: 16,
                bottom: mq.padding.bottom + 92,
                child: Semantics(
                  button: true,
                  label: 'أدوات سهولة الوصول',
                  child: Material(
                    color: const Color(0xFFB49E7E),
                    shape: const CircleBorder(),
                    elevation: 6,
                    child: InkWell(
                      customBorder: const CircleBorder(),
                      onTap: () => navigatorKey.currentState?.push(MaterialPageRoute(builder: (_) => const AccessibilityScreen())),
                      child: const SizedBox(width: 54, height: 54, child: Icon(Icons.accessibility_new, color: Colors.white, size: 30)),
                    ),
                  ),
                ),
              ),
            ]),
          ),
          );
        },
        home: const SplashScreen(),
      ),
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
        backgroundColor: AppTheme.primaryDark,
        body: Center(
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Image.asset('assets/logo_full.png', width: 240, height: 240),
            const SizedBox(height: 28),
            const CircularProgressIndicator(color: AppTheme.secondaryColor),
          ]),
        ),
      );
}
