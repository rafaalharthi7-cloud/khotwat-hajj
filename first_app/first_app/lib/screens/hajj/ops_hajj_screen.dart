import 'package:flutter/material.dart' hide Text;

import '../../api.dart';
import '../../hajj.dart';
import '../../theme.dart';
import '../../widgets/common.dart';
import 'hajj_widgets.dart';
import '../../i18n.dart';

/// فريق خطوة حاج: موسم الحج — نفس ops_hajj.php
class OpsHajjScreen extends StatefulWidget {
  const OpsHajjScreen({super.key});
  @override
  State<OpsHajjScreen> createState() => _OpsHajjScreenState();
}

class _OpsHajjScreenState extends State<OpsHajjScreen> {
  Future<OpsHajjDashboard>? future;
  bool busy = false;
  final cartNo = TextEditingController();
  HajjCart? found;
  bool searched = false;
  bool get isAdmin => Api.I.user?.role == 'admin';

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => future = Api.I.hajjDashboard().then((r) => OpsHajjDashboard.fromJson(Map<String, dynamic>.from(r['dashboard']))));
    await future;
  }

  Future<void> _act(String action, [Map<String, dynamic> extra = const {}]) async {
    setState(() => busy = true);
    final r = await Api.I.hajjAction(action, extra);
    if (!mounted) return;
    setState(() => busy = false);
    showMsg(context, r.message, error: !r.ok);
    _load();
  }

  Future<void> _search() async {
    final n = int.tryParse(cartNo.text.trim());
    if (n == null) return;
    final r = await Api.I.hajjDashboard(cart: n);
    if (!mounted) return;
    setState(() {
      searched = true;
      found = r['found'] == null ? null : HajjCart.fromJson(Map<String, dynamic>.from(r['found']));
    });
  }

  Future<void> _season(HajjSeason s) async {
    String? start = s.start, end = s.end;
    Future<String?> pick(String? cur) async {
      final d = await showDatePicker(context: context, initialDate: DateTime.tryParse(cur ?? '') ?? DateTime.now(), firstDate: DateTime(2025), lastDate: DateTime(2035));
      return d?.toIso8601String().substring(0, 10);
    }

    start = await pick(start);
    if (start == null || !mounted) return;
    end = await pick(end ?? start);
    if (end == null) return;
    _act('season', {'start': start, 'end': end});
  }

  @override
  Widget build(BuildContext context) {
    const cStatus = {'pending': 'بانتظار الاعتماد', 'approved': 'معتمدة', 'rejected': 'مرفوضة', 'suspended': 'موقوفة'};
    const rStatus = {'pending': 'بانتظار الاعتماد', 'approved': 'معتمد، بانتظار الاستلام', 'handed': 'العربات مع الحملة'};
    return Scaffold(
      appBar: AppBar(title: const Text('موسم الحج')),
      body: AsyncBody<OpsHajjDashboard>(
        future: future,
        onRefresh: _load,
        builder: (d) => ListView(padding: const EdgeInsets.all(16), children: [
          const Notice('في موسم الحج الخدمة لحملات الحج فقط: عربات عهدة من نقطة الحج، كل عربة مع حاج معيّن، وتفقّد يومي إجباري.'),
          AppCard(
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              const Text('أيام الموسم', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 4),
              Text(d.season.start == null ? 'ما تحدد موسم. الحجز الفردي متاح.' : 'من ${d.season.start} إلى ${d.season.end}${d.season.active ? ' · شغّال الحين' : ''}'),
              if (isAdmin)
                Row(children: [
                  TextButton.icon(onPressed: busy ? null : () => _season(d.season), icon: const Icon(Icons.edit_calendar), label: const Text('تحديد الأيام')),
                  if (d.season.start != null) TextButton(onPressed: busy ? null : () => _act('season', {'start': '', 'end': ''}), child: const Text('إلغاء الموسم', style: TextStyle(color: AppTheme.red))),
                ]),
            ]),
          ),
          const SectionTitle('مع مين هذي العربة؟', icon: Icons.search),
          AppCard(
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Row(children: [
                Expanded(child: CustomTextField(label: tr('رقم العربة'), controller: cartNo, keyboardType: TextInputType.number, icon: Icons.tag)),
                const SizedBox(width: 8),
                IconButton.filled(tooltip: tr('بحث'), onPressed: _search, icon: const Icon(Icons.search)),
              ]),
              if (searched && found == null) const Text('العربة مو في عهدة أي حملة.', style: TextStyle(color: AppTheme.muted)),
              if (found != null) HajjCartCard(cart: found!, showCampaign: true),
            ]),
          ),
          const SectionTitle('نقاط الحج', icon: Icons.place_outlined),
          for (final p in d.points) AppCard(padding: EdgeInsets.zero, child: ListTile(title: Text(p.name), trailing: Text('متاح ${p.available}'))),
          if (d.issues.isNotEmpty) ...[
            SectionTitle('عربات تحتاج استبدال (${d.issues.length})', icon: Icons.warning_amber_rounded),
            for (final c in d.issues)
              HajjCartCard(cart: c, showCampaign: true, extra: [
                const SizedBox(height: 8),
                CustomButton(text: 'سلّمهم عربة بديلة', icon: Icons.swap_horiz, loading: busy, onPressed: () => _act('replace', {'hc_id': c.hcId})),
              ]),
          ],
          const SectionTitle('طلبات العربات', icon: Icons.local_shipping_outlined),
          if (d.requests.isEmpty) const EmptyState(icon: Icons.inbox_outlined, text: 'ما فيه طلبات مفتوحة.'),
          for (final r in d.requests)
            AppCard(
              child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                Text('#${r.id} · ${r.campaignName ?? ''}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                InfoRow('العدد', r.status == 'handed' ? '${r.activeCarts} معهم' : '${r.cartsCount}'),
                InfoRow('النقطة', '${r.zoneName} (متاح ${r.pointAvailable})'),
                InfoRow('التاريخ', '${r.pickupDate} ← ${r.returnDate}'),
                InfoRow('الحالة', rStatus[r.status] ?? r.status),
                const SizedBox(height: 6),
                if (r.status == 'pending')
                  Row(children: [
                    Expanded(child: CustomButton(text: 'اعتماد', icon: Icons.check, loading: busy, onPressed: () => _act('approve', {'request_id': r.id}))),
                    TextButton(onPressed: busy ? null : () => _act('reject', {'request_id': r.id}), child: const Text('رفض', style: TextStyle(color: AppTheme.red))),
                  ])
                else if (r.status == 'approved')
                  CustomButton(text: 'تسليم العربات', icon: Icons.handshake_outlined, loading: busy, onPressed: () => _act('handover', {'request_id': r.id}))
                else
                  CustomButton(text: 'استلام كل العربات', icon: Icons.assignment_return_outlined, outlined: true, loading: busy, onPressed: () => _act('return_all', {'request_id': r.id})),
              ]),
            ),
          SectionTitle('الحملات (العربات مع الحملات: ${d.activeCarts})', icon: Icons.groups_outlined),
          if (d.campaigns.isEmpty) const EmptyState(icon: Icons.groups_outlined, text: 'ما سجّلت أي حملة بعد.'),
          for (final c in d.campaigns)
            AppCard(
              child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                Text(c.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                InfoRow('رقم الحملة', c.licenseNo),
                InfoRow('المشرف', '${c.contact} ${c.phone}', onTap: () => callPhone(c.phone)),
                InfoRow('العربات', '${c.carts} · ما تفقّدت اليوم: ${c.unchecked}', valueColor: c.unchecked > 0 ? AppTheme.red : null),
                InfoRow('المتطوعين', '${c.volunteers}'),
                InfoRow('الحالة', cStatus[c.status] ?? c.status),
                if (isAdmin)
                  Wrap(spacing: 8, children: [
                    if (c.status != 'approved') FilledButton(onPressed: busy ? null : () => _act('campaign', {'campaign_id': c.id, 'status': 'approved'}), child: const Text('اعتماد')),
                    if (c.status == 'pending') TextButton(onPressed: busy ? null : () => _act('campaign', {'campaign_id': c.id, 'status': 'rejected'}), child: const Text('رفض', style: TextStyle(color: AppTheme.red))),
                    if (c.status == 'approved') TextButton(onPressed: busy ? null : () => _act('campaign', {'campaign_id': c.id, 'status': 'suspended'}), child: const Text('إيقاف', style: TextStyle(color: AppTheme.red))),
                  ]),
              ]),
            ),
        ]),
      ),
    );
  }
}
