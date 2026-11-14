import 'package:flutter/material.dart' as m;
import 'package:flutter/widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'i18n_app.dart';
import 'i18n_site.dart';

/// اللغة: عربي (الأساس) أو English — نفس فكرة الموقع:
/// كل الشاشات مكتوبة بالعربي، ولما يختار English نترجم النص وقت العرض من القاموس.
/// القيم اللي تنرسل للسيرفر ما تتغير، فكل شي يشتغل نفس العربي.
class L extends ChangeNotifier {
  L._();
  static final L I = L._();
  String lang = 'ar';
  bool get en => lang == 'en';

  Future<void> load() async {
    try {
      lang = (await SharedPreferences.getInstance()).getString('lang') ?? 'ar';
    } catch (_) {}
  }

  Future<void> toggle() => set(en ? 'ar' : 'en');

  Future<void> set(String l) async {
    lang = l == 'en' ? 'en' : 'ar';
    notifyListeners();
    try {
      (await SharedPreferences.getInstance()).setString('lang', lang);
    } catch (_) {}
  }
}

final _ar = RegExp(r'[؀-ۿ]');
final _num = RegExp(r'[0-9٠-٩]+(?:[.,:٫][0-9٠-٩]+)*');
final _quoted = RegExp(r'«([^«»]+)»');

String? _look(String s) => kEnApp[s] ?? kEnSite[s];

/// يترجم النص للإنجليزي لو اللغة English (ولو ما لقاه يرجعه زي ما هو)
String tr(String s) {
  if (!L.I.en || !_ar.hasMatch(s)) return s;
  return _tr(s);
}

String _tr(String s) {
  final core = s.trim();
  if (core.isEmpty) return s;
  final pre = s.substring(0, s.indexOf(core[0]));
  final post = s.substring(pre.length + core.length);
  String wrap(String t) => '$pre$t$post';

  final hit = _look(core);
  if (hit != null) return wrap(hit);

  // أرقام ونصوص بين «» → {0} و {q0}
  for (final quotes in [true, false]) {
    final qs = <String>[], nums = <String>[];
    var t = core;
    if (quotes) t = t.replaceAllMapped(_quoted, (x) { qs.add(x[1]!); return '«{q${qs.length - 1}}»'; });
    t = t.replaceAllMapped(_num, (x) { nums.add(x[0]!); return '{${nums.length - 1}}'; });
    if (qs.isEmpty && nums.isEmpty) continue;
    final h = _look(t);
    if (h != null) {
      var r = h.replaceAllMapped(RegExp(r'\{q(\d+)\}'), (x) => _tr(qs[int.parse(x[1]!)]));
      r = r.replaceAllMapped(RegExp(r'\{(\d+)\}'), (x) => nums[int.parse(x[1]!)]);
      return wrap(r);
    }
  }
  // بداية ثابتة + اسم
  for (final e in kEnPrefixes.entries) {
    if (core.startsWith(e.key)) return wrap(e.value + _tr(core.substring(e.key.length)));
  }
  // جمل مركّبة: كل جزء لحاله
  for (final sep in const [' · ', ' — ', ' – ', ' | ', '\n', '، ', ': ', ' - ', '؟ ', '. ', ' / ']) {
    if (core.contains(sep)) {
      final parts = core.split(sep);
      final out = parts.map(_tr).toList();
      if (out.join() != parts.join()) return wrap(out.join(const {'، ': ', ', '؟ ': '? '}[sep] ?? sep));
    }
  }
  // علامة في الآخر
  final p = RegExp(r'^(.*?)(\s*)([.،:؟!*—]+)$').firstMatch(core);
  if (p != null && p[1]!.isNotEmpty) {
    final t = _tr(p[1]!);
    if (t != p[1]) return wrap(t + p[2]! + p[3]!.replaceAll('،', ',').replaceAll('؟', '?'));
  }
  // بين قوسين في الآخر: «نص (تفاصيل)»
  final b = RegExp(r'^(.*?) \((.+)\)$').firstMatch(core);
  if (b != null) {
    final a1 = _tr(b[1]!), a2 = _tr(b[2]!);
    if (a1 != b[1] || a2 != b[2]) return wrap('$a1 ($a2)');
  }
  return s;
}

/// يبلّغ كل النصوص لما تتغير اللغة (حتى الثابتة const) عشان تنعرض من جديد
class LangScope extends InheritedWidget {
  final String lang;
  const LangScope({super.key, required this.lang, required super.child});
  @override
  bool updateShouldNotify(LangScope old) => old.lang != lang;
}

/// زر تغيير اللغة: «EN» بالعربي و«ع» بالإنجليزي (نفس زر الموقع)
class LangToggleLabel extends StatelessWidget {
  const LangToggleLabel({super.key});
  @override
  Widget build(BuildContext context) {
    context.dependOnInheritedWidgetOfExactType<LangScope>();
    return m.Text(L.I.en ? 'ع' : 'EN');
  }
}

/// Text يترجم نفسه وقت العرض — يحل محل Text حق Flutter في كل الشاشات
/// (كل ملف يستورد material بدون Text، ويستورد هذا الملف)
class Text extends StatelessWidget {
  final String data;
  final m.TextStyle? style;
  final m.TextAlign? textAlign;
  final m.TextDirection? textDirection;
  final bool? softWrap;
  final m.TextOverflow? overflow;
  final int? maxLines;
  final String? semanticsLabel;
  const Text(this.data, {super.key, this.style, this.textAlign, this.textDirection, this.softWrap, this.overflow, this.maxLines, this.semanticsLabel});

  @override
  Widget build(BuildContext context) {
    context.dependOnInheritedWidgetOfExactType<LangScope>();
    return m.Text(tr(data),
      style: style, textAlign: textAlign, textDirection: textDirection, softWrap: softWrap, overflow: overflow, maxLines: maxLines, semanticsLabel: semanticsLabel == null ? null : tr(semanticsLabel!));
  }
}
