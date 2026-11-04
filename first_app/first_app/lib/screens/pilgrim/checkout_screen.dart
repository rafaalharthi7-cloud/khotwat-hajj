import 'package:flutter/material.dart';

import '../../api.dart';
import '../../models.dart';
import '../../theme.dart';
import '../../widgets/common.dart';

/// تأكيد الحجز — نفس checkout.php
class CheckoutScreen extends StatefulWidget {
  final Zone zone;
  const CheckoutScreen({super.key, required this.zone});
  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  bool wantDriver = false, loading = false;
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
      setState(() => error = r.message);
    }
  }

  @override
  Widget build(BuildContext context) {
    final pickup = info?.pickupTimeoutMin ?? 30, due = info?.returnDueHours ?? 6;
    return Scaffold(
      appBar: AppBar(title: const Text('تأكيد الحجز')),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        if (error != null) Notice(error!, error: true),
        AppCard(
          child: Column(children: [
            InfoRow('المنطقة', widget.zone.name),
            const InfoRow('العربة', 'النظام يختارها لك تلقائيًا'),
            const InfoRow('التكلفة', 'مجانًا', valueColor: AppTheme.green),
          ]),
        ),
        AppCard(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Text('تحتاج متطوع يدفع لك العربة (دفّاع)؟', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            _choice(false, 'لا، بدفعها بنفسي', null),
            _choice(true, 'نعم، أبي متطوع يساعدني', 'النظام يرسل طلبك لأقرب متطوع متاح — مجانًا'),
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
        CustomButton(text: 'تأكيد الحجز', icon: Icons.check, loading: loading, onPressed: _confirm),
      ]),
    );
  }

  Widget _choice(bool v, String title, String? sub) {
    final sel = wantDriver == v;
    return InkWell(
      onTap: () => setState(() => wantDriver = v),
      borderRadius: BorderRadius.circular(14),
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: sel ? AppTheme.primaryLight : Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: sel ? AppTheme.primaryColor : AppTheme.line, width: 1.5),
        ),
        child: Row(children: [
          Icon(sel ? Icons.radio_button_checked : Icons.radio_button_off, color: AppTheme.primaryColor),
          const SizedBox(width: 10),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
              if (sub != null) Text(sub, style: const TextStyle(color: AppTheme.muted, fontSize: 12)),
            ]),
          ),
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
