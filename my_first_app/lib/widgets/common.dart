import 'dart:async';

import 'package:flutter/material.dart' hide Text;
import 'package:url_launcher/url_launcher.dart';

import '../a11y.dart';
import '../api.dart';
import '../config.dart';
import '../models.dart';
import '../theme.dart';
import '../i18n.dart';

/// رسالة سريعة أسفل الشاشة (نجاح أو خطأ)
/// نافذة تنبيه في نص الشاشة (نفس modal_alert في الموقع)
Future<void> showAlertDialog(BuildContext context, String msg) => showDialog(
      context: context,
      builder: (c) => AlertDialog(
        backgroundColor: AppTheme.card,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
        contentPadding: const EdgeInsets.fromLTRB(24, 8, 24, 28),
        title: Align(alignment: AlignmentDirectional.centerEnd, child: IconButton(icon: const Icon(Icons.close), onPressed: () => Navigator.pop(c))),
        content: Column(mainAxisSize: MainAxisSize.min, children: [
          Container(
            width: 72,
            height: 72,
            decoration: const BoxDecoration(color: AppTheme.redBg, shape: BoxShape.circle),
            child: const Icon(Icons.warning_amber_rounded, color: AppTheme.red, size: 34),
          ),
          const SizedBox(height: 16),
          Text(msg, textAlign: TextAlign.center, style: const TextStyle(fontSize: 17, height: 1.7)),
        ]),
      ),
    );

void showMsg(BuildContext context, String msg, {bool error = false}) {
  if (msg.isEmpty) return;
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(
      content: Text(msg),
      backgroundColor: error ? AppTheme.red : AppTheme.primaryColor,
      behavior: SnackBarBehavior.floating,
    ));
}

/// رسالة نصية (للتواصل مع الحاج ذو الإعاقة السمعية أو صعوبة النطق)
Future<void> smsPhone(String phone) async {
  await launchUrl(Uri.parse('sms:${phone.replaceAll(' ', '')}'));
}

Future<void> callPhone(String phone) async {
  await launchUrl(Uri.parse('tel:${phone.replaceAll(' ', '')}'));
}

/// فتح الطريق في تطبيق الخرائط
Future<void> openDirections(double lat, double lng) async {
  await launchUrl(Uri.parse('https://www.google.com/maps/dir/?api=1&destination=$lat,$lng'), mode: LaunchMode.externalApplication);
}

Future<void> sendEmail(String email) async {
  await launchUrl(Uri.parse('mailto:$email'));
}

/// زر أساسي مخصص (موجود من النسخة الأولى)
class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool loading;
  final bool outlined;
  const CustomButton({super.key, required this.text, required this.onPressed, this.icon, this.loading = false, this.outlined = false});

  @override
  Widget build(BuildContext context) {
    final child = loading
        ? const SizedBox(width: 22, height: 22, child: CircularProgressIndicator(strokeWidth: 2.5, color: Colors.white))
        : Row(mainAxisSize: MainAxisSize.min, children: [
            if (icon != null) ...[Icon(icon, size: 20), const SizedBox(width: 8)],
            Flexible(child: Text(text)),
          ]);
    return outlined
        ? OutlinedButton(onPressed: loading ? null : onPressed, child: child)
        : ElevatedButton(onPressed: loading ? null : onPressed, child: child);
  }
}

class CustomTextField extends StatelessWidget {
  final String label;
  final bool obscureText;
  final TextEditingController? controller;
  final TextInputType? keyboardType;
  final IconData? icon;
  final int maxLines;
  const CustomTextField({super.key, required this.label, this.obscureText = false, this.controller, this.keyboardType, this.icon, this.maxLines = 1});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: controller,
        obscureText: obscureText,
        keyboardType: keyboardType,
        maxLines: maxLines,
        decoration: InputDecoration(labelText: tr(label), prefixIcon: icon == null ? null : Icon(icon)),
      ),
    );
  }
}

class PasswordField extends StatefulWidget {
  final TextEditingController controller;
  final String label;
  const PasswordField({super.key, required this.controller, this.label = 'كلمة المرور'});
  @override
  State<PasswordField> createState() => _PasswordFieldState();
}

class _PasswordFieldState extends State<PasswordField> {
  bool hide = true;
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: TextField(
          controller: widget.controller,
          obscureText: hide,
          decoration: InputDecoration(
            labelText: widget.label,
            prefixIcon: const Icon(Icons.lock_outline),
            suffixIcon: IconButton(icon: Icon(hide ? Icons.visibility : Icons.visibility_off), onPressed: () => setState(() => hide = !hide)),
          ),
        ),
      );
}

