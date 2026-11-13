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
  final FlutterTts _tts = FlutterTts();
  bool _ttsReady = false;

  Future<void> load() async {
    try {
      final p = await SharedPreferences.getInstance();
      textScale = p.getDouble('a11y_scale') ?? 1.0;
      boldText = p.getBool('a11y_bold') ?? false;
    } catch (_) {}
  }

  Future<void> setScale(double v) async {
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

  /// يقرأ النص بصوت (للكفيف، أو للأبكم يخلي الجوال يتكلم عنه)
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
  'deaf': 'أصم (ما يسمع)',
  'mute': 'أبكم (ما يتكلم)',
  'blind': 'كفيف',
  'low_vision': 'ضعف نظر'
};
