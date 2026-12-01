import 'package:flutter/foundation.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// سهولة الوصول: حجم الخط، الخط العريض، والقراءة بصوت.
/// تتحفظ في الجوال، وتنطبق على كل شاشات التطبيق (main.dart).
class AppA11y extends ChangeNotifier {
  AppA11y._();
  static final AppA11y I = AppA11y._();

  static const sizes = <double>[1.0, 1.2, 1.4];
  static const sizeLabels = ['عادي', 'كبير', 'كبير جدًا'];

  double textScale = 1.0;
  bool boldText = false;
  /// الكفيف: التطبيق يقرأ التذكرة لحاله كل ما تغيّرت حالتها
  bool autoSpeak = false;
  bool _manual = false; // الحاج غيّر الحجم بنفسه → ما نغيّره عنه
  final FlutterTts _tts = FlutterTts();
  String? _ttsLang; // اللغة المضبوطة حاليًا (ar-SA / en-US)
  List<String> _langs = const [];

  Future<void> load() async {
    try {
      final p = await SharedPreferences.getInstance();
      textScale = p.getDouble('a11y_scale') ?? 1.0;
      autoSpeak = p.getBool('a11y_speak') ?? false;
      _manual = p.containsKey('a11y_scale');
      boldText = p.getBool('a11y_bold') ?? false;
    } catch (_) {}
    _initTts(); // نجهّز الصوت من البداية عشان أول ضغطة «اقرأ» تطلع صوت على طول
  }

  Future<void> _initTts() async {
    try {
      await _tts.awaitSpeakCompletion(false);
      final l = await _tts.getLanguages;
      if (l is List) _langs = l.map((e) => e.toString()).toList();
      await _setLang('ar');
      await _tts.setSpeechRate(kIsWeb ? 0.9 : 0.45);
      await _tts.setVolume(1.0);
    } catch (e) {
      debugPrint('tts init: $e');
    }
  }

  /// يختار صوت عربي (أو إنجليزي) موجود في الجوال؛ لو ما فيه ar-SA ياخذ أي صوت عربي
  Future<void> _setLang(String base) async {
    final want = base == 'ar' ? 'ar-SA' : 'en-US';
    final pick = _langs.contains(want) ? want : _langs.firstWhere((x) => x.toLowerCase().startsWith(base), orElse: () => want);
    if (_ttsLang == pick) return;
    _ttsLang = pick;
    await _tts.setLanguage(pick);
  }

  /// يتكيّف مع احتياجات الحاج (من حسابه): ضعف النظر / كبير السن / الكفيف → خط أكبر، والكفيف → قراءة تلقائية
  void adaptTo(List<String> needs) {
    if (!_manual && needs.any((n) => n == 'low_vision' || n == 'elderly' || n == 'blind') && textScale < 1.2) textScale = 1.2;
    if (needs.contains('blind')) autoSpeak = true;
    notifyListeners();
  }

  Future<void> setAutoSpeak(bool v) async {
    autoSpeak = v;
    notifyListeners();
    try {
      (await SharedPreferences.getInstance()).setBool('a11y_speak', v);
    } catch (_) {}
  }

  Future<void> setScale(double v) async {
    _manual = true;
    textScale = v;
    notifyListeners();
    try {
      (await SharedPreferences.getInstance()).setDouble('a11y_scale', v);
    } catch (_) {}
  }

  Future<void> setBold(bool v) async {
    boldText = v;
    notifyListeners();
    try {
      (await SharedPreferences.getInstance()).setBool('a11y_bold', v);
    } catch (_) {}
  }

  /// يقرأ النص بصوت (للكفيف، أو لمن عنده صعوبة نطق يخلي الجوال يتكلم عنه)
  /// على الآيفون (سفاري) لازم النطق يبدأ مباشرة من ضغطة الزر، فما ننتظر شي قبل speak إلا لو تغيّرت اللغة
  Future<void> speak(String text) async {
    try {
      final base = RegExp(r'[\u0600-\u06FF]').hasMatch(text) ? 'ar' : 'en';
      if (_ttsLang == null || !_ttsLang!.toLowerCase().startsWith(base)) await _setLang(base);
      if (!kIsWeb) await _tts.stop();
      await _tts.speak(text);
    } catch (e) {
      debugPrint('tts: $e');
    }
  }

  Future<void> stop() async {
    try {
      await _tts.stop();
    } catch (_) {}
  }
}

/// احتياجات التواصل (نفس الموقع)
const accessNeedsLabels = {
  'deaf': 'إعاقة سمعية (لا يسمع)',
  'mute': 'صعوبة في النطق',
  'blind': 'كفيف',
  'low_vision': 'ضعف نظر',
  'elderly': 'كبير سن',
  'cognitive': 'صعوبة إدراك أو تذكّر',
};
