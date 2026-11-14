import 'package:flutter/material.dart' hide Text;

import '../api.dart';
import '../router.dart';
import '../theme.dart';
import '../widgets/common.dart';
import 'signup_screen.dart';
import '../i18n.dart';

/// تسجيل الدخول — نفس login.php في الموقع: اختيار نوع الحساب أول
///   pilgrim: حاج · driver: متطوع دفّاع · staff: فريق خطوة حاج (الدور يتحدد من الحساب)
class LoginScreen extends StatefulWidget {
  final String? type;
  const LoginScreen({super.key, this.type});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

const accountTypes = {
  'pilgrim': (Icons.elderly, 'حاج / معتمر', 'احجز عربة واستلمها بمسح QR'),
  'driver': (Icons.volunteer_activism, 'متطوع', 'متطوعو العمرة، ومتطوعو الحج مع الحملات'),
  'campaign': (Icons.groups, 'حملة حج', 'عربات حجاج حملتك في موسم الحج'),
  'staff': (Icons.admin_panel_settings, 'فريق خطوة حاج', 'مدير النظام · مشرف العربات · موظف الدعم'),
};

class _LoginScreenState extends State<LoginScreen> {
  String? type;
  final email = TextEditingController();
  final password = TextEditingController();
  bool loading = false;

  @override
  void initState() {
    super.initState();
    type = widget.type;
  }

  Future<void> _login() async {
    if (email.text.trim().isEmpty || password.text.isEmpty) {
      showAlertDialog(context, 'اكتب البريد الإلكتروني وكلمة المرور.');
      return;
    }
    setState(() => loading = true);
    try {
      await Api.I.login(email.text, password.text, type: type!);
      if (mounted) goHome(context);
    } on ApiException catch (e) {
      if (mounted) showAlertDialog(context, e.message);
    } finally {
      if (mounted) setState(() => loading = false);
    }
  }

  Future<void> _forgot() async {
    final c = TextEditingController(text: email.text);
    final ok = await showDialog<bool>(
      context: context,
      builder: (d) => AlertDialog(
        title: const Text('نسيت كلمة المرور'),
        content: Column(mainAxisSize: MainAxisSize.min, children: [
          const Text('اكتب بريدك المسجّل، وفريق الدعم بيتواصل معك بكلمة مرور مؤقتة.', style: TextStyle(color: AppTheme.muted)),
          const SizedBox(height: 12),
          CustomTextField(label: tr('البريد الإلكتروني'), controller: c, keyboardType: TextInputType.emailAddress),
        ]),
        actions: [
          TextButton(onPressed: () => Navigator.pop(d, false), child: const Text('إلغاء')),
          FilledButton(onPressed: () => Navigator.pop(d, true), child: const Text('إرسال')),
        ],
      ),
    );
    if (ok != true) return;
    final r = await Api.I.forgotPassword(c.text);
    if (mounted) showMsg(context, r.message, error: !r.ok);
  }

  @override
  Widget build(BuildContext context) {
    final t = type == null ? null : accountTypes[type]!;
    return Scaffold(
      appBar: AppBar(
        actions: [TextButton.icon(onPressed: () => L.I.toggle(), icon: const Icon(Icons.language, size: 18), label: const LangToggleLabel())],
        title: Text(t == null ? 'تسجيل الدخول' : 'دخول ${t.$2}'),
        leading: type != null && widget.type == null ? IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => setState(() => type = null)) : null,
      ),
      body: ListView(padding: const EdgeInsets.all(18), children: [
        if (t == null) ...[
          const Text('اختر نوع حسابك', textAlign: TextAlign.center, style: TextStyle(color: AppTheme.muted, fontSize: 16)),
          const SizedBox(height: 16),
          for (final e in accountTypes.entries) _typeCard(e.key, e.value.$1, e.value.$2, e.value.$3),
          TextButton(
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SignupScreen())),
            child: const Text('ما عندك حساب؟ سجّل حساب جديد'),
          ),
        ] else ...[
          AppCard(
            child: Row(children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(color: AppTheme.primaryLight, borderRadius: BorderRadius.circular(14)),
                child: Icon(t.$1, color: AppTheme.primaryColor),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(t.$2, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  Text(t.$3, style: const TextStyle(color: AppTheme.muted, fontSize: 13)),
                ]),
              ),
            ]),
          ),
          CustomTextField(label: type == 'staff' ? 'البريد الوظيفي' : 'البريد الإلكتروني', controller: email, keyboardType: TextInputType.emailAddress, icon: Icons.email_outlined),
          PasswordField(controller: password),
          const SizedBox(height: 4),
          CustomButton(text: 'دخول', icon: Icons.login, loading: loading, onPressed: _login),
          const SizedBox(height: 8),
          TextButton(onPressed: _forgot, child: const Text('نسيت كلمة المرور؟')),
          TextButton(
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => SignupScreen(type: type!))),
            child: Text({
                  'driver': 'تبي تتطوع معنا؟ قدّم طلب تطوع',
                  'staff': 'موظف جديد؟ اطلب الانضمام لفريق العمل',
                  'campaign': 'حملة جديدة؟ سجّل حملتك',
                }[type] ??
                'ما عندك حساب؟ سجّل كحاج'),
          ),
        ],
      ]),
    );
  }

  Widget _typeCard(String key, IconData icon, String title, String desc) {
    final dark = key == 'staff';
    return InkWell(
      onTap: () => setState(() => type = key),
      borderRadius: BorderRadius.circular(22),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: dark ? AppTheme.primaryDark : AppTheme.card,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: AppTheme.line),
        ),
        child: Row(children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(color: dark ? const Color(0x2EA87552) : AppTheme.primaryLight, borderRadius: BorderRadius.circular(16)),
            child: Icon(icon, color: dark ? AppTheme.secondaryColor : AppTheme.primaryColor, size: 28),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(title, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: dark ? AppTheme.backgroundColor : AppTheme.text)),
              Text(desc, style: TextStyle(color: dark ? const Color(0xFFCFC5B2) : AppTheme.muted, fontSize: 13)),
            ]),
          ),
          Icon(Icons.chevron_left, color: dark ? AppTheme.secondaryColor : AppTheme.muted),
        ]),
      ),
    );
  }
}
