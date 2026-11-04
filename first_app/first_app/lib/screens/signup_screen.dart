import 'package:flutter/material.dart';

import '../api.dart';
import '../models.dart';
import '../router.dart';
import '../theme.dart';
import '../widgets/common.dart';

/// تسجيل حساب جديد — نفس register.php في الموقع
///   حاج: يدخل مباشرة · متطوع: ينتظر اعتماد إدارة خطوة حاج
class SignupScreen extends StatefulWidget {
  final bool asDriver;
  const SignupScreen({super.key, this.asDriver = false});
  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  late String type = widget.asDriver ? 'driver' : 'pilgrim';
  AppInfo? info;
  final name = TextEditingController(), email = TextEditingController(), phone = TextEditingController();
  final password = TextEditingController(), password2 = TextEditingController();
  final nationalId = TextEditingController(), org = TextEditingController();
  String countryCode = '+966', gender = 'male';
  String? nationality, condition, blood;
  bool hasCondition = false, loading = false;
  String? error, doneMessage;

  @override
  void initState() {
    super.initState();
    Api.I.info().then((i) {
      if (mounted) setState(() => info = i);
    }).catchError((e) {
      if (mounted) setState(() => error = e.toString());
    });
  }

  Future<void> _submit() async {
    if (password.text != password2.text) {
      setState(() => error = 'كلمتا المرور غير متطابقتين.');
      return;
    }
    setState(() {
      loading = true;
      error = null;
    });
    try {
      final r = await Api.I.register({
        'type': type,
        'full_name': name.text.trim(),
        'email': email.text.trim(),
        'password': password.text,
        'phone': phone.text.trim(),
        'country_code': countryCode,
        'nationality': nationality,
        'gender': gender,
        if (type == 'pilgrim') ...{'has_condition': hasCondition, 'condition_type': condition, 'blood_type': blood},
        if (type == 'driver') ...{'national_id': nationalId.text.trim(), 'organization_name': org.text.trim()},
      });
      if (!mounted) return;
      if (Api.I.loggedIn) {
        showMsg(context, r.message);
        goHome(context);
      } else {
        setState(() => doneMessage = r.message);
      }
    } on ApiException catch (e) {
      setState(() => error = e.message);
    } finally {
      if (mounted) setState(() => loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(type == 'driver' ? 'انضم كمتطوع دفّاع' : 'إنشاء حساب حاج')),
      body: doneMessage != null
          ? Padding(
              padding: const EdgeInsets.all(18),
              child: EmptyState(
                icon: Icons.hourglass_top,
                text: doneMessage!,
                action: OutlinedButton(onPressed: () => Navigator.pop(context), child: const Text('رجوع')),
              ),
            )
          : ListView(padding: const EdgeInsets.all(18), children: [
              SegmentedButton<String>(
                segments: const [
                  ButtonSegment(value: 'pilgrim', label: Text('حاج / معتمر'), icon: Icon(Icons.elderly)),
                  ButtonSegment(value: 'driver', label: Text('متطوع دفّاع'), icon: Icon(Icons.volunteer_activism)),
                ],
                selected: {type},
                onSelectionChanged: (s) => setState(() => type = s.first),
              ),
              const SizedBox(height: 14),
              if (type == 'driver')
                const Notice('التطوع مجاني بالكامل. بعد التسجيل يراجع فريق خطوة حاج طلبك ويعتمده، وبعدها تقدر تدخل وتستقبل طلبات المساعدة.'),
              if (error != null) Notice(error!, error: true),
              CustomTextField(label: 'الاسم الكامل *', controller: name, icon: Icons.person_outline),
              CustomTextField(label: 'البريد الإلكتروني *', controller: email, keyboardType: TextInputType.emailAddress, icon: Icons.email_outlined),
              Row(children: [
                SizedBox(
                  width: 120,
                  child: _dropdown<String>(
                    value: countryCode,
                    items: info?.countryCodes ?? const ['+966'],
                    label: 'المفتاح',
                    onChanged: (v) => setState(() => countryCode = v!),
                    textDir: TextDirection.ltr,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(child: CustomTextField(label: 'رقم الجوال *', controller: phone, keyboardType: TextInputType.phone, icon: Icons.phone_outlined)),
              ]),
              _dropdown<String>(
                value: nationality,
                items: info?.nationalities ?? const [],
                label: type == 'pilgrim' ? 'الجنسية *' : 'الجنسية',
                onChanged: (v) => setState(() => nationality = v),
              ),
              _dropdown<String>(
                value: gender,
                items: const ['male', 'female'],
                labels: const {'male': 'ذكر', 'female': 'أنثى'},
                label: 'الجنس',
                onChanged: (v) => setState(() => gender = v!),
              ),
              if (type == 'pilgrim') ...[
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  value: hasCondition,
                  onChanged: (v) => setState(() => hasCondition = v),
                  title: const Text('عندي حالة صحية نحتاج نعرفها'),
                  subtitle: const Text('تظهر للمتطوع والفريق عشان يساعدونك صح', style: TextStyle(fontSize: 12)),
                ),
                if (hasCondition) ...[
                  _dropdown<String>(value: condition, items: info?.conditions ?? const [], label: 'نوع الحالة', onChanged: (v) => setState(() => condition = v)),
                  _dropdown<String>(value: blood, items: info?.bloodTypes ?? const [], label: 'فصيلة الدم', onChanged: (v) => setState(() => blood = v), textDir: TextDirection.ltr),
                ],
              ] else ...[
                CustomTextField(label: 'رقم الهوية / الإقامة *', controller: nationalId, keyboardType: TextInputType.number, icon: Icons.badge_outlined),
                CustomTextField(label: 'الجهة التطوعية (اختياري)', controller: org, icon: Icons.apartment),
              ],
              PasswordField(controller: password, label: 'كلمة المرور * (8 أحرف على الأقل)'),
              PasswordField(controller: password2, label: 'تأكيد كلمة المرور *'),
              const SizedBox(height: 6),
              CustomButton(
                text: type == 'driver' ? 'إرسال طلب التطوع' : 'إنشاء الحساب',
                icon: Icons.person_add_alt,
                loading: loading,
                onPressed: info == null ? null : _submit,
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
        decoration: InputDecoration(labelText: label),
        items: items
            .map((i) => DropdownMenuItem<T>(value: i, child: Text(labels?[i] ?? i.toString(), textDirection: textDir, overflow: TextOverflow.ellipsis)))
            .toList(),
        onChanged: onChanged,
        dropdownColor: AppTheme.card,
        iconEnabledColor: AppTheme.primaryColor,
      ),
    );
  }
}
