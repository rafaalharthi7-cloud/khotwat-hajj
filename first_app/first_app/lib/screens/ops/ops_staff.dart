import 'package:flutter/material.dart';

import '../../api.dart';
import '../../models.dart';
import '../../theme.dart';
import '../../widgets/common.dart';

/// فريق العمل (المدير فقط) — نفس ops_staff.php. الدور والمنطقة محفوظين في حساب الموظف.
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

  @override
  Widget build(BuildContext context) => AsyncBody<(List<StaffMember>, List<Zone>)>(
        future: future,
        onRefresh: _load,
        builder: (data) {
          final (staff, zones) = data;
          return ListView(padding: const EdgeInsets.all(16), children: [
            CustomButton(text: 'إضافة موظف', icon: Icons.person_add_alt, onPressed: () => _create(zones)),
            const SizedBox(height: 14),
            for (final s in staff)
              AppCard(
                padding: EdgeInsets.zero,
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: s.role == 'admin' ? AppTheme.primaryLight : AppTheme.goldLight,
                    child: Icon(s.role == 'admin' ? Icons.admin_panel_settings : Icons.badge, color: s.role == 'admin' ? AppTheme.primaryColor : AppTheme.orange),
                  ),
                  title: Text(s.fullName, style: const TextStyle(fontWeight: FontWeight.w600)),
                  subtitle: Text('${s.role == 'admin' ? 'مدير النظام' : 'مشرف منطقة'} · ${s.zoneName ?? 'كل المناطق'}\n${s.email}', style: const TextStyle(fontSize: 12)),
                  isThreeLine: true,
                ),
              ),
          ]);
        },
      );

  Future<void> _create(List<Zone> zones) async {
    final name = TextEditingController(), email = TextEditingController(), phone = TextEditingController();
    final title = TextEditingController(), pass = TextEditingController();
    String role = 'supervisor';
    int? zone = zones.firstOrNull?.id;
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
              CustomTextField(label: 'الاسم الكامل', controller: name),
              CustomTextField(label: 'البريد الوظيفي', controller: email, keyboardType: TextInputType.emailAddress),
              CustomTextField(label: 'الجوال', controller: phone, keyboardType: TextInputType.phone),
              CustomTextField(label: 'المسمى الوظيفي', controller: title),
              SegmentedButton<String>(
                segments: const [ButtonSegment(value: 'supervisor', label: Text('مشرف منطقة')), ButtonSegment(value: 'admin', label: Text('مدير النظام'))],
                selected: {role},
                onSelectionChanged: (s) => set(() => role = s.first),
              ),
              const SizedBox(height: 12),
              if (role == 'supervisor')
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: DropdownButtonFormField<int>(
                    initialValue: zone,
                    decoration: const InputDecoration(labelText: 'منطقة المشرف'),
                    items: zones.map((z) => DropdownMenuItem(value: z.id, child: Text(z.name))).toList(),
                    onChanged: (v) => zone = v,
                  ),
                ),
              PasswordField(controller: pass, label: 'كلمة مرور مؤقتة (8 أحرف على الأقل)'),
              CustomButton(text: 'إنشاء الحساب', onPressed: () => Navigator.pop(c, true)),
            ]),
          ),
        ),
      ),
    );
    if (ok != true) return;
    final r = await Api.I.opsAction('create_staff', {
      'full_name': name.text,
      'email': email.text,
      'phone': phone.text,
      'job_title': title.text,
      'staff_role': role,
      'zone_id': zone,
      'password': pass.text,
    });
    if (!mounted) return;
    showMsg(context, r.message, error: !r.ok);
    if (r.ok) _load();
  }
}