/// بطاقة بيضاء بحواف دائرية (form-card في الموقع)
class AppCard extends StatelessWidget {
  final Widget child;
  final EdgeInsets padding;
  final Color? color;
  final Color? borderColor;
  const AppCard({super.key, required this.child, this.padding = const EdgeInsets.all(18), this.color, this.borderColor});
  @override
  Widget build(BuildContext context) => Container(
        width: double.infinity,
        margin: const EdgeInsets.only(bottom: 12),
        padding: padding,
        decoration: BoxDecoration(
          color: color ?? AppTheme.card,
          borderRadius: BorderRadius.circular(18),
          border: borderColor == null
              ? Border.all(color: AppTheme.line)
              : Border(right: BorderSide(color: borderColor!, width: 5), top: const BorderSide(color: AppTheme.line), bottom: const BorderSide(color: AppTheme.line), left: const BorderSide(color: AppTheme.line)),
        ),
        child: child,
      );
}

class SectionTitle extends StatelessWidget {
  final String text;
  final IconData? icon;
  final Color color;
  const SectionTitle(this.text, {super.key, this.icon, this.color = AppTheme.text});
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(top: 14, bottom: 10),
        child: Row(children: [
          if (icon != null) ...[Icon(icon, color: color == AppTheme.text ? AppTheme.secondaryColor : color, size: 22), const SizedBox(width: 8)],
          Expanded(child: Text(text, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: color))),
        ]),
      );
}

/// سطر «عنوان: قيمة» مثل summary-row
class InfoRow extends StatelessWidget {
  final String label;
  final String value;
  final Color? valueColor;
  final VoidCallback? onTap;
  const InfoRow(this.label, this.value, {super.key, this.valueColor, this.onTap});
  @override
  Widget build(BuildContext context) => InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 9),
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(label, style: const TextStyle(color: AppTheme.muted)),
            const SizedBox(width: 12),
            Expanded(
              child: Text(value,
                  textAlign: TextAlign.left,
                  textDirection: RegExp(r'^[+0-9]').hasMatch(value) ? TextDirection.ltr : null,
                  style: TextStyle(fontWeight: FontWeight.w600, color: onTap != null ? AppTheme.primaryColor : valueColor, decoration: onTap != null ? TextDecoration.underline : null)),
            ),
          ]),
        ),
      );
}

/// شارة الحالة بنفس ألوان الموقع
class StatusBadge extends StatelessWidget {
  final String status;
  final String label;
  const StatusBadge(this.status, this.label, {super.key});
  @override
  Widget build(BuildContext context) {
    final (bg, fg) = switch (status) {
      'pending_pickup' || 'pending' || 'handover' => (const Color(0xFFF3E7CD), const Color(0xFF7D5A1E)),
      'active' || 'approved' || 'available' => (AppTheme.primaryLight, AppTheme.olive),
      'completed' => (AppTheme.greenBg, AppTheme.olive),
      'overdue' || 'lost' || 'rejected' || 'suspended' => (AppTheme.redBg, const Color(0xFF9A3A30)),
      _ => (AppTheme.greyBg, AppTheme.muted),
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 4),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(20)),
      child: Text(label, style: TextStyle(color: fg, fontWeight: FontWeight.w600, fontSize: 12)),
    );
  }
}

class EmptyState extends StatelessWidget {
  final IconData icon;
  final String text;
  final Widget? action;
  const EmptyState({super.key, required this.icon, required this.text, this.action});
  @override
  Widget build(BuildContext context) => AppCard(
        padding: const EdgeInsets.symmetric(vertical: 28, horizontal: 18),
        child: Column(children: [
          Icon(icon, size: 44, color: AppTheme.primaryColor.withValues(alpha: .55)),
          const SizedBox(height: 10),
          Text(text, textAlign: TextAlign.center, style: const TextStyle(color: AppTheme.muted)),
          if (action != null) ...[const SizedBox(height: 14), action!],
        ]),
      );
}

class Notice extends StatelessWidget {
  final String text;
  final bool error;
  final bool warning;
  const Notice(this.text, {super.key, this.error = false, this.warning = false});
  @override
  Widget build(BuildContext context) {
    final (bg, fg, ic) = error
        ? (AppTheme.redBg, const Color(0xFF9A3A30), Icons.error_outline)
        : warning
            ? (const Color(0xFFF3E7CD), const Color(0xFF7D5A1E), Icons.warning_amber_rounded)
            : (AppTheme.infoBg, const Color(0xFF3E4A44), Icons.info_outline);
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(14)),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Icon(ic, color: fg, size: 20),
        const SizedBox(width: 10),
        Expanded(child: Text(text, style: TextStyle(color: fg, height: 1.5))),
      ]),
    );
  }
}

