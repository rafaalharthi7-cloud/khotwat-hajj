// نماذج البيانات — نفس الحقول اللي يرجّعها api/ (booking_public, zone_public, user_public في core.php)

int _i(dynamic v) => v == null ? 0 : (v is num ? v.toInt() : int.tryParse(v.toString()) ?? 0);
int? _in(dynamic v) => v == null ? null : _i(v);
double? _d(dynamic v) => v == null ? null : (v is num ? v.toDouble() : double.tryParse(v.toString()));
bool _b(dynamic v) => v == true || v == 1 || v == '1';
String _s(dynamic v) => v?.toString() ?? '';
String? _sn(dynamic v) => v?.toString();

/// الأدوار: pilgrim (حاج) · driver (متطوع دفّاع) · admin (مدير النظام) · supervisor (مشرف منطقة)
class AppUser {
  final int id;
  final String fullName, email, fullPhone, role, roleLabel;
  /// تاريخ الميلاد (YYYY-MM-DD) والعمر: الخدمة لكبار السن وذوي الاحتياجات الخاصة
  final String? birthDate;
  final int? age;
  final String? nationality, gender, countryCode, phone, conditionType, conditionNote, conditionText, bloodType, photoUrl, staffZoneName, jobTitle, driverStatus, nationalId, organization;
  final List<String> permissions;
  /// حملة حج / متطوع حج
  final String? campaignName, licenseNo, permitNo;
  /// احتياجات التواصل: deaf | mute | blind | low_vision
  final List<String> accessNeeds;
  final String? accessText;
  final bool hasCondition, isOnline, signLanguage, firstAid;
  final int? staffZoneId, currentZoneId;

  AppUser.fromJson(Map<String, dynamic> j)
      : id = _i(j['user_id']),
        fullName = _s(j['full_name']),
        email = _s(j['email']),
        fullPhone = _s(j['full_phone']),
        role = _s(j['role']),
        roleLabel = _s(j['role_label']),
        nationality = _sn(j['nationality']),
        birthDate = _sn(j['birth_date']),
        age = _in(j['age']),
        gender = _sn(j['gender']),
        countryCode = _sn(j['country_code']),
        phone = _sn(j['phone']),
        conditionType = _sn(j['condition_type']),
        conditionNote = _sn(j['condition_note']),
        conditionText = _sn(j['condition_text']),
        nationalId = _sn(j['national_id']),
        organization = _sn(j['organization_name']),
        permissions = ((j['permissions'] as List?) ?? const []).map((e) => e.toString()).toList(),
        accessNeeds = ((j['access_needs'] as List?) ?? const []).map((e) => e.toString()).toList(),
        accessText = _sn(j['access_text']),
        campaignName = _sn(j['campaign_name']),
        licenseNo = _sn(j['license_no']),
        permitNo = _sn(j['permit_no']),
        bloodType = _sn(j['blood_type']),
        photoUrl = _sn(j['photo_url']),
        staffZoneName = _sn(j['staff_zone_name']),
        jobTitle = _sn(j['job_title']),
        driverStatus = _sn(j['driver_status']),
        hasCondition = _b(j['has_condition']),
        isOnline = _b(j['is_online']),
        signLanguage = _b(j['sign_language']),
        firstAid = _b(j['first_aid']),
        staffZoneId = _in(j['staff_zone_id']),
        currentZoneId = _in(j['current_zone_id']);

  bool get isStaff => role == 'admin' || role == 'supervisor' || role == 'support';
  bool can(String perm) => permissions.contains(perm);
  String get firstName => fullName.split(' ').first;
}

class Zone {
  final int id, capacity, cartsTotal, cartsAvailable, cartsBooked, cartsMaintenance;
  final String name, type, status, blockReason;
  final double? lat, lng;
  final bool bookable;

  Zone.fromJson(Map<String, dynamic> j)
      : id = _i(j['zone_id']),
        name = _s(j['zone_name']),
        type = _s(j['zone_type']),
        status = _s(j['status']),
        lat = _d(j['lat']),
        lng = _d(j['lng']),
        capacity = _i(j['capacity']),
        cartsTotal = _i(j['carts_total']),
        cartsAvailable = _i(j['carts_available']),
        cartsBooked = _i(j['carts_booked']),
        cartsMaintenance = _i(j['carts_maintenance']),
        bookable = _b(j['bookable']),
        blockReason = _s(j['block_reason']);

