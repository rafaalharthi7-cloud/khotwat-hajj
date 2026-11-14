import 'package:flutter/material.dart' hide Text;

import '../../api.dart';
import '../../models.dart';
import '../../theme.dart';
import '../../widgets/common.dart';
import '../../i18n.dart';

/// فريق العمل (مدير النظام) — نفس ops_staff.php: اعتماد طلبات الانضمام، تغيير الدور، إضافة موظف
class OpsStaffView extends StatefulWidget {
  const OpsStaffView({super.key});
  @override
  State<OpsStaffView> createState() => _OpsStaffViewState();
}

class _OpsStaffViewState extends State<OpsStaffView> {
  Future<(List<StaffMember>, List<Zone>)>? future;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => future = (() async => (await Api.I.staff(), await Api.I.zones()))());
    await future;
  }

  Future<void> _act(String action, Map<String, dynamic> data) async {
    final r = await Api.I.opsAction(action, data);
    if (!mounted) return;
    if (r.ok) {
      showMsg(context, r.message);
      _load();
    } else {
      showAlertDialog(context, r.message);
    }
  }

  @override
  Widget build(BuildContext context) => AsyncBody<(List<StaffMember>, List<Zone>)>(
        future: future,
        onRefresh: _load,
        builder: (data) {
          final (staff, zones) = data;
          final pending = staff.where((s) => s.status == 'pending').toList();
          return ListView(padding: const EdgeInsets.all(16), children: [
            CustomButton(text: 'إضافة موظف', icon: Icons.person_add_alt, onPressed: () => _create(zones)),
            if (pending.isNotEmpty) SectionTitle('طلبات انضمام (${pending.length})', icon: Icons.pending_actions),
            for (final s in pending)
              AppCard(
                borderColor: AppTheme.secondaryColor,
                child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                  Text(s.fullName, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  Text('${s.email} · طلب: ${roleLabels[s.role] ?? s.role}', style: const TextStyle(color: AppTheme.muted, fontSize: 13)),
                  const SizedBox(height: 10),
                  Row(children: [
                    Expanded(child: CustomButton(text: 'اعتماد', icon: Icons.check, onPressed: () => _edit(s, zones, approve: true))),
                    const SizedBox(width: 8),
                    Expanded(child: CustomButton(text: 'رفض', outlined: true, onPressed: () => _act('staff_update', {'staff_id': s.id, 'status': 'rejected', 'staff_role': s.role}))),
                  ]),
                ]),
              ),
            const SectionTitle('الفريق', icon: Icons.groups_outlined),
            for (final s in staff.where((s) => s.status != 'pending'))
              AppCard(
                padding: EdgeInsets.zero,
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: AppTheme.primaryLight,
                    child: Icon(s.role == 'admin' ? Icons.admin_panel_settings : s.role == 'support' ? Icons.support_agent : Icons.build_circle_outlined, color: AppTheme.primaryColor),
                  ),
                  title: Text(s.fullName, style: const TextStyle(fontWeight: FontWeight.w600)),
                  subtitle: Text('${roleLabels[s.role] ?? s.role} · ${s.zoneName ?? 'كل المناطق'}${s.status == 'rejected' ? ' · موقوف' : ''}\n${s.email}', style: const TextStyle(fontSize: 12)),
                  isThreeLine: true,
                  trailing: const Icon(Icons.edit_outlined),
                  onTap: () => _edit(s, zones),
                ),
              ),
          ]);
        },
      );

  Widget _roleZone(String role, int? zone, List<Zone> zones, void Function(String) onRole, void Function(int?) onZone) => Column(children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: DropdownButtonFormField<String>(
            initialValue: role,
            decoration: InputDecoration(labelText: tr('الدور')),
            items: roleLabels.entries.map((e) => DropdownMenuItem(value: e.key, child: Text(e.value))).toList(),
            onChanged: (v) => onRole(v!),
          ),
        ),
        if (role == 'supervisor')
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: DropdownButtonFormField<int?>(
              initialValue: zone,
              decoration: InputDecoration(labelText: tr('المنطقة')),
              items: [const DropdownMenuItem<int?>(value: null, child: Text('كل المناطق')), ...zones.map((z) => DropdownMenuItem<int?>(value: z.id, child: Text(z.name)))],
              onChanged: onZone,
            ),
          ),
      ]);

  Future<void> _edit(StaffMember s, List<Zone> zones, {bool approve = false}) async {
    String role = s.role, status = approve ? 'approved' : s.status;
    int? zone = s.zoneId;
    final ok = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      builder: (c) => StatefulBuilder(
        builder: (c, set) => Padding(
          padding: EdgeInsets.fromLTRB(18, 18, 18, MediaQuery.of(c).viewInsets.bottom + 18),
          child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Text(s.fullName, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            _roleZone(role, zone, zones, (v) => set(() => role = v), (v) => set(() => zone = v)),
            if (!approve)
              SegmentedButton<String>(
                segments: const [ButtonSegment(value: 'approved', label: Text('معتمد')), ButtonSegment(value: 'rejected', label: Text('موقوف'))],
                selected: {status == 'pending' ? 'approved' : status},
                onSelectionChanged: (v) => set(() => status = v.first),
              ),
            const SizedBox(height: 12),
            CustomButton(text: approve ? 'اعتماد' : 'حفظ', onPressed: () => Navigator.pop(c, true)),
          ]),
        ),
      ),
    );
    if (ok == true) _act('staff_update', {'staff_id': s.id, 'status': status, 'staff_role': role, 'zone_id': zone ?? 0});
  }

  Future<void> _create(List<Zone> zones) async {
    final name = TextEditingController(), email = TextEditingController(), phone = TextEditingController();
    final title = TextEditingController(), pass = TextEditingController();
    String role = 'support';
    int? zone;
    final ok = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      builder: (c) => StatefulBuilder(
        builder: (c, set) => Padding(
          padding: EdgeInsets.fromLTRB(18, 18, 18, MediaQuery.of(c).viewInsets.bottom + 18),
          child: SingleChildScrollView(
            child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              const Text('إضافة موظف', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              CustomTextField(label: tr('الاسم الكامل'), controller: name),
              CustomTextField(label: tr('البريد الوظيفي'), controller: email, keyboardType: TextInputType.emailAddress),
              CustomTextField(label: tr('الجوال'), controller: phone, keyboardType: TextInputType.phone),
              CustomTextField(label: tr('المسمى الوظيفي'), controller: title),
              _roleZone(role, zone, zones, (v) => set(() => role = v), (v) => set(() => zone = v)),
              PasswordField(controller: pass, label: tr('كلمة مرور مؤقتة (8 أحرف على الأقل)')),
              CustomButton(text: 'إنشاء الحساب', onPressed: () => Navigator.pop(c, true)),
            ]),
          ),
        ),
      ),
    );
    if (ok == true) {
      _act('create_staff', {'full_name': name.text, 'email': email.text, 'phone': phone.text, 'job_title': title.text, 'staff_role': role, 'zone_id': zone ?? 0, 'password': pass.text});
    }
  }
}
