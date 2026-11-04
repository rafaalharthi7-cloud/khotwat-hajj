<?php
require_once "config.php";

// للعرض فقط (مثل الخريطة). الحاج لا يختار العربة، الحجز يتم بالمنطقة عبر create_booking.php
// اختياري: ?zone_id=3 لعربات منطقة معينة
$zone_id = isset($_GET["zone_id"]) ? (int)$_GET["zone_id"] : null;

$sql = "SELECT c.cart_id, c.zone_id, c.status, c.light_status, z.zone_name, z.lat, z.lng
        FROM CART c LEFT JOIN `ZONE` z ON c.zone_id = z.zone_id
        WHERE c.status = 'available' AND (z.zone_id IS NULL OR (z.status = 'available' AND z.condition_status = 'good'))";
$params = [];
if ($zone_id) { $sql .= " AND c.zone_id = ?"; $params[] = $zone_id; }
$stmt = $pdo->prepare($sql);
$stmt->execute($params);
echo json_encode(["success" => true, "carts" => $stmt->fetchAll(PDO::FETCH_ASSOC)]);
