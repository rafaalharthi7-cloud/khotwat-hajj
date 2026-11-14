<?php
// موسم الحج (نفس campaign.php و hajj_volunteer.php و ops_hajj.php في الموقع)
// GET: لوحة الحملة / متطوع الحج / فريق العمل (?cart=رقم للبحث)
// POST {action}:
//   الحملة: request{zone_id, carts_count, pickup_date, return_date, note} · cancel{request_id} · assign{hc_id, pilgrim_name, pilgrim_phone, camp_no, pilgrim_note, volunteer_id}
//           check{hc_id, status: good|damaged|lost, note} · check_all · vol_approve{volunteer_id} · vol_reject{volunteer_id}
//           vol_add{full_name, email, phone, country_code, password, permit_no, permit_type, first_aid}
//           assign{hc_id, pilgrim_name, pilgrim_phone, camp_no, pilgrim_nationality, pilgrim_gender, pilgrim_age, pilgrim_condition, pilgrim_access[], pilgrim_note, volunteer_id}
//   متطوع الحج: check{hc_id, status, note}
//   الفريق: season{start, end} · campaign{campaign_id, status} · approve|reject|handover|return_all{request_id} · return_one{hc_id, condition} · replace{hc_id}
require_once 'config.php';
$u = api_auth('campaign', 'hajj_volunteer', ...STAFF_ROLES);
$staff = is_staff_role($u['role']);
if ($staff && !staff_can($u['role'], 'fleet')) api_out(false, 'ما عندك صلاحية.', [], 403);
$dash = function () use ($u, $staff) {
    if ($u['role'] === 'campaign') return campaign_dashboard(load_user($u['user_id']));
    if ($u['role'] === 'hajj_volunteer') return hajj_volunteer_dashboard(load_user($u['user_id']));
    $d = ops_hajj_dashboard();
    $d['points'] = array_map(function ($p) { return ['zone_id' => (int)$p['zone_id'], 'zone_name' => $p['zone_name'], 'available' => (int)$p['available'], 'capacity' => (int)$p['capacity']]; }, $d['points']);
    return $d;
};
if ($_SERVER['REQUEST_METHOD'] === 'GET') {
    $extra = [];
    if ($staff && isset($_GET['cart'])) $extra['found'] = hajj_find_cart((int)$_GET['cart']);
    api_out(true, '', array_merge(['dashboard' => $dash()], $extra));
}
api_require_post();
$in = api_input();
$a = $in['action'] ?? '';
$r = [false, 'إجراء غير صحيح.'];
if ($u['role'] === 'campaign') {
    switch ($a) {
        case 'request':     $r = hajj_request_create($u, $in); break;
        case 'cancel':      $r = hajj_request_cancel($u, (int)($in['request_id'] ?? 0)); break;
        case 'assign':      $r = hajj_assign($u, (int)($in['hc_id'] ?? 0), $in); break;
        case 'check':       $r = hajj_check($u, (int)($in['hc_id'] ?? 0), $in['status'] ?? '', $in['note'] ?? null); break;
        case 'check_all':   $r = hajj_check_all_good($u); break;
        case 'vol_approve': $r = campaign_set_volunteer($u, (int)($in['volunteer_id'] ?? 0), 'approved'); break;
        case 'vol_reject':  $r = campaign_set_volunteer($u, (int)($in['volunteer_id'] ?? 0), 'rejected'); break;
        case 'vol_add':     $r = campaign_add_volunteer($u, $in); break;
    }
} elseif ($u['role'] === 'hajj_volunteer') {
    if ($a === 'check') $r = hajj_check($u, (int)($in['hc_id'] ?? 0), $in['status'] ?? '', $in['note'] ?? null);
} else {
    switch ($a) {
        case 'season':     $r = set_hajj_season($u, trim($in['start'] ?? ''), trim($in['end'] ?? '')); break;
        case 'campaign':   $r = admin_set_campaign_status($u, (int)($in['campaign_id'] ?? 0), $in['status'] ?? ''); break;
        case 'approve':    $r = hajj_request_decide($u, (int)($in['request_id'] ?? 0), true); break;
        case 'reject':     $r = hajj_request_decide($u, (int)($in['request_id'] ?? 0), false); break;
        case 'handover':   $r = hajj_handover($u, (int)($in['request_id'] ?? 0)); break;
        case 'return_all': $r = hajj_return_request($u, (int)($in['request_id'] ?? 0)); break;
        case 'return_one': $r = hajj_return($u, (int)($in['hc_id'] ?? 0), $in['condition'] ?? 'good'); break;
        case 'replace':    $r = hajj_replace($u, (int)($in['hc_id'] ?? 0)); break;
    }
}
api_out($r[0], $r[1], ['dashboard' => $dash()]);
