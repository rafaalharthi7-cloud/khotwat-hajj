import 'package:flutter/material.dart' hide Text;

import '../api.dart';
import '../router.dart';
import '../theme.dart';
import '../widgets/common.dart';
import 'accessibility_screen.dart';
import 'edit_profile_screen.dart';
import 'emergency_contacts_screen.dart';
import 'support_screen.dart';
import 'verify_screen.dart';
import '../i18n.dart';

/// حسابي (لكل الأدوار)
class AccountScreen extends StatefulWidget {
  const AccountScreen({super.key});
  @override
  State<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends State<AccountScreen> {
  Future<void> _open(Widget w) async {
    await Navigator.push(context, MaterialPageRoute(builder: (_) => w));
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final u = Api.I.user!;
    return ListView(padding: const EdgeInsets.all(16), children: [
      AppCard(
        child: Row(children: [
          Avatar(size: 62, photoUrl: u.photoUrl),
          const SizedBox(width: 14),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(u.fullName, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              Text(u.roleLabel + (u.staffZoneName != null ? ' · ${u.staffZoneName}' : ''), style: const TextStyle(color: AppTheme.primaryColor, fontWeight: FontWeight.w600)),
              Text(u.email, style: const TextStyle(color: AppTheme.muted, fontSize: 13)),
              Text(u.fullPhone, textDirection: TextDirection.ltr, style: const TextStyle(color: AppTheme.muted, fontSize: 13)),
            ]),
          ),
        ]),
      ),
      if (u.role == 'pilgrim')
        AppCard(
          child: Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
            _info('الجنسية', u.nationality ?? '—'),
            _info('فصيلة الدم', u.bloodType ?? '—'),
            _info('حالة صحية', u.hasCondition ? (u.conditionText ?? u.conditionType ?? 'نعم') : 'لا'),
          ]),
        ),
      if (u.role == 'pilgrim')
        AppCard(
          padding: EdgeInsets.zero,
          borderColor: u.verifyStatus == 'approved' ? AppTheme.primaryColor : (u.needsVerify ? AppTheme.red : null),
          child: ListTile(
            leading: Icon(u.verifyStatus == 'approved' ? Icons.verified : Icons.badge_outlined, color: u.needsVerify ? AppTheme.red : AppTheme.primaryColor),
            title: const Text('إثبات الاستحقاق'),
            subtitle: Text(u.verifyStatusLabel.isEmpty ? 'لم يُرفع إثبات' : u.verifyStatusLabel),
            trailing: const Icon(Icons.chevron_left),
            onTap: () => _open(const VerifyScreen()),
          ),
        ),
      AppCard(
        padding: EdgeInsets.zero,
        child: Column(children: [
          ListTile(
            leading: const Icon(Icons.edit_outlined, color: AppTheme.primaryColor),
            title: const Text('تعديل بياناتي'),
            trailing: const Icon(Icons.chevron_left),
            onTap: () => _open(const EditProfileScreen()),
          ),
          const Divider(height: 1),
          ListTile(
            leading: const Icon(Icons.key_outlined, color: AppTheme.primaryColor),
            title: const Text('تغيير كلمة المرور'),
            trailing: const Icon(Icons.chevron_left),
            onTap: () => _open(const ChangePasswordScreen()),
          ),
          const Divider(height: 1),
          ListTile(
            leading: const Icon(Icons.support_agent, color: AppTheme.primaryColor),
            title: const Text('الدعم والأسئلة الشائعة'),
            trailing: const Icon(Icons.chevron_left),
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SupportScreen())),
          ),
          const Divider(height: 1),
          ListTile(
            leading: const Icon(Icons.language, color: AppTheme.primaryColor),
            title: const Text('اللغة'),
            subtitle: Text(L.I.en ? 'English' : 'العربية'),
            trailing: TextButton(onPressed: () => L.I.toggle(), child: Text(L.I.en ? 'العربية' : 'English')),
            onTap: () => L.I.toggle(),
          ),
          ListTile(
            leading: const Icon(Icons.accessibility_new, color: AppTheme.primaryColor),
            title: const Text('سهولة الوصول'),
            subtitle: const Text('حجم الخط، القراءة بصوت، بطاقة التواصل'),
            trailing: const Icon(Icons.chevron_left),
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AccessibilityScreen())),
          ),
          const Divider(height: 1),
          ListTile(
            leading: const Icon(Icons.emergency_outlined, color: AppTheme.red),
            title: Text(Api.I.user?.role == 'pilgrim' ? 'جهات اتصال الطوارئ' : 'أرقام الطوارئ'),
            trailing: const Icon(Icons.chevron_left),
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const EmergencyContactsScreen())),
          ),
          const Divider(height: 1),
          ListTile(
            leading: const Icon(Icons.logout, color: AppTheme.red),
            title: const Text('تسجيل الخروج', style: TextStyle(color: AppTheme.red)),
            onTap: () => logout(context),
          ),
        ]),
      ),
    ]);
  }

  Widget _info(String l, String v) => Column(children: [
        Text(l, style: const TextStyle(color: AppTheme.muted, fontSize: 12)),
        Text(v, style: const TextStyle(fontWeight: FontWeight.bold)),
      ]);
}
