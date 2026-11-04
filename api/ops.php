<?php
// مركز العمليات (الأدمن والمشرف) — نفس صلاحيات الموقع
// GET ?view=dashboard|volunteers|staff
// POST {action: recovered|lost (booking_id, zone_id, condition, note)
//               | maint_on|maint_off (cart_id, note)
//               | volunteer (driver_id, status)        — المدير فقط
//               | create_staff (full_name, email, ...) — المدير فقط}
require_once 'config.php';
$u = api_auth('admin', 'supervisor');
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $in = api_input();
    $a = $in['action'] ?? '';
    if ($a === 'recovered' || $a === 'lost') $r = staff_resolve_booking($u, (int)($in['booking_id'] ?? 0), $a, (int)($in['zone_id'] ?? 0), $in['condition'] ?? 'good', $in['note'] ?? null);
    elseif ($a === 'maint_on' || $a === 'maint_off') $r = staff_cart_maintenance($u, (int)($in['cart_id'] ?? 0), $a === 'maint_on', $in['note'] ?? null);
    elseif ($a === 'volunteer') $r = admin_set_volunteer_status($u, (int)($in['driver_id'] ?? 0), $in['status'] ?? '');
    elseif ($a === 'create_staff') $r = admin_create_staff($u, $in);
    else api_out(false, 'إجراء غير صحيح.');
    api_out($r[0], $r[1]);
}
$view = $_GET['view'] ?? 'dashboard';
if ($view === 'volunteers') { if ($u['role'] !== 'admin') api_out(false, 'للمدير فقط.', [], 403); api_out(true, '', ['volunteers' => list_volunteers()]); }
if ($view === 'staff')      { if ($u['role'] !== 'admin') api_out(false, 'للمدير فقط.', [], 403); api_out(true, '', ['staff' => list_staff()]); }
api_out(true, '', ['dashboard' => ops_dashboard($u), 'zones' => array_map('zone_public', zone_overview())]);
