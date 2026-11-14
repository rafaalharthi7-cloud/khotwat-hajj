import 'package:flutter/material.dart' hide Text;

import '../../api.dart';
import '../../hajj.dart';
import '../../models.dart';
import '../../theme.dart';
import '../../widgets/common.dart';
import '../account_screen.dart';
import '../notifications_screen.dart';
import 'hajj_widgets.dart';
import '../../i18n.dart';

/// لوحة حملة الحج — نفس campaign.php: العربات (ربط بحاج + تفقّد يومي)، طلب عربات، المتطوعين
class CampaignHome extends StatefulWidget {
  const CampaignHome({super.key});
  @override
  State<CampaignHome> createState() => _CampaignHomeState();
}

class _CampaignHomeState extends State<CampaignHome> {
  int tab = 0;
  Future<CampaignDashboard>? future;
  bool busy = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => future = Api.I.hajjDashboard().then((r) => CampaignDashboard.fromJson(Map<String, dynamic>.from(r['dashboard']))));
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

  Future<void> _check(HajjCart c, String status) async {
    final note = await askCheckNote(context, status);
    if (note == null) return;
    _act('check', {'hc_id': c.hcId, 'status': status, 'note': note});
  }

  Future<void> _assign(HajjCart c, CampaignDashboard d) async {
    final name = TextEditingController(text: c.pilgrimName), phone = TextEditingController(text: c.pilgrimPhone);
    final camp = TextEditingController(text: c.campNo), note = TextEditingController(text: c.pilgrimNote);
    int? vol = c.volunteerId;
    String? nat = c.pilgrimNationality, gender = c.pilgrimGender, cond = c.pilgrimCondition;
    final age = TextEditingController(text: c.pilgrimAge?.toString() ?? '');
    Set<String> access = c.pilgrimAccess.toSet();
    final vols = d.volunteers.where((v) => v.status == 'approved').toList();
    final ok = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, set) => Padding(
          padding: EdgeInsets.fromLTRB(18, 18, 18, MediaQuery.of(ctx).viewInsets.bottom + 18),
          child: SingleChildScrollView(
            child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Text('العربة #${c.cartId}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              CustomTextField(label: tr('اسم الحاج *'), controller: name, icon: Icons.person_outline),
              CustomTextField(label: tr('جوال الحاج'), controller: phone, keyboardType: TextInputType.phone, icon: Icons.phone_outlined),
              CustomTextField(label: tr('رقم المخيم'), controller: camp, icon: Icons.holiday_village_outlined),
              _drop<String>('الجنسية', nat, kNationalities, (v) => set(() => nat = v)),
              Row(children: [
                Expanded(child: _drop<String>('الجنس', gender, const ['male', 'female'], (v) => set(() => gender = v), labels: const {'male': 'ذكر', 'female': 'أنثى'})),
                const SizedBox(width: 8),
                Expanded(child: CustomTextField(label: tr('العمر (تقريبًا)'), controller: age, keyboardType: TextInputType.number)),
              ]),
              _drop<String>('الحالة الصحية', cond, kConditions, (v) => set(() => cond = v), noneLabel: 'لا يوجد'),
              AccessNeedsPicker(value: access, onChanged: (v) => set(() => access = v)),
              CustomTextField(label: tr('ملاحظة إضافية (اختياري)'), controller: note, icon: Icons.notes),
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: DropdownButtonFormField<int?>(
                  initialValue: vols.any((v) => v.id == vol) ? vol : null,
                  isExpanded: true,
                  decoration: InputDecoration(labelText: tr('المتطوع (اختياري)')),
                  items: [const DropdownMenuItem<int?>(value: null, child: Text('بدون')), for (final v in vols) DropdownMenuItem<int?>(value: v.id, child: Text(v.fullName + (v.firstAid ? ' (إسعافات أولية)' : '')))],
                  onChanged: (v) => set(() => vol = v),
                ),
              ),
              CustomButton(text: 'حفظ', icon: Icons.check, onPressed: () => Navigator.pop(ctx, true)),
            ]),
          ),
        ),
      ),
    );
    if (ok != true) return;
    _act('assign', {'hc_id': c.hcId, 'pilgrim_name': name.text.trim(), 'pilgrim_phone': phone.text.trim(), 'camp_no': camp.text.trim(), 'pilgrim_note': note.text.trim(), 'volunteer_id': vol,
      'pilgrim_nationality': nat, 'pilgrim_gender': gender, 'pilgrim_age': int.tryParse(age.text.trim()), 'pilgrim_condition': cond, 'pilgrim_access': access.toList()});
  }

  Widget _drop<T>(String label, T? value, List<T> items, ValueChanged<T?> onChanged, {Map<T, String>? labels, String? noneLabel}) => Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: DropdownButtonFormField<T?>(
          initialValue: items.contains(value) ? value : null,
          isExpanded: true,
          decoration: InputDecoration(labelText: tr(label)),
          items: [
            DropdownMenuItem<T?>(value: null, child: Text(noneLabel ?? 'اختر')),
            for (final i in items) DropdownMenuItem<T?>(value: i, child: Text(labels?[i] ?? '$i', overflow: TextOverflow.ellipsis)),
          ],
          onChanged: onChanged,
        ),
      );

  /// الحملة تضيف متطوع من عندها: حساب جاهز ومعتمد مباشرة
  Future<void> _addVolunteer() async {
    final name = TextEditingController(), email = TextEditingController(), phone = TextEditingController();
    final permit = TextEditingController(), pass = TextEditingController();
    String ptype = 'work';
    bool aid = false;
    final ok = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, set) => Padding(
          padding: EdgeInsets.fromLTRB(18, 18, 18, MediaQuery.of(ctx).viewInsets.bottom + 18),
          child: SingleChildScrollView(
            child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              const Text('إضافة متطوع من الحملة', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              const Text('يصير معتمد مباشرة، ويدخل بالبريد وكلمة المرور اللي تكتبونها.', style: TextStyle(color: AppTheme.muted)),
              const SizedBox(height: 12),
              CustomTextField(label: tr('اسم المتطوع *'), controller: name, icon: Icons.person_outline),
              CustomTextField(label: tr('رقم التصريح *'), controller: permit, icon: Icons.badge_outlined),
              CustomTextField(label: tr('البريد (للدخول) *'), controller: email, keyboardType: TextInputType.emailAddress, icon: Icons.email_outlined),
              CustomTextField(label: tr('الجوال *'), controller: phone, keyboardType: TextInputType.phone, icon: Icons.phone_outlined),
              _drop<String>('نوع التصريح', ptype, const ['work', 'hajj'], (v) => set(() => ptype = v ?? 'work'), labels: const {'work': 'تصريح عمل / تطوع', 'hajj': 'حاج بتصريح نسك'}),
              CustomTextField(label: tr('كلمة مرور له (8 أحرف) *'), controller: pass, icon: Icons.lock_outline),
              CheckboxListTile(contentPadding: EdgeInsets.zero, value: aid, onChanged: (v) => set(() => aid = v ?? false), secondary: const Icon(Icons.medical_services_outlined), title: const Text('عنده خبرة بالإسعافات الأولية')),
              CustomButton(text: 'إضافة المتطوع', icon: Icons.person_add_alt, onPressed: () => Navigator.pop(ctx, true)),
            ]),
          ),
        ),
      ),
    );
    if (ok != true) return;
    _act('vol_add', {'full_name': name.text.trim(), 'email': email.text.trim(), 'phone': phone.text.trim(), 'country_code': '+966', 'permit_no': permit.text.trim(), 'permit_type': ptype, 'password': pass.text, 'first_aid': aid});
  }

  Widget _cartsTab(CampaignDashboard d) => ListView(padding: const EdgeInsets.all(16), children: [
        AppCard(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(d.campaignName, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            Text('رقم حملتكم: ${d.licenseNo} · أضيفوا متطوعيكم من تبويب «المتطوعين»', style: const TextStyle(color: AppTheme.muted)),
            if (d.season.start != null) Text('موسم الحج: ${d.season.start} إلى ${d.season.end}', style: const TextStyle(color: AppTheme.muted)),
          ]),
        ),
        if (d.carts.isNotEmpty && d.uncheckedToday > 0)
          AppCard(
            color: AppTheme.goldLight,
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Text('التفقّد اليومي إجباري: باقي ${d.uncheckedToday} عربة ما تفقّدتوها اليوم.', style: const TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              CustomButton(text: 'كلها سليمة اليوم', icon: Icons.done_all, loading: busy, onPressed: () => _act('check_all')),
            ]),
          ),
        SectionTitle('العربات اللي معكم (${d.carts.length})', icon: Icons.accessible),
        if (d.carts.isEmpty) const EmptyState(icon: Icons.accessible, text: 'ما عندكم عربات حاليًا.\nاطلبوا عربات من تبويب «الطلبات».'),
        for (final c in d.carts) HajjCartCard(cart: c, busy: busy, onCheck: (s) => _check(c, s), onAssign: () => _assign(c, d)),
      ]);

  Widget _requestsTab(CampaignDashboard d) {
    int? zone = d.points.isEmpty ? null : d.points.first.id;
    final count = TextEditingController(), note = TextEditingController();
    String pickup = d.season.start ?? DateTime.now().toIso8601String().substring(0, 10);
    String ret = d.season.end ?? DateTime.now().add(const Duration(days: 5)).toIso8601String().substring(0, 10);
    return ListView(padding: const EdgeInsets.all(16), children: [
      const SectionTitle('طلب عربات', icon: Icons.add_shopping_cart),
      StatefulBuilder(
        builder: (ctx, set) => AppCard(
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            DropdownButtonFormField<int>(
              initialValue: zone,
              isExpanded: true,
              decoration: InputDecoration(labelText: tr('نقطة الاستلام والإرجاع')),
              items: [for (final p in d.points) DropdownMenuItem(value: p.id, child: Text('${p.name} (متاح ${p.available})', overflow: TextOverflow.ellipsis))],
              onChanged: (v) => set(() => zone = v),
            ),
            const SizedBox(height: 12),
            CustomTextField(label: tr('عدد العربات'), controller: count, keyboardType: TextInputType.number, icon: Icons.numbers),
            Row(children: [
              Expanded(child: _dateBtn(ctx, 'الاستلام', pickup, (v) => set(() => pickup = v))),
              const SizedBox(width: 8),
              Expanded(child: _dateBtn(ctx, 'الإرجاع', ret, (v) => set(() => ret = v))),
            ]),
            const SizedBox(height: 12),
            CustomTextField(label: tr('ملاحظة (اختياري)'), controller: note, icon: Icons.notes),
            CustomButton(
              text: 'إرسال الطلب',
              icon: Icons.send,
              loading: busy,
              onPressed: () => _act('request', {'zone_id': zone, 'carts_count': int.tryParse(count.text.trim()) ?? 0, 'pickup_date': pickup, 'return_date': ret, 'note': note.text.trim()}),
            ),
          ]),
        ),
      ),
      const SectionTitle('طلباتكم', icon: Icons.list_alt),
      if (d.requests.isEmpty) const EmptyState(icon: Icons.inbox_outlined, text: 'ما فيه طلبات بعد.'),
      for (final r in d.requests)
        AppCard(
          padding: EdgeInsets.zero,
          child: ListTile(
            title: Text('#${r.id} · ${r.cartsCount} عربة · ${r.zoneName}'),
            subtitle: Text('${r.pickupDate} ← ${r.returnDate}\n${hajjRequestLabels[r.status] ?? r.status}'),
            isThreeLine: true,
            trailing: (r.status == 'pending' || r.status == 'approved') ? TextButton(onPressed: busy ? null : () => _act('cancel', {'request_id': r.id}), child: const Text('إلغاء', style: TextStyle(color: AppTheme.red))) : null,
          ),
        ),
    ]);
  }

  Widget _dateBtn(BuildContext ctx, String label, String value, ValueChanged<String> onPick) => OutlinedButton(
        onPressed: () async {
          final d = await showDatePicker(context: ctx, initialDate: DateTime.tryParse(value) ?? DateTime.now(), firstDate: DateTime.now().subtract(const Duration(days: 1)), lastDate: DateTime.now().add(const Duration(days: 400)));
          if (d != null) onPick(d.toIso8601String().substring(0, 10));
        },
        child: Text('$label: $value'),
      );

  Widget _volunteersTab(CampaignDashboard d) => ListView(padding: const EdgeInsets.all(16), children: [
        Notice('أضيفوا متطوعيكم بأنفسكم من هنا، أو يسجّل المتطوع من «حساب جديد ← متطوع ← الحج مع حملة» برقم تصريحه ورقم حملتكم ${d.licenseNo}، وأنتم تعتمدونه.'),
        CustomButton(text: 'إضافة متطوع من الحملة', icon: Icons.person_add_alt, loading: busy, onPressed: _addVolunteer),
        const SizedBox(height: 12),
        if (d.volunteers.isEmpty) const EmptyState(icon: Icons.badge_outlined, text: 'ما فيه متطوعين بعد.'),
        for (final v in d.volunteers)
          AppCard(
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Text(v.fullName + (v.fromOutside ? ' (من خارج الحملة)' : ''), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              InfoRow('الجوال', v.phone, onTap: () => callPhone(v.phone)),
              InfoRow('التصريح', '${v.permitNo} · ${v.permitLabel}'),
              InfoRow('إسعافات أولية', v.firstAid ? 'نعم' : '—'),
              if (v.addedByCampaign && v.email != null) InfoRow('يدخل بالبريد', v.email!),
              InfoRow('العربات معه', '${v.carts}'),
              if (v.status == 'pending')
                Row(children: [
                  Expanded(child: CustomButton(text: 'اعتماد', icon: Icons.check, loading: busy, onPressed: () => _act('vol_approve', {'volunteer_id': v.id}))),
                  const SizedBox(width: 8),
                  TextButton(onPressed: busy ? null : () => _act('vol_reject', {'volunteer_id': v.id}), child: const Text('رفض', style: TextStyle(color: AppTheme.red))),
                ])
              else
                InfoRow('الحالة', v.status == 'approved' ? 'معتمد' : 'مرفوض'),
            ]),
          ),
      ]);

  @override
  Widget build(BuildContext context) {
    final titles = ['عربات الحملة', 'طلب عربات', 'متطوعو الحملة', 'حسابي'];
    return Scaffold(
      appBar: AppBar(
        title: Text(titles[tab]),
        actions: [IconButton(tooltip: tr('التنبيهات'), icon: const Icon(Icons.notifications_outlined), onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const NotificationsScreen())))],
      ),
      body: tab == 3
          ? AccountScreen()
          : AsyncBody<CampaignDashboard>(
              future: future,
              onRefresh: _load,
              builder: (d) => [_cartsTab, _requestsTab, _volunteersTab][tab](d),
            ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: tab,
        onDestinationSelected: (i) => setState(() => tab = i),
        destinations: [
          NavigationDestination(icon: Icon(Icons.accessible_outlined), label: tr('العربات')),
          NavigationDestination(icon: Icon(Icons.add_shopping_cart_outlined), label: tr('الطلبات')),
          NavigationDestination(icon: Icon(Icons.badge_outlined), label: tr('المتطوعين')),
          NavigationDestination(icon: Icon(Icons.person_outline), label: tr('حسابي')),
        ],
      ),
    );
  }
}
