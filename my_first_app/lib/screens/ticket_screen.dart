import 'dart:async';

import 'package:flutter/material.dart' hide Text;
import 'package:qr_flutter/qr_flutter.dart';
import 'package:geolocator/geolocator.dart';

import '../a11y.dart';
import '../api.dart';
import '../models.dart';
import '../theme.dart';
import '../widgets/common.dart';
import 'scan_screen.dart';
import 'talk_card_screen.dart';
import '../i18n.dart';

/// تذكرة الحجز — نفس ticket.php + scan.php في الموقع (للحاج وللمتطوع المعيّن)
class TicketScreen extends StatefulWidget {
  final int? bookingId;
  final bool embedded; // داخل تبويب «تذكرتي» بدون AppBar
  const TicketScreen({super.key, this.bookingId, this.embedded = false});
  @override
  State<TicketScreen> createState() => _TicketScreenState();
}

class _TicketScreenState extends State<TicketScreen> {
  Future<(Booking?, bool)>? future;
  bool busy = false;
  Timer? _poll; // ينتظر تأكيد المتطوع (handover)
  Timer? _livePoll; // التتبع الحي لطلب التوصيل (كل 8 ثواني بدون إعادة تحميل الصفحة)
  DeliveryLive? live;
  final cartCode = TextEditingController();
  String? _spoken; // آخر حالة قرأناها للكفيف
  int stars = 5, driverStars = 5;
  final comment = TextEditingController();

