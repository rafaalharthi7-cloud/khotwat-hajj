import 'api.dart';

/// موسم الحج: الخدمة لحملات الحج فقط (نفس api/hajj.php و campaign.php و hajj_volunteer.php و ops_hajj.php)
int _i(dynamic v) => v is int ? v : int.tryParse('${v ?? ''}') ?? 0;
int? _in(dynamic v) => v == null ? null : (v is int ? v : int.tryParse('$v'));
String _s(dynamic v) => v?.toString() ?? '';
String? _sn(dynamic v) => (v == null || '$v'.isEmpty) ? null : '$v';
bool _b(dynamic v) => v == true || v == 1 || v == '1';
List<Map<String, dynamic>> _list(dynamic v) => ((v as List?) ?? const []).map((e) => Map<String, dynamic>.from(e as Map)).toList();

const hajjCheckLabels = {'good': 'سليمة', 'damaged': 'فيها عطل', 'lost': 'مفقودة'};
const hajjRequestLabels = {
  'pending': 'بانتظار الاعتماد',
  'approved': 'معتمد، استلموا من النقطة',
  'handed': 'العربات معكم',
  'returned': 'تم الإرجاع',
  'rejected': 'مرفوض',
  'cancelled': 'ملغي',
};

class HajjSeason {
  final String? start, end;
  final bool active;
  HajjSeason.fromJson(Map<String, dynamic>? j)
      : start = _sn(j?['start']),
        end = _sn(j?['end']),
        active = _b(j?['active']);
}

/// عربة في عهدة الحملة: مع أي حاج ومع أي متطوع
class HajjCart {
  final int hcId, cartId, requestId, campaignId;
  final int? volunteerId;
  final String status;
  final String? campaignName, campaignPhone, pilgrimName, pilgrimPhone, campNo, pilgrimNote, volunteerName, volunteerPhone, zoneName, returnDate, lastCheckDate, lastCheckStatus;
  // بيانات الحاج المختصرة من الحملة
  final String? pilgrimNationality, pilgrimGender, pilgrimCondition, pilgrimAccessText;
  final int? pilgrimAge;
  final List<String> pilgrimAccess;
  final bool checkedToday, needsReplacement, volunteerFirstAid;
  HajjCart.fromJson(Map<String, dynamic> j)
      : hcId = _i(j['hc_id']),
        cartId = _i(j['cart_id']),
        requestId = _i(j['request_id']),
        campaignId = _i(j['campaign_id']),
        volunteerId = _in(j['volunteer_id']),
        status = _s(j['status']),
        campaignName = _sn(j['campaign_name']),
        campaignPhone = _sn(j['campaign_phone']),
        pilgrimName = _sn(j['pilgrim_name']),
        pilgrimPhone = _sn(j['pilgrim_phone']),
        campNo = _sn(j['camp_no']),
        pilgrimNote = _sn(j['pilgrim_note']),
        pilgrimNationality = _sn(j['pilgrim_nationality']),
        pilgrimGender = _sn(j['pilgrim_gender']),
        pilgrimCondition = _sn(j['pilgrim_condition']),
        pilgrimAccessText = _sn(j['pilgrim_access_text']),
        pilgrimAge = _in(j['pilgrim_age']),
        pilgrimAccess = ((j['pilgrim_access'] as List?) ?? const []).map((e) => '$e').toList(),
        volunteerFirstAid = _b(j['volunteer_first_aid']),
        volunteerName = _sn(j['volunteer_name']),
        volunteerPhone = _sn(j['volunteer_phone']),
        zoneName = _sn(j['zone_name']),
        returnDate = _sn(j['return_date']),
        lastCheckDate = _sn(j['last_check_date']),
        lastCheckStatus = _sn(j['last_check_status']),
        checkedToday = _b(j['checked_today']),
        needsReplacement = _b(j['needs_replacement']);
}

class HajjRequest {
  final int id, zoneId, cartsCount, activeCarts, pointAvailable;
  final String status, zoneName, pickupDate, returnDate;
  final String? campaignName, note;
  HajjRequest.fromJson(Map<String, dynamic> j)
      : id = _i(j['request_id']),
        zoneId = _i(j['zone_id']),
        cartsCount = _i(j['carts_count']),
        activeCarts = _i(j['active_carts']),
        pointAvailable = _i(j['point_available']),
        status = _s(j['status']),
        zoneName = _s(j['zone_name']),
        pickupDate = _s(j['pickup_date']),
        returnDate = _s(j['return_date']),
        campaignName = _sn(j['campaign_name']),
        note = _sn(j['note']);
}

