import 'package:flutter/material.dart' hide Text;

import '../../api.dart';
import '../../models.dart';
import '../../theme.dart';
import '../../widgets/common.dart';
import '../../i18n.dart';

/// رسائل الدعم (موظف الدعم ومدير النظام) — نفس ops_support.php
class OpsSupportView extends StatefulWidget {
  const OpsSupportView({super.key});
  @override
  State<OpsSupportView> createState() => _OpsSupportViewState();
}

class _OpsSupportViewState extends State<OpsSupportView> {
  Future<List<SupportMessage>>? future;
  static const statusLabels = {'new': 'جديدة', 'answered': 'تم الرد', 'closed': 'مغلقة'};

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => future = Api.I.supportMessages());
    await future;
  }

  Future<void> _reply(SupportMessage m, {bool close = false}) async {
    final c = TextEditingController();
    if (!close) {
      final ok = await showDialog<bool>(
        context: context,
        builder: (d) => AlertDialog(
          title: Text('الرد على ${m.name}'),
          content: CustomTextField(label: tr('الرد'), controller: c, maxLines: 4),
          actions: [
            TextButton(onPressed: () => Navigator.pop(d, false), child: const Text('إلغاء')),
            FilledButton(onPressed: () => Navigator.pop(d, true), child: const Text('إرسال')),
          ],
        ),
      );
      if (ok != true) return;
    }
    final r = await Api.I.opsAction('support_reply', {'support_id': m.id, 'reply': c.text, 'close': close});
    if (!mounted) return;
    showMsg(context, r.message, error: !r.ok);
    _load();
  }

  Future<void> _reset(String email) async {
    final r = await Api.I.opsAction('support_reset', {'email': email});
    if (!mounted) return;
    if (!r.ok) return showAlertDialog(context, r.message);
    await showDialog(
      context: context,
      builder: (d) => AlertDialog(
        title: const Text('كلمة مرور مؤقتة'),
        content: SelectableText(r.message),
        actions: [TextButton(onPressed: () => Navigator.pop(d), child: const Text('تم'))],
      ),
    );
    _load();
  }

  @override
  Widget build(BuildContext context) => AsyncBody<List<SupportMessage>>(
        future: future,
        onRefresh: _load,
        builder: (list) => ListView(padding: const EdgeInsets.all(16), children: [
          if (list.isEmpty) const EmptyState(icon: Icons.inbox_outlined, text: 'ما فيه رسائل.'),
          for (final m in list)
            AppCard(
              borderColor: m.status == 'new' ? AppTheme.secondaryColor : null,
              child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                Row(children: [
                  Expanded(child: Text(m.subject ?? 'رسالة', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16))),
                  StatusBadge(m.status == 'new' ? 'pending' : m.status == 'answered' ? 'active' : 'cancelled', statusLabels[m.status] ?? m.status),
                ]),
                Text('${m.name} · ${fmtTime(m.createdAt)}', style: const TextStyle(color: AppTheme.muted, fontSize: 12)),
                const SizedBox(height: 8),
                Text(m.message, style: const TextStyle(height: 1.6)),
                if (m.email != null) InfoRow('البريد', m.email!, onTap: () => sendEmail(m.email!)),
                if (m.reply != null) Notice('الرد: ${m.reply}${m.replier != null ? ' — ${m.replier}' : ''}'),
                if (m.status != 'closed')
                  Wrap(spacing: 8, children: [
                    TextButton.icon(onPressed: () => _reply(m), icon: const Icon(Icons.reply), label: const Text('رد')),
                    TextButton.icon(onPressed: () => _reply(m, close: true), icon: const Icon(Icons.done_all), label: const Text('إغلاق')),
                    if (m.subject == 'استعادة كلمة المرور' && m.email != null)
                      TextButton.icon(onPressed: () => _reset(m.email!), icon: const Icon(Icons.key), label: const Text('كلمة مؤقتة')),
                  ]),
              ]),
            ),
        ]),
      );
}
