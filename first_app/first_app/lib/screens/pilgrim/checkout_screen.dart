import 'package:flutter/material.dart';

import '../../api.dart';
import '../../models.dart';
import '../../theme.dart';
import '../../widgets/common.dart';
import '../terms_screen.dart';

/// تأكيد الحجز — نفس checkout.php
class CheckoutScreen extends StatefulWidget {
  final Zone zone;
  const CheckoutScreen({super.key, required this.zone});
  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  bool wantDriver = false, loading = false, acceptTerms = false;
  String? error;
  AppInfo? info;

  @override
  void initState() {
    super.initState();
    Api.I.info().then((i) {
      if (mounted) setState(() => info = i);
    }).catchError((_) {});
  }

  Future<void> _confirm() async {
    if (!acceptTerms) {
      await showAlertDialog(context, 'الرجاء الموافقة على الشروط والأحكام');
      return;
    }
    setState(() {
      loading = true;
      error = null;
    });
    final r = await Api.I.createBooking(widget.zone.id, wantDriver);
    if (!mounted) return;
    setState(() => loading = false);
    if (r.ok) {
      showMsg(context, r.message);
      Navigator.pop(context, true);
    } else {
      await showAlertDialog(context, r.message);
    }
  }

  @override
  Widget build(BuildContext context) {
    final pickup = info?.pickupTimeoutMin ?? 30, due = info?.returnDueHours ?? 6;
    return Scaffold(
      appBar: AppBar(title: const Text('تأكيد الحجز')),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        const BookingSteps(1),
        if (error != null) Notice(error!, error: true),
        AppCard(
          child: Column(children: [
            InfoRow('نقطة الاستلام', widget.zone.name),
            const InfoRow('العربة', 'النظام يختارها لك تلقائيًا'),
            const InfoRow('التكلفة', 'مجانًا', valueColor: AppTheme.green),
          ]),
        ),
        AppCard(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Text('اختر الخدمة المناسبة', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 8),
            _choice(false, 'عربة بدون دفّاع', 'تدفع العربة بنفسك أو مع مرافقك', Icons.accessible),
            _choice(true, 'عربة مع متطوع دفّاع', 'نرسل طلبك لأقرب متطوع متاح', Icons.volunteer_activism),
          ]),
        ),
        Container(
          padding: const EdgeInsets.all(14),
          margin: const EdgeInsets.only(bottom: 14),
          decoration: BoxDecoration(color: AppTheme.goldLight, borderRadius: BorderRadius.circular(14)),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            _rule(Icons.timer_outlined, 'استلم العربة خلال $pickup دقيقة بمسح QR المنطقة، وإلا ينلغي الحجز تلقائيًا.'),
            _rule(Icons.assignment_return_outlined, 'رجّع العربة لأي منطقة خلال $due ساعات وامسح QR المنطقة.'),
            _rule(Icons.warning_amber_rounded, 'لو ما رجعت العربة، تُسجَّل «لم تُسلَّم» ويتواصل معك فريق خطوة حاج.'),
          ]),
        ),
        InkWell(
          onTap: () => setState(() => acceptTerms = !acceptTerms),
          borderRadius: BorderRadius.circular(16),
          child: Container(
            padding: const EdgeInsets.all(12),
            margin: const EdgeInsets.only(bottom: 14),
            decoration: BoxDecoration(color: AppTheme.soft, borderRadius: BorderRadius.circular(16)),
            child: Row(children: [
              Checkbox(value: acceptTerms, onChanged: (v) => setState(() => acceptTerms = v ?? false)),
              Expanded(
                child: Wrap(children: [
                  const Text('قرأت وأوافق على '),
                  GestureDetector(
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const TermsScreen())),
                    child: const Text('الشروط والأحكام', style: TextStyle(color: Color(0xFF8C5E3F), decoration: TextDecoration.underline)),
                  ),
                  const Text(' وسياسة خصوصية البيانات'),
                ]),
              ),
            ]),
          ),
        ),
        Row(children: [
          TextButton.icon(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.arrow_back), label: const Text('السابق')),
          const Spacer(),
          SizedBox(width: 190, child: CustomButton(text: 'تأكيد الحجز', icon: Icons.arrow_forward, loading: loading, onPressed: _confirm)),
        ]),
      ]),
    );
  }

  Widget _choice(bool v, String title, String sub, IconData icon) {
    final sel = wantDriver == v;
    return InkWell(
      onTap: () => setState(() => wantDriver = v),
      borderRadius: BorderRadius.circular(14),
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: sel ? AppTheme.primaryLight : AppTheme.soft,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: sel ? AppTheme.olive : AppTheme.line, width: 1.5),
        ),
        child: Row(children: [
          Container(
            width: 52,
            height: 52,
            margin: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: const Color(0xFFF4EFE4),
              boxShadow: [BoxShadow(color: AppTheme.secondaryColor.withValues(alpha: .45), spreadRadius: 6, blurRadius: 0)],
            ),
            child: Icon(icon, color: const Color(0xFF9C7A3C)),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
              Text(sub, style: const TextStyle(color: AppTheme.muted, fontSize: 12)),
              const Text('خدمة مجانية', style: TextStyle(color: AppTheme.secondaryColor, fontSize: 12, fontWeight: FontWeight.w600)),
            ]),
          ),
          Icon(sel ? Icons.radio_button_checked : Icons.radio_button_off, color: sel ? AppTheme.olive : AppTheme.muted),
        ]),
      ),
    );
  }

  Widget _rule(IconData i, String t) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 3),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Icon(i, size: 18, color: AppTheme.orange),
          const SizedBox(width: 8),
          Expanded(child: Text(t, style: const TextStyle(fontSize: 13, height: 1.5))),
        ]),
      );
}
