<?php
// POST {type: pilgrim|driver|staff|campaign|hajj_volunteer, (staff: staff_role, job_title) (campaign: campaign_name, license_no, pilgrims_count)
//       (hajj_volunteer: permit_no, permit_type: work|hajj, license_no = رقم الحملة, from_outside) full_name, email, password, phone, country_code, nationality, gender,
//       has_condition, condition_type, condition_note, blood_type | national_id, organization_name, first_aid (للمتطوعين)}
require_once 'config.php';
api_require_post();
$in = api_input();
$type = in_array($in['type'] ?? '', ['pilgrim', 'driver', 'staff', 'campaign', 'hajj_volunteer'], true) ? $in['type'] : 'pilgrim';
if ($type === 'hajj_volunteer') $type = 'hajjvol';
unset($in['photo_url']);
[$ok, $msg, $u] = register_user($in, $type);
if (!$ok) api_out(false, $msg);
// الحاج يدخل مباشرة؛ المتطوع ينتظر اعتماد الإدارة
api_out(true, $msg, $u ? ['token' => api_issue_token($u['user_id']), 'user' => user_public($u)] : ['pending_approval' => true]);
