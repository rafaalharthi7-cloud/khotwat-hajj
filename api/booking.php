<?php
// GET ?id= (أو بدون id = الحجز المفتوح) → تفاصيل الحجز
// POST {booking_id, action: confirm_cart(code: QR العربة لما يوصل المتطوع)|update_location(lat,lng,note)|pickup|return|handover|sos|cancel|request_driver|rate, code, condition, note, lat, lng, stars, driver_stars, comment}
//   handover = «أبي أسلّم العربة هنا»: يرسل موقع الحاج والمتطوعين القريبين يستلمونها
require_once 'config.php';
$u = api_auth('pilgrim', 'driver');
if ($_SERVER['REQUEST_METHOD'] === 'GET') {
    if (!empty($_GET['id'])) $b = booking_detail((int)$_GET['id']);
    elseif ($u['role'] === 'driver') { $id = scalar("SELECT booking_id FROM BOOKING WHERE driver_id = ? AND status IN (" . OPEN_STATUSES . ") ORDER BY booking_id DESC LIMIT 1", 'i', [(int)$u['user_id']]); $b = $id ? booking_detail($id) : null; }
    else $b = open_booking_for_renter($u['user_id']);
    if ($b && !booking_actor_ok($b, $u['user_id'])) $b = null;
    // المتطوع بعد ما تخلص مهمته ما يشوف بيانات الحاج
    if ($b && $u['role'] === 'driver' && !volunteer_sees_pilgrim($b)) {
        if (empty($_GET['id'])) $b = null;
        else { $pub = booking_public($b, false); unset($pub['pilgrim_code']); $pub['renter_name'] = 'الحاج'; api_out(true, '', ['booking' => $pub, 'rated' => false]); }
    }
    $rated = $b ? (bool)row("SELECT 1 FROM RATING WHERE booking_id = ? AND user_id = ?", 'ii', [(int)$b['booking_id'], (int)$u['user_id']]) : false;
    api_out(true, '', ['booking' => $b ? booking_public($b, $u['role'] === 'driver') : null, 'rated' => $rated]);
}
api_require_post();
$in = api_input();
$id = (int)($in['booking_id'] ?? 0);
switch ($in['action'] ?? '') {
    case 'confirm_cart':   $r = pilgrim_confirm_cart($u['user_id'], $id, $in['code'] ?? ''); break;
    case 'update_location': $r = booking_update_location($u['user_id'], $id, $in['lat'] ?? null, $in['lng'] ?? null, $in['note'] ?? null); break;
    case 'pickup':         $r = confirm_pickup($u['user_id'], $id, $in['code'] ?? ''); break;
    case 'return':         $r = return_cart($u['user_id'], $id, $in['code'] ?? '', $in['condition'] ?? 'good', $in['note'] ?? null); break;
    case 'sos':            $r = booking_sos($u['user_id'], $id, $in['lat'] ?? null, $in['lng'] ?? null, $in['note'] ?? null); break;
    case 'handover':       $r = handover_here($u['user_id'], $id, $in['lat'] ?? null, $in['lng'] ?? null, $in['condition'] ?? 'good', $in['note'] ?? null); break;
    case 'handover_leave':   $r = handover_leave($u['user_id'], $id); break;
    case 'cancel':         $r = cancel_booking($u['user_id'], $id); break;
    case 'request_driver': $r = request_driver($u['user_id'], $id); break;
    case 'rate':           $r = rate_booking($u['user_id'], $id, $in['stars'] ?? 5, $in['comment'] ?? null, $in['driver_stars'] ?? null); break;
    default: api_out(false, 'إجراء غير صحيح.');
}
$b = booking_detail($id);
api_out($r[0], $r[1], ['booking' => $b && booking_actor_ok($b, $u['user_id']) ? booking_public($b, $u['role'] === 'driver') : null]);
