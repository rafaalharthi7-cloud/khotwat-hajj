<?php
require_once "config.php";

// الحاج يرسل المنطقة فقط، والنظام هو اللي يختار العربة
$data = json_decode(file_get_contents("php://input"), true);

$zone_id   = $data["zone_id"] ?? null;
$renter_id = $data["renter_id"] ?? null;
$driver_id = $data["driver_id"] ?? null; // اختياري

if (!$zone_id || !$renter_id) {
    http_response_code(400);
    echo json_encode(["success" => false, "message" => "الرجاء تحديد المنطقة والمستأجر"]);
    exit;
}

try {
    $pdo->beginTransaction();

    $stmt = $pdo->prepare("SELECT status, condition_status FROM `ZONE` WHERE zone_id = ? FOR UPDATE");
    $stmt->execute([$zone_id]);
    $zone = $stmt->fetch(PDO::FETCH_ASSOC);
    if (!$zone) { $pdo->rollBack(); http_response_code(404); echo json_encode(["success" => false, "message" => "المنطقة غير موجودة"]); exit; }
    if ($zone["status"] !== "available") {
        $pdo->rollBack(); http_response_code(409);
        echo json_encode(["success" => false, "message" => "المنطقة غير متاحة حاليًا (صيانة أو مغلقة)"]); exit;
    }

    if ($zone["condition_status"] !== "good") {
        $pdo->rollBack(); http_response_code(409);
        echo json_encode(["success" => false, "message" => "المنطقة تحتاج فحص حاليًا"]); exit;
    }

    // النظام يختار أول عربة سليمة ومتاحة (العربات تحت الصيانة مستبعدة)
    $stmt = $pdo->prepare("SELECT cart_id FROM CART WHERE zone_id = ? AND status = 'available' ORDER BY cart_id LIMIT 1 FOR UPDATE");
    $stmt->execute([$zone_id]);
    $cart = $stmt->fetch(PDO::FETCH_ASSOC);
    if (!$cart) {
        $pdo->rollBack(); http_response_code(409);
        echo json_encode(["success" => false, "message" => "لا توجد عربات متاحة في هذه المنطقة"]); exit;
    }

    $token = bin2hex(random_bytes(12));
    $stmt = $pdo->prepare("INSERT INTO BOOKING (cart_id, renter_id, driver_id, status, qr_token)
                           VALUES (?, ?, ?, 'pending_pickup', ?)");
    $stmt->execute([$cart["cart_id"], $renter_id, $driver_id, $token]);
    $booking_id = $pdo->lastInsertId();

    $stmt = $pdo->prepare("UPDATE CART SET status = 'booked', light_status = 'red' WHERE cart_id = ?");
    $stmt->execute([$cart["cart_id"]]);

    $pdo->commit();
    echo json_encode(["success" => true, "message" => "تم الحجز بنجاح", "booking_id" => $booking_id,
                      "cart_id" => (int)$cart["cart_id"], "qr_token" => $token]);
} catch (Exception $e) {
    if ($pdo->inTransaction()) $pdo->rollBack();
    http_response_code(500);
    echo json_encode(["success" => false, "message" => "حدث خطأ: " . $e->getMessage()]);
}
