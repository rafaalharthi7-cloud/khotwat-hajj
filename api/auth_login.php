<?php
// POST {email, password, portal: users|staff, account_type: pilgrim|driver}
require_once 'config.php';
api_require_post();
$in = api_input();
$portal = ($in['portal'] ?? 'users') === 'staff' ? 'staff' : 'users';
$type = ($in['account_type'] ?? 'pilgrim') === 'driver' ? 'driver' : 'pilgrim';
[$ok, $msg, $u] = auth_login($in['email'] ?? '', $in['password'] ?? '', $portal, $portal === 'users' ? $type : null);
if (!$ok) api_out(false, $msg, [], 401);
api_out(true, $msg, ['token' => api_issue_token($u['user_id']), 'user' => user_public($u)]);
