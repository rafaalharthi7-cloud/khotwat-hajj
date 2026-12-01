import 'dart:async';

import 'package:flutter/material.dart' hide Text;
import 'package:geolocator/geolocator.dart';

import '../../api.dart';
import '../../models.dart';
import '../../notifications.dart';
import '../../theme.dart';
import '../../widgets/common.dart';
import '../account_screen.dart';
import '../notifications_screen.dart';
import '../scan_screen.dart';
import '../ticket_screen.dart';
import '../../i18n.dart';

/// صفحة المتطوع الدفّاع — نفس driver_requests.php:
/// متاح/غير متاح + منطقته · طلبات المساعدة (قبول/اعتذار) · المهمة الحالية مع بيانات الحاج
class DriverHome extends StatefulWidget {
  const DriverHome({super.key});
  @override
  State<DriverHome> createState() => _DriverHomeState();
}

class _DriverHomeState extends State<DriverHome> {
  int tab = 0;
  Future<(DriverDashboard, List<Zone>)>? future;
  Timer? poll;
  int? zoneChoice;
  bool busy = false;
  // الطلبات اللي سبق نبّهنا عنها (عشان ما يتكرر التنبيه)
  final Set<int> _seenOffers = {}, _seenCollections = {};

  @override
  void initState() {
    super.initState();
    AppNotifications.I.requestPermission();
    _load();
    // تحديث تلقائي كل 20 ثانية عشان الطلبات الجديدة توصل وينبّه الجوال (حتى لو هو في صفحة «حسابي»)
    poll = Timer.periodic(const Duration(seconds: 20), (_) {
      if (!mounted || busy) return;
      if (tab == 0) {
        _load();
      } else {
        Api.I.driverDashboard().then(_alertNew).catchError((_) {});
      }
    });
  }

  /// تنبيه بالجوال لكل طلب جديد أو عربة جديدة في نقاط الحافلات
  void _alertNew(DriverDashboard d) {
    for (final o in d.offers) {
      if (_seenOffers.add(o.requestId)) {
        AppNotifications.I.show(o.requestId, 'طلب مساعدة جديد', 'حاج يحتاج دفّاع في «${o.zoneName}»${o.hasCondition ? ' · عنده حالة صحية' : ''}${o.accessText != null ? ' · ${o.accessText}' : ''}. رد قبل ما تنتهي المهلة.');
      }
    }
    for (final c in d.collections) {
      if (_seenCollections.add(c.id)) {
        AppNotifications.I.show(100000 + c.id, 'عربة بانتظار الاستلام',
            'حاج سلّم العربة #${c.cartId} عند «${c.fromZoneName}»${c.distanceText != null ? ' (تقريبًا ${c.distanceText} منك)' : ''}. اقبل المهمة واستلمها.');
      }
    }
  }

  @override
  void dispose() {
    poll?.cancel();
    super.dispose();
  }

  Future<void> _load() async {
    setState(() => future = () async {
          final d = await Api.I.driverDashboard();
          final z = (await Api.I.zones()).where((z) => z.status != 'closed' && !z.isHajjPoint && !z.isHotel).toList(); // أبواب الحرم ومحطات تنزيل الحافلات
          return (d, z);
        }());
    final (d, _) = await future!;
    zoneChoice ??= d.currentZoneId;
    _alertNew(d);
    if (d.isOnline) _sendLocation();
  }

  /// موقع المتطوع الحي: يوصل طلب التسليم للأقرب فعليًا (مو للباب اللي اختاره بس)
  DateTime? _lastLoc;
  Future<void> _sendLocation() async {
    if (_lastLoc != null && DateTime.now().difference(_lastLoc!) < const Duration(seconds: 50)) return;
    _lastLoc = DateTime.now();
    try {
      var p = await Geolocator.checkPermission();
      if (p == LocationPermission.denied) p = await Geolocator.requestPermission();
      if (p == LocationPermission.denied || p == LocationPermission.deniedForever) return;
      final pos = await Geolocator.getCurrentPosition(locationSettings: const LocationSettings(timeLimit: Duration(seconds: 10)));
      await Api.I.driverAction('location', {'lat': pos.latitude, 'lng': pos.longitude});
    } catch (_) {}
  }

  Future<void> _act(String action, [Map<String, dynamic> extra = const {}]) async {
    setState(() => busy = true);
    final r = await Api.I.driverAction(action, extra);
    if (!mounted) return;
    setState(() => busy = false);
    showMsg(context, r.message, error: !r.ok);
    _load();
  }