  static const groupTitles = {'gate': 'أبواب الحرم', 'district': 'الأحياء القريبة', 'mashair': 'المشاعر المقدسة (الحج)', 'bus': 'نقاط الحافلات'};

  /// نقطة حافلات: للتسليم الذاتي فقط (ما ينحجز منها)
  bool get isBusPoint => type == 'bus';
  bool get isHotel => type == 'hotel'; // فندق حول الحرم: تسليم فقط
  /// نقطة استلام عربات حملات الحج (ما تنحجز فرديًا)
  bool get isHajjPoint => type == 'hajj';
}

/// جهة اتصال طوارئ للحاج (حتى 3) — تظهر للدفّاع المعيّن وفريق العمليات
class EmergencyContact {
  final int id;
  final String name, phone, countryCode, localPhone;
  final String? relation;
  EmergencyContact.fromJson(Map<String, dynamic> j)
      : id = _i(j['contact_id']),
        name = _s(j['contact_name']),
        phone = _s(j['phone']),
        countryCode = _s(j['country_code']),
        localPhone = _s(j['contact_phone']),
        relation = _sn(j['relation']);
  String get label => relation != null && relation!.isNotEmpty ? '$name ($relation)' : name;
}

class PersonInfo {
  final int id;
  final String fullName, phone;
  final String? email, nationality, conditionType, conditionText, bloodType, photoUrl;
  /// طريقة التواصل المناسبة (إعاقة سمعية، كفيف…) — تظهر للمتطوع والفريق
  final String? accessText;
  final bool hasCondition, signLanguage;
  final int? age;
  final List<EmergencyContact> emergencyContacts;
  bool get prefersText => (accessText ?? '').contains('إعاقة سمعية') || (accessText ?? '').contains('صعوبة في النطق');
  PersonInfo.fromJson(Map<String, dynamic> j)
      : id = _i(j['user_id']),
        age = _in(j['age']),
        emergencyContacts = ((j['emergency_contacts'] as List?) ?? const []).map((e) => EmergencyContact.fromJson(Map<String, dynamic>.from(e))).toList(),
        fullName = _s(j['full_name']),
        phone = _s(j['phone']),
        email = _sn(j['email']),
        nationality = _sn(j['nationality']),
        conditionType = _sn(j['condition_type']),
        conditionText = _sn(j['condition_text']),
        bloodType = _sn(j['blood_type']),
        photoUrl = _sn(j['photo_url']),
        accessText = _sn(j['access_text']),
        signLanguage = _b(j['sign_language']),
        hasCondition = _b(j['has_condition']);
}

/// الحالات: pending_pickup · active · overdue (لم تُسلَّم) · completed · cancelled · expired · lost
class Booking {
  final int id, cartId;
  final int? zoneId, pickupSecondsLeft, dueSecondsLeft, overdueMinutes;
  final String zoneName, status, statusLabel, driverStatus, driverStatusLabel, renterName;
  final String? createdAt, pickedUpAt, dueAt, endedAt, returnZoneName, returnCondition, returnMethod;
  /// مكان التسليم اللي اختاره الحاج وقت الحجز: zone | bus | hotel | other
  final String? dropoffType, dropoffPlace, dropoffLabel;
  final int? dropoffZoneId;
  final double? dropoffLat, dropoffLng;
  /// التسليم في المكان: المتطوع اللي جاي يستلم (الحاج ينتظر لين يأكد)
  final String? collectionStatus, collectionDriverName, collectionDriverPhone;
  /// مراحل التسليم في المكان: searching → on_way → arrived → collected (أو left بعد 15 دقيقة)
  final HandoverInfo? handover;
  final PersonInfo? driver, renter;
  /// إسناد الرحلة مع المتطوع (المتطوع + العربة + الحاج) ومرحلتها
  final TripInfo? trip;
  /// رمز الحاج: يطلع في تذكرته، والمتطوع يمسحه لما يوصل له (ما يوصل للمتطوع)
  final String? pilgrimCode;
  /// خدمة توصيل العربة للحاج: deliver (توصيل فقط) | push (مع دفّاع). null = حجز قديم (الحاج يستلم بنفسه)
  final String? service, pickupNote, deliveredAt;
  final double? pickupLat, pickupLng;
  /// التتبع الحي (المتطوع، المسافة، الوقت المتوقع) — يجي مع الحجز ويتحدث من delivery.php
  final DeliveryLive? delivery;
  final DateTime fetchedAt = DateTime.now();

