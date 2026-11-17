<?php
// إثبات الاستحقاق (للحاج)
// POST multipart: verify_type (disability|age), birth_year, verify_doc (صورة أو PDF)
// GET: حالة الإثبات
require_once 'config.php';
$u = api_auth('pilgrim');
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    [$ok, $msg, $nu] = submit_verification($u['user_id'], $_POST['verify_type'] ?? '', $_POST['birth_year'] ?? '', $_FILES['verify_doc'] ?? null);
    api_out($ok, $msg, $ok ? ['user' => user_public($nu)] : [], $ok ? 200 : 422);
}
api_out(true, '', ['user' => user_public($u), 'types' => verify_types(), 'min_age' => VERIFY_MIN_AGE]);
