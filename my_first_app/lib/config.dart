/// إعدادات الاتصال بالسيرفر.
/// التطبيق والموقع يستخدمون نفس قاعدة البيانات عن طريق مجلد api/ في الموقع.
///
/// غيّر الرابط وقت البناء بدون تعديل الكود:
///   flutter run --dart-define=KH_API=https://your-domain.com/khotwat-hajj/api/
/// الافتراضي: موقع خطوة حاج على AwardSpace (نفس قاعدة بيانات الموقع).
class AppConfig {
  static const String apiBase = String.fromEnvironment(
    'KH_API',
    defaultValue: 'http://khotwat-haj.atwebpages.com/api/', // موقع خطوة حاج على AwardSpace (نفس قاعدة بيانات الموقع)
  );

  /// رقم الدعم والطوارئ (نفس الموقع)
  static const String supportEmail = 'support@khatwa-hajj.sa';
  static const String emergencyNumber = '911';
}