  Booking.fromJson(Map<String, dynamic> j)
      : id = _i(j['booking_id']),
        cartId = _i(j['cart_id']),
        zoneId = _in(j['zone_id']),
        zoneName = _s(j['zone_name']),
        status = _s(j['status']),
        statusLabel = _s(j['status_label']),
        driverStatus = _s(j['driver_status']),
        driverStatusLabel = _s(j['driver_status_label']),
        renterName = _s(j['renter_name']),
        createdAt = _sn(j['created_at']),
        pickedUpAt = _sn(j['picked_up_at']),
        dueAt = _sn(j['due_at']),
        endedAt = _sn(j['ended_at']),
        pickupSecondsLeft = _in(j['pickup_seconds_left']),
        dueSecondsLeft = _in(j['due_seconds_left']),
        overdueMinutes = _in(j['overdue_minutes']),
        returnZoneName = _sn(j['return_zone_name']),
        returnCondition = _sn(j['return_condition']),
        returnMethod = _sn(j['return_method']),
        dropoffType = _sn(j['dropoff_type']),
        dropoffPlace = _sn(j['dropoff_place']),
        dropoffLabel = _sn(j['dropoff_label']),
        dropoffZoneId = _in(j['dropoff_zone_id']),
        dropoffLat = _d(j['dropoff_lat']),
        dropoffLng = _d(j['dropoff_lng']),
        collectionStatus = _sn((j['collection'] as Map?)?['status']),
        collectionDriverName = _sn((j['collection'] as Map?)?['driver_name']),
        collectionDriverPhone = _sn((j['collection'] as Map?)?['driver_phone']),
        handover = (j['collection'] as Map?)?['stage'] == null ? null : HandoverInfo.fromJson(Map<String, dynamic>.from(j['collection'])),
        driver = j['driver'] == null ? null : PersonInfo.fromJson(j['driver']),
        renter = j['renter'] == null ? null : PersonInfo.fromJson(j['renter']),
        trip = j['trip'] == null ? null : TripInfo.fromJson(Map<String, dynamic>.from(j['trip'])),
        pilgrimCode = _sn(j['pilgrim_code']),
        service = _sn(j['service']),
        pickupNote = _sn(j['pickup_note']),
        deliveredAt = _sn(j['delivered_at']),
        pickupLat = _d(j['pickup_lat']),
        pickupLng = _d(j['pickup_lng']),
        delivery = j['delivery'] is Map ? DeliveryLive.fromJson(Map<String, dynamic>.from(j['delivery']), '') : null;

  /// العربة تجي للحاج (النظام الجديد)
  bool get isDelivery => service != null && service!.isNotEmpty;
  bool get hasPusher => isDelivery ? service == 'push' : driverStatus == 'assigned';
  /// المتطوع في طريقه بالعربة (قبل ما يستلمها الحاج)
  bool get deliveryOn => isDelivery && status == 'pending_pickup';

  /// رحلة مع متطوع شغّالة: المتطوع هو اللي يمسح ويسلّم
  bool get tripOn => trip != null && trip!.stage != 'cancelled' && trip!.stage != 'closed' && trip!.stage != 'searching' && trip!.stage != 'delivered';

  bool get isOpen => status == 'pending_pickup' || status == 'active' || status == 'overdue';
}

/// مكان الحاج وقت الحجز
class PickupLoc {
  final double lat, lng;
  final String note;
  const PickupLoc(this.lat, this.lng, this.note);
}

