import 'package:flutter/material.dart' hide Text;

import '../api.dart';
import '../models.dart';
import '../router.dart';
import '../theme.dart';
import '../widgets/common.dart';
import '../i18n.dart';

/// تسجيل حساب جديد — نفس register.php في الموقع
///   حاج: يدخل مباشرة · متطوع: ينتظر اعتماد الإدارة · فريق العمل: أول حساب = مدير النظام، والباقي ينتظر اعتماد المدير
class SignupScreen extends StatefulWidget {
  final String type;
  const SignupScreen({super.key, this.type = 'pilgrim'});
  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  // «متطوع» واحد: العمرة طوال السنة، أو الحج مع حملة
  late String type = widget.type == 'hajj_volunteer' ? 'driver' : widget.type;
  late String volKind = widget.type == 'hajj_volunteer' ? 'hajj' : 'umrah';
  bool get isHajjVol => type == 'driver' && volKind == 'hajj';
  String get apiType => isHajjVol ? 'hajj_volunteer' : type;
  bool firstAid = false;
  AppInfo? info;
  final name = TextEditingController(), email = TextEditingController(), phone = TextEditingController();
  final password = TextEditingController(), password2 = TextEditingController();
  final nationalId = TextEditingController(), org = TextEditingController(), jobTitle = TextEditingController();
  final conditionNote = TextEditingController();
  final campaignName = TextEditingController(), licenseNo = TextEditingController(), pilgrimsCount = TextEditingController(), permitNo = TextEditingController();
  String permitType = 'work';
  bool fromOutside = false, signLanguage = false;
  bool get isHajj => type == 'campaign';
  String countryCode = '+966', gender = 'male', staffRole = 'support';
  String? nationality, condition, blood, birthDate;
  bool hasCondition = false, loading = false;
  Set<String> accessNeeds = {};
  String? doneMessage;

  @override
  void initState() {
    super.initState();
    Api.I.info().then((i) {
      if (mounted) setState(() => info = i);
    }).catchError((e) {
      // السيرفر ما رد: نكمل بالقوائم المحلية عشان النموذج يشتغل
      if (mounted) setState(() => info = AppInfo.fallback());
    });
  }

