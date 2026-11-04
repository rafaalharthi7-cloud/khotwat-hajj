<?php
require_once "config.php";

// يرجّع المناطق مع عدد العربات المتاحة. اختياري: ?lat=..&lng=.. لترتيب الأقرب أولًا
$lat = isset($_GET["lat"]) ? floatval($_GET["lat"]) : null;
$lng = isset($_GET["lng"]) ? floatval($_GET["lng"]) : null;

$sql = "SELECT z.zone_id, z.zone_name, z.zone_type, z.lat, z.lng, z.capacity, z.status, z.condition_status, z.notes,
               COUNT(c.cart_id) AS carts_total,
               COALESCE(SUM(c.status = 'available'), 0)   AS carts_available,
               COALESCE(SUM(c.status = 'maintenance'), 0) AS carts_maintenance
        FROM `ZONE` z LEFT JOIN CART c ON c.zone_id = z.zone_id
        GROUP BY z.zone_id";
$zones = $pdo->query($sql)->fetchAll(PDO::FETCH_ASSOC);

foreach ($zones as &$z) {
    $z["bookable"] = ($z["status"] === "available" && $z["condition_status"] === "good" && (int)$z["carts_available"] > 0);
    $z["distance"] = ($lat !== null && $lng !== null && $z["lat"] !== null && $z["lng"] !== null)
        ? pow($z["lat"] - $lat, 2) + pow($z["lng"] - $lng, 2) : null;
}
unset($z);

if ($lat !== null && $lng !== null) {
    usort($zones, function ($a, $b) {
        if ($a["distance"] === null) return 1;
        if ($b["distance"] === null) return -1;
        return $a["distance"] <=> $b["distance"];
    });
}
echo json_encode(["success" => true, "zones" => $zones]);
