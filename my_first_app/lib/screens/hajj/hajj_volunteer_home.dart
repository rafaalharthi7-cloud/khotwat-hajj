import 'package:flutter/material.dart' hide Text;

import '../../api.dart';
import '../../hajj.dart';
import '../../theme.dart';
import '../../widgets/common.dart';
import '../account_screen.dart';
import '../notifications_screen.dart';
import 'hajj_widgets.dart';
import '../../i18n.dart';

/// متطوع الحج — نفس hajj_volunteer.php: العربات والحجاج اللي معه + التفقّد اليومي
class HajjVolunteerHome extends StatefulWidget {
  const HajjVolunteerHome({super.key});
  @override
  State<HajjVolunteerHome> createState() => _HajjVolunteerHomeState();
}

class _HajjVolunteerHomeState extends State<HajjVolunteerHome> {
  int tab = 0;
  Future<HajjVolunteerDashboard>? future;
  bool busy = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => future = Api.I.hajjDashboard().then((r) => HajjVolunteerDashboard.fromJson(Map<String, dynamic>.from(r['dashboard']))));
    await future;
  }

  Future<void> _check(HajjCart c, String status) async {
    final note = await askCheckNote(context, status);
    if (note == null) return;
    setState(() => busy = true);
    final r = await Api.I.hajjAction('check', {'hc_id': c.hcId, 'status': status, 'note': note});
    if (!mounted) return;
    setState(() => busy = false);
    showMsg(context, r.message, error: !r.ok);
    _load();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(tab == 0 ? 'عرباتي' : 'حسابي'),
        actions: [IconButton(tooltip: tr('التنبيهات'), icon: const Icon(Icons.notifications_outlined), onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const NotificationsScreen())))],
      ),
      body: tab == 1
          ? const AccountScreen()
          : AsyncBody<HajjVolunteerDashboard>(
              future: future,
              onRefresh: _load,
              builder: (d) => ListView(padding: const EdgeInsets.all(16), children: [
                AppCard(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                    Text('متطوع حج مع حملة ${d.campaignName ?? ''}', style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
                    InfoRow('التصريح', '${d.permitNo} · ${d.permitLabel}'),
                    if (d.campaignPhone != null) InfoRow('مشرف الحملة', '${d.campaignContact ?? ''} ${d.campaignPhone}', onTap: () => callPhone(d.campaignPhone!)),
                  ]),
                ),
                if (d.uncheckedToday > 0) Notice('باقي ${d.uncheckedToday} عربة ما تفقّدتها اليوم. التفقّد اليومي إجباري.', warning: true),
                SectionTitle('العربات اللي معك (${d.carts.length})', icon: Icons.accessible),
                if (d.carts.isEmpty) EmptyState(icon: Icons.accessible, text: 'ما فيه عربات معك حاليًا.\nالحملة تربطك بالعربة والحاج.'),
                for (final c in d.carts)
                  HajjCartCard(cart: c, busy: busy, onCheck: (s) => _check(c, s), extra: [
                    if (c.zoneName != null) InfoRow('نقطة الإرجاع', '${c.zoneName} · ${c.returnDate ?? ''}', valueColor: AppTheme.muted),
                  ]),
              ]),
            ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: tab,
        onDestinationSelected: (i) => setState(() => tab = i),
        destinations: [
          NavigationDestination(icon: Icon(Icons.accessible_outlined), label: tr('عرباتي')),
          NavigationDestination(icon: Icon(Icons.person_outline), label: tr('حسابي')),
        ],
      ),
    );
  }
}
