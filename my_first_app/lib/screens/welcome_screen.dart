import 'package:flutter/material.dart';

import '../api.dart';
import '../models.dart';
import '../theme.dart';
import '../widgets/common.dart';
import 'accessibility_screen.dart';
import 'login_screen.dart';
import 'signup_screen.dart';
import 'support_screen.dart';

/// الصفحة الرئيسية للزائر — نفس محتوى website/index.php
class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});
  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  AppInfo? info;

  @override
  void initState() {
    super.initState();
    Api.I.info().then((i) {
      if (mounted) setState(() => info = i);
    }).catchError((_) {});
  }

  void _open(Widget w) => Navigator.push(context, MaterialPageRoute(builder: (_) => w));

  @override
  Widget build(BuildContext context) {
    final s = info?.stats;
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(children: [
          // الهيدر
          Container(
            width: double.infinity,
            padding: EdgeInsets.only(top: MediaQuery.of(context).padding.top + 14, bottom: 46, left: 18, right: 18),
            decoration: const BoxDecoration(
              gradient: LinearGradient(colors: [AppTheme.primaryColor, AppTheme.primaryDark], begin: Alignment.topRight, end: Alignment.bottomLeft),
            ),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                Image.asset('assets/logo.png', width: 46, height: 46),
                const SizedBox(width: 10),
                const Text('خطوة حاج', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
                const Spacer(),
                IconButton(
                  tooltip: 'سهولة الوصول',
                  onPressed: () => _open(const AccessibilityScreen()),
                  icon: const Icon(Icons.accessibility_new, color: Colors.white),
                ),
                TextButton(
                  onPressed: () => _open(const LoginScreen()),
                  style: TextButton.styleFrom(foregroundColor: Colors.white),
                  child: const Text('دخول'),
                ),
              ]),
              const SizedBox(height: 26),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(color: AppTheme.secondaryColor, borderRadius: BorderRadius.circular(20)),
                child: const Text('خدمة مجانية للحجاج والمعتمرين', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: AppTheme.primaryDark)),
              ),
              const SizedBox(height: 12),
              const Text('يا ضيف الرحمن، خطوتك علينا', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold, height: 1.4)),
              const SizedBox(height: 8),
              const Text('عربات مجهّزة تنتظرك عند أبواب المسجد الحرام، ومتطوعون معتمدون يرافقونك ويعينونك، لتؤدي مناسكك براحة وطمأنينة.',
                  style: TextStyle(color: Color(0xFFDDD4C3), height: 1.6)),
              const SizedBox(height: 18),
              Row(children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => _open(const LoginScreen(type: 'pilgrim')),
                    icon: const Icon(Icons.accessible),
                    label: const Text('ابدأ الحجز'),
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.white, foregroundColor: AppTheme.primaryDark),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _open(const SignupScreen()),
                    icon: const Icon(Icons.person_add_alt),
                    label: const Text('حساب جديد'),
                    style: OutlinedButton.styleFrom(foregroundColor: Colors.white, side: const BorderSide(color: Colors.white70), minimumSize: const Size.fromHeight(52)),
                  ),
                ),
              ]),
            ]),
          ),
          // الإحصائيات
          Transform.translate(
            offset: const Offset(0, -26),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: AppCard(
                child: Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
                  _stat(s?['carts_available'], 'عربة متاحة الآن'),
                  _stat(s?['zones'], 'منطقة خدمة'),
                  _stat(s?['volunteers'], 'متطوع دفّاع'),
                ]),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const SectionTitle('رحلتك مع خطوة حاج', icon: Icons.route),
              _step('١', 'اختر منطقتك', 'حدد موقعك أو اختر المنطقة القريبة منك.'),
              _step('٢', 'النظام يختار لك العربة', 'يخصص لك عربة متاحة وسليمة تلقائيًا.'),
              _step('٣', 'امسح QR واستلمها', 'خلال ${info?.pickupTimeoutMin ?? 30} دقيقة امسح QR المنطقة واستلم عربتك.'),
              _step('٤', 'سلّمها في مكانك', 'خلال ${info?.returnDueHours ?? 4} ساعات: اضغط «أبي أسلّم العربة هنا» في الفندق أو نقطة الحافلات، وأقرب متطوع يستلمها.'),
              const SectionTitle('لماذا خطوة حاج؟', icon: Icons.volunteer_activism),
              _service(Icons.accessible_forward, 'عربات مجهّزة وآمنة', 'جميع العربات مملوكة لخطوة حاج وتُفحص قبل كل استخدام.'),
              _service(Icons.volunteer_activism, 'متطوع مرافق مجانًا', 'يصل طلبك إلى أقرب متطوع معتمد ومتاح.'),
              _service(Icons.my_location, 'تسليم في مكانك', 'سلّم العربة عند فندقك أو نقطة الحافلات، ويستلمها أقرب متطوع.'),
              _service(Icons.accessibility_new, 'سهولة الوصول', 'تكبير الخط، والقراءة بصوت، وبطاقة تواصل لذوي الإعاقة السمعية وصعوبة النطق.'),
              const SizedBox(height: 8),
              AppCard(
                color: AppTheme.primaryLight,
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  const Text('تبي تتطوع معنا؟', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 4),
                  const Text('سجّل كمتطوع دفّاع، وبعد اعتماد الإدارة تستقبل طلبات المساعدة في منطقتك.', style: TextStyle(color: AppTheme.muted)),
                  const SizedBox(height: 12),
                  OutlinedButton(onPressed: () => _open(const SignupScreen(type: 'driver')), child: const Text('انضم كمتطوع')),
                ]),
              ),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.support_agent, color: AppTheme.primaryColor),
                title: const Text('الدعم والأسئلة الشائعة'),
                trailing: const Icon(Icons.chevron_left),
                onTap: () => _open(const SupportScreen()),
              ),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.badge_outlined, color: AppTheme.primaryColor),
                title: const Text('مركز العمليات (فريق خطوة حاج)'),
                trailing: const Icon(Icons.chevron_left),
                onTap: () => _open(const LoginScreen(type: 'staff')),
              ),
            ]),
          ),
        ]),
      ),
    );
  }

  Widget _stat(int? n, String label) => Column(children: [
        Text(n?.toString() ?? '—', style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: AppTheme.secondaryColor)),
        Text(label, style: const TextStyle(fontSize: 12, color: AppTheme.muted)),
      ]);

  Widget _step(String n, String title, String desc) => AppCard(
        padding: const EdgeInsets.all(14),
        child: Row(children: [
          Container(
            width: 40,
            height: 40,
            alignment: Alignment.center,
            decoration: BoxDecoration(color: AppTheme.primaryLight, borderRadius: BorderRadius.circular(12)),
            child: Text(n, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppTheme.primaryColor)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
              Text(desc, style: const TextStyle(color: AppTheme.muted, fontSize: 13)),
            ]),
          ),
        ]),
      );

  Widget _service(IconData icon, String title, String desc) => AppCard(
        padding: const EdgeInsets.all(14),
        child: Row(children: [
          Icon(icon, color: AppTheme.secondaryColor, size: 30),
          const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
              Text(desc, style: const TextStyle(color: AppTheme.muted, fontSize: 13)),
            ]),
          ),
        ]),
      );
}
