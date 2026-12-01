import 'package:flutter/material.dart' hide Text;

import '../../api.dart';
import '../../theme.dart';
import '../account_screen.dart';
import '../notifications_screen.dart';
import '../ticket_screen.dart';
import 'history_screen.dart';
import 'pilgrim_dashboard.dart';
import 'zones_screen.dart';
import '../../i18n.dart';

/// صفحة الحاج: الرئيسية · احجز · تذكرتي · حجوزاتي · حسابي (نفس روابط الموقع للحاج)
class PilgrimHome extends StatefulWidget {
  const PilgrimHome({super.key});
  @override
  State<PilgrimHome> createState() => _PilgrimHomeState();
}

class _PilgrimHomeState extends State<PilgrimHome> {
  int tab = 0;
  int unread = 0;
  Key ticketKey = UniqueKey();

  @override
  void initState() {
    super.initState();
    _refreshUnread();
  }

  Future<void> _refreshUnread() async {
    try {
      final n = await Api.I.unread();
      if (mounted) setState(() => unread = n);
    } catch (_) {}
  }

  void openTicket() => setState(() {
        ticketKey = UniqueKey();
        tab = 2;
      });
  Key homeKey = UniqueKey();

  @override
  Widget build(BuildContext context) {
    final pages = [
      PilgrimDashboard(key: homeKey, onBook: () => setState(() => tab = 1), onTicket: openTicket, onHistory: () => setState(() => tab = 3)),
      ZonesScreen(onBooked: openTicket),
      TicketScreen(key: ticketKey, embedded: true),
      HistoryScreen(onOpen: (_) {}),
      const AccountScreen(),
    ];
    const titles = ['خطوة حاج', 'احجز عربة', 'تذكرتي', 'حجوزاتي', 'حسابي'];
    return Scaffold(
      appBar: AppBar(
        title: Text(titles[tab]),
        actions: [
          IconButton(
            icon: Badge(isLabelVisible: unread > 0, label: Text('$unread'), backgroundColor: AppTheme.secondaryColor, textColor: AppTheme.primaryDark, child: const Icon(Icons.notifications_outlined)),
            onPressed: () async {
              await Navigator.push(context, MaterialPageRoute(builder: (_) => const NotificationsScreen()));
              _refreshUnread();
            },
          ),
        ],
      ),
      // الصفحات المخفية ما تاخذ التركيز (يمنع خطأ ترتيب التركيز في نسخة الويب)
      body: IndexedStack(index: tab, children: [for (var i = 0; i < pages.length; i++) ExcludeFocus(excluding: i != tab, child: pages[i])]),
      bottomNavigationBar: NavigationBar(
        selectedIndex: tab,
        onDestinationSelected: (i) => setState(() {
          if (i == 2) ticketKey = UniqueKey(); // تحديث التذكرة كل ما تنفتح
          if (i == 0) homeKey = UniqueKey();
          tab = i;
          _refreshUnread();
        }),
        destinations: [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: tr('الرئيسية')),
          NavigationDestination(icon: Icon(Icons.location_on_outlined), selectedIcon: Icon(Icons.location_on), label: tr('احجز')),
          NavigationDestination(icon: Icon(Icons.confirmation_number_outlined), selectedIcon: Icon(Icons.confirmation_number), label: tr('تذكرتي')),
          NavigationDestination(icon: Icon(Icons.history), label: tr('حجوزاتي')),
          NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: tr('حسابي')),
        ],
      ),
    );
  }
}