/// عدّاد تنازلي (مهلة الاستلام 30 دقيقة / مهلة التسليم 4 ساعات)
class Countdown extends StatefulWidget {
  final int seconds;
  final DateTime from;
  final TextStyle? style;
  final VoidCallback? onDone;
  const Countdown({super.key, required this.seconds, required this.from, this.style, this.onDone});
  @override
  State<Countdown> createState() => _CountdownState();
}

class _CountdownState extends State<Countdown> {
  Timer? t;
  bool fired = false;
  @override
  void initState() {
    super.initState();
    t = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;
      setState(() {});
      if (_left == 0 && !fired) {
        fired = true;
        widget.onDone?.call();
      }
    });
  }

  int get _left => (widget.seconds - DateTime.now().difference(widget.from).inSeconds).clamp(0, 1 << 31);

  @override
  void dispose() {
    t?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = _left, h = l ~/ 3600, m = (l % 3600) ~/ 60, s = l % 60;
    final txt = '${h > 0 ? '$h:' : ''}${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
    return Text(txt, textDirection: TextDirection.ltr, style: widget.style);
  }
}

String fmtDuration(int seconds) {
  final h = seconds ~/ 3600, m = (seconds % 3600) ~/ 60;
  return h > 0 ? '$h ساعة و $m دقيقة' : '$m دقيقة';
}

String fmtTime(String? dt) {
  if (dt == null || dt.isEmpty) return '—';
  final d = DateTime.tryParse(dt.replaceFirst(' ', 'T'));
  if (d == null) return dt;
  // اليوم = الساعة بس (حجز العمرة خلال ساعات)، أمس = «أمس» + الساعة، وغيره بالتاريخ
  final h = d.hour % 12 == 0 ? 12 : d.hour % 12;
  final clock = '${h.toString().padLeft(2, '0')}:${d.minute.toString().padLeft(2, '0')} ${d.hour < 12 ? 'ص' : 'م'}';
  final now = DateTime.now(), day = DateTime(d.year, d.month, d.day), today = DateTime(now.year, now.month, now.day);
  if (day == today) return clock;
  if (day == today.subtract(const Duration(days: 1))) return 'أمس $clock';
  return '${d.year}/${d.month.toString().padLeft(2, '0')}/${d.day.toString().padLeft(2, '0')} $clock';
}

/// يغلف أي شاشة تحتاج تحميل من السيرفر: تحميل · خطأ مع إعادة المحاولة · سحب للتحديث
class AsyncBody<T> extends StatelessWidget {
  final Future<T>? future;
  final Widget Function(T data) builder;
  final Future<void> Function() onRefresh;
  const AsyncBody({super.key, required this.future, required this.builder, required this.onRefresh});

  @override
  Widget build(BuildContext context) => FutureBuilder<T>(
        future: future,
        builder: (context, snap) {
          if (snap.connectionState != ConnectionState.done && !snap.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snap.hasError) {
            final msg = snap.error is ApiException ? (snap.error as ApiException).message : 'حدث خطأ غير متوقع';
            return ListView(padding: const EdgeInsets.all(16), children: [
              EmptyState(icon: Icons.wifi_off, text: msg, action: OutlinedButton(onPressed: onRefresh, child: const Text('إعادة المحاولة'))),
            ]);
          }
          return RefreshIndicator(onRefresh: onRefresh, child: builder(snap.data as T));
        },
      );
}

/// صورة المستخدم (المتطوع يتعرف عليه الحاج بالاسم والصورة). الصور محفوظة في website/assets/uploads
class Avatar extends StatelessWidget {
  final double size;
  final String? photoUrl;
  const Avatar({super.key, this.size = 48, this.photoUrl});
  @override
  Widget build(BuildContext context) {
    final url = (photoUrl == null || photoUrl!.isEmpty) ? null : AppConfig.apiBase.replaceFirst(RegExp(r'api/?$'), 'website/') + photoUrl!;
    return CircleAvatar(
      radius: size / 2,
      backgroundColor: AppTheme.primaryLight,
      foregroundImage: url == null ? null : NetworkImage(url),
      child: Icon(Icons.person, color: AppTheme.primaryColor, size: size * .55),
    );
  }
}

