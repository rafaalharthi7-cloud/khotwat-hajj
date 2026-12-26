import 'package:flutter/material.dart' hide Text;

import '../api.dart';
import '../models.dart';
import '../theme.dart';
import '../widgets/common.dart';
import 'accessibility_screen.dart';
import 'login_screen.dart';
import 'signup_screen.dart';
import 'support_screen.dart';
import 'terms_screen.dart';
import '../i18n.dart';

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
                TextButton.icon(
                  onPressed: () => L.I.toggle(),
                  style: TextButton.styleFrom(foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(horizontal: 8)),
                  icon: const Icon(Icons.language, size: 18),
                  label: const LangToggleLabel(),
                ),
                IconButton(
                  tooltip: tr('سهولة الوصول'),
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
              _step('١', 'حدد مكانك', 'بالـ GPS أو من قائمة الفنادق ونقاط الحافلات، واكتب وصف بسيط لمكانك.'),
              _step('٢', 'نحجز لك عربة من أقرب نقطة', 'النظام يحجز عربة سليمة من أقرب باب للحرم، ولو خلصت ياخذ من النقطة اللي بعدها.'),
              _step('٣', 'المتطوع يجيبها لك', 'أقرب متطوع ياخذ العربة ويجيك. لما يوصل امسح QR العربة وتكون لك.'),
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
                  const Text('للعمرة طوال السنة، أو مع حملة في موسم الحج.', style: TextStyle(color: AppTheme.muted)),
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
          _footer(),
        ]),
      ),
    );
  }

  // الفوتر: نفس فوتر الموقع (اللون الزيتي والوصف والروابط)
  Widget _footer() {
    const fg = Color(0xFFE9E4D6), head = Color(0xFFE8C9A6);
    Widget link(String t, VoidCallback onTap) => InkWell(
          onTap: onTap,
          child: Padding(padding: const EdgeInsets.symmetric(vertical: 4), child: Text(t, style: const TextStyle(color: fg))),
        );
    return Container(
      width: double.infinity,
      color: AppTheme.olive,
      padding: EdgeInsets.fromLTRB(18, 24, 18, MediaQuery.of(context).padding.bottom + 90),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Image.asset('assets/logo.png', width: 38, height: 38),
          const SizedBox(width: 8),
          const Text('خطوة حاج', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
        ]),
        const SizedBox(height: 10),
        const Text('عربات مجهّزة ومتطوعون معتمدون عند أبواب المسجد الحرام، نرافق كبار السن وذوي الإعاقة في عمرتهم طوال العام، ونخدم حجاج الحملات في موسم الحج. الخدمة مجانية بالكامل.',
            style: TextStyle(color: fg, height: 1.7)),
        const SizedBox(height: 16),
        const Text('روابط سريعة', style: TextStyle(color: head, fontWeight: FontWeight.bold)),
        link('احجز عربة', () => _open(const LoginScreen(type: 'pilgrim'))),
        link('انضم كمتطوع', () => _open(const SignupScreen(type: 'driver'))),
        link('حملة حج', () => _open(const LoginScreen(type: 'campaign'))),
        const SizedBox(height: 12),
        const Text('تواصل معنا', style: TextStyle(color: head, fontWeight: FontWeight.bold)),
        link('الدعم والأسئلة الشائعة', () => _open(const SupportScreen())),
        link('الشروط والأحكام', () => _open(const TermsScreen())),
        link('الطوارئ: 911', () => callPhone('911')),
        const SizedBox(height: 14),
        const Divider(color: Colors.white24),
        Text('© ${DateTime.now().year} ${tr('خطوة حاج')} — ${tr('جميع الحقوق محفوظة')}', style: const TextStyle(color: fg, fontSize: 12)),
      ]),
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
