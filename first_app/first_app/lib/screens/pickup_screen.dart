import 'package:flutter/material.dart';
import '../theme.dart';

class PickupScreen extends StatelessWidget {
  const PickupScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppTheme.primaryColor,
        title: const Text('نقاط الاستلام والتجميع', style: TextStyle(color: Colors.white)),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          const Text(
            'اختر أقرب نقطة تجميع لاستلام عربتك:',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppTheme.primaryColor),
          ),
          const SizedBox(height: 16),
          Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: ListTile(
              leading: const Icon(Icons.location_on, color: AppTheme.secondaryColor, size: 36),
              title: const Text('نقطة تجميع مكة 1 - الحرم المكي'),
              subtitle: const Text('العربات المتاحة: 3 عربات'),
              trailing: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(backgroundColor: AppTheme.secondaryColor),
                child: const Text('توجه هنا', style: TextStyle(color: Colors.black)),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: ListTile(
              leading: const Icon(Icons.location_on, color: AppTheme.secondaryColor, size: 36),
              title: const Text('نقطة تجميع مكة 2 - العزيزية'),
              subtitle: const Text('العربات المتاحة: 2 عربة'),
              trailing: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(backgroundColor: AppTheme.secondaryColor),
                child: const Text('توجه هنا', style: TextStyle(color: Colors.black)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}