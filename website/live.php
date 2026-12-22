<?php
// =====================================================================
// live.php — بيانات الخريطة الحية (JSON) بدون إعادة تحميل الصفحة
//   ?preview=1&lat=&lng=   قبل الحجز: أقرب نقطة فيها عربات + المتطوعين القريبين
//   ?booking=ID            الحاج أو المتطوع: مكان المتطوع، المسافة، الوقت المتوقع
//   ?ops=1                 فريق العمليات: الطلبات والمتطوعين والعربات المنتظرة
// =====================================================================
require_once 'includes/db_connect.php';
require_once 'includes/functions.php';
header('Content-Type: application/json; charset=utf-8');
header('Cache-Control: no-store');
function live_out($data) { echo json_encode($data, JSON_UNESCAPED_UNICODE); exit; }

try {
    if (isset($_GET['demo_map'])) {
        [$la, $ln, $demo] = demo_map_point($_GET['lat'] ?? null, $_GET['lng'] ?? null);
        live_out(['ok' => true, 'lat' => (float)$la, 'lng' => (float)$ln, 'demo' => $demo]);
    }
    if (isset($_GET['preview'])) {
        live_out(delivery_preview($_GET['lat'] ?? null, $_GET['lng'] ?? null) + ['ok' => true]);
    }
    $me = current_user();
    if (!$me) live_out(['ok' => false, 'msg' => 'سجّل دخولك.']);
    if (isset($_GET['ops'])) {
        if (!is_staff_role($me['role'])) live_out(['ok' => false]);
        live_out(['ok' => true] + ops_live_data($me));
    }
    run_housekeeping();
    $b = booking_detail((int)($_GET['booking'] ?? 0));
    if (!$b || !(booking_actor_ok($b, $me['user_id']) || (is_staff_role($me['role']) && staff_can_booking($me, $b)))) live_out(['ok' => false]);
    $l = booking_is_delivery($b) ? delivery_live($b) : null;
    if ($l && $me['role'] === 'pilgrim') unset($l['volunteer']['loc_age_sec']);
    live_out(['ok' => true, 'status' => $b['status'], 'live' => $l, 'stage_label' => $l ? delivery_stage_label($l['stage'], $b['service']) : null]);
} catch (Throwable $e) {
    kh_error_log('live.php: ' . $e->getMessage());
    live_out(['ok' => false]);
}
