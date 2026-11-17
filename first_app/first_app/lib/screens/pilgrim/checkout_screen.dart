import 'package:flutter/material.dart' hide Text;

import '../../api.dart';
import '../verify_screen.dart';
import '../../models.dart';
import '../../theme.dart';
import '../../widgets/common.dart';
import '../terms_screen.dart';
import '../../i18n.dart';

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

  // مكان التسليم: zone | bus | hotel | other
  String dropType = 'zone';
  int? dropZoneId, dropBusId, dropHotelId; // dropHotelId = 0: فندق ثاني يكتب اسمه
  final place = TextEditingController();
  List<Zone> zones = const [];

  @override
  void initState() {
    super.initState();
    dropZoneId = widget.zone.id;
    Api.I.zones().then((z) {
      if (!mounted) return;
      setState(() {
        zones = z.where((x) => x.status != 'closed' && !x.isHajjPoint).toList();
        final bus = zones.where((x) => x.isBusPoint);
        if (bus.isNotEmpty) dropBusId = bus.first.id;
        final hotels = zones.where((x) => x.isHotel);
        dropHotelId = hotels.isNotEmpty ? hotels.first.id : 0;
      });
    }).catchError((_) {});
    Api.I.info().then((i) {
      if (mounted) setState(() => info = i);
    }).catchError((_) {});
  }

  Future<void> _confirm() async {
    if (!acceptTerms) {
      await showAlertDialog(context, 'الرجاء الموافقة على الشروط والأحكام');
      return;
    }
    final typedHotel = dropType == 'hotel' && (dropHotelId ?? 0) == 0;
    if ((typedHotel || dropType == 'other') && place.text.trim().length < 2) {
      await showAlertDialog(context, dropType == 'hotel' ? 'اختر الفندق من القائمة أو اكتب اسمه.' : 'اكتب وصف مكان التسليم.');
      return;
    }
    if (!mounted) return;
    setState(() {
      loading = true;
      error = null;
    });
    final r = await Api.I.createBooking(widget.zone.id, wantDriver, {
      'dropoff_type': dropType,
      'dropoff_zone_id': dropType == 'zone' ? dropZoneId : (dropType == 'bus' ? dropBusId : (dropType == 'hotel' && (dropHotelId ?? 0) > 0 ? dropHotelId : null)),
      'dropoff_place': (typedHotel || dropType == 'other') ? place.text.trim() : null,
    });
    if (!mounted) return;
    setState(() => loading = false);
    if (r.ok) {
      showMsg(context, r.message);
      Navigator.pop(context, true);
    } else if (r.data['need_verify'] == true) {
      await showAlertDialog(context, r.message);
      if (!mounted) return;
      await Navigator.push(context, MaterialPageRoute(builder: (_) => const VerifyScreen()));
    } else {
      await showAlertDialog(context, r.message);
    }
  }

  @override
  Widget build(BuildContext context) {
    final pickup = info?.pickupTimeoutMin ?? 30, due = info?.returnDueHours ?? 4;
    return Scaffold(
      appBar: AppBar(title: const Text('تأكيد الحجز')),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        if (Api.I.user?.needsVerify == true) ...[
          Notice(Api.I.user!.verifyStatus == 'rejected' ? 'تم رفض الإثبات. ارفع صورة أوضح قبل الحجز.' : 'قبل أول حجز ارفع إثبات الاستحقاق (بطاقة الإعاقة أو الهوية لكبار السن).', error: true),
          CustomButton(
            text: 'ارفع الإثبات الحين',
            icon: Icons.badge_outlined,
            onPressed: () async {
              await Navigator.push(context, MaterialPageRoute(builder: (_) => const VerifyScreen()));
              if (mounted) setState(() {});
            },
          ),
          const SizedBox(height: 12),
        ],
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
        _dropoffCard(),
        Container(
          padding: const EdgeInsets.all(14),
          margin: const EdgeInsets.only(bottom: 14),
          decoration: BoxDecoration(color: AppTheme.goldLight, borderRadius: BorderRadius.circular(14)),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            _rule(Icons.timer_outlined, 'استلم العربة خلال $pickup دقيقة بمسح QR المنطقة، وإلا ينلغي الحجز تلقائيًا.'),
            _rule(Icons.assignment_return_outlined, 'سلّم العربة خلال $due ساعات: في أي منطقة بمسح QR، أو في مكانك بزر «أبي أسلّم العربة هنا».'),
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

  /// «وين بتسلّم العربة لما تخلص؟» — نفس checkout.php
  Widget _dropoffCard() {
    final gates = zones.where((z) => !z.isBusPoint && !z.isHajjPoint && !z.isHotel).toList();
    final hotels = zones.where((z) => z.isHotel).toList();
    final buses = zones.where((z) => z.isBusPoint).toList();
    Widget opt(String v, String title, IconData icon) {
      final sel = dropType == v;
      return InkWell(
        onTap: () => setState(() => dropType = v),
        borderRadius: BorderRadius.circular(12),
        child: Container(
          margin: const EdgeInsets.only(bottom: 6),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(
            color: sel ? AppTheme.primaryLight : AppTheme.soft,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: sel ? AppTheme.olive : AppTheme.line, width: 1.5),
          ),
          child: Row(children: [
            Icon(icon, color: const Color(0xFF9C7A3C)),
            const SizedBox(width: 12),
            Expanded(child: Text(title, style: const TextStyle(fontWeight: FontWeight.w600))),
            Icon(sel ? Icons.radio_button_checked : Icons.radio_button_off, color: sel ? AppTheme.olive : AppTheme.muted),
          ]),
        ),
      );
    }

    Widget dropdown(List<Zone> list, int? value, ValueChanged<int?> onChanged) => Padding(
          padding: const EdgeInsets.only(top: 4, bottom: 8),
          child: DropdownButtonFormField<int>(
            initialValue: list.any((z) => z.id == value) ? value : (list.isEmpty ? null : list.first.id),
            isExpanded: true,
            items: list.map((z) => DropdownMenuItem(value: z.id, child: Text(z.name))).toList(),
            onChanged: onChanged,
          ),
        );

    return AppCard(
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        const Text('وين بتسلّم العربة لما تخلص؟', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        const Padding(
          padding: EdgeInsets.only(top: 4, bottom: 10),
          child: Text('لما توصل تضغط «أبي أسلّم العربة هنا» في تذكرتك، ونرسل موقعك لأقرب المتطوعين يجون يستلمونها.',
              style: TextStyle(color: AppTheme.muted, fontSize: 12)),
        ),
        opt('zone', 'نفس منطقة الاستلام أو أي باب حرم', Icons.mosque_outlined),
        if (dropType == 'zone' && gates.isNotEmpty) dropdown(gates, dropZoneId, (v) => setState(() => dropZoneId = v)),
        if (buses.isNotEmpty) opt('bus', 'نقطة حافلات (توديك لمواقف السيارات)', Icons.directions_bus_outlined),
        if (dropType == 'bus' && buses.isNotEmpty) dropdown(buses, dropBusId, (v) => setState(() => dropBusId = v)),
        opt('hotel', 'فندقي (الفنادق حول الحرم)', Icons.hotel_outlined),
        if (dropType == 'hotel')
          Padding(
            padding: const EdgeInsets.only(top: 4, bottom: 8),
            child: DropdownButtonFormField<int>(
              initialValue: dropHotelId ?? 0,
              isExpanded: true,
              items: [
                for (final z in hotels) DropdownMenuItem(value: z.id, child: Text(z.name, overflow: TextOverflow.ellipsis)),
                const DropdownMenuItem(value: 0, child: Text('فندق ثاني (اكتب اسمه)')),
              ],
              onChanged: (v) => setState(() => dropHotelId = v),
            ),
          ),
        opt('other', 'مكان آخر', Icons.place_outlined),
        if ((dropType == 'hotel' && (dropHotelId ?? 0) == 0) || dropType == 'other')
          Padding(
            padding: const EdgeInsets.only(top: 6),
            child: CustomTextField(
              label: dropType == 'hotel' ? 'اسم الفندق' : 'مثال: سكن الحملة، مدخل العمارة…',
              controller: place,
              icon: dropType == 'hotel' ? Icons.hotel_outlined : Icons.place_outlined,
            ),
          ),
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