const _stageLabels = {
  'searching': 'نبحث لك عن متطوع',
  'accepted': 'المتطوع رايح ياخذ العربة',
  'cart_assigned': 'المتطوع استلم العربة وجايك',
  'arrived': 'المتطوع عندك',
  'delivered': 'استلمت العربة',
  'met': 'استلمت العربة والمتطوع معك',
  'cancelled': 'أُلغي الطلب',
};

/// التتبع الحي لطلب التوصيل
/// stage: searching → accepted → cart_assigned → arrived → delivered
class DeliveryLive {
  final String stage, stageLabel;
  final String? service;
  final int cartId, phase;
  final int? distanceM, etaMin, searchSecondsLeft;
  final double? pilgrimLat, pilgrimLng, depotLat, depotLng, volLat, volLng;
  final String? pilgrimNote, depotName, volName, volPhone, volOrg;
  final double? volRating;
  final int volTasks;
  final bool volSignLanguage, volFirstAid;
  final int nearbyCount;
  DeliveryLive.fromJson(Map<String, dynamic> j, String label)
      : stage = _s(j['stage']),
        stageLabel = label.isNotEmpty ? label : (_sn(j['stage_label']) ?? _stageLabels[_s(j['stage'])] ?? _s(j['stage'])),
        service = _sn(j['service']),
        cartId = _i(j['cart_id']),
        phase = _i(j['phase']),
        distanceM = _in(j['distance_m']),
        etaMin = _in(j['eta_min']),
        searchSecondsLeft = _in(j['search_seconds_left']),
        pilgrimLat = _d((j['pilgrim'] as Map?)?['lat']),
        pilgrimLng = _d((j['pilgrim'] as Map?)?['lng']),
        pilgrimNote = _sn((j['pilgrim'] as Map?)?['note']),
        depotName = _sn((j['depot'] as Map?)?['name']),
        depotLat = _d((j['depot'] as Map?)?['lat']),
        depotLng = _d((j['depot'] as Map?)?['lng']),
        volName = _sn((j['volunteer'] as Map?)?['name']),
        volPhone = _sn((j['volunteer'] as Map?)?['phone']),
        volOrg = _sn((j['volunteer'] as Map?)?['organization']),
        volRating = _d((j['volunteer'] as Map?)?['rating']),
        volTasks = _i((j['volunteer'] as Map?)?['tasks']),
        volSignLanguage = _b((j['volunteer'] as Map?)?['sign_language']),
        volFirstAid = _b((j['volunteer'] as Map?)?['first_aid']),
        volLat = _d((j['volunteer'] as Map?)?['lat']),
        volLng = _d((j['volunteer'] as Map?)?['lng']),
        nearbyCount = ((j['nearby'] as List?) ?? const []).length;
  bool get hasVolunteer => volName != null;
  String? get distanceText => distanceM == null ? null : (distanceM! < 1000 ? '$distanceM م' : '${(distanceM! / 1000).toStringAsFixed(1)} كم');
  /// رقم الخطوة (0..4) لشريط المراحل
  int get step => const {'searching': 0, 'accepted': 1, 'cart_assigned': 2, 'arrived': 3, 'delivered': 4, 'met': 4}[stage] ?? 0;
}

class HandoverInfo {
  final String stage, stageLabel;
  final int step, leaveInSeconds, maxWaitMin;
  final int? etaMin;
  final bool canLeave;
  final String? place, createdAt, assignedAt, arrivedAt, doneAt;
  HandoverInfo.fromJson(Map<String, dynamic> j)
      : stage = _s(j['stage']),
        stageLabel = _s(j['stage_label']),
        step = _i(j['step']),
        leaveInSeconds = _i(j['leave_in_seconds']),
        maxWaitMin = _i(j['max_wait_min']),
        etaMin = _in(j['eta_min']),
        canLeave = _b(j['can_leave']),
        place = _sn(j['place']),
        createdAt = _sn(j['created_at']),
        assignedAt = _sn(j['assigned_at']),
        arrivedAt = _sn(j['arrived_at']),
        doneAt = _sn(j['done_at']);
}

