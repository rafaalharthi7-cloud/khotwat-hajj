<?php
// POST {email, password, type: pilgrim|driver|staff|campaign|hajj_volunteer}
//   (القديم: portal: users|staff + account_type: pilgrim|driver — ما زال مدعوم)
require_once 'config.php';
api_require_post();
$in = api_input();
$type = $in['type'] ?? (($in['portal'] ?? 'users') === 'staff' ? 'staff' : ($in['account_type'] ?? 'pilgrim'));
$type = in_array($type, ['pilgrim', 'driver', 'staff', 'campaign', 'hajj_volunteer'], true) ? $type : 'pilgrim';
// «متطوع» يدخل منه متطوع العمرة ومتطوع الحج
[$ok, $msg, $u] = auth_login($in['email'] ?? '', $in['password'] ?? '', $type === 'staff' ? 'staff' : 'users', $type === 'staff' ? null : (in_array($type, ['driver', 'hajj_volunteer'], true) ? ['driver', 'hajj_volunteer'] : $type));
if (!$ok) api_out(false, $msg, [], 401);
api_out(true, $msg, ['token' => api_issue_token($u['user_id']), 'user' => user_public($u)]);
