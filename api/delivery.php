<?php
// خدمة توصيل العربة للحاج:
//   GET ?lat&lng            → معاينة: أقرب نقطة فيها عربات + عدد المتطوعين القريبين (أو رسالة لو خارج منطقة الخدمة)
//   GET ?booking_id=ID      → التتبع الحي: مرحلة الطلب، المتطوع وموقعه، المسافة والوقت المتوقع
//   GET ?places=1           → الأماكن المعروفة (فنادق، محطات، أبواب) لاختيار المكان من قائمة
require_once 'config.php';
$u = api_auth();
if (!empty($_GET['places'])) {
    $pl = rows("SELECT zone_id AS id, zone_name AS name, zone_type AS type, lat, lng FROM `ZONE` WHERE zone_type IN ('hotel','bus','gate') AND lat IS NOT NULL AND status <> 'closed' ORDER BY FIELD(zone_type,'hotel','bus','gate'), zone_name");
    $pl = array_values(array_filter($pl, function ($p) { return in_service_area((float)$p['lat'], (float)$p['lng']); }));
    api_out(true, '', ['places' => $pl, 'center' => ['lat' => MAKKAH_LAT, 'lng' => MAKKAH_LNG], 'radius_m' => SERVICE_RADIUS_M]);
}
if (!empty($_GET['booking_id'])) {
    $b = booking_detail((int)$_GET['booking_id']);
    if (!$b || !(booking_actor_ok($b, $u['user_id']) || is_staff_role($u['role']))) api_out(false, 'الحجز غير موجود.', [], 404);
    $live = delivery_live($b);
    api_out(true, '', ['status' => $b['status'], 'live' => $live, 'stage_label' => delivery_stage_label($live['stage'])]);
}
$lat = $_GET['lat'] ?? null; $lng = $_GET['lng'] ?? null;
if (!valid_point($lat, $lng)) api_out(false, 'حدد موقعك.', [], 422);
$p = delivery_preview((float)$lat, (float)$lng);
api_out($p['ok'] ?? true, $p['msg'] ?? '', $p, ($p['ok'] ?? true) ? 200 : 422);