/// مراحل الرحلة: accepted → cart_assigned → met → ended → closed (أو cancelled)
class TripInfo {
  final String stage, stageLabel;
  final int step;
  final int? cartId;
  final String? driverName, acceptedAt, cartAssignedAt, metAt, endedAt;
  TripInfo.fromJson(Map<String, dynamic> j)
      : stage = _s(j['stage']),
        stageLabel = _s(j['stage_label']),
        step = _i(j['step']),
        cartId = _in(j['cart_id']),
        driverName = _sn(j['driver_name']),
        acceptedAt = _sn(j['accepted_at']),
        cartAssignedAt = _sn(j['cart_assigned_at']),
        metAt = _sn(j['met_at']),
        endedAt = _sn(j['ended_at']);
}

class AppNotification {
  final int id;
  final int? bookingId;
  final String type, title, body, createdAt;
  final bool isRead;
  AppNotification.fromJson(Map<String, dynamic> j)
      : id = _i(j['notification_id']),
        bookingId = _in(j['booking_id']),
        type = _s(j['type']),
        title = _s(j['title']),
        body = _s(j['body']),
        createdAt = _s(j['created_at']),
        isRead = _b(j['is_read']);
}

class DriverOffer {
  final int requestId, bookingId, secondsLeft;
  final String zoneName, renterName;
  final String? conditionType, conditionText;
  final String? accessText;
  final bool hasCondition;
  /// طلب توصيل: deliver | push، ورقم العربة ووصف مكان الحاج والمسافة
  final String? service, pickupNote;
  final int? cartId, distanceM, routeM;
  DriverOffer.fromJson(Map<String, dynamic> j)
      : service = _sn(j['service']),
        pickupNote = _sn(j['pickup_note']),
        cartId = _in(j['cart_id']),
        distanceM = _in(j['distance_m']),
        routeM = _in(j['route_m']),
        requestId = _i(j['request_id']),
        bookingId = _i(j['booking_id']),
        secondsLeft = _i(j['seconds_left']),
        zoneName = _s(j['zone_name']),
        renterName = _s(j['renter_name']),
        conditionType = _sn(j['condition_type']),
        conditionText = _sn(j['condition_text']),
        accessText = _sn(j['access_text']),
        hasCondition = _b(j['has_condition']);
}

/// عربة سلّمها الحاج في مكانه (فندق، نقطة حافلات…) وتنتظر متطوع يستلمها
class CartCollection {
  final int id, cartId, minutesWaiting;
  final int? fromZoneId, distanceM;
  final String status, fromZoneName, cartCondition;
  final String? driverName, note, hotelName;
  /// اسم الحاج وجواله: للمتطوع اللي يستلم العربة (لو نسي شي فيها)
  final String? pilgrimName, pilgrimPhone;
  final double? lat, lng, hotelLat, hotelLng;
  final bool arrived;
  CartCollection.fromJson(Map<String, dynamic> j)
      : id = _i(j['collection_id']),
        pilgrimName = _sn(j['pilgrim_name']),
        pilgrimPhone = _sn(j['pilgrim_phone']),
        arrived = _b(j['arrived']),
        cartId = _i(j['cart_id']),
        fromZoneId = _in(j['from_zone_id']),
        distanceM = _in(j['distance_m']),
        note = _sn(j['note']),
        minutesWaiting = _i(j['minutes_waiting']),
        status = _s(j['status']),
        fromZoneName = _s(j['from_zone_name']),
        cartCondition = _s(j['cart_condition']),
        driverName = _sn(j['driver_name']),
        lat = _d(j['lat']),
        lng = _d(j['lng']),
        hotelName = _sn(j['hotel_name']), // احتياط: فندق الحاج
        hotelLat = _d(j['hotel_lat']),
        hotelLng = _d(j['hotel_lng']);
  bool get damaged => cartCondition == 'damaged';
  String? get distanceText => distanceM == null ? null : (distanceM! < 1000 ? '$distanceM م' : '${(distanceM! / 1000).toStringAsFixed(1)} كم');
}

