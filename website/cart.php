<?php
// رابط قديم «احجز من هنا» (cart.php?zone=ID من الخريطة): موقع الحاج = هذي النقطة، ويقدر يعدّله في الخطوة 1
require_once 'includes/db_connect.php';
require_once 'includes/functions.php';

$z = isset($_GET['zone']) ? row("SELECT zone_name, lat, lng FROM `ZONE` WHERE zone_id = ? AND status <> 'closed'", 'i', [(int)$_GET['zone']]) : null;
if ($z && $z['lat'] !== null && in_service_area($z['lat'], $z['lng'])) {
    $_SESSION['booking_loc'] = ['lat' => (float)$z['lat'], 'lng' => (float)$z['lng'], 'note' => 'عند ' . $z['zone_name']];
    unset($_SESSION['booking_zone'], $_SESSION['booking_qty']);
}
redirect('carts.php');