  Future<void> _submit() async {
    if (password.text != password2.text) return showAlertDialog(context, 'كلمتا المرور غير متطابقتين.');
    if (type == 'pilgrim' && hasCondition && condition == 'أخرى' && conditionNote.text.trim().isEmpty) {
      return showAlertDialog(context, 'اكتب شرح الحالة الصحية (اخترت «أخرى»).');
    }
    setState(() => loading = true);
    try {
      final r = await Api.I.register({
        'type': apiType,
        'full_name': name.text.trim(),
        'email': email.text.trim(),
        'password': password.text,
        'phone': phone.text.trim(),
        'country_code': countryCode,
        if (type != 'staff' && !isHajj && !isHajjVol) ...{'nationality': nationality, 'gender': type == 'driver' ? 'male' : gender},
        if (type == 'campaign') ...{'campaign_name': campaignName.text.trim(), 'license_no': licenseNo.text.trim(), 'pilgrims_count': int.tryParse(pilgrimsCount.text.trim())},
        if (isHajjVol) ...{'permit_no': permitNo.text.trim(), 'permit_type': permitType, 'license_no': licenseNo.text.trim(), 'from_outside': fromOutside},
        if (type == 'pilgrim') ...{'birth_date': birthDate, 'has_condition': hasCondition, 'condition_type': condition, 'condition_note': conditionNote.text.trim(), 'blood_type': blood, 'access_needs': accessNeeds.toList()},
        if (type == 'driver' && !isHajjVol) ...{'national_id': nationalId.text.trim(), 'organization_name': org.text.trim(), 'sign_language': signLanguage},
        if (type == 'driver') 'first_aid': firstAid,
        if (type == 'staff') ...{'staff_role': staffRole, 'job_title': jobTitle.text.trim()},
      });
      if (!mounted) return;
      if (Api.I.loggedIn) {
        showMsg(context, r.message);
        goHome(context);
      } else {
        setState(() => doneMessage = r.message);
      }
    } on ApiException catch (e) {
      if (mounted) showAlertDialog(context, e.message);
    } finally {
      if (mounted) setState(() => loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final title = {'pilgrim': 'حساب حاج', 'driver': 'طلب تطوع', 'staff': 'الانضمام لفريق العمل', 'campaign': 'تسجيل حملة حج', 'hajj_volunteer': 'تسجيل متطوع حج'}[type]!;
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: doneMessage != null
          ? Padding(
              padding: const EdgeInsets.all(18),
              child: EmptyState(icon: Icons.hourglass_top, text: doneMessage!, action: OutlinedButton(onPressed: () => Navigator.pop(context), child: const Text('رجوع'))),
            )
          : ListView(padding: const EdgeInsets.all(18), children: [
              if (!isHajj) SegmentedButton<String>(
                showSelectedIcon: false,
                segments: const [
                  ButtonSegment(value: 'pilgrim', label: Text('حاج'), icon: Icon(Icons.elderly)),
                  ButtonSegment(value: 'driver', label: Text('متطوع'), icon: Icon(Icons.volunteer_activism)),
                  ButtonSegment(value: 'staff', label: Text('فريق العمل'), icon: Icon(Icons.admin_panel_settings)),
                ],
                selected: {type},
                onSelectionChanged: (s) => setState(() => type = s.first),
              ),
              const SizedBox(height: 14),
              if (type == 'driver') ...[
                const Notice('التطوع مجاني بالكامل. اختر وين تبي تتطوع: في العمرة يعتمدك فريق خطوة حاج، وفي الحج تعتمدك حملتك.'),
                const Text('وين تبي تتطوع؟', style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 6),
                SegmentedButton<String>(
                  showSelectedIcon: false,
                  segments: const [
                    ButtonSegment(value: 'umrah', label: Text('العمرة طوال السنة'), icon: Icon(Icons.mosque_outlined)),
                    ButtonSegment(value: 'hajj', label: Text('الحج مع حملة'), icon: Icon(Icons.holiday_village_outlined)),
                  ],
                  selected: {volKind},
                  onSelectionChanged: (s) => setState(() => volKind = s.first),
                ),
                const SizedBox(height: 12),
              ],
              if (type == 'staff') const Notice('أول حساب في فريق العمل يصير «مدير النظام» مباشرة. بعدها أي موظف جديد يعتمده المدير ويحدد دوره.'),
              if (type == 'campaign') const Notice('في موسم الحج خدمة خطوة حاج للحملات فقط: تستلمون العربات عهدة من نقطة الحج، وتربطون كل عربة بحاج، وتتفقّدونها يوميًا. بعد التسجيل تعتمد إدارة خطوة حاج حملتكم.'),
              if (isHajjVol) const Notice('للتطوع في المشاعر لازم يكون معك تصريح (تصريح عمل/تطوع من منصة «تصريح»، أو تصريح حج من نسك). اكتب رقمه ورقم الحملة اللي تخدم معها، والحملة تعتمدك.'),
              CustomTextField(label: type == 'campaign' ? 'اسم مشرف الحملة *' : 'الاسم الكامل *', controller: name, icon: Icons.person_outline),
              CustomTextField(label: type == 'staff' ? 'البريد الوظيفي *' : 'البريد الإلكتروني *', controller: email, keyboardType: TextInputType.emailAddress, icon: Icons.email_outlined),
              Row(children: [
                SizedBox(
                  width: 120,
                  child: _dropdown<String>(value: countryCode, items: info?.countryCodes ?? kCountryCodes, label: tr('المفتاح'), onChanged: (v) => setState(() => countryCode = v!), textDir: TextDirection.ltr),
                ),
                const SizedBox(width: 8),
                Expanded(child: CustomTextField(label: tr('رقم الجوال *'), controller: phone, keyboardType: TextInputType.phone, icon: Icons.phone_outlined)),
              ]),
              if (type == 'campaign') ...[
                CustomTextField(label: tr('اسم الحملة *'), controller: campaignName, icon: Icons.groups_outlined),
                CustomTextField(label: tr('رقم الحملة / الترخيص *'), controller: licenseNo, icon: Icons.confirmation_number_outlined),
                CustomTextField(label: tr('عدد حجاج الحملة (تقريبًا)'), controller: pilgrimsCount, keyboardType: TextInputType.number, icon: Icons.people_outline),
              ] else if (isHajjVol) ...[
                CustomTextField(label: tr('رقم التصريح *'), controller: permitNo, icon: Icons.badge_outlined),
                CustomTextField(label: tr('رقم الحملة اللي تخدم معها *'), controller: licenseNo, icon: Icons.confirmation_number_outlined),
                RadioGroup<String>(
                  groupValue: permitType,
                  onChanged: (v) => setState(() => permitType = v!),
                  child: const Column(children: [
                    RadioListTile(contentPadding: EdgeInsets.zero, value: 'work', title: Text('تصريح عمل / تطوع (منصة تصريح)')),
                    RadioListTile(contentPadding: EdgeInsets.zero, value: 'hajj', title: Text('حاج بتصريح نسك (يحج ويخدم حملته)')),
                  ]),
                ),
                CheckboxListTile(contentPadding: EdgeInsets.zero, value: fromOutside, onChanged: (v) => setState(() => fromOutside = v ?? false), title: const Text('أنا من خارج الحملة (متطوع معهم بس)')),
              ] else if (type == 'staff') ...[
                _dropdown<String>(value: staffRole, items: const ['support', 'supervisor', 'admin'], labels: roleLabels, label: tr('الدور المطلوب'), onChanged: (v) => setState(() => staffRole = v!)),
              ] else ...[
                _dropdown<String>(value: nationality, items: info?.nationalities ?? kNationalities, label: type == 'pilgrim' ? 'الجنسية *' : 'الجنسية', onChanged: (v) => setState(() => nationality = v)),
                if (type == 'pilgrim') _dropdown<String>(value: gender, items: const ['male', 'female'], labels: const {'male': 'ذكر', 'female': 'أنثى'}, label: tr('الجنس'), onChanged: (v) => setState(() => gender = v!)),
              ],
              if (type == 'pilgrim') ...[
                BirthDateField(value: birthDate, required: true, onChanged: (v) => setState(() => birthDate = v)),
                const Padding(
                  padding: EdgeInsets.only(bottom: 8),
                  child: Text('الخدمة مخصصة لكبار السن (60 سنة فأكثر) وذوي الاحتياجات الخاصة والحالات الصحية.', style: TextStyle(color: AppTheme.muted, fontSize: 12)),
                ),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  value: hasCondition,
                  onChanged: (v) => setState(() => hasCondition = v),
                  title: const Text('عندي حالة صحية نحتاج نعرفها'),
                  subtitle: const Text('تظهر للمتطوع اللي يساعدك ولفريق العمليات فقط', style: TextStyle(fontSize: 12)),
                ),
                if (hasCondition) ...[
                  _dropdown<String>(value: condition, items: info?.conditions ?? kConditions, label: tr('نوع الحالة'), onChanged: (v) => setState(() => condition = v)),
                  CustomTextField(label: condition == 'أخرى' ? 'اشرح الحالة الصحية *' : 'شرح الحالة (اختياري)', controller: conditionNote, maxLines: 2),
                  _dropdown<String>(value: blood, items: info?.bloodTypes ?? kBloodTypes, label: tr('فصيلة الدم'), onChanged: (v) => setState(() => blood = v), textDir: TextDirection.ltr),
                ],
                AccessNeedsPicker(value: accessNeeds, onChanged: (v) => setState(() => accessNeeds = v)),
              ],
              if (type == 'driver' && !isHajjVol) ...[
                CustomTextField(label: tr('رقم الهوية / الإقامة * (10 أرقام)'), controller: nationalId, keyboardType: TextInputType.number, icon: Icons.badge_outlined),
                CustomTextField(label: tr('الجهة التطوعية (اختياري)'), controller: org, icon: Icons.apartment),
                CheckboxListTile(
                  contentPadding: EdgeInsets.zero,
                  value: signLanguage,
                  onChanged: (v) => setState(() => signLanguage = v ?? false),
                  title: const Text('أعرف لغة الإشارة'),
                  subtitle: const Text('توصلك طلبات الحجاج ذوي الإعاقة السمعية أول', style: TextStyle(fontSize: 12)),
                ),
              ],
              if (type == 'driver')
                CheckboxListTile(
                  contentPadding: EdgeInsets.zero,
                  value: firstAid,
                  onChanged: (v) => setState(() => firstAid = v ?? false),
                  secondary: const Icon(Icons.medical_services_outlined),
                  title: const Text('عندي خبرة بالإسعافات الأولية'),
                  subtitle: const Text('توصلك طلبات الحجاج اللي عندهم حالة صحية أول', style: TextStyle(fontSize: 12)),
                ),
              PasswordField(controller: password, label: tr('كلمة المرور * (8 أحرف على الأقل)')),
              PasswordField(controller: password2, label: tr('تأكيد كلمة المرور *')),
              const SizedBox(height: 6),
              CustomButton(
                text: {'pilgrim': 'إنشاء الحساب', 'driver': 'إرسال طلب التطوع', 'staff': 'إرسال طلب الانضمام', 'campaign': 'إرسال طلب التسجيل', 'hajj_volunteer': 'إرسال طلب التطوع'}[type]!,
                icon: Icons.person_add_alt,
                loading: loading,
                onPressed: _submit,
              ),
            ]),
    );
  }

  Widget _dropdown<T>({required T? value, required List<T> items, required String label, required ValueChanged<T?> onChanged, Map<T, String>? labels, TextDirection? textDir}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: DropdownButtonFormField<T>(
        initialValue: items.contains(value) ? value : null,
        isExpanded: true,
        decoration: InputDecoration(labelText: tr(label)),
        items: items.map((i) => DropdownMenuItem<T>(value: i, child: Text(labels?[i] ?? i.toString(), textDirection: textDir, overflow: TextOverflow.ellipsis))).toList(),
        onChanged: onChanged,
        dropdownColor: AppTheme.card,
        iconEnabledColor: AppTheme.primaryColor,
      ),
    );
  }
}