class DriverDashboard {
  final bool isOnline;
  final int? currentZoneId;
  final List<DriverOffer> offers;
  final Booking? currentTask;
  final int completedCount;
  final double? rating;
  final List<CartCollection> collections;
  final CartCollection? currentCollection;
  /// ساعات التطوع والمناوبة
  final VolunteerStats? stats;
  DriverDashboard.fromJson(Map<String, dynamic> j)
      : stats = j['stats'] is Map ? VolunteerStats.fromJson(Map<String, dynamic>.from(j['stats'])) : null,
        collections = ((j['collections'] as List?) ?? const []).map((c) => CartCollection.fromJson(Map<String, dynamic>.from(c))).toList(),
        currentCollection = j['current_collection'] == null ? null : CartCollection.fromJson(Map<String, dynamic>.from(j['current_collection'])),
        isOnline = _b(j['is_online']),
        currentZoneId = _in(j['current_zone_id']),
        offers = (j['offers'] as List).map((o) => DriverOffer.fromJson(o)).toList(),
        currentTask = j['current_task'] == null ? null : Booking.fromJson(j['current_task']),
        completedCount = _i(j['completed_count']),
        rating = _d(j['rating']);
}

class VolunteerStats {
  final int todaySeconds, totalSeconds, tasks, tasksToday;
  final int? goalSeconds, goalPct, shiftSecondsLeft;
  final String? shiftEndAt;
  VolunteerStats.fromJson(Map<String, dynamic> j)
      : todaySeconds = _i(j['today_seconds']),
        totalSeconds = _i(j['total_seconds']),
        tasks = _i(j['tasks']),
        tasksToday = _i(j['tasks_today']),
        goalSeconds = _in(j['goal_seconds']),
        goalPct = _in(j['goal_pct']),
        shiftSecondsLeft = _in(j['shift_seconds_left']),
        shiftEndAt = _sn(j['shift_end_at']);
  static String hours(int sec) {
    final h = sec ~/ 3600, m = (sec % 3600) ~/ 60;
    if (h > 0 && m > 0) return '$h س $m د';
    return h > 0 ? '$h ساعة' : '$m دقيقة';
  }
}

class OpsDashboard {
  final String scope;
  final Map<String, int> carts;
  final List<Booking> overdue, active, pending;
  final List<Map<String, dynamic>> maintenance;
  final List<CartCollection> collections;
  final int onlineDrivers, pendingVolunteers, pendingStaff, newSupport;
  OpsDashboard.fromJson(Map<String, dynamic> j)
      : scope = _s(j['scope']),
        carts = (j['carts'] as Map).map((k, v) => MapEntry(k.toString(), _i(v))),
        overdue = (j['overdue'] as List).map((b) => Booking.fromJson(b)).toList(),
        active = (j['active'] as List).map((b) => Booking.fromJson(b)).toList(),
        pending = (j['pending'] as List).map((b) => Booking.fromJson(b)).toList(),
        maintenance = (j['maintenance'] as List).cast<Map<String, dynamic>>(),
        collections = ((j['collections'] as List?) ?? const []).map((c) => CartCollection.fromJson(Map<String, dynamic>.from(c))).toList(),
        onlineDrivers = _i(j['online_drivers']),
        pendingVolunteers = _i(j['pending_volunteers']),
        pendingStaff = _i(j['pending_staff']),
        newSupport = _i(j['new_support']);
}

class Volunteer {
  final int id, completedCount;
  final String fullName, email, fullPhone, status, statusLabel;
  final String? nationalId, nationality, organization, currentZone, photoUrl, createdAt;
  final bool isOnline;
  Volunteer.fromJson(Map<String, dynamic> j)
      : id = _i(j['user_id']),
        completedCount = _i(j['completed_count']),
        fullName = _s(j['full_name']),
        email = _s(j['email']),
        fullPhone = _s(j['full_phone']),
        status = _s(j['status']),
        statusLabel = _s(j['status_label']),
        nationalId = _sn(j['national_id']),
        nationality = _sn(j['nationality']),
        organization = _sn(j['organization_name']),
        currentZone = _sn(j['current_zone']),
        photoUrl = _sn(j['photo_url']),
        createdAt = _sn(j['created_at']),
        isOnline = _b(j['is_online']);
}

