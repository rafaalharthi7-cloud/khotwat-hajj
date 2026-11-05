<?php
// GET: بيانات الحساب + الحجز المفتوح + عدد التنبيهات غير المقروءة
// POST {action: update, full_name, phone, country_code, nationality, gender, has_condition, condition_type, condition_note, blood_type, organization_name, job_title}
// POST {action: password, current_password, new_password}
require_once 'config.php';
$u = api_auth();
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $in = api_input();
    if (($in['action'] ?? '') === 'password') {
        [$ok, $msg] = change_password($u['user_id'], $in['current_password'] ?? '', $in['new_password'] ?? '');
        api_out($ok, $msg);
    }
    unset($in['photo_url'], $in['email']);
    [$ok, $msg, $nu] = update_profile($u['user_id'], $in);
    api_out($ok, $msg, $ok ? ['user' => user_public($nu)] : []);
}
$open = $u['role'] === 'pilgrim' ? open_booking_for_renter($u['user_id']) : null;
api_out(true, '', ['user' => user_public($u), 'open_booking' => $open ? booking_public($open) : null, 'unread' => unread_count($u['user_id'])]);