  bool get isDriver => Api.I.user?.role == 'driver';

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => future = Api.I.booking(widget.bookingId));
    final (b, _) = await future!;
    if (b != null && AppA11y.I.autoSpeak && '${b.id}:${b.status}:${b.collectionDriverName}' != _spoken) {
      _spoken = '${b.id}:${b.status}:${b.collectionDriverName}';
      AppA11y.I.speak(_speech(b));
    }
    _poll?.cancel();
    _livePoll?.cancel();
    live = b?.delivery;
    if (b != null && b.deliveryOn) {
      _livePoll = Timer.periodic(const Duration(seconds: 8), (_) async {
        if (!mounted) return;
        try {
          final l = await Api.I.deliveryLive(b.id);
          if (!mounted || l == null) return;
          final changed = l.stage != live?.stage;
          setState(() => live = l);
          if (changed) {
            if (AppA11y.I.autoSpeak) AppA11y.I.speak(l.stageLabel);
            _load();
          }
        } catch (_) {}
      });
      return;
    }
    if (b?.status == 'handover' || (b?.tripOn ?? false) || b?.trip?.stage == 'searching') _poll = Timer(const Duration(seconds: 20), () => mounted ? _load() : null);
  }

  @override
  void dispose() {
    _poll?.cancel();
    _livePoll?.cancel();
    cartCode.dispose();
    super.dispose();
  }

  Future<void> _do(Booking b, String action, [Map<String, dynamic> extra = const {}]) async {
    setState(() => busy = true);
    final r = await Api.I.bookingAction(b.id, action, extra);
    if (!mounted) return;
    setState(() => busy = false);
    showMsg(context, r.message, error: !r.ok);
    _load();
  }

  Future<void> _scan(Booking b) async {
    final pickup = b.status == 'pending_pickup';
    final code = await Navigator.push<String>(context, MaterialPageRoute(builder: (_) => ScanScreen(title: pickup ? 'استلام العربة' : 'تسليم العربة')));
    if (code == null || !mounted) return;
    if (pickup) {
      final ok = await showDialog<bool>(
        context: context,
        builder: (c) => AlertDialog(
          title: Text('تأكيد استلام العربة رقم ${b.cartId}'),
          content: Text('من منطقة ${b.zoneName}. بعد التأكيد عندك وقت محدد لإرجاعها.'),
          actions: [
            TextButton(onPressed: () => Navigator.pop(c, false), child: const Text('إلغاء')),
            FilledButton(onPressed: () => Navigator.pop(c, true), child: const Text('استلمت العربة')),
          ],
        ),
      );
      if (ok == true) _do(b, 'pickup', {'code': code});
      return;
    }
    final res = await showModalBottomSheet<(String, String)>(context: context, isScrollControlled: true, builder: (_) => _ReturnSheet(cartId: b.cartId));
    if (res != null) _do(b, 'return', {'code': code, 'condition': res.$1, 'note': res.$2});
  }

  /// «أبي أسلّم العربة هنا»: نحدد الموقع ونرسل تنبيه لأقرب المتطوعين
  Future<void> _handover(Booking b) async {
    final res = await showModalBottomSheet<(String, String)>(
        context: context, isScrollControlled: true, builder: (_) => _ReturnSheet(cartId: b.cartId, handover: true, place: b.dropoffLabel));
    if (res == null || !mounted) return;
    setState(() => busy = true);
    double? lat, lng;
    try {
      if (await Geolocator.isLocationServiceEnabled()) {
        var perm = await Geolocator.checkPermission();
        if (perm == LocationPermission.denied) perm = await Geolocator.requestPermission();
        if (perm == LocationPermission.always || perm == LocationPermission.whileInUse) {
          final p = await Geolocator.getCurrentPosition(locationSettings: const LocationSettings(accuracy: LocationAccuracy.high, timeLimit: Duration(seconds: 12)));
          lat = p.latitude;
          lng = p.longitude;
        }
      }
    } catch (_) {
      // بدون موقع: السيرفر ياخذ موقع المكان اللي اختاره وقت الحجز
    }
    final r = await Api.I.handover(b.id, lat: lat, lng: lng, condition: res.$1, note: res.$2.trim().isEmpty ? null : res.$2.trim());
    if (!mounted) return;
    setState(() => busy = false);
    if (r.ok) {
      await showAlertDialog(context, r.message);
    } else {
      showMsg(context, r.message, error: true);
    }
    _load();
  }

  @override
  Widget build(BuildContext context) {
    final body = AsyncBody<(Booking?, bool)>(
      future: future,
      onRefresh: _load,
      builder: (data) {
        final (b, rated) = data;
        if (b == null) {
          return ListView(padding: const EdgeInsets.all(16), children: [
            EmptyState(icon: Icons.confirmation_number_outlined, text: isDriver ? 'ما عندك مهمة حالية.' : 'ما عندك حجز مفتوح حاليًا.\nاحجز عربة من تبويب «احجز».'),
          ]);
        }
        return ListView(padding: const EdgeInsets.all(16), children: [
          if (!isDriver && b.status == 'pending_pickup') const BookingSteps(2),
          _ticket(b, rated),
        ]);
      },
    );
    if (widget.embedded) return body;
    return Scaffold(appBar: AppBar(title: const Text('تذكرة الحجز')), body: body);
  }

  /// رحلتك مع المتطوع: المراحل + رمز الحاج (QR) يوريه للمتطوع لما يوصل
  Widget _tripCard(Booking b, bool isRenter) {
    final t = b.trip!;
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: AppTheme.soft, borderRadius: BorderRadius.circular(16)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Text('${tr('رحلتك مع المتطوع')}${t.driverName != null ? ': ${t.driverName}' : ''}', style: const TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        TripSteps(t),
        if (isRenter && t.stage == 'searching') ...[
          const SizedBox(height: 12),
          Text('${tr('نبحث لك عن أقرب متطوع. العربة')} #${b.cartId} ${tr('محجوزة لك في')} ${b.zoneName}${tr('، وبيوصلك تنبيه أول ما يقبل متطوع طلبك.')}',
              textAlign: TextAlign.center, style: const TextStyle(color: AppTheme.muted)),
        ],
        if (isRenter && (t.stage == 'accepted' || t.stage == 'cart_assigned') && b.pilgrimCode != null) ...[
          const SizedBox(height: 12),
          Text(t.stage == 'accepted' ? '${tr('تم قبول طلبك، وانسندت للمتطوع العربة')} #${t.cartId} ${tr('من')} ${b.zoneName}${tr('، وما تحتاج تمسح شي.')}' : '${tr('المتطوع جايك بالعربة')} #${t.cartId}${tr('. لما يوصل وريه هذا الرمز.')}',
              textAlign: TextAlign.center, style: const TextStyle(color: AppTheme.muted)),
          const SizedBox(height: 8),
          Center(child: Container(color: Colors.white, padding: const EdgeInsets.all(8), child: QrImageView(data: b.pilgrimCode!, size: 170))),
          Text('${tr('رمز الحاج')}: ${b.pilgrimCode}', textAlign: TextAlign.center, textDirection: TextDirection.ltr, style: const TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1.5)),
        ],
        if (isRenter && t.stage == 'met') ...[const SizedBox(height: 10), const Text('المتطوع معك. لما توصل وجهتك هو اللي ينهي الرحلة ويرجّع العربة.', textAlign: TextAlign.center)],
        if (isRenter && (t.stage == 'ended' || t.stage == 'closed')) ...[
          const SizedBox(height: 10),
          const Text('وصلت بالسلامة. المتطوع يرجّع العربة.', textAlign: TextAlign.center, style: TextStyle(color: AppTheme.primaryColor, fontWeight: FontWeight.bold)),
        ],
      ]),
    );
  }

  Widget _ticket(Booking b, bool rated) {
    final isRenter = !isDriver;
    return Container(
      decoration: BoxDecoration(color: AppTheme.card, borderRadius: BorderRadius.circular(22), border: Border.all(color: AppTheme.line)),
      clipBehavior: Clip.antiAlias,
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Container(
          decoration: const BoxDecoration(color: AppTheme.primaryColor, border: Border(bottom: BorderSide(color: AppTheme.secondaryColor, width: 3))),
          padding: const EdgeInsets.all(18),
          child: Row(children: [
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('تذكرة حجز #${b.id}', style: const TextStyle(color: Color(0xFFCFC5B2))),
                Text('العربة رقم ${b.cartId}', style: const TextStyle(color: AppTheme.backgroundColor, fontSize: 22, fontWeight: FontWeight.bold)),
              ]),
            ),
            StatusBadge(b.status, b.statusLabel),
          ]),
        ),
        Padding(
          padding: const EdgeInsets.all(18),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            if (b.isDelivery) ...[
              InfoRow('الخدمة', b.service == 'push' ? 'توصيل عربة مع دفّاع' : 'توصيل عربة (بدون دفّاع)'),
              InfoRow('مكانك', b.pickupNote ?? 'موقعك على الخريطة'),
              InfoRow('العربة من', b.zoneName),
            ] else
              InfoRow('منطقة الاستلام', b.zoneName),
            if (b.dropoffLabel != null) InfoRow('مكان التسليم', b.dropoffLabel!),
            if (!isRenter && b.renter != null) ...[
              InfoRow('الحاج', b.renter!.fullName),
              InfoRow('جوال الحاج', b.renter!.phone, onTap: () => b.renter!.prefersText ? smsPhone(b.renter!.phone) : callPhone(b.renter!.phone)),
              if (b.renter!.accessText != null) InfoRow('طريقة التواصل', b.renter!.accessText!, valueColor: AppTheme.primaryDark),
              if (b.renter!.hasCondition) InfoRow('حالة صحية', b.renter!.conditionText ?? b.renter!.conditionType ?? 'نعم', valueColor: AppTheme.red),
              if (b.renter!.bloodType != null) InfoRow('فصيلة الدم', b.renter!.bloodType!),
            ],
            InfoRow('وقت الحجز', fmtTime(b.createdAt)),
            if (b.pickedUpAt != null) InfoRow('وقت الاستلام', fmtTime(b.pickedUpAt)),
            if (b.dueAt != null && (b.status == 'active' || b.status == 'overdue')) InfoRow('آخر وقت للتسليم', fmtTime(b.dueAt)),
            if (b.endedAt != null) InfoRow('وقت الانتهاء', fmtTime(b.endedAt)),
            if (b.returnMethod == 'handover' && b.status == 'completed')
              InfoRow('سُلّمت عند', b.dropoffLabel ?? 'مكان الحاج')
            else if (b.returnZoneName != null)
              InfoRow('أُرجعت إلى', b.returnZoneName!),
            Wrap(spacing: 4, children: [
              TextButton.icon(onPressed: () => AppA11y.I.speak(_speech(b)), icon: const Icon(Icons.volume_up_outlined), label: const Text('اقرأ التذكرة')),
              if (isRenter && b.isOpen)
                TextButton.icon(
                  onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => TalkCardScreen(cartId: b.cartId))),
                  icon: const Icon(Icons.chat_outlined),
                  label: const Text('بطاقة التواصل'),
                ),
            ]),
            const SizedBox(height: 10),
            if (b.deliveryOn && isRenter) _deliveryCard(b),
            if (b.trip != null && !b.deliveryOn && b.trip!.stage != 'delivered') _tripCard(b, isRenter),
            // رحلة مع متطوع: المتطوع هو اللي يمسح ويسلّم، فالحاج ما يحتاج أزرار الاستلام والتسليم
            if (!(b.tripOn && isRenter) && !b.deliveryOn) ..._statusSection(b),
            if (!(b.tripOn && isRenter) && (b.status == 'active' || b.status == 'overdue')) _HandoverBox(booking: b, busy: busy, onHandOver: () => _handover(b)),
            if (b.tripOn && isRenter && b.status == 'pending_pickup' && !b.deliveryOn)
              OutlinedButton.icon(
                style: OutlinedButton.styleFrom(foregroundColor: AppTheme.red, side: const BorderSide(color: AppTheme.red, width: 1.5), minimumSize: const Size.fromHeight(48)),
                icon: const Icon(Icons.close),
                label: const Text('إلغاء الحجز'),
                onPressed: busy ? null : () => _do(b, 'cancel'),
              ),
            if (b.isOpen && !(b.tripOn && isRenter) && !b.deliveryOn) ...[
              const SizedBox(height: 12),
              Row(children: [
                Expanded(
                  flex: 3,
                  child: CustomButton(
                    text: b.status == 'pending_pickup' ? 'استلام العربة' : 'إرجاع لباب حرم (QR)',
                    icon: b.status == 'pending_pickup' ? Icons.qr_code_scanner : Icons.qr_code_scanner,
                    outlined: b.status != 'pending_pickup',
                    loading: busy,
                    onPressed: () => _scan(b),
                  ),
                ),
                if (isRenter && b.status == 'pending_pickup') ...[
                  const SizedBox(width: 10),
                  Expanded(
                    flex: 2,
                    child: OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(foregroundColor: AppTheme.red, side: const BorderSide(color: AppTheme.red, width: 1.5), minimumSize: const Size.fromHeight(52)),
                      icon: const Icon(Icons.close),
                      label: const Text('إلغاء الحجز'),
                      onPressed: busy
                          ? null
                          : () async {
                              final ok = await showDialog<bool>(
                                context: context,
                                builder: (c) => AlertDialog(
                                  title: const Text('متأكد تبي تلغي الحجز؟'),
                                  content: const Text('العربة بترجع متاحة لغيرك.'),
                                  actions: [
                                    TextButton(onPressed: () => Navigator.pop(c, false), child: const Text('لا')),
                                    TextButton(onPressed: () => Navigator.pop(c, true), child: const Text('نعم، إلغاء', style: TextStyle(color: AppTheme.red))),
                                  ],
                                ),
                              );
                              if (ok == true) _do(b, 'cancel');
                            },
                    ),
                  ),
                ],
              ]),
              const SizedBox(height: 6),
              Text(b.status == 'pending_pickup' ? 'بعد ما تاخذ العربة: امسح QR نقطة الاستلام.' : 'رجّعت العربة لباب حرم؟ امسح QR المنطقة وحدد حالة العربة.',
                  textAlign: TextAlign.center, style: const TextStyle(color: AppTheme.muted, fontSize: 12)),
            ],
            if (isRenter && (b.isOpen || b.status == 'handover')) _sosButton(b),
            if (isRenter && (!b.isDelivery || (b.hasPusher && b.status != 'pending_pickup'))) ..._driverSection(b),
            if (isRenter && (b.status == 'completed' || b.trip?.stage == 'ended' || b.trip?.stage == 'closed') && !rated) _rateBox(b),
          ]),
        ),
      ]),
    );
  }

  /// الحاج يمسح QR العربة لما يوصل المتطوع → تصير العربة معه
  Future<void> _scanCart(Booking b) async {
    final code = await Navigator.push<String>(context, MaterialPageRoute(builder: (_) => const ScanScreen(title: 'امسح QR العربة')));
    if (code == null || !mounted) return;
    _do(b, 'confirm_cart', {'code': code});
  }

  /// تحديث مكان الحاج لو تحرك (قبل ما يوصل المتطوع)
  Future<void> _updateLoc(Booking b) async {
    setState(() => busy = true);
    try {
      var perm = await Geolocator.checkPermission();
      if (perm == LocationPermission.denied) perm = await Geolocator.requestPermission();
      if (perm == LocationPermission.denied || perm == LocationPermission.deniedForever) throw Exception();
      final p = await Geolocator.getCurrentPosition(locationSettings: const LocationSettings(accuracy: LocationAccuracy.high, timeLimit: Duration(seconds: 15)));
      if (!mounted) return;
      setState(() => busy = false);
      _do(b, 'update_location', {'lat': p.latitude, 'lng': p.longitude});
    } catch (_) {
      if (!mounted) return;
      setState(() => busy = false);
      showMsg(context, 'ما قدرنا نحدد موقعك. اسمح للتطبيق بالموقع.', error: true);
    }
  }

  /// بطاقة التوصيل الحية: المراحل، الوقت المتوقع، المتطوع، ومسح QR العربة لما يوصل
  Widget _deliveryCard(Booking b) {
    final d = live ?? b.delivery;
    if (d == null) return const SizedBox.shrink();
    final canScan = d.stage == 'cart_assigned' || d.stage == 'arrived';
    final title = switch (d.stage) {
      'searching' => d.phase >= 2 ? 'وسّعنا البحث لكل متطوعي الحرم' : 'نبحث لك عن أقرب متطوع',
      'accepted' => 'المتطوع رايح ياخذ العربة',
      'cart_assigned' => 'المتطوع جايك بالعربة',
      'arrived' => 'المتطوع عندك',
      _ => d.stageLabel,
    };
    final sub = switch (d.stage) {
      'searching' => '${tr('العربة')} #${d.cartId} ${tr('محجوزة لك من')} ${d.depotName ?? b.zoneName}. ${tr('بيوصلك تنبيه أول ما يقبل متطوع طلبك.')}',
      'accepted' => '${d.volName ?? ''} ${tr('رايح لـ')}«${d.depotName ?? b.zoneName}» ${tr('ياخذ العربة')} #${d.cartId}${tr('، وبعدها يجيك.')}',
      'cart_assigned' => '${tr('العربة')} #${d.cartId} ${tr('مع المتطوع وهو في الطريق لك. خلك في مكانك.')}',
      'arrived' => '${tr('المتطوع وصل عندك. امسح QR الملصق على العربة')} #${d.cartId} ${tr('عشان تأكد الاستلام.')}',
      _ => '',
    };
    Widget stat(String v, String l) => Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 10),
            margin: const EdgeInsets.symmetric(horizontal: 3),
            decoration: BoxDecoration(color: AppTheme.soft, borderRadius: BorderRadius.circular(14)),
            child: Column(children: [
              Text(v, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppTheme.primaryColor)),
              Text(l, style: const TextStyle(fontSize: 11, color: AppTheme.muted)),
            ]),
          ),
        );
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: AppTheme.card, borderRadius: BorderRadius.circular(18), border: Border.all(color: AppTheme.line)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Text(title, textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
        if (sub.isNotEmpty) Padding(padding: const EdgeInsets.only(top: 4), child: Text(sub, textAlign: TextAlign.center, style: const TextStyle(color: AppTheme.muted, height: 1.5))),
        const SizedBox(height: 12),
        DeliverySteps(d),
        const SizedBox(height: 12),
        if (d.stage == 'searching')
          Row(children: [
            if (d.searchSecondsLeft != null)
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  decoration: BoxDecoration(color: AppTheme.soft, borderRadius: BorderRadius.circular(14)),
                  child: Column(children: [
                    Countdown(seconds: d.searchSecondsLeft!, from: DateTime.now(), style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppTheme.primaryColor)),
                    const Text('أقصى وقت للبحث', style: TextStyle(fontSize: 11, color: AppTheme.muted)),
                  ]),
                ),
              ),
            stat('${d.nearbyCount}', 'متطوعين حولك'),
            stat('#${d.cartId}', 'رقم عربتك'),
          ])
        else
          Row(children: [
            stat(d.etaMin == null ? '—' : '~${d.etaMin}', 'دقيقة للوصول'),
            stat(d.distanceText ?? '—', 'المسافة'),
            stat('#${d.cartId}', 'رقم عربتك'),
          ]),
        if (d.hasVolunteer) ...[
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: AppTheme.primaryLight, borderRadius: BorderRadius.circular(16)),
            child: Row(children: [
              const CircleAvatar(radius: 24, backgroundColor: AppTheme.soft, child: Icon(Icons.person, color: AppTheme.primaryColor)),
              const SizedBox(width: 10),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(d.volName!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  Text('${tr('متطوع معتمد')}${d.volOrg != null ? ' · ${d.volOrg}' : ''}', style: const TextStyle(fontSize: 12, color: AppTheme.muted)),
                  Text('${d.volTasks} ${tr('مهمة')}${d.volRating != null ? ' · ★ ${d.volRating!.toStringAsFixed(1)}' : ''}${d.volSignLanguage ? ' · ${tr('يعرف لغة الإشارة')}' : ''}${d.volFirstAid ? ' · ${tr('إسعافات أولية')}' : ''}',
                      style: const TextStyle(fontSize: 12)),
                  if (d.volPhone != null) Text(d.volPhone!, textDirection: TextDirection.ltr, style: const TextStyle(fontSize: 13)),
                ]),
              ),
              if (d.volPhone != null) ...[
                IconButton.filledTonal(tooltip: tr('اتصال'), icon: const Icon(Icons.call), onPressed: () => callPhone(d.volPhone!)),
                IconButton.filledTonal(tooltip: tr('رسالة'), icon: const Icon(Icons.sms_outlined), onPressed: () => smsPhone(d.volPhone!)),
              ],
            ]),
          ),
          if (d.volLat != null && d.volLng != null)
            TextButton.icon(onPressed: () => openDirections(d.volLat!, d.volLng!), icon: const Icon(Icons.map_outlined), label: const Text('شوف مكان المتطوع على الخريطة')),
        ],
        if (canScan) ...[
          const SizedBox(height: 12),
          CustomButton(text: 'وصلتني العربة: امسح QR العربة', icon: Icons.qr_code_scanner, loading: busy, onPressed: () => _scanCart(b)),
          const SizedBox(height: 8),
          Row(children: [
            Expanded(
              child: TextField(
                controller: cartCode,
                textDirection: TextDirection.ltr,
                decoration: const InputDecoration(hintText: 'أو اكتب الكود المطبوع على العربة (KC…)', isDense: true),
              ),
            ),
            const SizedBox(width: 8),
            OutlinedButton(
              onPressed: busy
                  ? null
                  : () {
                      final c = cartCode.text.trim();
                      if (c.isNotEmpty) _do(b, 'confirm_cart', {'code': c});
                    },
              child: const Text('تأكيد'),
            ),
          ]),
          if (b.pilgrimCode != null)
            ExpansionTile(
              tilePadding: EdgeInsets.zero,
              title: const Text('ما تقدر تمسح؟ المتطوع يمسح رمزك', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
              children: [
                Center(child: Container(color: Colors.white, padding: const EdgeInsets.all(8), child: QrImageView(data: b.pilgrimCode!, size: 160))),
                Text('${tr('رمز الحاج')}: ${b.pilgrimCode}', textAlign: TextAlign.center, textDirection: TextDirection.ltr, style: const TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1.5)),
              ],
            ),
        ],
        if (d.stage == 'searching' || d.stage == 'accepted') ...[
          const SizedBox(height: 6),
          TextButton.icon(onPressed: busy ? null : () => _updateLoc(b), icon: const Icon(Icons.my_location), label: const Text('تحركت؟ حدّث مكاني')),
        ],
        const SizedBox(height: 4),
        TextButton.icon(
          style: TextButton.styleFrom(foregroundColor: AppTheme.red),
          icon: const Icon(Icons.close),
          label: const Text('إلغاء الطلب'),
          onPressed: busy
              ? null
              : () async {
                  final ok = await showDialog<bool>(
                    context: context,
                    builder: (c) => AlertDialog(
                      title: const Text('متأكد تبي تلغي الطلب؟'),
                      actions: [
                        TextButton(onPressed: () => Navigator.pop(c, false), child: const Text('لا')),
                        TextButton(onPressed: () => Navigator.pop(c, true), child: const Text('نعم، إلغاء', style: TextStyle(color: AppTheme.red))),
                      ],
                    ),
                  );
                  if (ok == true) _do(b, 'cancel');
                },
        ),
      ]),
    );
  }

  /// نص التذكرة للقراءة بصوت (للكفيف وضعيف النظر)
  String _speech(Booking b) {
    String dur(int s) {
      final h = s ~/ 3600, m = (s % 3600) ~/ 60;
      return [if (h > 0) '$h ساعة', if (m > 0) '$m دقيقة'].join(' و ');
    }

    final p = <String>[
      'تذكرة حجز رقم ${b.id}.',
      'العربة رقم ${b.cartId}.',
      'الحالة: ${b.statusLabel}.',
      'منطقة الاستلام: ${b.zoneName}.',
      if (b.dropoffLabel != null) 'مكان التسليم: ${b.dropoffLabel}.',
      if (b.deliveryOn && (live ?? b.delivery) != null) '${(live ?? b.delivery)!.stageLabel}.',
      if (b.status == 'pending_pickup' && !b.isDelivery && b.pickupSecondsLeft != null) 'باقي على مهلة الاستلام ${dur(b.pickupSecondsLeft!)}.',
      if (b.status == 'active' && b.dueSecondsLeft != null) 'باقي على تسليم العربة ${dur(b.dueSecondsLeft!)}. لما توصل اضغط زر أبي أسلّم العربة هنا.',
      if (b.status == 'overdue') 'مرّت المهلة. سلّم العربة في مكانك أو رجّعها لأي باب حرم.',
      if (b.status == 'handover') 'انتظر عند العربة لين يوصل المتطوع ويأكد الاستلام.${b.collectionDriverName != null ? ' المتطوع الجاي: ${b.collectionDriverName}.' : ''}',
      if (b.status == 'completed') 'انتهى الحجز. شكرًا لك.',
      if (b.driver != null) 'المتطوع: ${b.driver!.fullName}.',
    ];
    return p.join(' ');
  }

  List<Widget> _statusSection(Booking b) {
    switch (b.status) {
      case 'pending_pickup':
        return [
          _countdown('باقي على انتهاء مهلة الاستلام', b.pickupSecondsLeft ?? 0, b, 'لو ما تأكد الاستلام خلال المهلة ينلغي الحجز تلقائيًا'),
          _guide('كيف تستلم العربة؟', Icons.qr_code_2, ['توجّه لنقطة ${b.zoneName}.', 'خذ العربة رقم ${b.cartId}.', 'امسح QR المنطقة المعلّق في النقطة.']),
        ];
      case 'active':
        return [
          _countdown('الوقت المتبقي لتسليم العربة', b.dueSecondsLeft ?? 0, b, 'سلّمها في مكانك أو لأي باب حرم خلال المهلة'),
          _guide('خلصت من العربة؟', Icons.assignment_return_outlined, [
            'وصلت مكان التسليم (الفندق، نقطة الحافلات…)؟ اضغط «أبي أسلّم العربة هنا» تحت.',
            'نحدد موقعك ونرسل تنبيه لأقرب المتطوعين، وتقدر تمشي على طول.',
            'أو رجّعها لأي باب حرم وامسح QR المنطقة.',
          ]),
        ];
      case 'overdue':
        return [const Notice('مرّت المهلة ولم تُسلَّم العربة. سلّمها في مكانك بزر «أبي أسلّم العربة هنا» أو رجّعها لأي باب حرم، وفريق خطوة حاج بيتواصل معك.', error: true)];
      case 'handover':
        final h = b.handover;
        return [
          Container(
            padding: const EdgeInsets.all(16),
            margin: const EdgeInsets.only(bottom: 10),
            decoration: BoxDecoration(color: AppTheme.goldLight, borderRadius: BorderRadius.circular(18)),
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              const Text('تسليم العربة في مكانك', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16), textAlign: TextAlign.center),
              const SizedBox(height: 10),
              if (h != null) HandoverSteps(h),
              const SizedBox(height: 10),
              if (h == null || h.stage == 'searching')
                const Text('أرسلنا طلبك لأقرب المتطوعين. انتظر عند العربة.', textAlign: TextAlign.center, style: TextStyle(color: AppTheme.muted))
              else if (b.collectionDriverName != null) ...[
                InfoRow(h.stage == 'arrived' ? 'المتطوع عندك' : 'المتطوع الجاي', '${b.collectionDriverName} ${b.collectionDriverPhone ?? ''}',
                    onTap: b.collectionDriverPhone == null ? null : () => callPhone(b.collectionDriverPhone!)),
                if (h.stage == 'on_way' && h.etaMin != null) InfoRow('يوصل خلال', '~${h.etaMin} ${tr('دقيقة')}'),
              ],
              if (h != null && h.canLeave) ...[
                const SizedBox(height: 8),
                Text('${tr('مرّت')} ${h.maxWaitMin} ${tr('دقيقة. لو ما وصل المتطوع تقدر تترك العربة عند النقطة، وفريق خطوة حاج يتابعها.')}',
                    textAlign: TextAlign.center, style: const TextStyle(color: AppTheme.red)),
                const SizedBox(height: 6),
                CustomButton(text: 'ما وصل المتطوع: أترك العربة عند النقطة', icon: Icons.directions_walk, outlined: true, loading: busy, onPressed: () => _do(b, 'handover_leave')),
              ] else if (h != null)
                Text('${tr('أقصى انتظار')} ${h.maxWaitMin} ${tr('دقيقة. لو ما وصل أحد تقدر تترك العربة بعد')} ${(h.leaveInSeconds / 60).ceil()} ${tr('دقيقة')}.',
                    textAlign: TextAlign.center, style: const TextStyle(color: AppTheme.muted, fontSize: 12)),
            ]),
          ),
        ];
      case 'expired':
        return [const Notice('انتهت مهلة الاستلام وانلغى الحجز، والعربة رجعت متاحة.', warning: true)];
      case 'completed':
        if (b.returnMethod == 'handover') {
          return [const Notice('المتطوع استلم العربة وأُغلق الحجز. شكرًا لك، وتقبّل الله منك!')];
        }
        return [Notice(b.returnCondition == 'damaged' ? 'تم الإرجاع مع بلاغ عطل — شكرًا لك، العربة تحولت للصيانة.' : 'تم إرجاع العربة. شكرًا لك!')];
      default:
        return [];
    }
  }

  Widget _countdown(String title, int seconds, Booking b, String hint) => Container(
        margin: const EdgeInsets.only(top: 6),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(color: AppTheme.primaryLight, borderRadius: BorderRadius.circular(16)),
        child: Column(children: [
          Text(title, style: const TextStyle(color: AppTheme.muted)),
          Countdown(
            seconds: seconds,
            from: b.fetchedAt,
            onDone: () => Future.delayed(const Duration(seconds: 2), () {
              if (mounted) _load();
            }),
            style: const TextStyle(fontSize: 34, fontWeight: FontWeight.bold, color: AppTheme.primaryColor),
          ),
          Text(hint, textAlign: TextAlign.center, style: const TextStyle(color: AppTheme.muted, fontSize: 12)),
        ]),
      );

  Widget _guide(String title, IconData icon, List<String> steps) => Padding(
        padding: const EdgeInsets.only(top: 14),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [Icon(icon, color: AppTheme.primaryColor), const SizedBox(width: 8), Text(title, style: const TextStyle(fontWeight: FontWeight.bold))]),
          const SizedBox(height: 6),
          for (var i = 0; i < steps.length; i++) Padding(padding: const EdgeInsets.only(bottom: 3), child: Text('${i + 1}. ${steps[i]}', style: const TextStyle(color: Color(0xFF4A4A42)))),
        ]),
      );

  /// «أحتاج مساعدة الحين»: تنبيه عاجل لفريق خطوة حاج ومتطوعه مع الموقع
  Widget _sosButton(Booking b) => Padding(
        padding: const EdgeInsets.only(top: 12),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          FilledButton.icon(
            style: FilledButton.styleFrom(backgroundColor: AppTheme.red, minimumSize: const Size.fromHeight(54)),
            icon: const Icon(Icons.pan_tool_outlined),
            label: const Text('أحتاج مساعدة الحين', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            onPressed: busy ? null : () => _sos(b),
          ),
          const SizedBox(height: 4),
          const Text('يوصل تنبيه عاجل لفريق خطوة حاج ومتطوعك مع موقعك. للحالات الخطيرة اتصل على 911.',
              textAlign: TextAlign.center, style: TextStyle(color: AppTheme.muted, fontSize: 12)),
        ]),
      );

  Future<void> _sos(Booking b) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: const Text('نرسل طلب مساعدة عاجل؟'),
        content: const Text('يوصل لفريق خطوة حاج ومتطوعك مع موقعك.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(c, false), child: const Text('لا')),
          FilledButton(style: FilledButton.styleFrom(backgroundColor: AppTheme.red), onPressed: () => Navigator.pop(c, true), child: const Text('أرسل')),
        ],
      ),
    );
    if (ok != true || !mounted) return;
    setState(() => busy = true);
    double? lat, lng;
    try {
      if (await Geolocator.isLocationServiceEnabled()) {
        var perm = await Geolocator.checkPermission();
        if (perm == LocationPermission.denied) perm = await Geolocator.requestPermission();
        if (perm == LocationPermission.always || perm == LocationPermission.whileInUse) {
          final p = await Geolocator.getCurrentPosition(locationSettings: const LocationSettings(accuracy: LocationAccuracy.high, timeLimit: Duration(seconds: 8)));
          lat = p.latitude;
          lng = p.longitude;
        }
      }
    } catch (_) {}
    final r = await Api.I.bookingAction(b.id, 'sos', {'lat': lat, 'lng': lng});
    if (!mounted) return;
    setState(() => busy = false);
    await showAlertDialog(context, r.message);
    if (AppA11y.I.autoSpeak) AppA11y.I.speak(r.message);
  }

  List<Widget> _driverSection(Booking b) => [
        const Divider(height: 30),
        const Text('المتطوع الدفّاع', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        const SizedBox(height: 8),
        if (b.driver != null)
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: Avatar(size: 52, photoUrl: b.driver!.photoUrl),
            title: Text(b.driver!.fullName, style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(b.driver!.phone, textDirection: TextDirection.ltr),
              if (b.driver!.signLanguage)
                const Text('🤟 يعرف لغة الإشارة', style: TextStyle(color: AppTheme.olive, fontWeight: FontWeight.w600)),
            ]),
            trailing: IconButton.filledTonal(tooltip: tr('اتصال'), icon: const Icon(Icons.call), onPressed: () => callPhone(b.driver!.phone)),
          )
        else if (b.driverStatus == 'searching')
          const Row(children: [
            SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2)),
            SizedBox(width: 10),
            Text('جاري البحث عن أقرب متطوع متاح…', style: TextStyle(color: AppTheme.muted)),
          ])
        else ...[
          Text(b.driverStatusLabel, style: const TextStyle(color: AppTheme.muted)),
          if (b.status == 'pending_pickup' || b.status == 'active') ...[
            const SizedBox(height: 8),
            CustomButton(text: 'اطلب متطوع دفّاع', icon: Icons.volunteer_activism, outlined: true, onPressed: busy ? null : () => _do(b, 'request_driver')),
          ],
        ],
      ];

  Widget _rateBox(Booking b) => Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        const Divider(height: 30),
        const Text('قيّم تجربتك', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        _stars(stars, (v) => setState(() => stars = v)),
        if (b.driver != null) ...[
          Text('تقييم المتطوع ${b.driver!.fullName}', style: const TextStyle(color: AppTheme.muted)),
          _stars(driverStars, (v) => setState(() => driverStars = v)),
        ],
        CustomTextField(label: tr('ملاحظاتك (اختياري)'), controller: comment, maxLines: 2),
        CustomButton(
          text: 'إرسال التقييم',
          loading: busy,
          onPressed: () => _do(b, 'rate', {'stars': stars, 'comment': comment.text, if (b.driver != null) 'driver_stars': driverStars}),
        ),
      ]);

  Widget _stars(int value, ValueChanged<int> onChanged) => Row(children: [
        for (var i = 1; i <= 5; i++)
          IconButton(
            onPressed: () => onChanged(i),
            icon: Icon(Icons.star_rounded, size: 34, color: i <= value ? AppTheme.secondaryColor : const Color(0xFFD8CFBD)),
          ),
      ]);
}

