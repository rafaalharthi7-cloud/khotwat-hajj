<?php
// المتطوع: GET لوحة المتطوع · POST {action: online(zone_id)|offline|accept(request_id)|reject(request_id)}
require_once 'config.php';
$u = api_auth('driver');
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $in = api_input();
    switch ($in['action'] ?? '') {
        case 'online':  $r = driver_set_online($u['user_id'], true, (int)($in['zone_id'] ?? 0)); break;
        case 'offline': $r = driver_set_online($u['user_id'], false); break;
        case 'accept':  $r = driver_respond($u['user_id'], (int)($in['request_id'] ?? 0), true); break;
        case 'reject':  $r = driver_respond($u['user_id'], (int)($in['request_id'] ?? 0), false); break;
        default: api_out(false, 'إجراء غير صحيح.');
    }
    api_out($r[0], $r[1], ['dashboard' => driver_dashboard($u['user_id'])]);
}
api_out(true, '', ['dashboard' => driver_dashboard($u['user_id'])]);
