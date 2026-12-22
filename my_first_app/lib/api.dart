import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import 'a11y.dart';
import 'config.dart';
import 'i18n.dart';
import 'models.dart';

/// خطأ راجع من السيرفر برسالة عربية جاهزة للعرض
class ApiException implements Exception {
  final String message;
  final int status;
  final Map<String, dynamic> body;
  ApiException(this.message, [this.status = 0, this.body = const {}]);
  bool get unauthorized => status == 401;
  @override
  String toString() => message;
}

/// نتيجة أي عملية: نجاح/فشل + رسالة + البيانات
class ApiResult {
  final bool ok;
  final String message;
  final Map<String, dynamic> data;
  ApiResult(this.ok, this.message, this.data);
}

/// الاتصال بواجهة الموقع (api/). نفس قواعد الموقع بالضبط لأنها نفس الكود على السيرفر.
class Api {
  Api._();
  static final Api I = Api._();
  static const _tokenKey = 'kh_token';

  String? _token;
  AppUser? user;

  /// يُستدعى عند انتهاء الجلسة (401) عشان التطبيق يرجع لشاشة الدخول
  void Function()? onSessionExpired;

  bool get loggedIn => _token != null && user != null;

  Future<void> loadSession() async {
    final prefs = await SharedPreferences.getInstance();
    _token = prefs.getString(_tokenKey);
    if (_token == null) return;
    try {
      final r = await get('me.php');
      user = AppUser.fromJson(r['user']);
      AppA11y.I.adaptTo(user!.accessNeeds);
    } on ApiException catch (e) {
      if (e.unauthorized) await _clear();
      rethrow;
    }
  }

