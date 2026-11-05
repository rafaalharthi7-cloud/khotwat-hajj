<?php
// POST {type: pilgrim|driver|staff, (staff: staff_role, job_title) full_name, email, password, phone, country_code, nationality, gender,
//       has_condition, condition_type, condition_note, blood_type | national_id, organization_name}
require_once 'config.php';
api_require_post();
$in = api_input();
$type = in_array($in['type'] ?? '', ['pilgrim', 'driver', 'staff'], true) ? $in['type'] : 'pilgrim';
unset($in['photo_url']);
[$ok, $msg, $u] = register_user($in, $type);
if (!$ok) api_out(false, $msg);
// الحاج يدخل مباشرة؛ المتطوع ينتظر اعتماد الإدارة
api_out(true, $msg, $u ? ['token' => api_issue_token($u['user_id']), 'user' => user_public($u)] : ['pending_approval' => true]);