/// اختيار حالة العربة عند الإرجاع
class _ReturnSheet extends StatefulWidget {
  final int cartId;
  final bool handover; // «أبي أسلّم العربة هنا» بدل الإرجاع بالـQR
  final String? place;
  const _ReturnSheet({required this.cartId, this.handover = false, this.place});
  @override
  State<_ReturnSheet> createState() => _ReturnSheetState();
}

class _ReturnSheetState extends State<_ReturnSheet> {
  String condition = 'good';
  final note = TextEditingController();
  @override
  Widget build(BuildContext context) => Padding(
        padding: EdgeInsets.fromLTRB(18, 18, 18, MediaQuery.of(context).viewInsets.bottom + 18),
        child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Text(widget.handover ? 'تسليم العربة رقم ${widget.cartId} هنا' : 'إرجاع العربة رقم ${widget.cartId}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          if (widget.handover)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text('بنحدد موقعك${widget.place != null ? ' (${widget.place})' : ''} ونرسل تنبيه لأقرب المتطوعين.', style: const TextStyle(color: AppTheme.muted)),
            ),
          const SizedBox(height: 4),
          const Text('وش حالة العربة؟', style: TextStyle(color: AppTheme.muted)),
          RadioGroup<String>(
            groupValue: condition,
            onChanged: (v) => setState(() => condition = v!),
            child: const Column(children: [
              RadioListTile(value: 'good', title: Text('سليمة'), secondary: Icon(Icons.check_circle, color: AppTheme.green)),
              RadioListTile(
                value: 'damaged',
                title: Text('فيها عطل'),
                subtitle: Text('بتتحول للصيانة وما تنحجز لين تنصلح'),
                secondary: Icon(Icons.build_circle, color: AppTheme.red),
              ),
            ]),
          ),
          if (condition == 'damaged') CustomTextField(label: tr('وش العطل؟ (مثال: عجلة مكسورة)'), controller: note),
          if (widget.handover && condition == 'good') CustomTextField(label: tr('ملاحظة للمتطوع (اختياري): مثال عند بوابة الفندق'), controller: note),
          CustomButton(
            text: widget.handover ? 'أبي أسلّم العربة هنا' : 'تأكيد الإرجاع',
            icon: widget.handover ? Icons.touch_app_outlined : Icons.flag,
            onPressed: () => Navigator.pop(context, (condition, note.text)),
          ),
        ]),
      );
}

