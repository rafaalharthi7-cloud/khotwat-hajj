import 'package:flutter/material.dart' hide Text;
import 'package:geolocator/geolocator.dart';

import '../../api.dart';
import '../../models.dart';
import '../../theme.dart';
import '../../widgets/common.dart';
import 'checkout_screen.dart';
import '../../i18n.dart';

/// الخطوة 1 «وين أنت؟» — نفس carts.php: الحاج يحدد مكانه (GPS أو من القائمة) والعربة تجيه مع متطوع
class ZonesScreen extends StatefulWidget {
  final VoidCallback onBooked;
  const ZonesScreen({super.key, required this.onBooked});
  @override
  State<ZonesScreen> createState() => _ZonesScreenState();
}

class _ZonesScreenState extends State<ZonesScreen> {
  Future<(List<Map<String, dynamic>>, List<Zone>, Booking?)>? future;
  final note = TextEditingController();
  double? lat, lng;
  int? placeId;
  String geoMsg = '';
  bool locating = false, checking = false;
  Map<String, dynamic>? preview;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    note.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    setState(() => future = () async {
          final places = await Api.I.deliveryPlaces();
          final zones = await Api.I.zones();
          final (open, _) = await Api.I.booking();
          return (places, zones, open);
        }());
  }

  Future<void> _setPoint(double la, double ln) async {
    setState(() {
      lat = la;
      lng = ln;
      checking = true;
      preview = null;
    });
    final p = await Api.I.deliveryPreview(la, ln);
    if (!mounted) return;
    setState(() {
      preview = p;
      checking = false;
    });
  }

  Future<void> _locate() async {
    setState(() {
      locating = true;
      geoMsg = 'نحدد موقعك…';
      placeId = null;
    });
    try {
      var perm = await Geolocator.checkPermission();
      if (perm == LocationPermission.denied) perm = await Geolocator.requestPermission();
      if (perm == LocationPermission.denied || perm == LocationPermission.deniedForever) {
        setState(() => geoMsg = 'ما سمحت بتحديد الموقع. اختر مكانك من القائمة.');
        return;
      }
      final p = await Geolocator.getCurrentPosition(locationSettings: const LocationSettings(accuracy: LocationAccuracy.high, timeLimit: Duration(seconds: 15)));
      setState(() => geoMsg = p.accuracy > 60 ? 'دقة الموقع ${p.accuracy.round()} م. اكتب وصف مكانك عشان المتطوع يلقاك.' : 'تم تحديد موقعك.');
      await _setPoint(p.latitude, p.longitude);
    } catch (_) {
      setState(() => geoMsg = 'ما قدرنا نحدد موقعك. اختر مكانك من القائمة.');
    } finally {
      if (mounted) setState(() => locating = false);
    }
  }

  String _plural(int n, String one, String two, String few) => n == 1 ? '$one وحدة' : (n == 2 ? two : (n >= 3 && n <= 10 ? '$n $few' : '$n $one'));

  @override
  Widget build(BuildContext context) {
    return AsyncBody<(List<Map<String, dynamic>>, List<Zone>, Booking?)>(
      future: future,
      onRefresh: _load,
      builder: (data) {
        final (places, zones, open) = data;
        final ok = preview != null && preview!['ok'] != false && preview!['depot'] != null;
        final depot = ok ? Map<String, dynamic>.from(preview!['depot']) : null;
        const groups = {'hotel': 'الفنادق', 'bus': 'محطات الحافلات', 'gate': 'أبواب الحرم'};
        return ListView(padding: const EdgeInsets.all(16), children: [
          if (open == null) const BookingSteps(0),
          if (open != null)
            InkWell(
              onTap: widget.onBooked,
              child: AppCard(
                color: AppTheme.primaryColor,
                child: Row(children: [
                  const Icon(Icons.confirmation_number, color: AppTheme.secondaryColor, size: 30),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text('عندك حجز مفتوح — العربة #${open.cartId}', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                      Text('${open.statusLabel} · اضغط لعرض التذكرة', style: const TextStyle(color: Color(0xFFDDD4C3), fontSize: 13)),
                    ]),
                  ),
                  const Icon(Icons.chevron_left, color: Colors.white),
                ]),
              ),
            ),
          AppCard(
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              const Row(children: [
                Icon(Icons.location_on, color: AppTheme.primaryColor),
                SizedBox(width: 8),
                Expanded(child: Text('وين نوصّل لك العربة؟', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold))),
              ]),
              const SizedBox(height: 6),
              const Text('ما تحتاج تروح لأي مكان. حدد مكانك، والمتطوع يجيب لك العربة من أقرب نقطة توزيع.', style: TextStyle(color: AppTheme.muted)),
              const SizedBox(height: 14),
              CustomButton(text: 'حدد موقعي تلقائيًا', icon: Icons.my_location, loading: locating, onPressed: locating ? null : _locate),
              if (geoMsg.isNotEmpty) Padding(padding: const EdgeInsets.only(top: 8), child: Text(geoMsg, style: const TextStyle(color: AppTheme.muted, fontSize: 13))),
              const SizedBox(height: 14),
              const Text('أو اختر مكانك من القائمة', style: TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 6),
              DropdownButtonFormField<int>(
                isExpanded: true,
                initialValue: placeId,
                hint: const Text('— أنا عند… —'),
                items: [
                  for (final g in groups.entries)
                    for (final p in places.where((p) => p['type'] == g.value || p['type'] == g.key))
                      DropdownMenuItem(value: (p['id'] as num).toInt(), child: Text('${p['name']} (${g.value})', overflow: TextOverflow.ellipsis)),
                ],
                onChanged: (v) {
                  if (v == null) return;
                  final p = places.firstWhere((p) => (p['id'] as num).toInt() == v);
                  setState(() {
                    placeId = v;
                    geoMsg = '';
                    if (note.text.trim().isEmpty) note.text = 'عند ${p['name']}';
                  });
                  _setPoint((p['lat'] as num).toDouble(), (p['lng'] as num).toDouble());
                },
              ),
              const SizedBox(height: 12),
              TextField(
                controller: note,
                maxLength: 150,
                decoration: const InputDecoration(labelText: 'وصف مكانك (يساعد المتطوع يلقاك بسرعة)', hintText: 'مثال: عند باب الفندق الرئيسي، لابس شماغ أحمر'),
              ),
              if (checking) const Padding(padding: EdgeInsets.all(8), child: Center(child: CircularProgressIndicator())),
              if (preview != null && !ok) Notice(preview!['msg']?.toString() ?? 'هذا المكان خارج منطقة الخدمة.', error: true),
              if (ok)
                Container(
                  padding: const EdgeInsets.all(14),
                  margin: const EdgeInsets.only(bottom: 10),
                  decoration: BoxDecoration(color: AppTheme.infoBg, borderRadius: BorderRadius.circular(14)),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('عربتك بتجيك من «${depot!['zone_name']}»، تبعد عنك ${depot['distance_m']} م وفيها ${_plural((depot['carts_available'] as num).toInt(), 'عربة', 'عربتين', 'عربات')} متاحة.',
                        style: const TextStyle(fontWeight: FontWeight.w600, height: 1.5)),
                    if (preview!['fallback'] != null) Text('«${preview!['fallback']}» أقرب لك بس عرباتها محجوزة، فأخذنا من اللي بعدها.', style: const TextStyle(fontSize: 12, color: AppTheme.muted)),
                    const SizedBox(height: 4),
                    Text(
                      (preview!['volunteers_near'] ?? 0) > 0
                          ? '${_plural((preview!['volunteers_near'] as num).toInt(), 'متطوع', 'متطوعَين', 'متطوعين')} متاحين قريب منك الحين.'
                          : ((preview!['volunteers_online'] ?? 0) > 0 ? '${_plural((preview!['volunteers_online'] as num).toInt(), 'متطوع', 'متطوعَين', 'متطوعين')} متاحين في الحرم الحين.' : 'ما فيه متطوعين متاحين الحين، بنرسل طلبك أول ما يتوفر أحد.'),
                      style: const TextStyle(fontSize: 13),
                    ),
                  ]),
                ),
              const SizedBox(height: 4),
              CustomButton(
                text: 'التالي',
                icon: Icons.arrow_forward,
                onPressed: !ok || open != null || lat == null
                    ? null
                    : () async {
                        final depotId = (depot!['zone_id'] as num).toInt();
                        final z = zones.where((z) => z.id == depotId).firstOrNull;
                        if (z == null) return;
                        final booked = await Navigator.push<bool>(
                            context, MaterialPageRoute(builder: (_) => CheckoutScreen(zone: z, loc: PickupLoc(lat!, lng!, note.text.trim()))));
                        if (booked == true) {
                          widget.onBooked();
                          _load();
                        }
                      },
              ),
              if (open != null) const Padding(padding: EdgeInsets.only(top: 8), child: Text('أنهِ حجزك الحالي قبل حجز جديد.', textAlign: TextAlign.center, style: TextStyle(color: AppTheme.muted))),
            ]),
          ),
          AppCard(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: const [
              Text('كيف توصلك العربة؟', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              SizedBox(height: 8),
              Text('1. النظام يحجز لك عربة من أقرب نقطة توزيع لمكانك.', style: TextStyle(height: 1.7)),
              Text('2. طلبك يوصل لأقرب المتطوعين أول 5 دقايق، وبعدها لكل متطوعي الحرم (أقصى انتظار 15 دقيقة).', style: TextStyle(height: 1.7)),
              Text('3. تشوف اسم المتطوع وجواله والوقت المتوقع لوصوله.', style: TextStyle(height: 1.7)),
              Text('4. لما يوصل، امسح QR الملصق على العربة من تذكرتك وتصير العربة معك.', style: TextStyle(height: 1.7)),
              Text('5. لما تخلص، اضغط «أبي أسلّم العربة هنا» ويجيك متطوع يستلمها.', style: TextStyle(height: 1.7)),
            ]),
          ),
        ]);
      },
    );
  }
}
