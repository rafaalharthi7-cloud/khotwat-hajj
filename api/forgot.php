<?php
// POST {email} — نسيت كلمة المرور: طلب لفريق الدعم
require_once 'config.php';
api_require_post();
[$ok, $msg] = request_password_reset(api_input()['email'] ?? '');
api_out($ok, $msg);
