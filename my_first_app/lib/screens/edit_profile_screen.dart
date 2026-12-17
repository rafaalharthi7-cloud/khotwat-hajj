import 'package:flutter/material.dart' hide Text;

import '../api.dart';
import '../models.dart';
import '../theme.dart';
import '../widgets/common.dart';
import '../i18n.dart';

/// تعديل بيانات الحساب — نفس account.php في الموقع
class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});
  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final u = Api.I.user!;
  AppInfo? info;
  late final name = TextEditingController(text: u.fullName);
  late final phone = TextEditingController(text: u.phone ?? '');
  late final org = TextEditingController(text: u.organization ?? '');
  late bool signLanguage = u.signLanguage;
  late bool firstAid = u.firstAid;
  late final jobTitle = TextEditingController(text: u.jobTitle ?? '');
  late final note = TextEditingController(text: u.conditionNote ?? '');
  late String countryCode = u.countryCode ?? '+966';
  late String? birthDate = u.birthDate;
  late String? nationality = u.nationality, gender = u.gender, condition = u.conditionType, blood = u.bloodType;
  late bool hasCondition = u.hasCondition;
  late Set<String> accessNeeds = {...u.accessNeeds};
  bool saving = false;

  @override
  void initState() {
    super.initState();
    Api.I.info().then((i) {
      if (mounted) setState(() => info = i);
    }).catchError((_) {
      if (mounted) setState(() => info = AppInfo.fallback());
    });
  }

  Future<void> _save() async {
    if (hasCondition && condition == 'أخرى' && note.text.trim().isEmpty) return showAlertDialog(context, 'اكتب شرح الحالة الصحية (اخترت «أخرى»).');
    setState(() => saving = true);
    final r = await Api.I.updateProfile({
      'full_name': name.text.trim(),
      'phone': phone.text.trim(),
      'country_code': countryCode,
      if (!u.isStaff) ...{'nationality': nationality, 'gender': gender},
      if (u.role == 'pilgrim') ...{'birth_date': birthDate ?? '', 'has_condition': hasCondition, 'condition_type': condition, 'condition_note': note.text.trim(), 'blood_type': blood, 'access_needs': accessNeeds.toList()},
      if (u.role == 'driver') ...{'organization_name': org.text.trim(), 'sign_language': signLanguage},
      if (u.role == 'driver' || u.role == 'hajj_volunteer') 'first_aid': firstAid,
      if (u.isStaff) 'job_title': jobTitle.text.trim(),
    });
    if (!mounted) return;
    setState(() => saving = false);
    if (r.ok) {
      showMsg(context, r.message);
      Navigator.pop(context);
    } else {
      showAlertDialog(context, r.message);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('تعديل بياناتي')),
        body: ListView(padding: const EdgeInsets.all(18), children: [
          CustomTextField(label: tr('الاسم الكامل'), controller: name, icon: Icons.person_outline),
          InfoRow('البريد الإلكتروني', u.email),
          const SizedBox(height: 8),
          Row(children: [
            SizedBox(width: 120, child: _dd<String>(countryCode, info?.countryCodes ?? [countryCode], 'المفتاح', (v) => setState(() => countryCode = v!))),
            const SizedBox(width: 8),
            Expanded(child: CustomTextField(label: tr('رقم الجوال'), controller: phone, keyboardType: TextInputType.phone, icon: Icons.phone_outlined)),
          ]),
          if (!u.isStaff) ...[
            _dd<String>(nationality, info?.nationalities ?? kNationalities, 'الجنسية', (v) => setState(() => nationality = v)),
            if (u.role == 'pilgrim') _dd<String>(gender, const ['male', 'female'], 'الجنس', (v) => setState(() => gender = v), labels: const {'male': 'ذكر', 'female': 'أنثى'}),
          ],
          if (u.role == 'pilgrim') ...[
            BirthDateField(value: birthDate, onChanged: (v) => setState(() => birthDate = v)),
            SwitchListTile(contentPadding: EdgeInsets.zero, value: hasCondition, onChanged: (v) => setState(() => hasCondition = v), title: const Text('عندي حالة صحية')),
            if (hasCondition) ...[
              _dd<String>(condition, info?.conditions ?? kConditions, 'نوع الحالة', (v) => setState(() => condition = v)),
              CustomTextField(label: condition == 'أخرى' ? 'اشرح الحالة الصحية *' : 'شرح الحالة (اختياري)', controller: note, maxLines: 2),
              _dd<String>(blood, info?.bloodTypes ?? kBloodTypes, 'فصيلة الدم', (v) => setState(() => blood = v)),
            ],
            AccessNeedsPicker(value: accessNeeds, onChanged: (v) => setState(() => accessNeeds = v)),
          ],
          if (u.role == 'driver') ...[
            InfoRow('رقم الهوية / الإقامة', u.nationalId ?? '—'),
            CustomTextField(label: tr('الجهة التطوعية'), controller: org, icon: Icons.apartment),
            CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              value: signLanguage,
              onChanged: (v) => setState(() => signLanguage = v ?? false),
              title: const Text('أعرف لغة الإشارة'),
              subtitle: const Text('توصلني طلبات الحجاج ذوي الإعاقة السمعية أول', style: TextStyle(fontSize: 12)),
            ),
          ],
          if (u.role == 'driver' || u.role == 'hajj_volunteer')
            CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              value: firstAid,
              onChanged: (v) => setState(() => firstAid = v ?? false),
              secondary: const Icon(Icons.medical_services_outlined),
              title: const Text('عندي خبرة بالإسعافات الأولية'),
            ),
          if (u.isStaff) CustomTextField(label: tr('المسمى الوظيفي'), controller: jobTitle, icon: Icons.badge_outlined),
          const SizedBox(height: 8),
          CustomButton(text: 'حفظ التعديلات', icon: Icons.save_outlined, loading: saving, onPressed: info == null ? null : _save),
        ]),
      );

  Widget _dd<T>(T? value, List<T> items, String label, ValueChanged<T?> onChanged, {Map<T, String>? labels}) => Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: DropdownButtonFormField<T>(
          initialValue: items.contains(value) ? value : null,
          isExpanded: true,
          decoration: InputDecoration(labelText: tr(label)),
          items: items.map((i) => DropdownMenuItem<T>(value: i, child: Text(labels?[i] ?? i.toString(), overflow: TextOverflow.ellipsis))).toList(),
          onChanged: onChanged,
          dropdownColor: AppTheme.card,
        ),
      );
}

class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({super.key});
  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  final current = TextEditingController(), next = TextEditingController(), next2 = TextEditingController();
  bool saving = false;

  Future<void> _save() async {
    if (next.text != next2.text) return showAlertDialog(context, 'كلمتا المرور الجديدة غير متطابقتين.');
    setState(() => saving = true);
    final r = await Api.I.changePassword(current.text, next.text);
    if (!mounted) return;
    setState(() => saving = false);
    if (r.ok) {
      showMsg(context, '${r.message} سجّل دخولك من جديد.');
      await Api.I.logout();
      if (mounted) Navigator.of(context).popUntil((r) => r.isFirst);
    } else {
      showAlertDialog(context, r.message);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('تغيير كلمة المرور')),
        body: ListView(padding: const EdgeInsets.all(18), children: [
          PasswordField(controller: current, label: tr('كلمة المرور الحالية')),
          PasswordField(controller: next, label: tr('الجديدة (8 أحرف على الأقل)')),
          PasswordField(controller: next2, label: tr('تأكيد الجديدة')),
          CustomButton(text: 'تغيير كلمة المرور', icon: Icons.key, loading: saving, onPressed: _save),
        ]),
      );
}
