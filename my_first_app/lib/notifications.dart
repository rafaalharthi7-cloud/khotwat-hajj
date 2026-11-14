import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

/// تنبيهات الجوال (تطلع فوق الشاشة مع صوت واهتزاز)
/// تُستخدم للدفّاع: طلب مساعدة جديد، أو عربة بانتظار الاستلام في نقطة حافلات.
/// تشتغل والتطبيق مفتوح أو في الخلفية. لو التطبيق مقفل تمامًا تحتاج Firebase (لاحقًا).
class AppNotifications {
  AppNotifications._();
  static final AppNotifications I = AppNotifications._();

  final _plugin = FlutterLocalNotificationsPlugin();
  bool _ready = false;

  static const _channel = AndroidNotificationDetails(
    'khatwa_requests',
    'طلبات خطوة حاج',
    channelDescription: 'طلبات المساعدة والعربات اللي تنتظر الاستلام',
    importance: Importance.max,
    priority: Priority.high,
    playSound: true,
    enableVibration: true,
    category: AndroidNotificationCategory.message,
  );

  Future<void> init() async {
    if (_ready) return;
    try {
      await _plugin.initialize(
        settings: const InitializationSettings(
          android: AndroidInitializationSettings('@mipmap/ic_launcher'),
          iOS: DarwinInitializationSettings(),
        ),
      );
      _ready = true;
    } catch (e) {
      debugPrint('notifications init: $e');
    }
  }

  /// يطلب الإذن (أندرويد 13+ و iOS) — يُستدعى لما يفتح الدفّاع لوحته
  Future<void> requestPermission() async {
    await init();
    try {
      await _plugin.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()?.requestNotificationsPermission();
      await _plugin.resolvePlatformSpecificImplementation<IOSFlutterLocalNotificationsPlugin>()?.requestPermissions(alert: true, sound: true, badge: true);
    } catch (e) {
      debugPrint('notifications permission: $e');
    }
  }

  Future<void> show(int id, String title, String body) async {
    await init();
    if (!_ready) return;
    try {
      await _plugin.show(
        id: id,
        title: title,
        body: body,
        notificationDetails: const NotificationDetails(
          android: _channel,
          iOS: DarwinNotificationDetails(presentAlert: true, presentSound: true, presentBadge: true),
        ),
      );
    } catch (e) {
      debugPrint('notifications show: $e');
    }
  }
}
