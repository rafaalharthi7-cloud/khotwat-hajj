import 'package:flutter/material.dart' hide Text;

import '../../api.dart';
import 'forecast_card.dart';
import '../../models.dart';
import '../../theme.dart';
import '../../widgets/common.dart';
import '../account_screen.dart';
import '../hajj/ops_hajj_screen.dart';
import '../notifications_screen.dart';
import 'ops_staff.dart';
import 'ops_support.dart';
import 'ops_volunteers.dart';
import '../../i18n.dart';

/// مركز العمليات — نفس ops.php. المدير يشوف كل المناطق، والمشرف منطقته فقط (من حسابه).
class OpsHome extends StatefulWidget {
  const OpsHome({super.key});
  @override
  State<OpsHome> createState() => _OpsHomeState();
}

class _OpsHomeState extends State<OpsHome> {
  int tab = 0;
  bool can(String p) => Api.I.user?.can(p) ?? false;

  @override
  Widget build(BuildContext context) {
    final pages = <(String, NavigationDestination, Widget)>[
      ('لوحة العمليات', NavigationDestination(icon: Icon(Icons.space_dashboard_outlined), selectedIcon: Icon(Icons.space_dashboard), label: tr('العمليات')), const OpsDashboardView()),
      if (can('support')) ('رسائل الدعم', NavigationDestination(icon: Icon(Icons.support_agent_outlined), label: tr('الدعم')), const OpsSupportView()),
      if (can('volunteers')) ('المتطوعين', NavigationDestination(icon: Icon(Icons.volunteer_activism_outlined), label: tr('المتطوعين')), const OpsVolunteersView()),
      if (can('staff')) ('فريق العمل', NavigationDestination(icon: Icon(Icons.badge_outlined), label: tr('الفريق')), const OpsStaffView()),
      ('حسابي', NavigationDestination(icon: Icon(Icons.person_outline), label: tr('حسابي')), const AccountScreen()),
    ];
    return Scaffold(
      appBar: AppBar(
        title: Column(children: [
          Text(pages[tab].$1),
          const Text('مركز العمليات', style: TextStyle(fontSize: 11, color: AppTheme.secondaryColor)),
        ]),
        actions: [
          if (can('fleet'))
            IconButton(tooltip: tr('موسم الحج'), icon: const Icon(Icons.mosque_outlined), onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const OpsHajjScreen()))),
          IconButton(icon: const Icon(Icons.notifications_outlined), onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const NotificationsScreen()))),
        ],
      ),
      // الصفحات المخفية ما تاخذ التركيز (يمنع خطأ ترتيب التركيز في نسخة الويب)
      body: IndexedStack(index: tab, children: [for (var i = 0; i < pages.length; i++) ExcludeFocus(excluding: i != tab, child: pages[i].$3)]),
      bottomNavigationBar: NavigationBar(
        selectedIndex: tab,
        onDestinationSelected: (i) => setState(() => tab = i),
        destinations: [for (final p in pages) p.$2],
      ),
    );
  }
}

class OpsDashboardView extends StatefulWidget {
  const OpsDashboardView({super.key});
  @override
  State<OpsDashboardView> createState() => _OpsDashboardViewState();
}

