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
  bool _ttsReady = false;

  Future<void> load() async {
    try {
      final p = await SharedPreferences.getInstance();
      textScale = p.getDouble('a11y_scale') ?? 1.0;
      autoSpeak = p.getBool('a11y_speak') ?? false;
      _manual = p.containsKey('a11y_scale');
      boldText = p.getBool('a11y_bold') ?? false;
    } catch (_) {}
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
  Future<void> speak(String text) async {
    try {
      if (!_ttsReady) {
        await _tts.setLanguage('ar-SA');
        await _tts.setSpeechRate(0.45);
        _ttsReady = true;
      }
      await _tts.stop();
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
