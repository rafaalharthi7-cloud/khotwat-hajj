import 'package:flutter/material.dart' hide Text;

import '../api.dart';
import '../config.dart';
import '../models.dart';
import '../theme.dart';
import '../widgets/common.dart';
import '../i18n.dart';

/// أرقام الطوارئ + جهات اتصال الحاج (حتى 3) — نفس قسم «جهات اتصال الطوارئ» في account.php
/// جهات الاتصال تظهر للدفّاع المعيّن ولفريق العمليات فقط.
class EmergencyContactsScreen extends StatefulWidget {
  const EmergencyContactsScreen({super.key});
  @override
  State<EmergencyContactsScreen> createState() => _EmergencyContactsScreenState();
}

class _EmergencyContactsScreenState extends State<EmergencyContactsScreen> {
  static const maxContacts = 3;
  final bool isPilgrim = Api.I.user?.role == 'pilgrim';
  Future<List<EmergencyContact>>? future;
  List<String> countryCodes = const ['+966'];

  @override
  void initState() {
    super.initState();
    if (isPilgrim) {
      _load();
      Api.I.info().then((i) {
        if (mounted) setState(() => countryCodes = i.countryCodes);
      }).catchError((_) {});
    }
  }

  Future<void> _load() async {
    setState(() => future = Api.I.emergencyContacts());
    await future;
  }

  Future<void> _add() async {
    final name = TextEditingController(), relation = TextEditingController(), phone = TextEditingController();
    String cc = '+966';
    final ok = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      builder: (c) => StatefulBuilder(
        builder: (c, set) => Padding(
          padding: EdgeInsets.fromLTRB(18, 18, 18, MediaQuery.of(c).viewInsets.bottom + 18),
          child: SingleChildScrollView(
            child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              const Text('إضافة جهة اتصال', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              CustomTextField(label: tr('الاسم'), controller: name, icon: Icons.person_outline),
              CustomTextField(label: tr('صلة القرابة (اختياري)'), controller: relation, icon: Icons.family_restroom),
              Row(children: [
                SizedBox(
                  width: 120,
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: DropdownButtonFormField<String>(
                      initialValue: cc,
                      isExpanded: true,
                      decoration: InputDecoration(labelText: tr('المفتاح')),
                      items: countryCodes.map((x) => DropdownMenuItem(value: x, child: Text(x, textDirection: TextDirection.ltr))).toList(),
                      onChanged: (v) => set(() => cc = v ?? '+966'),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(child: CustomTextField(label: tr('رقم الجوال'), controller: phone, keyboardType: TextInputType.phone, icon: Icons.phone_outlined)),
              ]),
              CustomButton(text: 'إضافة', icon: Icons.add, onPressed: () => Navigator.pop(c, true)),
            ]),
          ),
        ),
      ),
    );
    if (ok != true) return;
    final r = await Api.I.addEmergencyContact({'contact_name': name.text.trim(), 'relation': relation.text.trim(), 'country_code': cc, 'contact_phone': phone.text.trim()});
    if (!mounted) return;
    if (r.ok) {
      showMsg(context, r.message);
      _load();
    } else {
      showAlertDialog(context, r.message);
    }
  }

  Future<void> _delete(EmergencyContact c) async {
    final r = await Api.I.deleteEmergencyContact(c.id);
    if (!mounted) return;
    showMsg(context, r.message, error: !r.ok);
    _load();
  }

  Widget _official(IconData icon, Color color, String title, String number) => AppCard(
        padding: EdgeInsets.zero,
        child: ListTile(
          leading: Icon(icon, color: color, size: 32),
          title: Text(title),
          subtitle: Text(number, textDirection: TextDirection.ltr, textAlign: TextAlign.right),
          trailing: IconButton.filledTonal(icon: const Icon(Icons.call), onPressed: () => callPhone(number)),
        ),
      );

  Widget _mine(List<EmergencyContact> list) => Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        const SectionTitle('جهات اتصالي', icon: Icons.contact_phone_outlined),
        const Padding(
          padding: EdgeInsets.only(bottom: 8),
          child: Text('شخص نتواصل معه لو احتجت مساعدة (حتى 3). يظهر للدفّاع اللي يساعدك ولفريق العمليات فقط.', style: TextStyle(color: AppTheme.muted)),
        ),
        if (list.isEmpty) const EmptyState(icon: Icons.person_add_alt, text: 'ما أضفت جهات اتصال بعد.'),
        for (final c in list)
          AppCard(
            padding: EdgeInsets.zero,
            child: ListTile(
              leading: const CircleAvatar(backgroundColor: AppTheme.primaryLight, child: Icon(Icons.person, color: AppTheme.primaryColor)),
              title: Text(c.label, style: const TextStyle(fontWeight: FontWeight.w600)),
              subtitle: Text(c.phone, textDirection: TextDirection.ltr, textAlign: TextAlign.right),
              trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                IconButton(icon: const Icon(Icons.call, color: AppTheme.primaryColor), onPressed: () => callPhone(c.phone)),
                IconButton(icon: const Icon(Icons.delete_outline, color: AppTheme.red), tooltip: tr('حذف'), onPressed: () => _delete(c)),
              ]),
            ),
          ),
        if (list.length < maxContacts) CustomButton(text: 'إضافة جهة اتصال', icon: Icons.add, outlined: true, onPressed: _add),
      ]);

  @override
  Widget build(BuildContext context) {
    final officials = [
      const SectionTitle('أرقام الطوارئ', icon: Icons.local_hospital_outlined),
      _official(Icons.local_police, AppTheme.red, 'الطوارئ الموحد', AppConfig.emergencyNumber),
      _official(Icons.local_hospital, AppTheme.red, 'الهلال الأحمر', '997'),
      _official(Icons.medical_services_outlined, AppTheme.primaryColor, 'استشارات وزارة الصحة', '937'),
    ];
    return Scaffold(
      appBar: AppBar(title: Text(isPilgrim ? 'جهات اتصال الطوارئ' : 'أرقام الطوارئ')),
      body: !isPilgrim
          ? ListView(padding: const EdgeInsets.all(16), children: officials)
          : AsyncBody<List<EmergencyContact>>(
              future: future,
              onRefresh: _load,
              builder: (list) => ListView(padding: const EdgeInsets.all(16), children: [_mine(list), const SizedBox(height: 12), ...officials]),
            ),
    );
  }
}