/// مراحل الحجز (نفس .stepper في الموقع): 1 بيانات الحجز · 2 تأكيد الحجز · 3 التذكرة
class BookingSteps extends StatelessWidget {
  final int current;
  const BookingSteps(this.current, {super.key});
  @override
  Widget build(BuildContext context) {
    const labels = ['بيانات الحجز', 'تأكيد الحجز', 'التذكرة'];
    Widget dot(int i) {
      final done = i < current, on = i == current;
      return Expanded(
        child: Column(children: [
          Container(
            width: 42,
            height: 42,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: done ? AppTheme.secondaryColor : AppTheme.backgroundColor,
              border: Border.all(color: done || on ? AppTheme.secondaryColor : AppTheme.line, width: 2),
            ),
            child: done
                ? const Icon(Icons.check, color: Colors.white, size: 20)
                : Text('${i + 1}', style: TextStyle(fontWeight: FontWeight.bold, color: on ? AppTheme.secondaryColor : AppTheme.muted)),
          ),
          const SizedBox(height: 6),
          Text(labels[i], style: TextStyle(fontSize: 12, color: on ? AppTheme.text : AppTheme.muted, fontWeight: on ? FontWeight.w600 : FontWeight.normal)),
        ]),
      );
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Stack(children: [
        Positioned(top: 20, left: 50, right: 50, child: Container(height: 2, color: AppTheme.line)),
        Row(children: [dot(0), dot(1), dot(2)]),
      ]),
    );
  }
}

/// اختيار احتياجات التواصل (إعاقة سمعية، صعوبة نطق، كفيف، ضعف نظر)
class AccessNeedsPicker extends StatelessWidget {
  final Set<String> value;
  final ValueChanged<Set<String>> onChanged;
  const AccessNeedsPicker({super.key, required this.value, required this.onChanged});
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('احتياجات التواصل (اختياري)', style: TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 6),
          Wrap(spacing: 8, runSpacing: 8, children: [
            for (final e in accessNeedsLabels.entries)
              FilterChip(
                label: Text(e.value),
                selected: value.contains(e.key),
                onSelected: (v) => onChanged(v ? {...value, e.key} : ({...value}..remove(e.key))),
              ),
          ]),
          const SizedBox(height: 4),
          const Text('نبلّغ المتطوع عشان يتواصل معك بالطريقة اللي تريحك.', style: TextStyle(color: AppTheme.muted, fontSize: 12)),
        ]),
      );
}


/// مراحل الرحلة مع المتطوع (مثل تطبيقات التوصيل) — نفس الموقع
class TripSteps extends StatelessWidget {
  final TripInfo trip;
  const TripSteps(this.trip, {super.key});
  @override
  Widget build(BuildContext context) {
    if (trip.stage == 'cancelled') return const Center(child: Text('أُلغيت الرحلة', style: TextStyle(color: AppTheme.red)));
    final steps = [
      (Icons.search, 'البحث عن متطوع', null),
      (Icons.how_to_reg, 'تم قبول طلبك', trip.acceptedAt),
      (Icons.directions_walk, trip.cartId != null ? '${tr('استلم العربة')} #${trip.cartId}' : 'استلم العربة', trip.cartAssignedAt),
      (Icons.handshake_outlined, 'وصل لك', trip.metAt),
      (Icons.flag_outlined, 'انتهت الرحلة', trip.endedAt),
    ];
    return Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      for (var i = 0; i < steps.length; i++)
        Expanded(
          child: Column(children: [
            CircleAvatar(
              radius: 18,
              backgroundColor: trip.step > i + 1 || trip.stage == 'closed' ? AppTheme.primaryColor : (trip.step == i + 1 ? AppTheme.secondaryColor : AppTheme.soft),
              child: Icon(steps[i].$1, size: 18, color: trip.step >= i + 1 || trip.stage == 'closed' ? Colors.white : AppTheme.muted),
            ),
            const SizedBox(height: 4),
            Text(steps[i].$2, textAlign: TextAlign.center, style: TextStyle(fontSize: 11, fontWeight: trip.step == i + 1 ? FontWeight.bold : FontWeight.normal)),
            if (steps[i].$3 != null) Text(steps[i].$3!.length >= 16 ? steps[i].$3!.substring(11, 16) : '', style: const TextStyle(fontSize: 10, color: AppTheme.muted)),
          ]),
        ),
    ]);
  }
}