class _OpsDashboardViewState extends State<OpsDashboardView> {
  Future<(OpsDashboard, List<Zone>)>? future;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => future = Api.I.opsDashboard());
    await future;
  }

  Future<void> _act(String action, Map<String, dynamic> extra) async {
    final r = await Api.I.opsAction(action, extra);
    if (!mounted) return;
    showMsg(context, r.message, error: !r.ok);
    _load();
  }

  @override
  Widget build(BuildContext context) => AsyncBody<(OpsDashboard, List<Zone>)>(
        future: future,
        onRefresh: _load,
        builder: (data) {
          final (d, zones) = data;
          return ListView(padding: const EdgeInsets.all(16), children: [
            Text('${Api.I.user?.roleLabel} · ${d.scope}', style: const TextStyle(color: AppTheme.muted)),
            const SizedBox(height: 10),
            GridView.count(
              crossAxisCount: 3,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 1.15,
              children: [
                _kpi('متاحة', d.carts['available'] ?? 0, AppTheme.primaryColor),
                _kpi('قيد الاستخدام', d.carts['booked'] ?? 0, AppTheme.primaryColor),
                _kpi('صيانة', d.carts['maintenance'] ?? 0, AppTheme.secondaryColor),
                _kpi('لم تُسلَّم', d.overdue.length, AppTheme.red),
                _kpi('متطوعين متاحين', d.onlineDrivers, AppTheme.primaryColor),
                if (Api.I.user?.can('volunteers') ?? false) _kpi('طلبات تطوع', d.pendingVolunteers, AppTheme.secondaryColor),
                if (Api.I.user?.can('staff') ?? false) _kpi('طلبات انضمام', d.pendingStaff, AppTheme.secondaryColor),
                if (Api.I.user?.can('support') ?? false) _kpi('رسائل دعم جديدة', d.newSupport, AppTheme.primaryColor),
              ],
            ),
            const SizedBox(height: 12),
            const ForecastCard(),
            SectionTitle('عربات لم تُسلَّم (${d.overdue.length})', icon: Icons.warning_amber_rounded, color: AppTheme.red),
            if (d.overdue.isEmpty) const EmptyState(icon: Icons.check_circle_outline, text: 'كل العربات مُسلَّمة في وقتها.'),
            for (final b in d.overdue) _overdueCard(b, zones),
            SectionTitle('قيد الاستخدام (${d.active.length})', icon: Icons.directions_walk),
            for (final b in d.active)
              _row(b, 'المتبقي: ${fmtDuration(b.dueSecondsLeft ?? 0)}'),
            if (d.active.isEmpty) const Text('لا يوجد', style: TextStyle(color: AppTheme.muted)),
            SectionTitle('بانتظار الاستلام (${d.pending.length})', icon: Icons.hourglass_top),
            for (final b in d.pending)
              _row(b, 'تنلغي خلال ${fmtDuration(b.pickupSecondsLeft ?? 0)} · ${b.driver?.fullName ?? b.driverStatusLabel}'),
            if (d.pending.isEmpty) const Text('لا يوجد', style: TextStyle(color: AppTheme.muted)),
            if (d.collections.isNotEmpty) ...[
              SectionTitle('عربات سلّمها الحجاج بانتظار الاستلام (${d.collections.length})', icon: Icons.my_location),
              for (final c in d.collections)
                AppCard(
                  padding: EdgeInsets.zero,
                  child: ListTile(
                    leading: const Icon(Icons.location_on_outlined, color: AppTheme.secondaryColor),
                    trailing: c.lat != null ? IconButton(icon: const Icon(Icons.map_outlined), onPressed: () => openDirections(c.lat!, c.lng!)) : null,
                    title: Text('العربة #${c.cartId} · ${c.fromZoneName}${c.damaged ? ' (عطل)' : ''}'),
                    subtitle: Text('${c.status == 'assigned' ? 'مع الدفّاع ${c.driverName ?? ''}' : 'بانتظار دفّاع'} · ${c.minutesWaiting} دقيقة', style: const TextStyle(fontSize: 12)),
                  ),
                ),
            ],
            Row(children: [
              Expanded(child: SectionTitle('الصيانة (${d.maintenance.length})', icon: Icons.build_outlined)),
              if (Api.I.user?.can('maintenance') ?? false) TextButton.icon(onPressed: _maintDialog, icon: const Icon(Icons.add), label: const Text('تحويل عربة')),
            ]),
            for (final c in d.maintenance)
              AppCard(
                padding: EdgeInsets.zero,
                child: ListTile(
                  leading: const CircleAvatar(backgroundColor: AppTheme.goldLight, child: Icon(Icons.build, color: AppTheme.orange)),
                  title: Text('العربة #${c['cart_id']} — ${c['zone_name'] ?? 'بدون منطقة'}'),
                  subtitle: Text('${c['maintenance_note'] ?? ''} · منذ ${fmtTime(c['maintenance_since']?.toString())}', style: const TextStyle(fontSize: 12)),
                  trailing: (Api.I.user?.can('maintenance') ?? false) ? TextButton(onPressed: () => _act('maint_off', {'cart_id': c['cart_id']}), child: const Text('رجعت للخدمة')) : null,
                ),
              ),
          ]);
        },
      );

  Widget _kpi(String label, int n, Color color) => Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppTheme.card,
          borderRadius: BorderRadius.circular(16),
          border: Border(top: BorderSide(color: color, width: 4)),
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Text(label, style: const TextStyle(color: AppTheme.muted, fontSize: 12)),
          Text('$n', style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: color == AppTheme.red ? AppTheme.red : AppTheme.text)),
        ]),
      );

  Widget _row(Booking b, String sub) => AppCard(
        padding: EdgeInsets.zero,
        child: ListTile(
          title: Text('العربة #${b.cartId} · ${b.renter?.fullName ?? ''}', style: const TextStyle(fontWeight: FontWeight.w600)),
          subtitle: Text('${b.zoneName} · $sub', style: const TextStyle(fontSize: 12)),
          trailing: b.renter == null ? null : IconButton(icon: const Icon(Icons.call, color: AppTheme.primaryColor), onPressed: () => callPhone(b.renter!.phone)),
        ),
      );

  /// «لم تُسلَّم»: بيانات آخر حاج استلم العربة عشان الفريق يتواصل معه
  Widget _overdueCard(Booking b, List<Zone> zones) {
    final r = b.renter!;
    return AppCard(
      borderColor: AppTheme.red,
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Row(children: [
          Expanded(child: Text('العربة #${b.cartId}', style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold))),
          StatusBadge('overdue', 'متأخرة ${fmtDuration((b.overdueMinutes ?? 0) * 60)}'),
        ]),
        Text('حجز #${b.id} · استُلمت من ${b.zoneName} · ${fmtTime(b.pickedUpAt)}', style: const TextStyle(color: AppTheme.muted, fontSize: 12)),
        Container(
          margin: const EdgeInsets.symmetric(vertical: 10),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(color: AppTheme.soft, borderRadius: BorderRadius.circular(14)),
          child: Column(children: [
            InfoRow('آخر من استلمها', r.fullName),
            InfoRow('الجوال', r.phone, onTap: () => callPhone(r.phone)),
            if (r.email != null) InfoRow('البريد', r.email!, onTap: () => sendEmail(r.email!)),
            InfoRow('الجنسية', r.nationality ?? '—'),
            if (r.accessText != null) InfoRow('طريقة التواصل', r.accessText!),
            if (r.hasCondition) InfoRow('حالة صحية', r.conditionText ?? r.conditionType ?? 'نعم', valueColor: AppTheme.red),
            for (final c in r.emergencyContacts) InfoRow('طوارئ: ${c.label}', c.phone, onTap: () => callPhone(c.phone)),
            if (b.driver != null) InfoRow('المتطوع', '${b.driver!.fullName} ${b.driver!.phone}'),
          ]),
        ),
        Row(children: [
          Expanded(child: CustomButton(text: 'اتصال', icon: Icons.call, outlined: true, onPressed: () => callPhone(r.phone))),
          const SizedBox(width: 8),
          if (Api.I.user?.can('resolve') ?? false) Expanded(child: CustomButton(text: 'إغلاق الحالة', icon: Icons.task_alt, onPressed: () => _resolveSheet(b, zones))),
        ]),
      ]),
    );
  }

  Future<void> _resolveSheet(Booking b, List<Zone> zones) async {
    final open = zones.where((z) => z.status != 'closed').toList();
    int? zone = b.zoneId;
    String condition = 'good';
    final note = TextEditingController();
    final isAdmin = Api.I.user?.role != 'supervisor' || Api.I.user?.staffZoneName == null;
    final res = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      builder: (c) => StatefulBuilder(
        builder: (c, set) => Padding(
          padding: EdgeInsets.fromLTRB(18, 18, 18, MediaQuery.of(c).viewInsets.bottom + 18),
          child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Text('العربة #${b.cartId}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            if (isAdmin)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: DropdownButtonFormField<int>(
                  initialValue: open.any((z) => z.id == zone) ? zone : null,
                  decoration: InputDecoration(labelText: tr('رجعت إلى منطقة')),
                  items: open.map((z) => DropdownMenuItem(value: z.id, child: Text(z.name))).toList(),
                  onChanged: (v) => zone = v,
                ),
              ),
            SegmentedButton<String>(
              segments: const [ButtonSegment(value: 'good', label: Text('سليمة')), ButtonSegment(value: 'damaged', label: Text('فيها عطل'))],
              selected: {condition},
              onSelectionChanged: (s) => set(() => condition = s.first),
            ),
            const SizedBox(height: 12),
            CustomTextField(label: tr('ملاحظة (اختياري)'), controller: note),
            CustomButton(text: 'تم استلام العربة', icon: Icons.check, onPressed: () => Navigator.pop(c, 'recovered')),
            TextButton(onPressed: () => Navigator.pop(c, 'lost'), child: const Text('تسجيلها كمفقودة', style: TextStyle(color: AppTheme.red))),
          ]),
        ),
      ),
    );
    if (res != null) _act(res, {'booking_id': b.id, 'zone_id': zone ?? 0, 'condition': condition, 'note': note.text});
  }

  Future<void> _maintDialog() async {
    final cart = TextEditingController(), note = TextEditingController();
    final ok = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: const Text('تحويل عربة للصيانة'),
        content: Column(mainAxisSize: MainAxisSize.min, children: [
          CustomTextField(label: tr('رقم العربة'), controller: cart, keyboardType: TextInputType.number),
          CustomTextField(label: tr('سبب الصيانة'), controller: note),
        ]),
        actions: [
          TextButton(onPressed: () => Navigator.pop(c, false), child: const Text('إلغاء')),
          FilledButton(onPressed: () => Navigator.pop(c, true), child: const Text('تحويل')),
        ],
      ),
    );
    if (ok == true) _act('maint_on', {'cart_id': int.tryParse(cart.text) ?? 0, 'note': note.text});
  }
}
