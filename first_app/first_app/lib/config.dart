/// إعدادات الاتصال بالسيرفر.
/// التطبيق والموقع يستخدمون نفس قاعدة البيانات عن طريق مجلد api/ في الموقع.
///
/// غيّر الرابط وقت البناء بدون تعديل الكود:
///   flutter run --dart-define=KH_API=https://your-domain.com/khotwat-hajj/api/
/// الافتراضي يناسب محاكي أندرويد مع XAMPP على نفس الجهاز (10.0.2.2 = localhost).
class AppConfig {
  static const String apiBase = String.fromEnvironment(
    'KH_API',
    defaultValue: 'http://10.0.2.2/khotwat-hajj/api/',
  );

  /// رقم الدعم والطوارئ (نفس الموقع)
  static const String supportEmail = 'support@khatwa-hajj.sa';
  static const String emergencyNumber = '911';
}
