<?php
// GET: التنبيهات · POST {action: read_all}
require_once 'config.php';
$u = api_auth();
if ($_SERVER['REQUEST_METHOD'] === 'POST') { mark_notifications_read($u['user_id']); api_out(true, 'تم.'); }
api_out(true, '', ['notifications' => list_notifications($u['user_id'], 50), 'unread' => unread_count($u['user_id'])]);