  /// استلام العربة من الحاج: المتطوع لازم يمسح QR الملصق على نفس العربة
  Future<void> _finishCollection(CartCollection c) async {
    final code = await Navigator.push<String>(context, MaterialPageRoute(builder: (_) => ScanScreen(title: '${tr('امسح QR العربة')} #${c.cartId}')));
    if (code == null || !mounted) return;
    _act('collect_finish', {'collection_id': c.id, 'code': code});
  }

  List<Widget> _collectionSection(DriverDashboard d, Booking? task) {
    final c = d.currentCollection;
    return [
      if (c != null) ...[
        const SectionTitle('مهمتك: استلام عربة سلّمها حاج', icon: Icons.my_location),
        AppCard(
          borderColor: AppTheme.secondaryColor,
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Text(c.fromZoneName, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
            InfoRow('العربة', '#${c.cartId}'),
            const InfoRow('المطلوب', 'روح لمكان الحاج، واستلم العربة منه، وامسح QR الملصق على العربة'),
            if (c.note != null) InfoRow('ملاحظة الحاج', c.note!),
            if (c.damaged) const InfoRow('حالة العربة', 'بلّغ الحاج عن عطل', valueColor: AppTheme.red),
            if (c.lat != null) InfoRow('موقع الحاج', 'افتح الطريق', onTap: () => openDirections(c.lat!, c.lng!)),
            if (c.hotelName != null) InfoRow('فندقه (احتياط)', c.hotelName!, onTap: c.hotelLat == null ? null : () => openDirections(c.hotelLat!, c.hotelLng!)),
            const SizedBox(height: 8),
            if (!c.arrived) ...[
              CustomButton(text: 'وصلت لمكان الحاج', icon: Icons.location_on, outlined: true, loading: busy, onPressed: () => _act('collect_arrive', {'collection_id': c.id})),
              const SizedBox(height: 8),
            ],
            CustomButton(text: 'امسح QR العربة (استلمتها)', icon: Icons.qr_code_scanner, loading: busy, onPressed: () => _finishCollection(c)),
            const Text('الحاج ما يمشي لين تمسح QR الملصق على العربة.', textAlign: TextAlign.center, style: TextStyle(color: AppTheme.muted, fontSize: 12)),
            TextButton(onPressed: busy ? null : () => _act('collect_release', {'collection_id': c.id}), child: const Text('اعتذار عن المهمة')),
          ]),
        ),
      ],
      if (d.collections.isNotEmpty) ...[
        SectionTitle('عربات بانتظار الاستلام (${d.collections.length})', icon: Icons.location_on_outlined),
        for (final x in d.collections)
          AppCard(
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Row(children: [
                const Icon(Icons.location_on, color: AppTheme.primaryColor, size: 20),
                const SizedBox(width: 6),
                Expanded(child: Text(x.fromZoneName, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16))),
                Text('العربة #${x.cartId} · ${x.minutesWaiting} دقيقة', style: const TextStyle(color: AppTheme.muted, fontSize: 12)),
              ]),
              const SizedBox(height: 6),
              Text('حاج سلّم العربة هنا.${x.distanceText != null ? ' تبعد عنك تقريبًا ${x.distanceText}.' : ''}'),
              if (x.lat != null)
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: TextButton.icon(onPressed: () => openDirections(x.lat!, x.lng!), icon: const Icon(Icons.directions), label: const Text('الطريق')),
                ),
              const SizedBox(height: 6),
              CustomButton(
                text: 'أستلمها أنا',
                icon: Icons.check,
                loading: busy,
                onPressed: (task != null || c != null) ? null : () => _act('collect_accept', {'collection_id': x.id}),
              ),
            ]),
          ),
      ],
    ];
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
          title: Text(tab == 0 ? 'لوحة المتطوع' : 'حسابي'),
          actions: [
            IconButton(icon: const Icon(Icons.notifications_outlined), onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const NotificationsScreen()))),
          ],
        ),
        body: tab == 1
            ? const AccountScreen()
            : AsyncBody<(DriverDashboard, List<Zone>)>(
                future: future,
                onRefresh: _load,
                builder: (data) {
                  final (d, zones) = data;
                  final task = d.currentTask;
                  return ListView(padding: const EdgeInsets.all(16), children: [
                    AppCard(
                      child: Row(children: [
                        Avatar(size: 56, photoUrl: Api.I.user?.photoUrl),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                            Text(Api.I.user?.fullName ?? '', style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
                            Text('متطوع دفّاع · ${d.completedCount} مهمة منجزة${d.rating != null ? ' · ★ ${d.rating}' : ''}', style: const TextStyle(color: AppTheme.muted)),
                          ]),
                        ),
                      ]),
                    ),
                    _availability(d, zones),
                    if (task != null) ...[
                      const SectionTitle('مهمتك الحالية', icon: Icons.assignment_ind_outlined),
                      AppCard(
                        borderColor: AppTheme.primaryColor,
                        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                          Row(children: [
                            Expanded(child: Text(task.renter?.fullName ?? task.renterName, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold))),
                            StatusBadge(task.status, task.statusLabel),
                          ]),
                          InfoRow('العربة', '#${task.cartId}'),
                          InfoRow('المنطقة', task.zoneName),
                          if (task.renter != null) ...[
                            InfoRow('جوال الحاج', task.renter!.phone, onTap: () => task.renter!.prefersText ? smsPhone(task.renter!.phone) : callPhone(task.renter!.phone)),
                            if (task.renter!.accessText != null) ...[
                              InfoRow('طريقة التواصل', task.renter!.accessText!, valueColor: AppTheme.primaryDark),
                              if (task.renter!.prefersText)
                                Align(
                                  alignment: AlignmentDirectional.centerStart,
                                  child: TextButton.icon(onPressed: () => smsPhone(task.renter!.phone), icon: const Icon(Icons.sms_outlined), label: const Text('أرسل رسالة نصية')),
                                ),
                            ],
                            if (task.renter!.hasCondition) InfoRow('حالة صحية', task.renter!.conditionText ?? task.renter!.conditionType ?? 'نعم', valueColor: AppTheme.red),
                            if (task.renter!.bloodType != null) InfoRow('فصيلة الدم', task.renter!.bloodType!),
                            for (final c in task.renter!.emergencyContacts) InfoRow('طوارئ: ${c.label}', c.phone, onTap: () => callPhone(c.phone)),
                          ],
                          if (task.trip != null) ...[const SizedBox(height: 12), TripSteps(task.trip!)],
                          const SizedBox(height: 12),
                          ..._tripActions(task),
                        ]),
                      ),
                    ],
                    ..._collectionSection(d, task),
                    SectionTitle('طلبات المساعدة${d.offers.isNotEmpty ? ' (${d.offers.length})' : ''}', icon: Icons.notifications_active_outlined),
                    if (d.offers.isEmpty)
                      EmptyState(icon: Icons.hourglass_empty, text: d.isOnline ? 'ما فيه طلبات حاليًا. الصفحة تتحدث تلقائيًا.' : 'فعّل «متاح للتطوع» عشان تستقبل الطلبات.'),
                    for (final o in d.offers)
                      AppCard(
                        borderColor: AppTheme.secondaryColor,
                        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                          Row(children: [
                            const Icon(Icons.location_on, color: AppTheme.primaryColor, size: 20),
                            const SizedBox(width: 6),
                            Expanded(child: Text(o.zoneName, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16))),
                            const Text('ينتهي خلال ', style: TextStyle(color: AppTheme.muted, fontSize: 12)),
                            Countdown(seconds: o.secondsLeft, from: DateTime.now(), style: const TextStyle(fontWeight: FontWeight.bold)),
                          ]),
                          const SizedBox(height: 6),
                          Text('الحاج: ${o.renterName}${o.hasCondition ? ' · ${o.conditionText ?? o.conditionType ?? 'حالة صحية'}' : ''}', style: TextStyle(color: o.hasCondition ? AppTheme.red : null)),
                          if (o.accessText != null)
                            Padding(
                              padding: const EdgeInsets.only(top: 6),
                              child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                const Icon(Icons.accessibility_new, size: 18, color: AppTheme.primaryDark),
                                const SizedBox(width: 6),
                                Expanded(child: Text(o.accessText!, style: const TextStyle(color: AppTheme.primaryDark))),
                              ]),
                            ),
                          const SizedBox(height: 10),
                          Row(children: [
                            Expanded(child: CustomButton(text: 'قبول', icon: Icons.check, loading: busy, onPressed: task != null ? null : () => _act('accept', {'request_id': o.requestId}))),
                            const SizedBox(width: 8),
                            Expanded(child: CustomButton(text: 'اعتذار', outlined: true, onPressed: busy ? null : () => _act('reject', {'request_id': o.requestId}))),
                          ]),
                          if (task != null) Padding(padding: EdgeInsets.only(top: 6), child: Text('أنهِ مهمتك الحالية أول.', style: TextStyle(color: AppTheme.muted, fontSize: 12))),
                        ]),
                      ),
                  ]);
                },
              ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: tab,
          onDestinationSelected: (i) => setState(() => tab = i),
          destinations: [
            NavigationDestination(icon: Icon(Icons.volunteer_activism_outlined), selectedIcon: Icon(Icons.volunteer_activism), label: tr('الطلبات')),
            NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: tr('حسابي')),
          ],
        ),
      );

  /// أزرار مراحل الرحلة: مسح QR العربة ← مسح رمز الحاج ← إنهاء الرحلة ← إرجاع العربة لمنطقة
  List<Widget> _tripActions(Booking task) {
    final stage = task.trip?.stage;
    Future<void> scan(String action, String title) async {
      final code = await Navigator.push<String>(context, MaterialPageRoute(builder: (_) => ScanScreen(title: title)));
      if (code != null) await _act(action, {'code': code});
    }
    if (stage == 'accepted') {
      return [
        Text('${tr('النظام أسند لك العربة')} #${task.trip?.cartId ?? task.cartId} ${tr('في')} «${task.zoneName}»${tr('. روح لها وامسح الـ QR الملصق عليها عشان تأكد استلامها.')}', style: const TextStyle(color: AppTheme.muted)),
        const SizedBox(height: 8),
        CustomButton(text: 'امسح QR العربة', icon: Icons.qr_code_scanner, onPressed: () => scan('trip_cart', tr('امسح QR العربة'))),
      ];
    }
    if (stage == 'cart_assigned') {
      return [
        const Text('لما توصل للحاج، اطلب منه يفتح تذكرته وامسح «رمز الحاج».', style: TextStyle(color: AppTheme.muted)),
        const SizedBox(height: 8),
        CustomButton(text: 'امسح رمز الحاج', icon: Icons.qr_code_2, onPressed: () => scan('trip_meet', tr('امسح رمز الحاج'))),
      ];
    }
    if (stage == 'met') {
      return [
        Text('${tr('لما توصّل الحاج لوجهته')}${task.dropoffLabel != null ? ' (${task.dropoffLabel})' : ''}${tr('، أنهِ الرحلة.')}', style: const TextStyle(color: AppTheme.muted)),
        const SizedBox(height: 8),
        CustomButton(text: 'إنهاء الرحلة', icon: Icons.flag, onPressed: () => _act('trip_end')),
      ];
    }
    return [
      CustomButton(
        text: task.status == 'pending_pickup' ? 'استلام العربة (مسح QR)' : 'رجّع العربة لأقرب منطقة (مسح QR)',
        icon: Icons.qr_code_scanner,
        onPressed: () async {
          await Navigator.push(context, MaterialPageRoute(builder: (_) => TicketScreen(bookingId: task.id)));
          _load();
        },
      ),
    ];
  }

  Widget _availability(DriverDashboard d, List<Zone> zones) {
    if (d.isOnline) {
      final zn = zones.where((z) => z.id == d.currentZoneId).firstOrNull?.name ?? '';
      return AppCard(
        borderColor: AppTheme.green,
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Row(children: [
            const Icon(Icons.circle, color: AppTheme.green, size: 14),
            const SizedBox(width: 10),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Text('أنت متاح لاستقبال الطلبات', style: TextStyle(fontWeight: FontWeight.bold)),
                Text('في منطقة $zn', style: const TextStyle(color: AppTheme.muted)),
              ]),
            ),
          ]),
          const SizedBox(height: 10),
          CustomButton(text: 'إيقاف استقبال الطلبات', outlined: true, onPressed: busy ? null : () => _act('offline')),
        ]),
      );
    }
    return AppCard(
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        const Row(children: [
          Icon(Icons.circle, color: Color(0xFFB8BFBB), size: 14),
          SizedBox(width: 10),
          Expanded(child: Text('أنت غير متاح حاليًا — حدد منطقتك وابدأ', style: TextStyle(fontWeight: FontWeight.bold))),
        ]),
        const SizedBox(height: 12),
        DropdownButtonFormField<int>(
          initialValue: zones.any((z) => z.id == zoneChoice) ? zoneChoice : null,
          isExpanded: true,
          decoration: InputDecoration(labelText: tr('أنا الآن في منطقة…')),
          items: zones.map((z) => DropdownMenuItem(value: z.id, child: Text(z.name))).toList(),
          onChanged: (v) => setState(() => zoneChoice = v),
        ),
        const SizedBox(height: 10),
        CustomButton(
          text: 'متاح للتطوع',
          icon: Icons.power_settings_new,
          loading: busy,
          onPressed: zoneChoice == null ? null : () => _act('online', {'zone_id': zoneChoice}),
        ),
      ]),
    );
  }
}