/// «سلّم العربة في مكانك» — مكان التسليم اللي اختاره الحاج + زر «أبي أسلّم العربة هنا» (نفس ticket.php)
class _HandoverBox extends StatelessWidget {
  final Booking booking;
  final bool busy;
  final VoidCallback onHandOver;
  const _HandoverBox({required this.booking, required this.busy, required this.onHandOver});

  @override
  Widget build(BuildContext context) {
    final b = booking;
    return AppCard(
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        const Row(children: [
          Icon(Icons.my_location, color: AppTheme.secondaryColor),
          SizedBox(width: 8),
          Expanded(child: Text('سلّم العربة في مكانك', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16))),
        ]),
        if (b.dropoffLabel != null)
          InfoRow(b.dropoffLabel!, b.dropoffLat != null ? 'الطريق' : '', onTap: b.dropoffLat != null ? () => openDirections(b.dropoffLat!, b.dropoffLng!) : null),
        const SizedBox(height: 6),
        const Text('لما توصل وتوقف العربة اضغط الزر. نحدد موقعك ونرسل تنبيه لأقرب المتطوعين، يجون يستلمونها ويأكدون. ما تحتاج تنتظر.',
            style: TextStyle(color: AppTheme.muted, height: 1.6)),
        const SizedBox(height: 10),
        CustomButton(text: 'أبي أسلّم العربة هنا', icon: Icons.touch_app_outlined, loading: busy, onPressed: onHandOver),
      ]),
    );
  }
}
