import 'package:flutter/material.dart' hide Text;

import '../a11y.dart';
import '../api.dart';
import '../theme.dart';
import '../widgets/common.dart';
import 'talk_card_screen.dart';
import '../i18n.dart';

/// سهولة الوصول — حجم الخط، الخط العريض، القراءة بصوت، بطاقة التواصل، واحتياجات التواصل للحاج
class AccessibilityScreen extends StatefulWidget {
  const AccessibilityScreen({super.key});
  @override
  State<AccessibilityScreen> createState() => _AccessibilityScreenState();
}

class _AccessibilityScreenState extends State<AccessibilityScreen> {
  final a = AppA11y.I;
  late Set<String> needs = {...?Api.I.user?.accessNeeds};
  bool saving = false;

  bool get isPilgrim => Api.I.user?.role == 'pilgrim';

  Future<void> _saveNeeds() async {
    final u = Api.I.user!;
    setState(() => saving = true);
    // نرسل بيانات الحساب كاملة مع الاحتياجات (عشان ما تنمسح الحالة الصحية)
    final r = await Api.I.updateProfile({
      'full_name': u.fullName,
      'phone': u.phone,
      'country_code': u.countryCode,
      'nationality': u.nationality,
      'gender': u.gender,
      'has_condition': u.hasCondition,
      'condition_type': u.conditionType,
      'condition_note': u.conditionNote,
      'blood_type': u.bloodType,
      'access_needs': needs.toList(),
    });
    if (!mounted) return;
    setState(() => saving = false);
    showMsg(context,
        r.ok ? 'تم الحفظ. المتطوع بيعرف طريقة التواصل اللي تريحك.' : r.message,
        error: !r.ok);
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: a,
      builder: (context, _) => Scaffold(
        appBar: AppBar(title: const Text('سهولة الوصول')),
        body: ListView(padding: const EdgeInsets.all(16), children: [
          const SectionTitle('حجم الخط', icon: Icons.format_size),
          AppCard(
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SegmentedButton<double>(
                    segments: [
                      for (var i = 0; i < AppA11y.sizes.length; i++)
                        ButtonSegment(
                            value: AppA11y.sizes[i],
                            label: Text(AppA11y.sizeLabels[i]))
                    ],
                    selected: {a.textScale},
                    onSelectionChanged: (v) => a.setScale(v.first),
                  ),
                  const SizedBox(height: 12),
                  const Text('مثال: عربتك جاهزة عند باب الحرم',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 16)),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    value: a.boldText,
                    onChanged: a.setBold,
                    title: const Text('خط عريض'),
                    subtitle: const Text('يساعد ضعاف النظر'),
                  ),
                ]),
          ),
          const SectionTitle('القراءة بصوت',
              icon: Icons.record_voice_over_outlined),
          AppCard(
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                      'في صفحة «تذكرتي» اضغط «اقرأ التذكرة» والجوال يقرأ لك كل التفاصيل. والتطبيق يشتغل مع قارئ الشاشة في الجوال (TalkBack وVoiceOver).',
                      style: TextStyle(color: AppTheme.muted, height: 1.6)),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    value: a.autoSpeak,
                    onChanged: a.setAutoSpeak,
                    title: const Text('اقرأ لي التذكرة تلقائيًا'),
                    subtitle: const Text('كل ما تغيّرت حالة الحجز يقرأها الجوال (يتفعّل لحاله للكفيف)'),
                  ),
                  const SizedBox(height: 8),
                  CustomButton(
                    text: 'جرّب القراءة',
                    icon: Icons.volume_up_outlined,
                    outlined: true,
                    onPressed: () => a.speak(
                        'أهلًا بك في خطوة حاج. المشوار علينا، وأنت تفرّغ لعبادتك.'),
                  ),
                ]),
          ),
          const SectionTitle('لذوي الإعاقة السمعية وصعوبة النطق', icon: Icons.sign_language_outlined),
          AppCard(
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                      'بطاقة التواصل فيها جمل جاهزة: اضغط الجملة وتطلع كبيرة على الشاشة توريها للمتطوع، أو خلّ الجوال ينطقها عنك.',
                      style: TextStyle(color: AppTheme.muted, height: 1.6)),
                  const SizedBox(height: 8),
                  CustomButton(
                    text: 'افتح بطاقة التواصل',
                    icon: Icons.chat_outlined,
                    onPressed: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const TalkCardScreen())),
                  ),
                ]),
          ),
          if (isPilgrim) ...[
            const SectionTitle('احتياجات التواصل',
                icon: Icons.accessibility_new),
            AppCard(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Text(
                        'نبلّغ المتطوع عشان يتواصل معك بالطريقة اللي تريحك: كتابة بدل الاتصال، أو يعرّفك بنفسه بصوت واضح.',
                        style: TextStyle(color: AppTheme.muted, height: 1.6)),
                    const SizedBox(height: 8),
                    Wrap(spacing: 8, runSpacing: 8, children: [
                      for (final e in accessNeedsLabels.entries)
                        FilterChip(
                          label: Text(e.value),
                          selected: needs.contains(e.key),
                          onSelected: (v) => setState(
                              () => v ? needs.add(e.key) : needs.remove(e.key)),
                        ),
                    ]),
                    const SizedBox(height: 10),
                    CustomButton(
                        text: 'حفظ',
                        icon: Icons.check,
                        loading: saving,
                        onPressed: _saveNeeds),
                  ]),
            ),
          ],
        ]),
      ),
    );
  }
}
