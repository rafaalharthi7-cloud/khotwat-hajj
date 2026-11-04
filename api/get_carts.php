<?php
// GET (بدون تسجيل): العربات المتاحة للعرض فقط. الحجز يتم بالمنطقة عبر create_booking.php. اختياري ?zone_id=
require_once 'config.php';
$zid = (int)($_GET['zone_id'] ?? 0);
$sql = "SELECT c.cart_id, c.zone_id, c.status, c.light_status, z.zone_name, z.lat, z.lng FROM CART c JOIN `ZONE` z ON z.zone_id = c.zone_id
        WHERE c.status = 'available' AND z.status = 'available' AND z.condition_status = 'good'";
api_out(true, '', ['carts' => $zid ? rows("$sql AND c.zone_id = ?", 'i', [$zid]) : rows($sql)]);
