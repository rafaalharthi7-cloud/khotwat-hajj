import 'dart:async';

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../api.dart';
import '../config.dart';
import '../theme.dart';

/// رسالة سريعة أسفل الشاشة (نجاح أو خطأ)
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

Future<void> callPhone(String phone) async {
  await launchUrl(Uri.parse('tel:${phone.replaceAll(' ', '')}'));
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
        decoration: InputDecoration(labelText: label, prefixIcon: icon == null ? null : Icon(icon)),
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
          color: color ?? Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: borderColor == null ? null : Border(right: BorderSide(color: borderColor!, width: 5)),
          boxShadow: const [BoxShadow(color: Color(0x120C5143), blurRadius: 14, offset: Offset(0, 2))],
        ),
        child: child,
      );
}

class SectionTitle extends StatelessWidget {
  final String text;
  final IconData? icon;
  final Color color;
  const SectionTitle(this.text, {super.key, this.icon, this.color = AppTheme.primaryDark});
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(top: 14, bottom: 10),
        child: Row(children: [
          if (icon != null) ...[Icon(icon, color: color == AppTheme.primaryDark ? AppTheme.primaryColor : color, size: 22), const SizedBox(width: 8)],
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
      'pending_pickup' || 'pending' => (AppTheme.goldLight, const Color(0xFF8A5A00)),
      'active' || 'approved' || 'available' => (AppTheme.primaryLight, AppTheme.primaryColor),
      'completed' => (const Color(0xFFE7F5EC), const Color(0xFF17683F)),
      'overdue' || 'lost' || 'rejected' || 'suspended' => (const Color(0xFFFBECEB), AppTheme.red),
      _ => (const Color(0xFFEEEEEA), const Color(0xFF737A76)),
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
        ? (const Color(0xFFFBECEB), const Color(0xFFA5302A), Icons.error_outline)
        : warning
            ? (AppTheme.goldLight, const Color(0xFF8A5A00), Icons.warning_amber_rounded)
            : (const Color(0xFFEAF3F7), const Color(0xFF1D5A75), Icons.info_outline);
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

/// عدّاد تنازلي (مهلة الاستلام 30 دقيقة / مهلة الإرجاع 6 ساعات)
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
  final h = d.hour % 12 == 0 ? 12 : d.hour % 12;
  return '${d.year}/${d.month.toString().padLeft(2, '0')}/${d.day.toString().padLeft(2, '0')} '
      '$h:${d.minute.toString().padLeft(2, '0')} ${d.hour < 12 ? 'ص' : 'م'}';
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