  Future<void> _saveSession(String token, Map<String, dynamic> u) async {
    _token = token;
    user = AppUser.fromJson(u);
    AppA11y.I.adaptTo(user!.accessNeeds);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_tokenKey, token);
  }

  Future<void> _clear() async {
    _token = null;
    user = null;
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_tokenKey);
  }

  // ---------------- HTTP ----------------
  Map<String, String> get _headers => {
        'Content-Type': 'application/json',
        'X-Lang': L.I.lang, // السيرفر يرد بالإنجليزي لو اختار English
        'Accept': 'application/json',
        if (_token != null) 'Authorization': 'Bearer $_token',
        // بعض الاستضافات (مثل AwardSpace) تشيل Authorization، فنرسل الرمز كمان في هيدر ثاني
        'X-Auth-Token': ?_token,
      };

  Future<Map<String, dynamic>> get(String path) async {
    return _handle(() => http.get(Uri.parse(AppConfig.apiBase + path), headers: _headers));
  }

  Future<Map<String, dynamic>> post(String path, Map<String, dynamic> body) async {
    return _handle(() => http.post(Uri.parse(AppConfig.apiBase + path), headers: _headers, body: jsonEncode(body)));
  }

  /// مثل post لكن ما يرمي خطأ لو success=false (للعمليات اللي نعرض رسالتها)
  Future<ApiResult> send(String path, Map<String, dynamic> body) async {
    try {
      final r = await post(path, body);
      return ApiResult(true, r['message'] ?? '', r);
    } on ApiException catch (e) {
      if (e.unauthorized) rethrow;
      return ApiResult(false, e.message, e.body);
    }
  }

  Future<Map<String, dynamic>> _handle(Future<http.Response> Function() request) async {
    http.Response res;
    try {
      res = await request().timeout(const Duration(seconds: 20));
    } on TimeoutException {
      throw ApiException('السيرفر ما رد، تأكد من الاتصال بالإنترنت.');
    } catch (_) {
      throw ApiException('تعذّر الاتصال بالسيرفر، تأكد من الإنترنت.');
    }
    Map<String, dynamic> body;
    try {
      body = jsonDecode(utf8.decode(res.bodyBytes)) as Map<String, dynamic>;
    } catch (_) {
      throw ApiException('رد غير متوقع من السيرفر (${res.statusCode}).', res.statusCode);
    }
    if (res.statusCode == 401 && _token != null) {
      await _clear();
      onSessionExpired?.call();
    }
    if (body['success'] != true) {
      throw ApiException((body['message'] as String?)?.isNotEmpty == true ? body['message'] : 'حدث خطأ', res.statusCode, body);
    }
    return body;
  }

  // ---------------- الحساب ----------------
  /// type: pilgrim (حاج) | driver (متطوع دفّاع) | staff (فريق خطوة حاج)
  Future<AppUser> login(String email, String password, {required String type}) async {
    final r = await post('auth_login.php', {'email': email.trim(), 'password': password, 'type': type});
    await _saveSession(r['token'], r['user']);
    return user!;
  }

  /// يرجّع true لو الحساب صار جاهز (حاج)، false لو بانتظار اعتماد الإدارة (متطوع)
  Future<ApiResult> register(Map<String, dynamic> data) async {
    final r = await post('auth_register.php', data);
    if (r['token'] != null) await _saveSession(r['token'], r['user']);
    return ApiResult(true, r['message'] ?? '', r);
  }

  Future<ApiResult> updateProfile(Map<String, dynamic> data) async {
    final r = await send('me.php', {'action': 'update', ...data});
    if (r.ok && r.data['user'] != null) user = AppUser.fromJson(r.data['user']);
    return r;
  }

  // ---------------- جهات اتصال الطوارئ (للحاج) ----------------
  Future<List<EmergencyContact>> emergencyContacts() async {
    final r = await get('me.php');
    return ((r['emergency_contacts'] as List?) ?? const []).map((e) => EmergencyContact.fromJson(Map<String, dynamic>.from(e))).toList();
  }

  Future<ApiResult> addEmergencyContact(Map<String, dynamic> data) => send('me.php', {'action': 'emergency_add', ...data});

  Future<ApiResult> deleteEmergencyContact(int id) => send('me.php', {'action': 'emergency_delete', 'contact_id': id});

  Future<ApiResult> changePassword(String current, String next) =>
      send('me.php', {'action': 'password', 'current_password': current, 'new_password': next});

  Future<ApiResult> forgotPassword(String email) => send('forgot.php', {'email': email.trim()});

  Future<void> logout() async {
    try {
      await post('auth_logout.php', {});
    } catch (_) {}
    await _clear();
  }

  // ---------------- عام ----------------
  Future<AppInfo> info() async => AppInfo.fromJson(await get('info.php'));

  Future<List<Zone>> zones({double? lat, double? lng}) async {
    final q = lat != null ? 'get_zones.php?lat=$lat&lng=$lng' : 'get_zones.php';
    final r = await get(q);
    return (r['zones'] as List).map((z) => Zone.fromJson(z)).toList();
  }

  Future<int> unread() async => ((await get('me.php'))['unread'] as num).toInt();

  Future<List<AppNotification>> notifications() async {
    final r = await get('notifications.php');
    return (r['notifications'] as List).map((n) => AppNotification.fromJson(n)).toList();
  }

  Future<void> markRead() async => post('notifications.php', {'action': 'read_all'});

  Future<ApiResult> support(String name, String email, String subject, String message) =>
      send('support.php', {'name': name, 'email': email, 'subject': subject, 'message': message});

  // ---------------- المساعد الصوتي (ذكاء اصطناعي) ----------------
  /// يرسل كلام الحاج (بعد تحويله لنص) أو تأكيد إجراء، ويرجع: reply, intent, action?, open?
  Future<Map<String, dynamic>> assistant({String? text, Map<String, dynamic>? confirm, double? lat, double? lng, String? step, Map<String, dynamic>? ctx}) =>
      post('assistant.php', {'text': ?text, 'confirm': ?confirm, 'lang': L.I.lang, 'lat': ?lat, 'lng': ?lng, 'step': ?step, 'ctx': ?ctx});

  // ---------------- الحاج ----------------
  /// dropoff: {dropoff_type: zone|bus|hotel|other, dropoff_zone_id, dropoff_place}
  /// loc: مكان الحاج (العربة تجيه). zoneId: نقطة التوزيع (احتياط لو ما فيه موقع)
  Future<ApiResult> createBooking(int zoneId, bool wantDriver, [Map<String, dynamic> dropoff = const {}, PickupLoc? loc]) =>
      send('create_booking.php', {
        'zone_id': zoneId,
        'want_driver': wantDriver,
        'accept_terms': true,
        ...dropoff,
        if (loc != null) ...{'lat': loc.lat, 'lng': loc.lng, 'place_note': loc.note},
      });

  /// الأماكن المعروفة داخل منطقة الخدمة (فنادق، محطات حافلات، أبواب الحرم)
  Future<List<Map<String, dynamic>>> deliveryPlaces() async =>
      List<Map<String, dynamic>>.from((await get('delivery.php?places=1'))['places'] as List);

  /// معاينة قبل الحجز: أقرب نقطة فيها عربات + المتطوعين القريبين. لو المكان خارج منطقة الخدمة يرجّع ok=false مع الرسالة
  Future<Map<String, dynamic>> deliveryPreview(double lat, double lng) async {
    try {
      return await get('delivery.php?lat=$lat&lng=$lng');
    } on ApiException catch (e) {
      return {'ok': false, 'msg': e.message};
    }
  }

  /// التتبع الحي لطلب التوصيل: المرحلة، المتطوع وموقعه، المسافة والوقت المتوقع
  Future<DeliveryLive?> deliveryLive(int bookingId) async {
    final r = await get('delivery.php?booking_id=$bookingId');
    return r['live'] == null ? null : DeliveryLive.fromJson(Map<String, dynamic>.from(r['live']), r['stage_label']?.toString() ?? '');
  }

  /// «أبي أسلّم العربة هنا»: يرسل موقع الحاج والمتطوعين القريبين يجون يستلمونها
  Future<ApiResult> handover(int bookingId, {double? lat, double? lng, String condition = 'good', String? note}) =>
      send('booking.php', {'booking_id': bookingId, 'action': 'handover', 'lat': lat, 'lng': lng, 'condition': condition, 'note': note});

  /// الحجز المفتوح (أو حجز معيّن)
  Future<(Booking?, bool)> booking([int? id]) async {
    final r = await get(id == null ? 'booking.php' : 'booking.php?id=$id');
    return (r['booking'] == null ? null : Booking.fromJson(r['booking']), r['rated'] == true);
  }

  Future<List<Booking>> history() async {
    final r = await get('bookings.php');
    return (r['bookings'] as List).map((b) => Booking.fromJson(b)).toList();
  }

  /// action: confirm_cart(code) | update_location(lat,lng,note) | pickup | return | handover | cancel | request_driver | rate
  Future<ApiResult> bookingAction(int bookingId, String action, [Map<String, dynamic> extra = const {}]) =>
      send('booking.php', {'booking_id': bookingId, 'action': action, ...extra});

  // ---------------- المتطوع ----------------
  Future<DriverDashboard> driverDashboard() async => DriverDashboard.fromJson((await get('driver.php'))['dashboard']);

  Future<ApiResult> driverAction(String action, [Map<String, dynamic> extra = const {}]) =>
      send('driver.php', {'action': action, ...extra});

  // ---------------- مركز العمليات ----------------
  Future<(OpsDashboard, List<Zone>)> opsDashboard() async {
    final r = await get('ops.php');
    return (OpsDashboard.fromJson(r['dashboard']), (r['zones'] as List).map((z) => Zone.fromJson(z)).toList());
  }

  Future<List<Volunteer>> volunteers() async =>
      ((await get('ops.php?view=volunteers'))['volunteers'] as List).map((v) => Volunteer.fromJson(v)).toList();

  Future<List<StaffMember>> staff() async =>
      ((await get('ops.php?view=staff'))['staff'] as List).map((v) => StaffMember.fromJson(v)).toList();

  Future<List<SupportMessage>> supportMessages() async =>
      ((await get('ops.php?view=support'))['messages'] as List).map((m) => SupportMessage.fromJson(m)).toList();

  /// توقع الطلب بالذكاء الاصطناعي (لوحة العمليات)
  Future<Map<String, dynamic>> forecast() async => Map<String, dynamic>.from((await get('ops.php?view=forecast'))['forecast']);

  Future<ApiResult> opsAction(String action, Map<String, dynamic> extra) => send('ops.php', {'action': action, ...extra});
}
