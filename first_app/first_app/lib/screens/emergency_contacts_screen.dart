import 'package:flutter/material.dart';

import '../config.dart';
import '../theme.dart';
import '../widgets/common.dart';

class EmergencyContactsScreen extends StatelessWidget {
  const EmergencyContactsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Widget item(IconData icon, Color color, String title, String number) => AppCard(
          padding: EdgeInsets.zero,
          child: ListTile(
            leading: Icon(icon, color: color, size: 32),
            title: Text(title),
            subtitle: Text(number, textDirection: TextDirection.ltr, textAlign: TextAlign.right),
            trailing: IconButton.filledTonal(icon: const Icon(Icons.call), onPressed: () => callPhone(number)),
          ),
        );
    return Scaffold(
      appBar: AppBar(title: const Text('أرقام الطوارئ')),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        item(Icons.local_police, AppTheme.red, 'الطوارئ الموحد', AppConfig.emergencyNumber),
        item(Icons.local_hospital, AppTheme.red, 'الهلال الأحمر', '997'),
        item(Icons.medical_services_outlined, AppTheme.primaryColor, 'استشارات وزارة الصحة', '937'),
      ]),
    );
  }
}
