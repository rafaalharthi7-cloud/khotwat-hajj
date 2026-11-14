import 'package:flutter/material.dart' hide Text;
import 'package:geolocator/geolocator.dart';

import '../../api.dart';
import '../../models.dart';
import '../../theme.dart';
import '../../widgets/common.dart';
import 'checkout_screen.dart';
import '../../i18n.dart';

/// اختيار المنطقة — نفس carts.php: تحديد الموقع تلقائيًا أو اختيار المنطقة، والنظام يختار العربة
class ZonesScreen extends StatefulWidget {
  final VoidCallback onBooked;
  const ZonesScreen({super.key, required this.onBooked});
  @override
  State<ZonesScreen> createState() => _ZonesScreenState();
}

class _ZonesScreenState extends State<ZonesScreen> {
  Future<(List<Zone>, Booking?)>? future;
  int? selected;
  String geoMsg = '';

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => future = () async {
          final zones = (await Api.I.zones()).where((z) => !z.isBusPoint && !z.isHajjPoint && !z.isHotel && !(z.type == 'mashair' && z.status == 'closed')).toList(); // نقاط الحافلات للتسليم فقط، والمشاعر المغلقة ما تنعرض
          final (open, _) = await Api.I.booking();
          return (zones, open);
        }());
    final (zones, _) = await future!;
    if (selected == null || !zones.any((z) => z.id == selected && z.bookable)) {
      setState(() => selected = zones.where((z) => z.bookable).firstOrNull?.id);
    }
  }

  Future<void> _locate(List<Zone> zones) async {
    setState(() => geoMsg = 'جاري تحديد موقعك...');
    try {
      var perm = await Geolocator.checkPermission();
      if (perm == LocationPermission.denied) perm = await Geolocator.requestPermission();
      if (perm == LocationPermission.denied || perm == LocationPermission.deniedForever) {
        setState(() => geoMsg = 'ما سمحت بتحديد الموقع، اختر المنطقة يدويًا.');
        return;
      }
      final p = await Geolocator.getCurrentPosition(locationSettings: const LocationSettings(accuracy: LocationAccuracy.high, timeLimit: Duration(seconds: 12)));
      Zone? best;
      double? bd;
      for (final z in zones) {
        if (!z.bookable || z.lat == null) continue;
        final d = (z.lat! - p.latitude) * (z.lat! - p.latitude) + (z.lng! - p.longitude) * (z.lng! - p.longitude);
        if (bd == null || d < bd) {
          bd = d;
          best = z;
        }
      }
      setState(() {
        if (best != null) {
          selected = best.id;
          geoMsg = 'تم اختيار أقرب منطقة متاحة لك: ${best.name}';
        } else {
          geoMsg = 'ما لقينا منطقة متاحة قريبة، اختر منطقة يدويًا.';
        }
      });
    } catch (_) {
      setState(() => geoMsg = 'لم نتمكن من تحديد موقعك، اختر المنطقة يدويًا.');
    }
  }

  @override
  Widget build(BuildContext context) {
    return AsyncBody<(List<Zone>, Booking?)>(
      future: future,
      onRefresh: _load,
      builder: (data) {
        final (zones, open) = data;
        const order = {'gate': 0, 'district': 1, 'mashair': 2};
        final sorted = [...zones]..sort((a, b) {
            final c = (order[a.type] ?? 1).compareTo(order[b.type] ?? 1);
            return c != 0 ? c : a.name.compareTo(b.name);
          });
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
                Text('حدد نقطة استلام العربة', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ]),
              const SizedBox(height: 14),
              Material(
                color: AppTheme.soft,
                borderRadius: BorderRadius.circular(16),
                child: ListTile(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  leading: const Icon(Icons.my_location, color: AppTheme.primaryColor),
                  title: const Text('تحديد موقعي تلقائيًا', style: TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: const Text('نختار لك أقرب منطقة فيها عربة متاحة'),
                  trailing: const Icon(Icons.chevron_left),
                  onTap: () => _locate(zones),
                ),
              ),
              if (geoMsg.isNotEmpty) Padding(padding: const EdgeInsets.only(top: 8), child: Text(geoMsg, style: const TextStyle(color: AppTheme.muted, fontSize: 13))),
              const SizedBox(height: 10),
              const Text('أو اختر نقطة الاستلام', style: TextStyle(color: AppTheme.muted)),
              for (var i = 0; i < sorted.length; i++) ...[
                if (i == 0 || sorted[i].type != sorted[i - 1].type)
                  Padding(
                    padding: const EdgeInsets.only(top: 14, bottom: 6),
                    child: Text(Zone.groupTitles[sorted[i].type] ?? 'مناطق', style: const TextStyle(fontWeight: FontWeight.bold)),
                  ),
                _zoneTile(sorted[i]),
              ],
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(color: AppTheme.soft, borderRadius: BorderRadius.circular(16)),
                child: const Text('سيختار النظام عربة متاحة وسليمة في المنطقة المحددة ويحجزها لك تلقائيًا.', style: TextStyle(color: AppTheme.muted)),
              ),
              const SizedBox(height: 12),
              CustomButton(
                text: 'التالي',
                icon: Icons.arrow_forward,
                onPressed: selected == null || open != null
                    ? null
                    : () async {
                        final z = zones.firstWhere((z) => z.id == selected);
                        final booked = await Navigator.push<bool>(context, MaterialPageRoute(builder: (_) => CheckoutScreen(zone: z)));
                        if (booked == true) {
                          widget.onBooked();
                          _load();
                        }
                      },
              ),
              if (open != null) const Padding(padding: EdgeInsets.only(top: 8), child: Text('أنهِ حجزك الحالي قبل حجز جديد.', textAlign: TextAlign.center, style: TextStyle(color: AppTheme.muted))),
            ]),
          ),
        ]);
      },
    );
  }

  Widget _zoneTile(Zone z) {
    final sel = z.id == selected;
    return GestureDetector(
      onTap: z.bookable ? () => setState(() => selected = z.id) : null,
      child: Opacity(
        opacity: z.bookable ? 1 : .55,
        child: Container(
          margin: const EdgeInsets.only(bottom: 8),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: sel ? AppTheme.primaryLight : AppTheme.soft,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: sel ? AppTheme.olive : AppTheme.line, width: 1.5),
          ),
          child: Row(children: [
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(z.name, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                Text(
                  z.bookable ? '${z.cartsAvailable} عربات متاحة${z.cartsMaintenance > 0 ? ' · ${z.cartsMaintenance} تحت الصيانة' : ''}' : z.blockReason,
                  style: TextStyle(fontSize: 12, color: z.bookable ? const Color(0xFF3F4935) : AppTheme.red),
                ),
              ]),
            ),
            Icon(sel ? Icons.check_circle : Icons.circle_outlined, color: sel ? AppTheme.olive : const Color(0xFFD8CFBD)),
          ]),
        ),
      ),
    );
  }
}
