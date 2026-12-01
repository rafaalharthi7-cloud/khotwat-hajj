import 'package:flutter/material.dart' hide Text;

import 'a11y.dart';
import 'api.dart';
import 'router.dart';
import 'screens/accessibility_screen.dart';
import 'screens/talk_card_screen.dart';
import 'theme.dart';
import 'i18n.dart';

final navigatorKey = GlobalKey<NavigatorState>();

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AppA11y.I.load(); // حجم الخط المحفوظ
  await L.I.load(); // اللغة المحفوظة (عربي / English)
  runApp(const KhotwatHajApp());
}

class KhotwatHajApp extends StatelessWidget {
  const KhotwatHajApp({super.key});

  @override
  Widget build(BuildContext context) {
    // الجلسة انتهت (401) → نرجع للشاشة الرئيسية
    Api.I.onSessionExpired = () =>
        navigatorKey.currentState?.pushAndRemoveUntil(
          MaterialPageRoute(builder: (_) => homeFor(null)),
          (_) => false,
        );
    return ListenableBuilder(
      listenable: Listenable.merge([AppA11y.I, L.I]),
      builder: (context, _) => MaterialApp(
        title: tr('خطوة حاج'),
        navigatorKey: navigatorKey,
        debugShowCheckedModeBanner: false,
        theme: AppTheme.theme,
        locale: Locale(L.I.lang),
        // سهولة الوصول: تكبير الخط والخط العريض لكل الشاشات
        builder: (context, child) {
          final mq = MediaQuery.of(context);
          return MediaQuery(
            data: mq.copyWith(
              textScaler: TextScaler.linear(
                mq.textScaler.scale(1) * AppA11y.I.textScale,
              ),
              boldText: mq.boldText || AppA11y.I.boldText,
            ),
            child: LangScope(
              lang: L.I.lang,
              child: Directionality(
                textDirection: L.I.en ? TextDirection.ltr : TextDirection.rtl,
                // ترتيب التنقل بين العناصر حسب ترتيبها في الشاشة (يمنع خطأ التركيز في نسخة الويب مع الصفحات المخفية)
                child: FocusTraversalGroup(
                  policy: WidgetOrderTraversalPolicy(),
                  // زر سهولة الوصول الدائري في الزاوية (نفس الموقع)
                  child: Stack(
                    children: [
                      // تغيير اللغة يعيد بناء الشاشات كلها بالنصوص الجديدة
                      child!,
                      Positioned(
                        right: L.I.en ? null : 12,
                        left: L.I.en ? 12 : null,
                        bottom: mq.padding.bottom + 92,
                        child: const RahatakButton(),
                      ),
                    ],
                  ),
                ),
              ),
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
    Navigator.of(
      context,
    ).pushReplacement(MaterialPageRoute(builder: (_) => homeFor(Api.I.user)));
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: AppTheme.primaryDark,
    body: Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset('assets/logo_full.png', width: 240, height: 240),
          const SizedBox(height: 28),
          const CircularProgressIndicator(color: AppTheme.secondaryColor),
        ],
      ),
    ),
  );
}

/// «راحتك»: زر بشعار خطوة حاج، يفتح ثلاث خيارات كبيرة لذوي الاحتياجات (نفس الموقع)
class RahatakButton extends StatelessWidget {
  const RahatakButton({super.key});

  void _open() {
    final ctx = navigatorKey.currentContext;
    if (ctx == null) return;
    showModalBottomSheet(
      context: ctx,
      showDragHandle: true,
      builder: (c) => ListenableBuilder(
        listenable: AppA11y.I,
        builder: (c, _) {
          final a = AppA11y.I;
          final idx = AppA11y.sizes.indexOf(a.textScale);
          Widget tile(
            IconData icon,
            String title,
            String sub,
            bool on,
            VoidCallback onTap,
          ) => Expanded(
            child: Material(
              color: on ? AppTheme.primaryColor : AppTheme.soft,
              borderRadius: BorderRadius.circular(16),
              child: InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: onTap,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 16,
                    horizontal: 6,
                  ),
                  child: Column(
                    children: [
                      Icon(
                        icon,
                        size: 28,
                        color: on ? Colors.white : AppTheme.secondaryColor,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        title,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: on ? Colors.white : AppTheme.text,
                        ),
                      ),
                      Text(
                        sub,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 12,
                          color: on ? Colors.white70 : AppTheme.muted,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
          return Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'راحتك أولًا',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    tile(
                      Icons.text_increase,
                      'كبّر لي الخط',
                      AppA11y.sizeLabels[idx < 0 ? 0 : idx],
                      a.textScale > 1.0,
                      () => a.setScale(
                        AppA11y.sizes[((idx < 0 ? 0 : idx) + 1) %
                            AppA11y.sizes.length],
                      ),
                    ),
                    const SizedBox(width: 8),
                    tile(
                      Icons.record_voice_over,
                      'اقرأ لي بصوت',
                      a.autoSpeak ? 'مفعّل' : 'يقرأ التذكرة',
                      a.autoSpeak,
                      () => a.setAutoSpeak(!a.autoSpeak),
                    ),
                    const SizedBox(width: 8),
                    tile(
                      Icons.sign_language,
                      'ما أسمع / ما أتكلم',
                      'بطاقة التواصل',
                      false,
                      () {
                        Navigator.pop(c);
                        navigatorKey.currentState?.push(
                          MaterialPageRoute(
                            builder: (_) => const TalkCardScreen(),
                          ),
                        );
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                TextButton.icon(
                  onPressed: () {
                    Navigator.pop(c);
                    navigatorKey.currentState?.push(
                      MaterialPageRoute(
                        builder: (_) => const AccessibilityScreen(),
                      ),
                    );
                  },
                  icon: const Icon(Icons.tune),
                  label: const Text('كل الإعدادات'),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    label: tr('راحتك: تسهيلات لذوي الاحتياجات'),
    child: Material(
      color: AppTheme.primaryDark,
      elevation: 4,
      shape: const CircleBorder(
        side: BorderSide(color: AppTheme.secondaryColor, width: 1.5),
      ),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: _open,
        child: const SizedBox(
          width: 46,
          height: 46,
          child: Icon(Icons.accessibility_new, color: Colors.white, size: 24),
        ),
      ),
    ),
  );
}
