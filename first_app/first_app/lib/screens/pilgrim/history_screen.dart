import 'package:flutter/material.dart' hide Text;

import '../../api.dart';
import '../../models.dart';
import '../../theme.dart';
import '../../widgets/common.dart';
import '../ticket_screen.dart';
import '../../i18n.dart';

/// سجل الحجوزات — نفس profile.php
class HistoryScreen extends StatefulWidget {
  final ValueChanged<Booking> onOpen;
  const HistoryScreen({super.key, required this.onOpen});
  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  Future<List<Booking>>? future;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => future = Api.I.history());
    await future;
  }

  @override
  Widget build(BuildContext context) => AsyncBody<List<Booking>>(
        future: future,
        onRefresh: _load,
        builder: (list) => ListView(padding: const EdgeInsets.all(16), children: [
          if (list.isEmpty) const EmptyState(icon: Icons.folder_open, text: 'ما عندك حجوزات سابقة.'),
          for (final b in list)
            AppCard(
              padding: EdgeInsets.zero,
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                leading: Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(color: AppTheme.primaryLight, borderRadius: BorderRadius.circular(12)),
                  child: const Icon(Icons.accessible, color: AppTheme.primaryColor),
                ),
                title: Text('العربة #${b.cartId} — ${b.zoneName}', style: const TextStyle(fontWeight: FontWeight.w600)),
                subtitle: Text('${fmtTime(b.createdAt)}${b.driver != null ? ' · مع ${b.driver!.fullName}' : ''}', style: const TextStyle(fontSize: 12)),
                trailing: StatusBadge(b.status, b.statusLabel),
                onTap: () async {
                  await Navigator.push(context, MaterialPageRoute(builder: (_) => TicketScreen(bookingId: b.id)));
                  _load();
                },
              ),
            ),
        ]),
      );
}
