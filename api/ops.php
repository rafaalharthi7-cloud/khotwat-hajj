<?php
// مركز العمليات (مدير النظام، مشرف العربات، موظف الدعم) — نفس صلاحيات الموقع (staff_can في core.php)
// GET ?view=dashboard|volunteers|staff|support|forecast (توقع الطلب بالذكاء الاصطناعي)
// POST {action: recovered|lost (booking_id, zone_id, condition, note)        — مدير/مشرف عربات
//               | maint_on|maint_off (cart_id, note)                      — مدير/مشرف عربات
//               | volunteer (driver_id, status)                           — المدير
//               | create_staff (full_name, email, password, staff_role, zone_id, job_title) — المدير
//               | staff_update (staff_id, status, staff_role, zone_id)     — المدير
//               | support_reply (support_id, reply, close)                — دعم/مدير
//               | support_reset (email)                                   — دعم/مدير
//               | apply_forecast                                          — مدير/مشرف: ينقل العربات حسب التوقع}
require_once 'config.php';
$u = api_auth(...STAFF_ROLES);
$need = function ($perm) use ($u) { if (!staff_can($u['role'], $perm)) api_out(false, 'هذا الإجراء مو ضمن صلاحيات حسابك.', [], 403); };
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $in = api_input();
    $a = $in['action'] ?? '';
    $data = [];
    if ($a === 'recovered' || $a === 'lost') $r = staff_resolve_booking($u, (int)($in['booking_id'] ?? 0), $a, (int)($in['zone_id'] ?? 0), $in['condition'] ?? 'good', $in['note'] ?? null);
    elseif ($a === 'maint_on' || $a === 'maint_off') $r = staff_cart_maintenance($u, (int)($in['cart_id'] ?? 0), $a === 'maint_on', $in['note'] ?? null);
    elseif ($a === 'volunteer') { $need('volunteers'); $r = admin_set_volunteer_status($u, (int)($in['driver_id'] ?? 0), $in['status'] ?? ''); }
    elseif ($a === 'create_staff') { $need('staff'); $r = admin_create_staff($u, $in); }
    elseif ($a === 'staff_update') { $need('staff'); $r = admin_update_staff($u, (int)($in['staff_id'] ?? 0), $in['status'] ?? '', $in['staff_role'] ?? '', (int)($in['zone_id'] ?? 0)); }
    elseif ($a === 'support_reply') { $r = support_reply($u, (int)($in['support_id'] ?? 0), $in['reply'] ?? '', !empty($in['close'])); }
    elseif ($a === 'apply_forecast') { $need('fleet'); $r = forecast_apply($u); }
    elseif ($a === 'support_reset') { $r = support_reset_password($u, $in['email'] ?? ''); $data = $r[2] ?: []; }
    else api_out(false, 'إجراء غير صحيح.');
    api_out($r[0], $r[1], $data);
}
$view = $_GET['view'] ?? 'dashboard';
if ($view === 'volunteers') { $need('volunteers'); api_out(true, '', ['volunteers' => list_volunteers()]); }
if ($view === 'staff')      { $need('staff'); api_out(true, '', ['staff' => list_staff()]); }
if ($view === 'forecast')   { api_out(true, '', ['forecast' => demand_forecast_board()]); }
if ($view === 'support')    { $need('support'); api_out(true, '', ['messages' => list_support($_GET['status'] ?? null)]); }
api_out(true, '', ['dashboard' => ops_dashboard($u), 'zones' => array_map('zone_public', zone_overview())]);
