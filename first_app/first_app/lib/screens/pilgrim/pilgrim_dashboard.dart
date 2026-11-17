import 'package:flutter/material.dart' hide Text;

import '../../api.dart';
import '../../models.dart';
import '../../theme.dart';
import '../../widgets/common.dart';
import '../assistant_screen.dart';
import '../emergency_contacts_screen.dart';
import '../verify_screen.dart';
import '../../i18n.dart';

/// الصفحة الرئيسية للحاج (أول شي بعد الدخول): حالة الحجز، المساعد الصوتي، واختصارات
class PilgrimDashboard extends StatefulWidget {
  final VoidCallback onBook, onTicket, onHistory;
  const PilgrimDashboard({super.key, required this.onBook, required this.onTicket, required this.onHistory});
  @override
  State<PilgrimDashboard> createState() => _PilgrimDashboardState();
}

class _PilgrimDashboardState extends State<PilgrimDashboard> {
  late Future<(Booking?, bool)> future = Api.I.booking();

  Future<void> _reload() async {
    setState(() => future = Api.I.booking());
    await future;
  }

  Future<void> _open(Widget w) async {
    await Navigator.push(context, MaterialPageRoute(builder: (_) => w));
    if (mounted) _reload();
  }

  @override
  Widget build(BuildContext context) {
    final u = Api.I.user!;
    final first = u.fullName.split(' ').first;
    return RefreshIndicator(
      onRefresh: _reload,
      child: ListView(padding: const EdgeInsets.all(16), children: [
        Text('${tr('أهلًا')} $first', style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        const Text('المشوار علينا، وأنت تفرّغ لعبادتك.', style: TextStyle(color: AppTheme.muted)),
        const SizedBox(height: 14),
        if (u.needsVerify)
          AppCard(
            borderColor: AppTheme.red,
            padding: EdgeInsets.zero,
            child: ListTile(
              leading: const Icon(Icons.badge_outlined, color: AppTheme.red),
              title: const Text('ارفع إثبات الاستحقاق'),
              subtitle: const Text('مطلوب قبل أول حجز'),
              trailing: const Icon(Icons.chevron_left),
              onTap: () => _open(const VerifyScreen()),
            ),
          ),
        FutureBuilder<(Booking?, bool)>(
          future: future,
          builder: (c, s) {
            if (s.connectionState != ConnectionState.done) {
              return const AppCard(child: Center(child: Padding(padding: EdgeInsets.all(8), child: CircularProgressIndicator())));
            }
            final b = s.data?.$1;
            if (b == null) {
              return AppCard(
                color: AppTheme.primaryColor,
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  const Icon(Icons.accessible_forward, color: Colors.white, size: 34),
                  const SizedBox(height: 8),
                  const Text('احجز عربتك مجانًا', style: TextStyle(color: Colors.white, fontSize: 19, fontWeight: FontWeight.bold)),
                  const Text('استلمها من أقرب باب، ومعها متطوع لو تحتاج.', style: TextStyle(color: Colors.white70)),
                  const SizedBox(height: 12),
                  FilledButton.icon(
                    style: FilledButton.styleFrom(backgroundColor: AppTheme.secondaryColor, foregroundColor: AppTheme.primaryDark),
                    onPressed: widget.onBook,
                    icon: const Icon(Icons.location_on),
                    label: const Text('احجز الحين'),
                  ),
                ]),
              );
            }
            return AppCard(
              borderColor: AppTheme.primaryColor,
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [
                  const Icon(Icons.confirmation_number, color: AppTheme.primaryColor),
                  const SizedBox(width: 8),
                  Expanded(child: Text('${tr('حجزك')} #${b.id}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 17))),
                  StatusBadge(b.status, b.statusLabel),
                ]),
                const SizedBox(height: 6),
                Text(b.zoneName, style: const TextStyle(color: AppTheme.muted)),
                const SizedBox(height: 10),
                CustomButton(text: 'افتح التذكرة', icon: Icons.qr_code_2, onPressed: widget.onTicket),
              ]),
            );
          },
        ),
        AppCard(
          padding: EdgeInsets.zero,
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            leading: const CircleAvatar(backgroundColor: AppTheme.primaryDark, child: Icon(Icons.mic, color: Colors.white)),
            title: const Text('المساعد الصوتي (تجريبي)', style: TextStyle(fontWeight: FontWeight.bold)),
            subtitle: const Text('قل: «احجز عربة من باب الملك فهد مع متطوع»'),
            trailing: const Icon(Icons.chevron_left),
            onTap: () => _open(const AssistantScreen()),
          ),
        ),
        Row(children: [
          _tile(Icons.history, 'حجوزاتي', widget.onHistory),
          const SizedBox(width: 10),
          _tile(Icons.emergency_outlined, 'الطوارئ', () => _open(const EmergencyContactsScreen())),
        ]),
      ]),
    );
  }

  Widget _tile(IconData icon, String label, VoidCallback onTap) => Expanded(
        child: Material(
          color: AppTheme.card,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16), side: const BorderSide(color: AppTheme.line)),
          child: InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 18),
              child: Column(children: [
                Icon(icon, color: AppTheme.primaryColor, size: 28),
                const SizedBox(height: 6),
                Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
              ]),
            ),
          ),
        ),
      );
}
