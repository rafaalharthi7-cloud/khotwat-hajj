import 'package:flutter/material.dart' hide Text;

import '../../hajj.dart';
import '../../theme.dart';
import '../../widgets/common.dart';
import '../../i18n.dart';

/// بطاقة عربة في عهدة حملة: الحاج والمتطوع وحالة التفقّد اليوم + أزرار التفقّد
class HajjCartCard extends StatelessWidget {
  final HajjCart cart;
  final bool busy;
  final void Function(String status)? onCheck;
  final VoidCallback? onAssign;
  final List<Widget> extra;
  final bool showCampaign;
  const HajjCartCard({super.key, required this.cart, this.busy = false, this.onCheck, this.onAssign, this.extra = const [], this.showCampaign = false});

  @override
  Widget build(BuildContext context) {
    final c = cart;
    final ok = c.checkedToday && c.lastCheckStatus == 'good';
    final pillColor = !c.checkedToday ? AppTheme.secondaryColor : (ok ? AppTheme.olive : AppTheme.red);
    return AppCard(
      borderColor: c.needsReplacement ? AppTheme.red : null,
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Row(children: [
          Expanded(child: Text('العربة #${c.cartId}', style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold))),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
            decoration: BoxDecoration(color: pillColor.withValues(alpha: .12), borderRadius: BorderRadius.circular(20)),
            child: Text(c.checkedToday ? '${hajjCheckLabels[c.lastCheckStatus] ?? ''} اليوم' : 'ما تفقّدت اليوم',
                style: TextStyle(color: pillColor, fontWeight: FontWeight.bold, fontSize: 12)),
          ),
        ]),
        const SizedBox(height: 6),
        if (showCampaign && c.campaignName != null) InfoRow('الحملة', c.campaignName!, onTap: c.campaignPhone == null ? null : () => callPhone(c.campaignPhone!)),
        InfoRow('الحاج', c.pilgrimName ?? 'ما انربطت بحاج', valueColor: c.pilgrimName == null ? AppTheme.red : null),
        if (c.campNo != null) InfoRow('المخيم', c.campNo!),
        if (c.pilgrimPhone != null) InfoRow('جواله', c.pilgrimPhone!, onTap: () => callPhone(c.pilgrimPhone!)),
        if ([c.pilgrimNationality, c.pilgrimGender, c.pilgrimAge].any((x) => x != null))
          InfoRow('بياناته', [c.pilgrimNationality, c.pilgrimGender == null ? null : (c.pilgrimGender == 'male' ? 'ذكر' : 'أنثى'), c.pilgrimAge == null ? null : '${c.pilgrimAge} سنة'].whereType<String>().join(' · ')),
        if (c.pilgrimCondition != null) InfoRow('الحالة الصحية', c.pilgrimCondition!, valueColor: AppTheme.red),
        if (c.pilgrimAccessText != null) InfoRow('التواصل', c.pilgrimAccessText!),
        if (c.pilgrimNote != null) InfoRow('ملاحظة', c.pilgrimNote!, valueColor: AppTheme.primaryDark),
        InfoRow('المتطوع', (c.volunteerName ?? '—') + (c.volunteerFirstAid ? ' (إسعافات أولية)' : '')),
        if (c.needsReplacement)
          Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Text('بلّغتوا: ${hajjCheckLabels[c.lastCheckStatus]}. فريق خطوة حاج بيجيب عربة بدالها.', style: const TextStyle(color: AppTheme.red, fontSize: 13)),
          ),
        if (onCheck != null) ...[
          const SizedBox(height: 8),
          Wrap(spacing: 6, runSpacing: 6, children: [
            FilledButton.icon(onPressed: busy ? null : () => onCheck!('good'), icon: const Icon(Icons.check, size: 18), label: const Text('سليمة')),
            OutlinedButton.icon(onPressed: busy ? null : () => onCheck!('damaged'), icon: const Icon(Icons.build_outlined, size: 18), label: const Text('فيها عطل')),
            OutlinedButton.icon(onPressed: busy ? null : () => onCheck!('lost'), icon: const Icon(Icons.help_outline, size: 18), label: const Text('مفقودة')),
          ]),
        ],
        if (onAssign != null) Align(alignment: AlignmentDirectional.centerStart, child: TextButton.icon(onPressed: onAssign, icon: const Icon(Icons.edit_outlined), label: const Text('ربط بحاج ومتطوع'))),
        ...extra,
      ]),
    );
  }
}

/// ملاحظة تُطلب لو العربة فيها عطل أو مفقودة
Future<String?> askCheckNote(BuildContext context, String status) async {
  if (status == 'good') return '';
  final note = TextEditingController();
  return showDialog<String>(
    context: context,
    builder: (c) => AlertDialog(
      title: Text(status == 'lost' ? 'العربة مفقودة' : 'وش العطل؟'),
      content: TextField(controller: note, decoration: InputDecoration(hintText: status == 'lost' ? 'وين آخر مرة شفتوها؟ (اختياري)' : 'مثال: عجلة مكسورة')),
      actions: [
        TextButton(onPressed: () => Navigator.pop(c), child: const Text('إلغاء')),
        FilledButton(onPressed: () => Navigator.pop(c, note.text.trim()), child: const Text('إرسال')),
      ],
    ),
  );
}
