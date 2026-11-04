import 'package:flutter/material.dart';

import '../api.dart';
import '../router.dart';
import '../theme.dart';
import '../widgets/common.dart';
import 'emergency_contacts_screen.dart';
import 'support_screen.dart';

/// حسابي (لكل الأدوار)
class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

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
            _info('حالة صحية', u.hasCondition ? (u.conditionType ?? 'نعم') : 'لا'),
          ]),
        ),
      AppCard(
        padding: EdgeInsets.zero,
        child: Column(children: [
          ListTile(
            leading: const Icon(Icons.support_agent, color: AppTheme.primaryColor),
            title: const Text('الدعم والأسئلة الشائعة'),
            trailing: const Icon(Icons.chevron_left),
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SupportScreen())),
          ),
          const Divider(height: 1),
          ListTile(
            leading: const Icon(Icons.emergency_outlined, color: AppTheme.red),
            title: const Text('أرقام الطوارئ'),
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
