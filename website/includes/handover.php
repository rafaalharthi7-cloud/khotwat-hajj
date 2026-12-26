<?php
// =====================================================================
// handover.php — تسليم العربة في مكان الحاج (بدون متطوع مرافق): تتبّع مثل تطبيقات التوصيل
//   1) searching  الحاج ضغط «أبي أسلّم العربة هنا» → تنبيه لأقرب المتطوعين (من موقعهم الحي)
//   2) on_way     متطوع قبل المهمة → الحاج يشوف اسمه وجواله والوقت المتوقع لوصوله
//   3) arrived    المتطوع ضغط «وصلت»
//   4) collected  المتطوع مسح QR العربة → ينقفل الحجز
// الانتظار: بعد 5 دقايق بدون قبول نوسّع الطلب لكل المتطوعين وننبّه الفريق،
// وبعد 15 دقيقة يقدر الحاج يترك العربة عند النقطة (الفريق يتابعها) وينقفل حجزه.
// =====================================================================

const HANDOVER_ESCALATE_MIN = 5;    // بعد 5 دقايق بدون قبول: لكل المتطوعين + الفريق
const HANDOVER_MAX_WAIT_MIN = 15;   // أقصى انتظار للحاج
const WALK_M_PER_MIN        = 80;   // سرعة مشي المتطوع وسط الزحام تقريبًا (لحساب وقت الوصول)
const DRIVER_LOC_FRESH_MIN  = 15;   // موقع المتطوع الحي يعتبر صالح 15 دقيقة

// موقع المتطوع: الحي من جواله لو حديث، وإلا موقع النقطة اللي اختارها لما فعّل «متاح»
function driver_loc_sql($alias = 'd', $zoneAlias = 'z') {
    return "COALESCE(IF($alias.loc_at > NOW() - INTERVAL " . DRIVER_LOC_FRESH_MIN . " MINUTE, $alias.last_lat, NULL), $zoneAlias.lat) AS lat,
            COALESCE(IF($alias.loc_at > NOW() - INTERVAL " . DRIVER_LOC_FRESH_MIN . " MINUTE, $alias.last_lng, NULL), $zoneAlias.lng) AS lng";
}
function driver_update_location($driver_id, $lat, $lng) {
    if (!is_numeric($lat) || !is_numeric($lng) || abs($lat) > 90 || abs($lng) > 180 || ((float)$lat == 0 && (float)$lng == 0)) return [false, 'الموقع غير صحيح.', null];
    [$lat, $lng] = demo_map_point($lat, $lng);
    q("UPDATE DRIVER SET last_lat = ?, last_lng = ?, loc_at = NOW() WHERE driver_id = ?", 'ddi', [(float)$lat, (float)$lng, (int)$driver_id]);
    shift_ping($driver_id, (float)$lat, (float)$lng);   // ساعات التطوع
    return [true, '', null];
}
function driver_point($driver_id) {
    return row("SELECT " . driver_loc_sql() . " FROM DRIVER d LEFT JOIN `ZONE` z ON z.zone_id = d.current_zone_id WHERE d.driver_id = ?", 'i', [(int)$driver_id]);
}

