import 'package:flutter/material.dart' hide Text;

import '../../api.dart';
import '../../theme.dart';
import '../../widgets/common.dart';
import '../../i18n.dart';

/// توقع الطلب (ذكاء اصطناعي) — نفس قسم «توقع الطلب» في ops.php
/// يتعلّم من سجل الحجوزات وأوقات الصلاة، ويقترح نقل العربات قبل الذروة.
class ForecastCard extends StatefulWidget {
  const ForecastCard({super.key});
  @override
  State<ForecastCard> createState() => _ForecastCardState();
}

class _ForecastCardState extends State<ForecastCard> {
  late Future<Map<String, dynamic>> future = Api.I.forecast();
  bool applying = false;

  Future<void> _apply() async {
    setState(() => applying = true);
    final r = await Api.I.opsAction('apply_forecast', {});
    if (!mounted) return;
    setState(() {
      applying = false;
      future = Api.I.forecast();
    });
    showMsg(context, r.message, error: !r.ok);
  }

  @override
  Widget build(BuildContext context) => FutureBuilder<Map<String, dynamic>>(
        future: future,
        builder: (c, s) {
          if (!s.hasData) return const SizedBox.shrink();
          final f = s.data!;
          final zones = ((f['zones'] as List?) ?? const []).cast<Map>();
          final moves = ((f['moves'] as List?) ?? const []).cast<Map>();
          final next = f['next_prayer'] as List?;
          final acc = f['accuracy'];
          return AppCard(
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Row(children: [
                const Icon(Icons.auto_awesome, color: AppTheme.secondaryColor),
                const SizedBox(width: 8),
                const Expanded(child: Text('توقع الطلب', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold))),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(color: AppTheme.secondaryColor, borderRadius: BorderRadius.circular(20)),
                  child: const Text('ذكاء اصطناعي', style: TextStyle(color: Colors.white, fontSize: 11)),
                ),
              ]),
              const SizedBox(height: 6),
              Text(
                [
                  if (next != null) '${tr('الصلاة القادمة')}: ${next[0]} ${next[1]}',
                  '${tr('تعلّم من')} ${f['trained_on']} ${tr('حجز')}',
                  if (acc != null) '${tr('الدقة')} $acc%',
                ].join(' · '),
                style: const TextStyle(color: AppTheme.muted, fontSize: 12),
              ),
              const Divider(),
              for (final z in zones.take(6))
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(children: [
                    Expanded(child: Text('${z['zone_name']}', overflow: TextOverflow.ellipsis)),
                    Text('${tr('متوقع')} ${z['expected_3h']}  ·  ${tr('متاحة')} ${z['available']}  ', style: const TextStyle(fontSize: 12, color: AppTheme.muted)),
                    Text(
                      (z['gap'] as num) < 0 ? '${tr('نقص')} ${-(z['gap'] as num)}' : tr('مناسب'),
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: (z['gap'] as num) < 0 ? AppTheme.red : AppTheme.primaryColor),
                    ),
                  ]),
                ),
              if (moves.isNotEmpty) ...[
                const Divider(),
                for (final m in moves) Text('• ${tr('انقل')} ${m['count']} ${tr('من')} ${m['from']} ${tr('إلى')} ${m['to']}', style: const TextStyle(height: 1.7)),
                if (Api.I.user?.can('fleet') ?? false) ...[
                  const SizedBox(height: 8),
                  CustomButton(text: 'طبّق التوزيع الذكي', icon: Icons.auto_fix_high, loading: applying, onPressed: _apply),
                ],
              ],
            ]),
          );
        },
      );
}