class StaffMember {
  final int id;
  final int? zoneId;
  final String fullName, email, role, status;
  final String? jobTitle, zoneName;
  StaffMember.fromJson(Map<String, dynamic> j)
      : id = _i(j['user_id']),
        fullName = _s(j['full_name']),
        email = _s(j['email']),
        role = _s(j['staff_role']),
        status = _s(j['status']).isEmpty ? 'approved' : _s(j['status']),
        zoneId = _in(j['zone_id']),
        jobTitle = _sn(j['job_title']),
        zoneName = _sn(j['zone_name']);
}

class AppInfo {
  final Map<String, int> stats;
  final int pickupTimeoutMin, returnDueHours;
  final List<(String, String)> faq;
  final List<String> nationalities, conditions, bloodTypes, countryCodes;
  AppInfo.fromJson(Map<String, dynamic> j)
      : stats = (j['stats'] as Map).map((k, v) => MapEntry(k.toString(), _i(v))),
        pickupTimeoutMin = _i(j['rules']['pickup_timeout_min']),
        returnDueHours = _i(j['rules']['return_due_hours']),
        faq = (j['faq'] as List).map((f) => (_s(f['q']), _s(f['a']))).toList(),
        nationalities = (j['nationalities'] as List).cast<String>(),
        conditions = (j['conditions'] as List).cast<String>(),
        bloodTypes = (j['blood_types'] as List).cast<String>(),
        countryCodes = (j['country_codes'] as List).cast<String>();

  /// نسخة محلية لو السيرفر ما رد: قوائم التسجيل (الجنسية، الحالة الصحية…) ما تكون فاضية أبداً
  AppInfo.fallback()
      : stats = const {},
        pickupTimeoutMin = 30,
        returnDueHours = 4,
        faq = const [],
        nationalities = kNationalities,
        conditions = kConditions,
        bloodTypes = kBloodTypes,
        countryCodes = kCountryCodes;
}

const kNationalities = ['السعودية', 'سوريا', 'اليمن', 'مصر', 'الأردن', 'فلسطين', 'لبنان', 'العراق', 'الكويت', 'قطر', 'البحرين', 'الإمارات', 'عُمان', 'السودان', 'ليبيا', 'تونس', 'الجزائر', 'المغرب', 'موريتانيا', 'الصومال', 'جيبوتي', 'جزر القمر', 'باكستان', 'الهند', 'بنغلاديش', 'إندونيسيا', 'ماليزيا', 'تركيا', 'إيران', 'أفغانستان', 'نيجيريا', 'إثيوبيا', 'النيجر', 'السنغال', 'أوزبكستان', 'الفلبين', 'الصين', 'روسيا', 'بريطانيا', 'فرنسا', 'ألمانيا', 'الولايات المتحدة', 'كندا', 'أخرى'];
const kConditions = ['سكري', 'ضغط الدم', 'أمراض القلب', 'الربو / ضيق التنفس', 'أمراض الكلى', 'إعاقة حركية / صعوبة المشي', 'ضعف النظر', 'ألزهايمر / نسيان', 'أخرى'];
const kBloodTypes = ['A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-'];
const kCountryCodes = ['+966', '+971', '+965', '+974', '+973', '+968', '+967', '+20', '+962', '+963', '+961', '+964', '+249', '+212', '+213', '+216', '+90', '+92', '+91', '+880', '+62', '+60', '+234', '+98', '+44', '+1'];

class SupportMessage {
  final int id;
  final int? userId;
  final String name, message, status, createdAt;
  final String? email, subject, reply, replier;
  SupportMessage.fromJson(Map<String, dynamic> j)
      : id = _i(j['support_id']),
        userId = _in(j['user_id']),
        name = _s(j['name']),
        message = _s(j['message']),
        status = _s(j['status']),
        createdAt = _s(j['created_at']),
        email = _sn(j['email']),
        subject = _sn(j['subject']),
        reply = _sn(j['reply']),
        replier = _sn(j['replier']);
}

const roleLabels = {'admin': 'مدير النظام', 'supervisor': 'مشرف العربات', 'support': 'موظف الدعم'};