/// مراحل تسليم العربة في مكان الحاج — نفس الموقع
class HandoverSteps extends StatelessWidget {
  final HandoverInfo h;
  const HandoverSteps(this.h, {super.key});
  @override
  Widget build(BuildContext context) {
    final done = h.stage == 'collected' || h.stage == 'left';
    String? t(String? v) => v != null && v.length >= 16 ? v.substring(11, 16) : null;
    final steps = [
      (Icons.search, 'نبحث عن متطوع', t(h.createdAt)),
      (Icons.directions_walk, 'المتطوع في الطريق', t(h.assignedAt)),
      (Icons.handshake_outlined, 'وصل المتطوع', t(h.arrivedAt)),
      (Icons.inventory_2_outlined, h.stage == 'left' ? 'تُركت عند النقطة' : 'تم استلام العربة', t(h.doneAt)),
    ];
    return Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      for (var i = 0; i < steps.length; i++)
        Expanded(
          child: Column(children: [
            CircleAvatar(
              radius: 18,
              backgroundColor: done || h.step > i + 1 ? AppTheme.primaryColor : (h.step == i + 1 ? AppTheme.secondaryColor : AppTheme.soft),
              child: Icon(steps[i].$1, size: 18, color: done || h.step >= i + 1 ? Colors.white : AppTheme.muted),
            ),
            const SizedBox(height: 4),
            Text(steps[i].$2, textAlign: TextAlign.center, style: TextStyle(fontSize: 11, fontWeight: h.step == i + 1 ? FontWeight.bold : FontWeight.normal)),
            if (steps[i].$3 != null) Text(steps[i].$3!, style: const TextStyle(fontSize: 10, color: AppTheme.muted)),
          ]),
        ),
    ]);
  }
}


/// مراحل توصيل العربة للحاج — نفس الموقع
class DeliverySteps extends StatelessWidget {
  final DeliveryLive d;
  const DeliverySteps(this.d, {super.key});
  @override
  Widget build(BuildContext context) {
    if (d.stage == 'cancelled') return const Center(child: Text('أُلغي الطلب', style: TextStyle(color: AppTheme.red)));
    final steps = [
      (Icons.search, 'البحث عن متطوع'),
      (Icons.how_to_reg, 'قبل المتطوع'),
      (Icons.directions_walk, 'استلم العربة وفي الطريق'),
      (Icons.location_on_outlined, 'وصل لمكانك'),
      (Icons.handshake_outlined, 'استلمت العربة'),
    ];
    final cur = d.step;
    return Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      for (var i = 0; i < steps.length; i++)
        Expanded(
          child: Column(children: [
            CircleAvatar(
              radius: 18,
              backgroundColor: cur > i ? AppTheme.primaryColor : (cur == i ? AppTheme.secondaryColor : AppTheme.soft),
              child: Icon(steps[i].$1, size: 18, color: cur >= i ? Colors.white : AppTheme.muted),
            ),
            const SizedBox(height: 4),
            Text(steps[i].$2, textAlign: TextAlign.center, style: TextStyle(fontSize: 11, fontWeight: cur == i ? FontWeight.bold : FontWeight.normal)),
          ]),
        ),
    ]);
  }
}


/// تاريخ الميلاد (YYYY-MM-DD) — نتحقق من العمر لأن الخدمة لكبار السن وذوي الاحتياجات الخاصة
class BirthDateField extends StatelessWidget {
  final String? value;
  final ValueChanged<String> onChanged;
  final bool required;
  const BirthDateField({super.key, required this.value, required this.onChanged, this.required = false});
  @override
  Widget build(BuildContext context) {
    final d = value == null ? null : DateTime.tryParse(value!);
    int? age;
    if (d != null) {
      final n = DateTime.now();
      age = n.year - d.year - ((n.month < d.month || (n.month == d.month && n.day < d.day)) ? 1 : 0);
    }
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: () async {
          final picked = await showDatePicker(
            context: context,
            initialDate: d ?? DateTime(1960, 1, 1),
            firstDate: DateTime(1900),
            lastDate: DateTime.now(),
            initialDatePickerMode: DatePickerMode.year,
          );
          if (picked != null) {
            onChanged('${picked.year.toString().padLeft(4, '0')}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}');
          }
        },
        child: InputDecorator(
          decoration: InputDecoration(labelText: required ? '${tr('تاريخ الميلاد')} *' : tr('تاريخ الميلاد'), prefixIcon: const Icon(Icons.cake_outlined)),
          child: Text(d == null ? 'اختر التاريخ' : '${value!}${age != null ? '  ($age ${tr('سنة')})' : ''}', textDirection: TextDirection.ltr),
        ),
      ),
    );
  }
}
