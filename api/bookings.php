<?php
// GET: سجل حجوزات الحاج
require_once 'config.php';
$u = api_auth('pilgrim');
api_out(true, '', ['bookings' => array_map('booking_public', bookings_for_renter($u['user_id']))]);
