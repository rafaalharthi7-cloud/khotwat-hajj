<?php
// POST {zone_id, want_driver: bool, accept_terms: true, dropoff_type: zone|bus|hotel|other, dropoff_zone_id, dropoff_place}
// الحاج يحدد منطقة الاستلام ومكان التسليم، والنظام يختار العربة
require_once 'config.php';
api_require_post();
$u = api_auth('pilgrim');
$in = api_input();
if (empty($in['accept_terms'])) api_out(false, 'الرجاء الموافقة على الشروط والأحكام', [], 422);
[$ok, $msg, $b] = create_booking($u['user_id'], (int)($in['zone_id'] ?? 0), !empty($in['want_driver']), $in);
api_out($ok, $msg, ['booking' => $b, 'need_verify' => !$ok && verify_block_reason($u) !== null], $ok ? 200 : 409);
