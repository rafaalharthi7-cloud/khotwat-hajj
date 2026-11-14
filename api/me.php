<?php
// GET: بيانات الحساب + الحجز المفتوح + عدد التنبيهات غير المقروءة
// POST {action: update, full_name, phone, country_code, nationality, gender, has_condition, condition_type, condition_note, blood_type, access_needs[], organization_name, job_title}
// POST {action: password, current_password, new_password}
// POST {action: emergency_add, contact_name, relation, country_code, contact_phone} · {action: emergency_delete, contact_id} — للحاج
require_once 'config.php';
$u = api_auth();
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $in = api_input();
    if (in_array($in['action'] ?? '', ['emergency_add', 'emergency_delete'], true)) {
        if ($u['role'] !== 'pilgrim') api_out(false, 'جهات اتصال الطوارئ للحجاج فقط.', [], 403);
        [$ok, $msg] = $in['action'] === 'emergency_add' ? add_emergency_contact($u['user_id'], $in) : delete_emergency_contact($u['user_id'], (int)($in['contact_id'] ?? 0));
        api_out($ok, $msg, ['emergency_contacts' => emergency_contacts($u['user_id'])]);
    }
    if (($in['action'] ?? '') === 'password') {
        [$ok, $msg] = change_password($u['user_id'], $in['current_password'] ?? '', $in['new_password'] ?? '');
        api_out($ok, $msg);
    }
    unset($in['photo_url'], $in['email']);
    [$ok, $msg, $nu] = update_profile($u['user_id'], $in);
    api_out($ok, $msg, $ok ? ['user' => user_public($nu)] : []);
}
$open = $u['role'] === 'pilgrim' ? open_booking_for_renter($u['user_id']) : null;
api_out(true, '', ['user' => user_public($u), 'emergency_contacts' => $u['role'] === 'pilgrim' ? emergency_contacts($u['user_id']) : [], 'open_booking' => $open ? booking_public($open) : null, 'unread' => unread_count($u['user_id'])]);
