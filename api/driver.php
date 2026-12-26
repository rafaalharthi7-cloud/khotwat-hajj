<?php
// المتطوع: GET لوحة المتطوع (فيها stats: ساعات التطوع) · POST {action: online(zone_id, hours 1-4)|offline|extend(hours)|goal(hours)
//   | trip_arrive: «وصلت للحاج» · trip_release: اعتذار عن مهمة التوصيل قبل أخذ العربة|accept(request_id)|reject(request_id)
//   | trip_cart(code: QR العربة)|trip_meet(code: رمز الحاج)|trip_end(lat,lng) — مراحل الرحلة
//   | location(lat,lng): موقع المتطوع الحي · collect_arrive(collection_id): «وصلت»
//   | collect_accept(collection_id)|collect_release(collection_id)|collect_finish(collection_id, code?)} — استلام العربات اللي سلّمها الحجاج في أماكنهم (code اختياري)
require_once 'config.php';
$u = api_auth('driver');
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $in = api_input();
    switch ($in['action'] ?? '') {
        case 'online':  $r = driver_set_online($u['user_id'], true, (int)($in['zone_id'] ?? 0), (int)($in['hours'] ?? 2)); break;
        case 'extend':  $r = shift_extend($u['user_id'], (int)($in['hours'] ?? 1)); break;
        case 'goal':    $r = set_daily_goal($u['user_id'], $in['hours'] ?? 0); break;
        case 'trip_arrive':  $r = trip_arrive($u['user_id']); break;
        case 'trip_release': $r = trip_release($u['user_id']); break;
        case 'offline': $r = driver_set_online($u['user_id'], false); break;
        case 'accept':  $r = driver_respond($u['user_id'], (int)($in['request_id'] ?? 0), true); break;
        case 'reject':  $r = driver_respond($u['user_id'], (int)($in['request_id'] ?? 0), false); break;
        case 'collect_accept':  $r = collection_accept($u['user_id'], (int)($in['collection_id'] ?? 0)); break;
        case 'collect_release': $r = collection_release($u['user_id'], (int)($in['collection_id'] ?? 0)); break;
        // إسناد الرحلة: المتطوع يمسح QR العربة، ثم رمز الحاج، ثم ينهي الرحلة
        case 'trip_cart': $r = trip_scan_cart($u['user_id'], $in['code'] ?? ''); break;
        case 'trip_meet': $r = trip_meet($u['user_id'], $in['code'] ?? ''); break;
        case 'trip_end':  $r = trip_end($u['user_id'], $in['lat'] ?? null, $in['lng'] ?? null); break;
        case 'location':       $r = driver_update_location($u['user_id'], $in['lat'] ?? null, $in['lng'] ?? null); break;
        case 'collect_arrive': $r = collection_arrive($u['user_id'], (int)($in['collection_id'] ?? 0)); break;
        case 'collect_finish':  $r = collection_finish($u['user_id'], (int)($in['collection_id'] ?? 0), $in['code'] ?? ''); break;
        default: api_out(false, 'إجراء غير صحيح.');
    }
    api_out($r[0], $r[1], ['dashboard' => driver_dashboard($u['user_id'])]);
}
api_out(true, '', ['dashboard' => driver_dashboard($u['user_id'])]);
