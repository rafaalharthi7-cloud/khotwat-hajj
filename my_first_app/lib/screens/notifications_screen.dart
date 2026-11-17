import 'package:flutter/material.dart' hide Text;

import '../api.dart';
import '../models.dart';
import '../theme.dart';
import '../widgets/common.dart';
import 'ticket_screen.dart';
import '../i18n.dart';

/// التنبيهات — نفس notifications.php (تنبيه الإلغاء التلقائي، «لم تُسلَّم»، تعيين المتطوع، طلبات المساعدة...)
class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});
  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  Future<List<AppNotification>>? future;
  static const icons = {
    'overdue': Icons.warning_amber_rounded,
    'expired': Icons.timer_off_outlined,
    'driver': Icons.volunteer_activism,
    'driver_request': Icons.notifications_active,
    'trip': Icons.route,
    'verify': Icons.badge_outlined,
    'volunteer': Icons.how_to_reg,
    'maintenance': Icons.build,
    'returned': Icons.assignment_return,
    'booking': Icons.confirmation_number,
  };

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => future = Api.I.notifications().then((l) {
          Api.I.markRead().catchError((_) {});
          return l;
        }));
    await future;
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('التنبيهات')),
        body: AsyncBody<List<AppNotification>>(
          future: future,
          onRefresh: _load,
          builder: (list) => ListView(padding: const EdgeInsets.all(16), children: [
            if (list.isEmpty) const EmptyState(icon: Icons.notifications_off_outlined, text: 'ما فيه تنبيهات.'),
            for (final n in list)
              AppCard(
                padding: EdgeInsets.zero,
                borderColor: n.isRead ? null : AppTheme.secondaryColor,
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                  leading: CircleAvatar(
                    backgroundColor: n.type == 'overdue' || n.type == 'expired' ? AppTheme.redBg : AppTheme.primaryLight,
                    child: Icon(icons[n.type] ?? Icons.notifications, color: n.type == 'overdue' || n.type == 'expired' ? AppTheme.red : AppTheme.primaryColor),
                  ),
                  title: Text(n.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text('${n.body}\n${fmtTime(n.createdAt)}', style: const TextStyle(fontSize: 13)),
                  isThreeLine: true,
                  onTap: n.bookingId != null && Api.I.user?.role == 'pilgrim'
                      ? () => Navigator.push(context, MaterialPageRoute(builder: (_) => TicketScreen(bookingId: n.bookingId)))
                      : null,
                ),
              ),
          ]),
        ),
      );
}
