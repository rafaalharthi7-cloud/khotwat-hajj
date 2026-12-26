<?php
// =====================================================================
// trip.php — إسناد الرحلة: المتطوع + العربة + الحاج (مشترك بين الموقع والتطبيق)
// لما الحاج يطلب متطوع، المتطوع هو المسؤول عن العربة، فهو اللي يمسح (مو الحاج):
//   1) accepted       قبل المتطوع الطلب            → تنبيه للحاج
//   1) accepted       النظام يسند العربة للمتطوع إلكترونيًا (أول ما يقبل)
//   2) cart_assigned  المتطوع مسح QR العربة        → تأكيد إنه استلمها فعليًا، والحاج يشوف رقمها
//   3) met            المتطوع مسح رمز الحاج (تذكرته) → تأكيد إنه وصل للشخص الصحيح
//   4) ended          المتطوع أنهى الرحلة          → تنبيه للحاج + تقييم
//   5) closed         العربة رجعت لمنطقة (مسح QR المنطقة) وانقفل الحجز
// كل مرحلة لها وقت محفوظ في TRIP_ASSIGNMENT: مين المتطوع، أي عربة، أي حاج، ومين سلّم ووين.
// =====================================================================

function trip_stage_labels() {
    return ['searching' => 'جاري البحث عن متطوع', 'accepted' => 'تم قبول طلبك', 'cart_assigned' => 'المتطوع في الطريق لك', 'met' => 'وصل المتطوع', 'delivered' => 'تم تسليم العربة', 'ended' => 'انتهت الرحلة',
            'closed' => 'رجعت العربة للمنطقة', 'cancelled' => 'أُلغيت الرحلة'];
}
function trip_by_booking($booking_id) {
    return row("SELECT t.*, u.full_name AS driver_name FROM TRIP_ASSIGNMENT t JOIN `USER` u ON u.user_id = t.driver_id WHERE t.booking_id = ?", 'i', [(int)$booking_id]);
}
// رمز الحاج: يطلع في تذكرته (QR + نص)، والمتطوع يمسحه لما يوصل له
function pilgrim_code(array $b) {
    return 'KP' . (int)$b['booking_id'] . 'X' . strtoupper(substr((string)($b['qr_token'] ?? ''), 0, 4));
}
function trip_public(?array $t = null, ?array $b = null) {
    // قبل ما يقبل متطوع: الحاج يشوف «جاري البحث عن متطوع» (مثل تطبيقات التوصيل)
    if (!$t && $b && ($b['driver_status'] ?? '') === 'searching' && in_array($b['status'], ['pending_pickup', 'active'], true)) {
        $t = ['assignment_id' => 0, 'stage' => 'searching', 'driver_id' => 0, 'driver_name' => null, 'cart_id' => (int)$b['cart_id'],
              'accepted_at' => null, 'cart_assigned_at' => null, 'met_at' => null, 'ended_at' => null, 'closed_at' => null];
    }
    if (!$t) return null;
    $stage = $t['stage'];
    if ($b && in_array($b['status'], ['cancelled', 'expired'], true) && !in_array($stage, ['closed'], true)) $stage = 'cancelled';
    $order = ['searching', 'accepted', 'cart_assigned', 'met', 'ended', 'closed'];
    if ($stage === 'delivered') $order = ['searching', 'accepted', 'cart_assigned', 'delivered'];
    return ['assignment_id' => (int)$t['assignment_id'], 'stage' => $stage, 'stage_label' => trip_stage_labels()[$stage] ?? $stage,
            'step' => array_search($stage, $order, true) === false ? 0 : array_search($stage, $order, true) + 1,
            'driver_id' => (int)$t['driver_id'], 'driver_name' => $t['driver_name'] ?? null, 'cart_id' => $t['cart_id'] !== null ? (int)$t['cart_id'] : null,
            'accepted_at' => $t['accepted_at'], 'cart_assigned_at' => $t['cart_assigned_at'], 'met_at' => $t['met_at'],
            'ended_at' => $t['ended_at'], 'closed_at' => $t['closed_at'], 'arrived_at' => $t['arrived_at'] ?? null, 'delivered_at' => $t['delivered_at'] ?? null];
}
// يُستدعى لما المتطوع يقبل الطلب: النظام يسند له العربة المحجوزة مباشرة (assign)، والمسح بعدين تأكيد استلامها
function trip_create($booking_id, $driver_id) {
    $b = row("SELECT booking_id, renter_id, cart_id, status FROM BOOKING WHERE booking_id = ?", 'i', [(int)$booking_id]);
    if (!$b) return;
    // لو الحاج استلم العربة بنفسه قبل، العربة معروفة من البداية
    $picked = in_array($b['status'], ['active', 'overdue'], true);
    q("INSERT INTO TRIP_ASSIGNMENT (booking_id, driver_id, pilgrim_id, cart_id, stage, accepted_at, cart_assigned_at)
       VALUES (?,?,?,?,?, NOW(), " . ($picked ? 'NOW()' : 'NULL') . ")
       ON DUPLICATE KEY UPDATE driver_id = VALUES(driver_id), stage = VALUES(stage), accepted_at = NOW()",
      'iiiis', [(int)$booking_id, (int)$driver_id, (int)$b['renter_id'], (int)$b['cart_id'], $picked ? 'cart_assigned' : 'accepted']);
}
function trip_driver_booking($driver_id) {
    // مهمة التوصيل اللي خلصت (سلّم العربة للحاج) ما تعتبر مهمة مفتوحة للمتطوع
    $bid = scalar("SELECT b.booking_id FROM BOOKING b WHERE b.driver_id = ? AND b.status IN (" . OPEN_STATUSES . ")
                   AND NOT EXISTS (SELECT 1 FROM TRIP_ASSIGNMENT t WHERE t.booking_id = b.booking_id AND t.stage = 'delivered') ORDER BY b.booking_id DESC LIMIT 1", 'i', [(int)$driver_id]);
    return $bid ? booking_detail($bid) : null;
}
// 2) المتطوع يمسح QR العربة في منطقة الاستلام → العربة تنسند له، والحجز يصير «مستلمة»
function trip_scan_cart($driver_id, $code) {
    run_housekeeping();
    $b = trip_driver_booking($driver_id);
    if (!$b) return [false, 'ما عندك مهمة مفتوحة.', null];
    $t = trip_by_booking($b['booking_id']);
    if (!$t || (int)$t['driver_id'] !== (int)$driver_id) return [false, 'هذي المهمة مو مسندة لك.', null];
    if ($t['stage'] !== 'accepted') return [false, 'العربة مسندة لك من قبل (#' . (int)$t['cart_id'] . ').', null];
    $c = cart_by_code($code);
    if (!$c) return [false, 'امسح QR العربة نفسها (ملصق عليها، يبدأ بـ KC).', null];
    $cid = (int)$c['cart_id'];
    if ($cid !== (int)$b['cart_id']) {
        // عربة ثانية من نفس المنطقة: نبدّل الحجز لها ونرجّع المحجوزة متاحة
        if ((int)$c['zone_id'] !== (int)$b['zone_id']) return [false, 'هذي العربة في منطقة ثانية. خذ عربة من «' . $b['zone_name'] . '».', null];
        if ($c['status'] !== 'available') return [false, 'هذي العربة مو متاحة (' . translate_status($c['status']) . '). اختر عربة ثانية.', null];
    }
    $ok = in_tx(function () use ($b, $cid, $driver_id) {
        if ($cid !== (int)$b['cart_id']) {
            $u = q("UPDATE CART SET status='booked', light_status='red' WHERE cart_id=? AND status='available'", 'i', [$cid]);
            if ($u->affected_rows !== 1) return false;
            q("UPDATE CART SET status='available', light_status='green' WHERE cart_id=? AND status='booked'", 'i', [(int)$b['cart_id']]);
            q("UPDATE BOOKING SET cart_id=? WHERE booking_id=?", 'ii', [$cid, (int)$b['booking_id']]);
        }
        if ($b['status'] === 'pending_pickup' && empty($b['service'])) {
            q("UPDATE BOOKING SET status='active', picked_up_at=NOW(), due_at=NOW() + INTERVAL " . RETURN_DUE_HOURS . " HOUR WHERE booking_id=? AND status='pending_pickup'", 'i', [(int)$b['booking_id']]);
        }
        q("UPDATE TRIP_ASSIGNMENT SET cart_id=?, stage='cart_assigned', cart_assigned_at=NOW() WHERE booking_id=? AND driver_id=?", 'iii', [$cid, (int)$b['booking_id'], (int)$driver_id]);
        return true;
    });
    if (!$ok) return [false, 'العربة انحجزت الحين لغيرك، امسح عربة ثانية.', null];
    $d = load_user($driver_id);
    notify((int)$b['renter_id'], 'trip', 'المتطوع جايك بالعربة #' . $cid, $d['full_name'] . ' استلم العربة #' . $cid . ' من ' . $b['zone_name'] . ' وهو في الطريق لك. تابعه على الخريطة في تذكرتك.', (int)$b['booking_id']);
    if (!empty($b['service'])) return [true, 'العربة #' . $cid . ' معك الحين. افتح «الطريق للحاج» وتوجّه له، ولما توصل اضغط «وصلت».', booking_public(booking_detail($b['booking_id']), true)];
    return [true, 'العربة #' . $cid . ' صارت باسمك. توجّه للحاج وامسح رمزه في تذكرته.', booking_public(booking_detail($b['booking_id']), true)];
}
// 3) المتطوع وصل للحاج: يمسح رمز الحاج من تذكرته (يتأكد إنه الشخص الصحيح)
function trip_meet($driver_id, $code) {
    $b = trip_driver_booking($driver_id);
    if (!$b) return [false, 'ما عندك مهمة مفتوحة.', null];
    $t = trip_by_booking($b['booking_id']);
    if (!$t || (int)$t['driver_id'] !== (int)$driver_id) return [false, 'هذي المهمة مو مسندة لك.', null];
    if ($t['stage'] === 'accepted') return [false, 'امسح QR العربة أول من منطقة الاستلام.', null];
    if ($t['stage'] !== 'cart_assigned') return [false, 'تم تأكيد الوصول من قبل.', null];
    $b['qr_token'] = scalar("SELECT qr_token FROM BOOKING WHERE booking_id = ?", 'i', [(int)$b['booking_id']]);
    if (strtoupper(preg_replace('/\s+/', '', (string)$code)) !== pilgrim_code($b) && strpos(strtoupper((string)$code), pilgrim_code($b)) === false) {
        return [false, 'هذا مو رمز الحاج صاحب المهمة. اطلب منه يفتح تذكرته ويوريك رمزه.', null];
    }
    // توصيل العربة: مسح رمز الحاج = تأكيد التسليم (بديل لو الحاج ما قدر يمسح QR العربة)
    if (!empty($b['service'])) {
        [$ok, $msg] = delivery_handover($b, 'driver_scan');
        return [$ok, $ok ? ($b['service'] === 'push' ? 'تم تسليم العربة للحاج. كمّل معه، ولما توصله وجهته اضغط «إنهاء الرحلة».' : 'تم تسليم العربة للحاج وانتهت مهمتك. شكرًا لتطوعك.') : $msg, booking_public(booking_detail($b['booking_id']), true)];
    }
    q("UPDATE TRIP_ASSIGNMENT SET stage='met', met_at=NOW() WHERE booking_id=? AND driver_id=?", 'ii', [(int)$b['booking_id'], (int)$driver_id]);
    $d = load_user($driver_id);
    notify((int)$b['renter_id'], 'trip', 'وصل المتطوع', $d['full_name'] . ' وصل لك بالعربة #' . (int)$t['cart_id'] . '. رحلة موفقة.', (int)$b['booking_id']);
    return [true, 'تم تأكيد وصولك للحاج. لما توصله لوجهته اضغط «إنهاء الرحلة».', booking_public(booking_detail($b['booking_id']), true)];
}
// 4) المتطوع أوصل الحاج لوجهته: ينهي الرحلة (العربة تبقى معه لين يرجّعها لمنطقة)
function trip_end($driver_id, $lat = null, $lng = null) {
    $b = trip_driver_booking($driver_id);
    if (!$b) return [false, 'ما عندك مهمة مفتوحة.', null];
    $t = trip_by_booking($b['booking_id']);
    if (!$t || (int)$t['driver_id'] !== (int)$driver_id) return [false, 'هذي المهمة مو مسندة لك.', null];
    if ($t['stage'] !== 'met') return [false, $t['stage'] === 'ended' ? 'الرحلة منتهية. رجّع العربة لأقرب منطقة وامسح QR المنطقة.' : 'أكّد وصولك للحاج أول (امسح رمزه).', null];
    q("UPDATE TRIP_ASSIGNMENT SET stage='ended', ended_at=NOW(), ended_by=?, end_lat=?, end_lng=? WHERE booking_id=?",
      'iddi', [(int)$driver_id, $lat !== null ? (float)$lat : null, $lng !== null ? (float)$lng : null, (int)$b['booking_id']]);
    notify((int)$b['renter_id'], 'trip', 'تم إنهاء الرحلة', 'وصلت بالسلامة. المتطوع بيرجّع العربة #' . (int)$t['cart_id'] . '. قيّم الخدمة من تذكرتك.', (int)$b['booking_id']);
    notify((int)$driver_id, 'trip', 'تم إنهاء الرحلة', 'رجّع العربة #' . (int)$t['cart_id'] . ' لأقرب منطقة وامسح QR المنطقة. شكرًا لتطوعك.', (int)$b['booking_id']);
    return [true, 'تم إنهاء الرحلة. رجّع العربة لأقرب منطقة وامسح QR المنطقة.', booking_public(booking_detail($b['booking_id']), true)];
}
// 5) يُستدعى من finish_booking لما العربة ترجع لمنطقة
function trip_close($booking_id, $zone_id, $by_user) {
    $t = trip_by_booking($booking_id);
    if (!$t || in_array($t['stage'], ['closed', 'cancelled'], true)) return;
    q("UPDATE TRIP_ASSIGNMENT SET stage='closed', closed_at=NOW(), return_zone_id=?, ended_at=COALESCE(ended_at, NOW()), ended_by=COALESCE(ended_by, ?) WHERE booking_id=?",
      'iii', [(int)$zone_id, (int)$by_user, (int)$booking_id]);
}
// سجل الإسنادات (لوحة العمليات): مين المتطوع، أي عربة، أي حاج، وأوقات كل مرحلة
function list_trips($limit = 50) {
    return rows("SELECT t.*, d.full_name AS driver_name, p.full_name AS pilgrim_name, z.zone_name AS pickup_zone, rz.zone_name AS return_zone, b.status AS booking_status
                 FROM TRIP_ASSIGNMENT t JOIN `USER` d ON d.user_id = t.driver_id JOIN `USER` p ON p.user_id = t.pilgrim_id
                 JOIN BOOKING b ON b.booking_id = t.booking_id LEFT JOIN `ZONE` z ON z.zone_id = b.zone_id LEFT JOIN `ZONE` rz ON rz.zone_id = t.return_zone_id
                 ORDER BY t.assignment_id DESC LIMIT " . (int)$limit);
}
