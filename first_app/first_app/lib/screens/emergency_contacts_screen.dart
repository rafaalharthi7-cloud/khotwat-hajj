import 'package:flutter/material.dart';
import '../theme.dart';

class EmergencyContactsScreen extends StatelessWidget {
  const EmergencyContactsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppTheme.primaryColor,
        title: const Text('جهات اتصال الطوارئ', style: TextStyle(color: Colors.white)),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: const [
          Card(
            child: ListTile(
              leading: Icon(Icons.phone_in_talk, color: Colors.red, size: 32),
              title: Text('الطوارئ العامة (الامن العام)'),
              subtitle: Text('911'),
            ),
          ),
          SizedBox(height: 10),
          Card(
            child: ListTile(
              leading: Icon(Icons.support_agent, color: AppTheme.primaryColor, size: 32),
              title: Text('دعم تطبيق خطوة حاج'),
              subtitle: Text('+966 500000000'),
            ),
          ),
        ],
      ),
    );
  }
}