class HajjPoint {
  final int id, available;
  final String name;
  HajjPoint.fromJson(Map<String, dynamic> j)
      : id = _i(j['zone_id']),
        available = _i(j['available']),
        name = _s(j['zone_name']);
}

class HajjVolunteerRow {
  final int id, carts;
  final String fullName, phone, permitNo, permitLabel, status;
  final String? email;
  final bool fromOutside, firstAid, addedByCampaign;
  HajjVolunteerRow.fromJson(Map<String, dynamic> j)
      : id = _i(j['volunteer_id']),
        carts = _i(j['carts']),
        fullName = _s(j['full_name']),
        phone = _s(j['phone']),
        permitNo = _s(j['permit_no']),
        permitLabel = _s(j['permit_label']),
        status = _s(j['status']),
        email = _sn(j['email']),
        fromOutside = _b(j['from_outside']),
        firstAid = _b(j['first_aid']),
        addedByCampaign = _b(j['added_by_campaign']);
}

class CampaignDashboard {
  final String campaignName, licenseNo;
  final HajjSeason season;
  final List<HajjPoint> points;
  final List<HajjCart> carts;
  final List<HajjRequest> requests;
  final List<HajjVolunteerRow> volunteers;
  final int uncheckedToday;
  CampaignDashboard.fromJson(Map<String, dynamic> j)
      : campaignName = _s((j['campaign'] as Map?)?['campaign_name']),
        licenseNo = _s((j['campaign'] as Map?)?['license_no']),
        season = HajjSeason.fromJson(j['season'] == null ? null : Map<String, dynamic>.from(j['season'])),
        points = _list(j['points']).map(HajjPoint.fromJson).toList(),
        carts = _list(j['carts']).map(HajjCart.fromJson).toList(),
        requests = _list(j['requests']).map(HajjRequest.fromJson).toList(),
        volunteers = _list(j['volunteers']).map(HajjVolunteerRow.fromJson).toList(),
        uncheckedToday = _i(j['unchecked_today']);
}

class HajjVolunteerDashboard {
  final String? campaignName, campaignContact, campaignPhone;
  final String permitNo, permitLabel;
  final List<HajjCart> carts;
  final int uncheckedToday;
  HajjVolunteerDashboard.fromJson(Map<String, dynamic> j)
      : campaignName = _sn((j['campaign'] as Map?)?['campaign_name']),
        campaignContact = _sn((j['campaign'] as Map?)?['contact']),
        campaignPhone = _sn((j['campaign'] as Map?)?['phone']),
        permitNo = _s(j['permit_no']),
        permitLabel = _s(j['permit_label']),
        carts = _list(j['carts']).map(HajjCart.fromJson).toList(),
        uncheckedToday = _i(j['unchecked_today']);
}

class HajjCampaignRow {
  final int id, carts, unchecked, volunteers;
  final String name, licenseNo, contact, phone, status;
  HajjCampaignRow.fromJson(Map<String, dynamic> j)
      : id = _i(j['campaign_id']),
        carts = _i(j['carts']),
        unchecked = _i(j['unchecked']),
        volunteers = _i(j['volunteers']),
        name = _s(j['campaign_name']),
        licenseNo = _s(j['license_no']),
        contact = _s(j['full_name']),
        phone = _s(j['phone']),
        status = _s(j['status']);
}

class OpsHajjDashboard {
  final HajjSeason season;
  final List<HajjPoint> points;
  final List<HajjCampaignRow> campaigns;
  final List<HajjRequest> requests;
  final List<HajjCart> issues;
  final int activeCarts;
  OpsHajjDashboard.fromJson(Map<String, dynamic> j)
      : season = HajjSeason.fromJson(j['season'] == null ? null : Map<String, dynamic>.from(j['season'])),
        points = _list(j['points']).map(HajjPoint.fromJson).toList(),
        campaigns = _list(j['campaigns']).map(HajjCampaignRow.fromJson).toList(),
        requests = _list(j['requests']).map(HajjRequest.fromJson).toList(),
        issues = _list(j['issues']).map(HajjCart.fromJson).toList(),
        activeCarts = _i(j['active_carts']);
}

extension HajjApi on Api {
  Future<Map<String, dynamic>> hajjDashboard({int? cart}) async => await get(cart == null ? 'hajj.php' : 'hajj.php?cart=$cart');
  Future<ApiResult> hajjAction(String action, [Map<String, dynamic> extra = const {}]) => send('hajj.php', {'action': action, ...extra});
}
