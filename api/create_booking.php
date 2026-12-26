<?php
// POST {lat, lng, place_note (مكان الحاج — العربة تجيه) أو zone_id (للنسخ القديمة), want_driver: bool (دفّاع), accept_terms: true, dropoff_type: zone|bus|hotel|other, dropoff_zone_id, dropoff_place}
// الحاج يحدد منطقة الاستلام ومكان التسليم، والنظام يختار العربة
require_once 'config.php';
api_require_post();
$u = api_auth('pilgrim');
$in = api_input();
if (empty($in['accept_terms'])) api_out(false, 'الرجاء الموافقة على الشروط والأحكام', [], 422);
$loc = isset($in['lat'], $in['lng']) && $in['lat'] !== '' ? ['lat' => (float)$in['lat'], 'lng' => (float)$in['lng'], 'note' => $in['place_note'] ?? ''] : null;
[$ok, $msg, $b] = create_booking($u['user_id'], (int)($in['zone_id'] ?? 0), !empty($in['want_driver']), $in, $loc);
api_out($ok, $msg, ['booking' => $b], $ok ? 200 : 409);
