import 'package:flutter/material.dart' hide Text;

import '../api.dart';
import '../config.dart';
import '../models.dart';
import '../theme.dart';
import '../widgets/common.dart';
import '../i18n.dart';

/// الدعم والأسئلة الشائعة — نفس contact.php (نفس الأسئلة من السيرفر)
class SupportScreen extends StatefulWidget {
  const SupportScreen({super.key});
  @override
  State<SupportScreen> createState() => _SupportScreenState();
}

class _SupportScreenState extends State<SupportScreen> {
  AppInfo? info;
  final name = TextEditingController(text: Api.I.user?.fullName ?? '');
  final email = TextEditingController(text: Api.I.user?.email ?? '');
  final message = TextEditingController();
  String subject = 'استفسار';
  bool sending = false;

  @override
  void initState() {
    super.initState();
    Api.I.info().then((i) {
      if (mounted) setState(() => info = i);
    }).catchError((_) {});
  }

  Future<void> _send() async {
    setState(() => sending = true);
    final r = await Api.I.support(name.text, email.text, subject, message.text);
    if (!mounted) return;
    setState(() => sending = false);
    showMsg(context, r.message, error: !r.ok);
    if (r.ok) message.clear();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('الدعم')),
        body: ListView(padding: const EdgeInsets.all(16), children: [
          AppCard(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Text('طرق التواصل', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              ListTile(contentPadding: EdgeInsets.zero, leading: const Icon(Icons.email_outlined, color: AppTheme.primaryColor), title: const Text(AppConfig.supportEmail), onTap: () => sendEmail(AppConfig.supportEmail)),
              ListTile(contentPadding: EdgeInsets.zero, leading: const Icon(Icons.emergency_outlined, color: AppTheme.red), title: const Text('الطوارئ: ${AppConfig.emergencyNumber}'), onTap: () => callPhone(AppConfig.emergencyNumber)),
            ]),
          ),
          AppCard(
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              const Text('راسلنا', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 10),
              CustomTextField(label: tr('الاسم *'), controller: name),
              CustomTextField(label: tr('البريد الإلكتروني'), controller: email, keyboardType: TextInputType.emailAddress),
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: DropdownButtonFormField<String>(
                  initialValue: subject,
                  decoration: InputDecoration(labelText: tr('الموضوع')),
                  items: const ['استفسار', 'مشكلة في الحجز', 'مشكلة في عربة', 'شكوى أو شكر لمتطوع', 'اقتراح'].map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
                  onChanged: (v) => subject = v!,
                ),
              ),
              CustomTextField(label: tr('رسالتك *'), controller: message, maxLines: 4),
              CustomButton(text: 'إرسال', icon: Icons.send, loading: sending, onPressed: _send),
            ]),
          ),
          const SectionTitle('الأسئلة الشائعة', icon: Icons.help_outline),
          if (info == null) const Center(child: CircularProgressIndicator()),
          for (final (q, a) in info?.faq ?? <(String, String)>[])
            AppCard(
              padding: EdgeInsets.zero,
              child: ExpansionTile(
                shape: const Border(),
                title: Text(q, style: const TextStyle(fontWeight: FontWeight.w600)),
                childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
                children: [Text(a, style: const TextStyle(color: AppTheme.muted, height: 1.6))],
              ),
            ),
        ]),
      );
}
