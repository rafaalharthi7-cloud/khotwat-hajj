<?php
// POST {name, email, subject, message} — التسجيل اختياري
require_once 'config.php';
api_require_post();
$in = api_input();
$u = api_user_from_token(api_bearer());
[$ok, $msg] = send_support($u ? (int)$u['user_id'] : null, $in['name'] ?? ($u['full_name'] ?? ''), $in['email'] ?? ($u['email'] ?? ''), $in['subject'] ?? '', $in['message'] ?? '');
api_out($ok, $msg);
