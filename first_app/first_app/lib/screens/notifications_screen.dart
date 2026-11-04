import 'package:flutter/material.dart';
import '../theme.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppTheme.primaryColor,
        title: const Text('الإشعارات', style: TextStyle(color: Colors.white)),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: const [
          ListTile(
            leading: Icon(Icons.notifications_active, color: AppTheme.secondaryColor),
            title: Text('تم تأكيد حجز العربة بنجاح'),
            subtitle: Text('منذ 10 دقائق'),
          ),
          Divider(),
          ListTile(
            leading: Icon(Icons.info, color: AppTheme.primaryColor),
            title: Text('أهلاً بك في تطبيق خطوة حاج'),
            subtitle: Text('منذ يوم واحد'),
          ),
        ],
      ),
    );
  }
}