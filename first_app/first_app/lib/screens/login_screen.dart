import 'package:flutter/material.dart';

import '../api.dart';
import '../router.dart';
import '../theme.dart';
import '../widgets/common.dart';
import 'signup_screen.dart';

/// تسجيل الدخول — نفس بوابات الموقع (login.php):
///   users : مستخدمو خطوة حاج (حاج / متطوع دفّاع)
///   staff : مركز العمليات (فريق عمل خطوة حاج — الدور يتحدد من الحساب)
class LoginScreen extends StatefulWidget {
  final String? portal;
  const LoginScreen({super.key, this.portal});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  String? portal;
  String type = 'pilgrim';
  final email = TextEditingController();
  final password = TextEditingController();
  bool loading = false;
  String? error;

  @override
  void initState() {
    super.initState();
    portal = widget.portal;
  }

  Future<void> _login() async {
    if (email.text.trim().isEmpty || password.text.isEmpty) {
      setState(() => error = 'اكتب البريد الإلكتروني وكلمة المرور.');
      return;
    }
    setState(() {
      loading = true;
      error = null;
    });
    try {
      await Api.I.login(email.text, password.text, portal: portal!, accountType: type);
      if (mounted) goHome(context);
    } on ApiException catch (e) {
      setState(() => error = e.message);
    } finally {
      if (mounted) setState(() => loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(portal == null ? 'تسجيل الدخول' : (portal == 'staff' ? 'مركز العمليات' : 'مستخدمو خطوة حاج')),
        leading: portal != null && widget.portal == null ? IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => setState(() => portal = null)) : null,
      ),
      body: ListView(padding: const EdgeInsets.all(18), children: [
        if (portal == null) ..._chooser() else if (portal == 'users') ..._usersForm() else ..._staffForm(),
      ]),
    );
  }

  List<Widget> _chooser() => [
        const SizedBox(height: 6),
        const Text('اختر البوابة المناسبة لك', textAlign: TextAlign.center, style: TextStyle(color: AppTheme.muted, fontSize: 16)),
        const SizedBox(height: 16),
        _portalCard(
          icon: Icons.groups_2_outlined,
          title: 'مستخدمو خطوة حاج',
          desc: 'للحجاج والمعتمرين، وللمتطوعين الدفّاعين',
          action: 'متابعة',
          dark: false,
          onTap: () => setState(() => portal = 'users'),
        ),
        _portalCard(
          icon: Icons.admin_panel_settings_outlined,
          title: 'مركز العمليات',
          desc: 'بوابة فريق عمل خطوة حاج — للموظفين المعتمدين فقط',
          action: 'دخول الموظفين',
          dark: true,
          onTap: () => setState(() => portal = 'staff'),
        ),
      ];

  Widget _portalCard({required IconData icon, required String title, required String desc, required String action, required bool dark, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(22),
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          color: dark ? AppTheme.primaryDark : Colors.white,
          borderRadius: BorderRadius.circular(22),
          boxShadow: const [BoxShadow(color: Color(0x120C5143), blurRadius: 14)],
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Container(
            width: 54,
            height: 54,
            decoration: BoxDecoration(color: dark ? const Color(0x26F4B823) : AppTheme.primaryLight, borderRadius: BorderRadius.circular(16)),
            child: Icon(icon, color: dark ? AppTheme.secondaryColor : AppTheme.primaryColor, size: 28),
          ),
          const SizedBox(height: 12),
          Text(title, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: dark ? Colors.white : AppTheme.primaryDark)),
          const SizedBox(height: 4),
          Text(desc, style: TextStyle(color: dark ? const Color(0xFFB9CFC6) : AppTheme.muted)),
          const SizedBox(height: 10),
          Text('$action ←', style: TextStyle(fontWeight: FontWeight.bold, color: dark ? AppTheme.secondaryColor : AppTheme.primaryColor)),
        ]),
      ),
    );
  }

  List<Widget> _usersForm() => [
        const Text('وش نوع حسابك؟', textAlign: TextAlign.center, style: TextStyle(color: AppTheme.muted)),
        const SizedBox(height: 10),
        SegmentedButton<String>(
          segments: const [
            ButtonSegment(value: 'pilgrim', label: Text('حاج / معتمر'), icon: Icon(Icons.elderly)),
            ButtonSegment(value: 'driver', label: Text('متطوع دفّاع'), icon: Icon(Icons.volunteer_activism)),
          ],
          selected: {type},
          onSelectionChanged: (s) => setState(() {
            type = s.first;
            error = null;
          }),
        ),
        const SizedBox(height: 18),
        ..._fields(),
        CustomButton(text: 'دخول', icon: Icons.login, loading: loading, onPressed: _login),
        const SizedBox(height: 14),
        TextButton(
          onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => SignupScreen(asDriver: type == 'driver'))),
          child: Text(type == 'driver' ? 'تبي تتطوع معنا؟ قدّم طلب تطوع' : 'ما عندك حساب؟ سجّل كحاج'),
        ),
      ];

  List<Widget> _staffForm() => [
        AppCard(
          color: Colors.white,
          child: Row(children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(color: AppTheme.primaryLight, borderRadius: BorderRadius.circular(14)),
              child: const Icon(Icons.admin_panel_settings, color: AppTheme.primaryColor),
            ),
            const SizedBox(width: 12),
            const Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('مركز العمليات', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                Text('بوابة فريق عمل خطوة حاج', style: TextStyle(color: AppTheme.muted)),
              ]),
            ),
          ]),
        ),
        ..._fields(emailLabel: 'البريد الوظيفي'),
        CustomButton(text: 'دخول آمن', icon: Icons.lock, loading: loading, onPressed: _login),
        const SizedBox(height: 12),
        const Text('الصلاحيات (مدير النظام / مشرف منطقة) تُحدَّد تلقائيًا من حسابك.', textAlign: TextAlign.center, style: TextStyle(color: AppTheme.muted, fontSize: 13)),
      ];

  List<Widget> _fields({String emailLabel = 'البريد الإلكتروني'}) => [
        if (error != null) Notice(error!, error: true),
        CustomTextField(label: emailLabel, controller: email, keyboardType: TextInputType.emailAddress, icon: Icons.email_outlined),
        PasswordField(controller: password),
        const SizedBox(height: 4),
      ];
}
