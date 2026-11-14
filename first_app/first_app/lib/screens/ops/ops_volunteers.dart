import 'package:flutter/material.dart' hide Text;

import '../../api.dart';
import '../../models.dart';
import '../../theme.dart';
import '../../widgets/common.dart';
import '../../i18n.dart';

/// اعتماد المتطوعين (المدير فقط) — نفس ops_volunteers.php
class OpsVolunteersView extends StatefulWidget {
  const OpsVolunteersView({super.key});
  @override
  State<OpsVolunteersView> createState() => _OpsVolunteersViewState();
}

class _OpsVolunteersViewState extends State<OpsVolunteersView> {
  Future<List<Volunteer>>? future;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => future = Api.I.volunteers());
    await future;
  }

  Future<void> _set(Volunteer v, String status) async {
    final r = await Api.I.opsAction('volunteer', {'driver_id': v.id, 'status': status});
    if (!mounted) return;
    showMsg(context, r.message, error: !r.ok);
    _load();
  }

  @override
  Widget build(BuildContext context) => AsyncBody<List<Volunteer>>(
        future: future,
        onRefresh: _load,
        builder: (list) {
          final pending = list.where((v) => v.status == 'pending').toList();
          final others = list.where((v) => v.status != 'pending').toList();
          return ListView(padding: const EdgeInsets.all(16), children: [
            Text('التطوع مجاني · ${list.where((v) => v.status == 'approved').length} متطوع معتمد', style: const TextStyle(color: AppTheme.muted)),
            SectionTitle('بانتظار الاعتماد (${pending.length})', icon: Icons.pending_actions),
            if (pending.isEmpty) const EmptyState(icon: Icons.inbox_outlined, text: 'ما فيه طلبات جديدة.'),
            for (final v in pending)
              AppCard(
                borderColor: AppTheme.secondaryColor,
                child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                  Row(children: [
                    Avatar(size: 50, photoUrl: v.photoUrl),
                    const SizedBox(width: 12),
                    Expanded(child: Text(v.fullName, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold))),
                  ]),
                  const SizedBox(height: 8),
                  InfoRow('الهوية/الإقامة', v.nationalId ?? '—'),
                  InfoRow('الجوال', v.fullPhone, onTap: () => callPhone(v.fullPhone)),
                  InfoRow('البريد', v.email),
                  InfoRow('الجنسية', v.nationality ?? '—'),
                  InfoRow('الجهة', v.organization ?? '—'),
                  const SizedBox(height: 8),
                  Row(children: [
                    Expanded(child: CustomButton(text: 'اعتماد', icon: Icons.check, onPressed: () => _set(v, 'approved'))),
                    const SizedBox(width: 8),
                    Expanded(child: CustomButton(text: 'رفض', outlined: true, onPressed: () => _set(v, 'rejected'))),
                  ]),
                ]),
              ),
            const SectionTitle('كل المتطوعين', icon: Icons.groups_outlined),
            for (final v in others)
              AppCard(
                padding: EdgeInsets.zero,
                child: ListTile(
                  leading: Avatar(size: 42, photoUrl: v.photoUrl),
                  title: Text(v.fullName, style: const TextStyle(fontWeight: FontWeight.w600)),
                  subtitle: Text('${v.isOnline ? (v.currentZone != null ? '● متاح في ${v.currentZone}' : '● متاح') : 'غير متاح'} · ${v.completedCount} مهمة', style: TextStyle(fontSize: 12, color: v.isOnline ? AppTheme.green : AppTheme.muted)),
                  trailing: PopupMenuButton<String>(
                    child: StatusBadge(v.status, v.statusLabel),
                    onSelected: (s) => _set(v, s),
                    itemBuilder: (_) => [
                      if (v.status != 'approved') const PopupMenuItem(value: 'approved', child: Text('اعتماد')),
                      if (v.status == 'approved') const PopupMenuItem(value: 'suspended', child: Text('إيقاف')),
                    ],
                  ),
                ),
              ),
          ]);
        },
      );
}