// 3) المتطوع وصل لمكان الحاج
function collection_arrive($driver_id, $collection_id) {
    $c = row("SELECT cc.*, b.renter_id FROM CART_COLLECTION cc LEFT JOIN BOOKING b ON b.booking_id = cc.booking_id
              WHERE cc.collection_id = ? AND cc.driver_id = ? AND cc.status = 'assigned'", 'ii', [(int)$collection_id, (int)$driver_id]);
    if (!$c) return [false, 'المهمة مو مسندة لك.', null];
    if ($c['arrived_at']) return [true, 'سجّلنا وصولك من قبل.', null];
    q("UPDATE CART_COLLECTION SET arrived_at = NOW() WHERE collection_id = ?", 'i', [(int)$collection_id]);
    $u = load_user($driver_id);
    if ($c['renter_id']) notify((int)$c['renter_id'], 'collection', 'وصل المتطوع', $u['full_name'] . ' وصل لمكانك عشان يستلم العربة #' . $c['cart_id'] . '.', (int)$c['booking_id']);
    return [true, 'تم. امسح QR العربة لما تستلمها من الحاج.', null];
}

// بعد 15 دقيقة بدون ما يستلم أحد: الحاج يترك العربة عند النقطة، وينقفل حجزه، والفريق يتابعها
function handover_leave($user_id, $booking_id) {
    $b = booking_detail($booking_id);
    if (!$b || (int)$b['renter_id'] !== (int)$user_id) return [false, 'الحجز غير موجود.', null];
    if ($b['status'] !== 'handover') return [false, 'العربة مو بانتظار الاستلام.', null];
    $c = row("SELECT * FROM CART_COLLECTION WHERE booking_id = ? AND status IN ('waiting','assigned') ORDER BY collection_id DESC LIMIT 1", 'i', [(int)$booking_id]);
    if (!$c) return [false, 'ما فيه طلب تسليم مفتوح.', null];
    $waited = time() - strtotime($c['created_at']);
    if ($waited < HANDOVER_MAX_WAIT_MIN * 60) {
        return [false, 'انتظر شوي: تقدر تترك العربة بعد ' . (int)ceil((HANDOVER_MAX_WAIT_MIN * 60 - $waited) / 60) . ' دقيقة لو ما وصل المتطوع.', null];
    }
    q("UPDATE BOOKING SET status='completed', ended_at=NOW() WHERE booking_id=? AND status='handover'", 'i', [(int)$booking_id]);
    q("UPDATE CART_COLLECTION SET left_at = NOW() WHERE collection_id = ?", 'i', [(int)$c['collection_id']]);
    $place = $c['place_note'] ?: 'مكان الحاج';
    notify_staff($c['from_zone_id'], 'collection', 'عربة متروكة بانتظار الاستلام', 'الحاج انتظر ' . HANDOVER_MAX_WAIT_MIN . ' دقيقة وترك العربة #' . $c['cart_id'] . ' عند «' . $place . '». أرسلوا متطوعًا يستلمها.', (int)$booking_id);
    if ($c['driver_id']) notify((int)$c['driver_id'], 'collection', 'الحاج ترك العربة', 'العربة #' . $c['cart_id'] . ' متروكة عند «' . $place . '». استلمها وامسح الـ QR حقها.', (int)$booking_id);
    return [true, 'شكرًا لانتظارك. اترك العربة عند ' . $place . '، وفريق خطوة حاج بيتابعها. انقفل حجزك.', booking_public(booking_detail($booking_id))];
}

// من run_housekeeping: بعد 5 دقايق بدون قبول → كل المتطوعين المتاحين + الفريق
function handover_escalate() {
    foreach (rows("SELECT * FROM CART_COLLECTION WHERE status = 'waiting' AND escalated_at IS NULL AND left_at IS NULL
                   AND created_at < NOW() - INTERVAL " . HANDOVER_ESCALATE_MIN . " MINUTE") as $c) {
        q("UPDATE CART_COLLECTION SET escalated_at = NOW() WHERE collection_id = ?", 'i', [(int)$c['collection_id']]);
        $place = $c['place_note'] ?: 'مكان الحاج';
        foreach (rows("SELECT d.driver_id FROM DRIVER d WHERE d.status = 'approved' AND d.is_online = 1") as $d) {
            if (driver_is_busy((int)$d['driver_id'])) continue;
            notify((int)$d['driver_id'], 'collection', 'مطلوب متطوع الحين', 'حاج ينتظر من ' . HANDOVER_ESCALATE_MIN . ' دقايق عند «' . $place . '» عشان يسلّم العربة #' . $c['cart_id'] . '. اقبل المهمة.');
        }
        notify_staff($c['from_zone_id'], 'collection', 'حاج ينتظر متطوع', 'مرّت ' . HANDOVER_ESCALATE_MIN . ' دقايق وما قبل أحد استلام العربة #' . $c['cart_id'] . ' عند «' . $place . '».', $c['booking_id'] ? (int)$c['booking_id'] : null);
    }
}

// حالة التسليم للحاج: المرحلة، وقت الانتظار، الوقت المتوقع لوصول المتطوع، ومتى يقدر يترك العربة
function handover_public($booking_id) {
    $c = row("SELECT cc.*, u.full_name AS driver_name, CONCAT(COALESCE(u.country_code,'+966'), ' ', u.phone) AS driver_phone,
                     TIMESTAMPDIFF(SECOND, cc.created_at, NOW()) AS waited
              FROM CART_COLLECTION cc LEFT JOIN `USER` u ON u.user_id = cc.driver_id
              WHERE cc.booking_id = ? ORDER BY cc.collection_id DESC LIMIT 1", 'i', [(int)$booking_id]);
    if (!$c) return null;
    $stage = $c['status'] === 'done' ? 'collected' : ($c['left_at'] ? 'left' : ($c['status'] === 'assigned' ? ($c['arrived_at'] ? 'arrived' : 'on_way') : 'searching'));
    $eta = null;
    if ($stage === 'on_way' && $c['driver_id'] && $c['lat'] !== null) {
        $p = driver_point((int)$c['driver_id']);
        if ($p && $p['lat'] !== null) $eta = max(1, (int)ceil(meters_between((float)$c['lat'], (float)$c['lng'], (float)$p['lat'], (float)$p['lng']) / WALK_M_PER_MIN));
    }
    $labels = ['searching' => 'نبحث عن متطوع', 'on_way' => 'المتطوع في الطريق', 'arrived' => 'وصل المتطوع', 'collected' => 'تم استلام العربة', 'left' => 'تُركت العربة عند النقطة'];
    $order = ['searching' => 1, 'on_way' => 2, 'arrived' => 3, 'collected' => 4, 'left' => 4];
    $waited = max(0, (int)$c['waited']);
    return ['status' => $c['status'], 'stage' => $stage, 'stage_label' => $labels[$stage], 'step' => $order[$stage],
            'driver_name' => $c['driver_name'], 'driver_phone' => $c['driver_id'] ? $c['driver_phone'] : null, 'eta_min' => $eta,
            'waited_seconds' => $waited, 'max_wait_min' => HANDOVER_MAX_WAIT_MIN,
            'leave_in_seconds' => max(0, HANDOVER_MAX_WAIT_MIN * 60 - $waited), 'can_leave' => $waited >= HANDOVER_MAX_WAIT_MIN * 60 && in_array($stage, ['searching', 'on_way', 'arrived'], true),
            'place' => $c['place_note'], 'created_at' => $c['created_at'], 'assigned_at' => $c['assigned_at'], 'arrived_at' => $c['arrived_at'], 'done_at' => $c['done_at']];
}
