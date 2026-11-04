<?php
// GET: بيانات الحساب + الحجز المفتوح + عدد التنبيهات غير المقروءة
require_once 'config.php';
$u = api_auth();
$open = $u['role'] === 'pilgrim' ? open_booking_for_renter($u['user_id']) : null;
api_out(true, '', ['user' => user_public($u), 'open_booking' => $open ? booking_public($open) : null, 'unread' => unread_count($u['user_id'])]);
