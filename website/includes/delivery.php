<?php
// =====================================================================
// delivery.php — العربة هي اللي تروح للحاج (مشترك بين الموقع والتطبيق)
//
//   1) الحاج يحدد موقعه (GPS أو على الخريطة) ويكتب وصف مكانه.
//      لازم يكون داخل منطقة الخدمة: الحرم وساحاته والفنادق والمحطات المحيطة.
//   2) النظام يحجز عربة من أقرب نقطة توزيع (باب حرم). لو خلصت عرباتها
//      ياخذ من النقطة اللي بعدها، وينبّه مشرف النقطة الفاضية.
//   3) البحث عن متطوع: أول 5 دقايق للمتطوعين القريبين (الأقرب أول)،
//      ومن 5 إلى 15 دقيقة لكل متطوعي الحرم. بعد 15 دقيقة بدون قبول ينلغي الطلب.
//   4) المتطوع يقبل ← يروح لنقطة التوزيع ويمسح QR العربة ← يمشي لمكان الحاج
//      ← يضغط «وصلت» ← الحاج يمسح QR العربة (أو المتطوع يمسح رمز تذكرة الحاج).
//   5) بدون دفّاع (deliver): مهمة المتطوع تنتهي بالتسليم، ويكمل الحاج بنفسه.
//      مع دفّاع (push): المتطوع يكمل مع الحاج لين ينهي الرحلة.
//   + مناوبات المتطوعين وساعات التطوع.
// =====================================================================

const SERVICE_RADIUS_M      = 1200;  // منطقة الخدمة: دائرة حول الكعبة تشمل الساحات والفنادق والمحطات المسجّلة
const DISPATCH_NEAR_M       = 700;   // أول 5 دقايق: المتطوعين ضمن 700 متر من الحاج
const DISPATCH_PHASE1_MIN   = 5;     // بعدها: كل متطوعي الحرم
const DELIVERY_MAX_WAIT_MIN = 15;    // أقصى انتظار للحاج لين يقبل متطوع
const TRIP_CART_MAX_MIN     = 10;    // المتطوع لازم يمسح العربة خلال 10 دقايق من القبول، وإلا تنسحب منه
const DELIVERY_DEADLINE_MIN = 60;    // مهلة الحجز الكاملة لين توصل العربة
const CART_M_PER_MIN        = 60;    // سرعة المتطوع وهو يدفع عربة وسط الزحام (لحساب وقت الوصول)
const EMAIL_ALERTS          = true;  // نرسل تنبيهات المتطوع المهمة على بريده كمان
// وضع العرض: لو الـ GPS برّا مكة (مثل قاعة المعرض) ننقل الموقع لساحات الحرم ونحافظ على المسافات بين الأجهزة،
// فالحاج والمتطوع في نفس القاعة يطلعون جنب بعض في الساحات، ولو مشى أحد يتحرك دبوسه. خلّه false وقت التشغيل الحقيقي.
const DEMO_ANYWHERE         = true;
const DEMO_LAT = 21.4248, DEMO_LNG = 39.8275;   // نقطة العرض: الساحة الشمالية الشرقية
const SHIFT_PING_MAX_SEC    = 180;   // أقصى وقت يُحسب بين تحديثين للموقع (لو انقطع الموقع ما تنحسب الساعات)

// ---------------------------------------------------------------------
// أدوات الموقع
// ---------------------------------------------------------------------
function valid_point($lat, $lng) {
    return is_numeric($lat) && is_numeric($lng) && abs((float)$lat) <= 90 && abs((float)$lng) <= 180 && !((float)$lat == 0 && (float)$lng == 0);
}
function in_service_area($lat, $lng) {
    return valid_point($lat, $lng) && meters_between(MAKKAH_LAT, MAKKAH_LNG, (float)$lat, (float)$lng) <= SERVICE_RADIUS_M;
}
// يرجّع [lat, lng, demo?]: داخل المنطقة يرجع كما هو. برّاها (مع وضع العرض) ننقله نسبةً لأول موقع شفناه برّا مكة.
function demo_map_point($lat, $lng) {
    if (!DEMO_ANYWHERE || !valid_point($lat, $lng) || in_service_area($lat, $lng)) return [$lat, $lng, false];
    $lat = (float)$lat; $lng = (float)$lng;
    $a = explode(',', (string)hajj_meta('demo_anchor'));
    if (count($a) === 2 && is_numeric($a[0]) && is_numeric($a[1])) {
        $mLat = DEMO_LAT + ($lat - (float)$a[0]);
        $mLng = DEMO_LNG + ($lng - (float)$a[1]) * cos(deg2rad($lat)) / cos(deg2rad(DEMO_LAT));
        if (meters_between(DEMO_LAT, DEMO_LNG, $mLat, $mLng) <= 500) return [round($mLat, 6), round($mLng, 6), true];
    }
    hajj_meta('demo_anchor', round($lat, 6) . ',' . round($lng, 6));   // مكان جديد (معرض ثاني): يصير هو المرجع
    return [DEMO_LAT, DEMO_LNG, true];
}
function service_area_msg() {
    return 'الخدمة داخل الحرم وساحاته والفنادق ومحطات الحافلات المحيطة فقط. حرّك الدبوس على الخريطة لمكانك داخل المنطقة.';
}
function fmt_meters($m) {
    if ($m === null) return '';
    return $m < 1000 ? $m . ' م' : round($m / 1000, 1) . ' كم';
}
function clean_place_note($s) {
    $s = mb_substr(trim(strip_tags((string)$s)), 0, 150);
    return $s !== '' ? $s : null;
}
// نقاط التوزيع (أبواب الحرم المتاحة) مرتبة بالأقرب للحاج، مع عدد العربات المتاحة
function nearest_depots($lat, $lng) {
    $out = [];
    foreach (rows("SELECT z.zone_id, z.zone_name, z.lat, z.lng, z.status, z.condition_status,
                          (SELECT COUNT(*) FROM CART c WHERE c.zone_id = z.zone_id AND c.status = 'available') AS carts_available
                   FROM `ZONE` z WHERE z.zone_type = 'gate' AND z.status = 'available' AND z.condition_status = 'good' AND z.lat IS NOT NULL") as $z) {
        $z['distance_m'] = meters_between((float)$lat, (float)$lng, (float)$z['lat'], (float)$z['lng']);
        $z['carts_available'] = (int)$z['carts_available'];
        $out[] = $z;
    }
    usort($out, function ($a, $b) { return $a['distance_m'] <=> $b['distance_m']; });
    return $out;
}
// معاينة قبل الحجز: أقرب نقطة فيها عربات + عدد المتطوعين المتاحين القريبين
function delivery_preview($lat, $lng) {
    if (!valid_point($lat, $lng)) return ['ok' => false, 'msg' => 'حدد موقعك أول.'];
    if (!in_service_area($lat, $lng)) return ['ok' => false, 'msg' => service_area_msg()];
    $deps = nearest_depots($lat, $lng);
    $pick = null;
    foreach ($deps as $d) { if ($d['carts_available'] > 0) { $pick = $d; break; } }
    if (!$pick) return ['ok' => false, 'msg' => 'العربات كلها محجوزة حاليًا في نقاط التوزيع. حاول بعد دقايق.'];
    $near = 0; $all = 0;
    foreach (available_volunteers() as $v) {
        $all++;
        if ($v['lat'] !== null && meters_between((float)$lat, (float)$lng, (float)$v['lat'], (float)$v['lng']) <= DISPATCH_NEAR_M) $near++;
    }
    return ['ok' => true, 'depot' => ['zone_id' => (int)$pick['zone_id'], 'zone_name' => $pick['zone_name'], 'lat' => (float)$pick['lat'], 'lng' => (float)$pick['lng'],
            'distance_m' => $pick['distance_m'], 'carts_available' => $pick['carts_available']],
            'fallback' => $deps && (int)$deps[0]['zone_id'] !== (int)$pick['zone_id'] ? $deps[0]['zone_name'] : null,
            'volunteers_near' => $near, 'volunteers_online' => $all];
}

// ---------------------------------------------------------------------
// المتطوعين المتاحين (معتمد + متاح + ما عنده مهمة مفتوحة)
// ---------------------------------------------------------------------
// المتطوع «مشغول» لو عنده رحلة مفتوحة (إلا لو سلّم العربة وخلصت مهمته) أو استلام عربة
function driver_busy_ids_sql() {
    return "SELECT bb.driver_id FROM BOOKING bb WHERE bb.driver_id IS NOT NULL AND bb.status IN (" . OPEN_STATUSES . ")
              AND NOT EXISTS (SELECT 1 FROM TRIP_ASSIGNMENT tt WHERE tt.booking_id = bb.booking_id AND tt.stage = 'delivered')
            UNION SELECT cc.driver_id FROM CART_COLLECTION cc WHERE cc.driver_id IS NOT NULL AND cc.status = 'assigned'";
}
function available_volunteers() {
    return rows("SELECT d.driver_id, d.sign_language, d.loc_at, u.first_aid, u.full_name, " . driver_loc_sql() . "
                 FROM DRIVER d JOIN `USER` u ON u.user_id = d.driver_id LEFT JOIN `ZONE` z ON z.zone_id = d.current_zone_id
                 WHERE d.status = 'approved' AND d.is_online = 1 AND d.driver_id NOT IN (" . driver_busy_ids_sql() . ")");
}
function booking_is_delivery(array $b) { return !empty($b['service']); }
// معه متطوع يدفّه فعلًا (مو بس سلّمه العربة)
function booking_has_pusher(array $b) {
    if (empty($b['driver_id'])) return false;
    if (!booking_is_delivery($b)) return true;
    return $b['service'] === 'push';
}
function delivery_point(array $b) {
    if (isset($b['pickup_lat']) && $b['pickup_lat'] !== null) return [(float)$b['pickup_lat'], (float)$b['pickup_lng']];
    return null;
}

// ---------------------------------------------------------------------
// إرسال الطلب للمتطوعين (مرحلة 1: القريبين، مرحلة 2: كل الحرم)
// ---------------------------------------------------------------------
function dispatch_delivery(array $b, $phase = null) {
    $phase = $phase ?: max(1, (int)$b['dispatch_phase']);
    $pt = delivery_point($b);
    if (!$pt) return false;
    $depot = row("SELECT zone_id, zone_name, lat, lng FROM `ZONE` WHERE zone_id = ?", 'i', [(int)$b['zone_id']]);
    $deaf = (bool)array_intersect(['deaf', 'mute'], access_needs_array($b['renter_access'] ?? null));
    $sick = (int)($b['renter_has_condition'] ?? 0) === 1;
    // ما نعيد الإرسال لمن اعتذر، ولا لمن عنده عرض شغّال الحين. في المرحلة 1 ما نكرر لأحد انرسل له قبل.
    $skip = array_map('intval', array_column(rows("SELECT driver_id FROM DRIVER_REQUEST WHERE booking_id = ? AND (status IN ('offered','rejected') OR ? = 1)",
                                                  'ii', [(int)$b['booking_id'], $phase === 1 ? 1 : 0]), 'driver_id'));
    $cands = [];
    foreach (available_volunteers() as $v) {
        if (in_array((int)$v['driver_id'], $skip, true) || $v['lat'] === null) continue;
        $toPilgrim = meters_between((float)$v['lat'], (float)$v['lng'], $pt[0], $pt[1]);
        $toDepot = $depot && $depot['lat'] !== null ? meters_between((float)$v['lat'], (float)$v['lng'], (float)$depot['lat'], (float)$depot['lng']) : $toPilgrim;
        $leg2 = $depot && $depot['lat'] !== null ? meters_between((float)$depot['lat'], (float)$depot['lng'], $pt[0], $pt[1]) : 0;
        $v['to_pilgrim'] = $toPilgrim; $v['route'] = $toDepot + $leg2;
        $cands[] = $v;
    }
    if ($phase === 1) {
        $near = array_values(array_filter($cands, function ($v) { return $v['to_pilgrim'] <= DISPATCH_NEAR_M; }));
        // ما فيه أحد قريب: ما ننتظر 5 دقايق على الفاضي، نوسّع البحث على طول
        if (!$near) { $phase = 2; } else { $cands = $near; }
    }
    usort($cands, function ($x, $y) use ($deaf, $sick) {
        if ($deaf && (int)$x['sign_language'] !== (int)$y['sign_language']) return (int)$y['sign_language'] <=> (int)$x['sign_language'];
        if ($sick && (int)$x['first_aid'] !== (int)$y['first_aid']) return (int)$y['first_aid'] <=> (int)$x['first_aid'];
        return $x['route'] <=> $y['route'];
    });
    $cands = array_slice($cands, 0, $phase === 1 ? 10 : 40);
    q("UPDATE BOOKING SET dispatch_phase = ?, driver_status = 'searching' WHERE booking_id = ?", 'ii', [$phase, (int)$b['booking_id']]);
    $place = $b['pickup_note'] ?: 'قريب من ' . ($depot['zone_name'] ?? 'الحرم');
    foreach ($cands as $c) {
        q("INSERT INTO DRIVER_REQUEST (booking_id, driver_id) VALUES (?, ?)", 'ii', [(int)$b['booking_id'], (int)$c['driver_id']]);
        $title = $b['service'] === 'push' ? 'طلب دفّاع جديد' : 'طلب توصيل عربة';
        $what = $b['service'] === 'push'
            ? 'حاج يحتاج عربة مع دفّاع. خذ العربة #' . (int)$b['cart_id'] . ' من «' . ($depot['zone_name'] ?? '') . '» ووصّلها له ثم ادفعها معه.'
            : 'حاج طلب عربة بدون دفّاع: خذ العربة #' . (int)$b['cart_id'] . ' من «' . ($depot['zone_name'] ?? '') . '» وسلّمها له فقط.';
        $msg = $what . ' مكانه: «' . $place . '» (يبعد عنك ' . fmt_meters($c['to_pilgrim']) . ').';
        notify((int)$c['driver_id'], 'driver_request', $title, $msg, (int)$b['booking_id']);
        send_alert_email((int)$c['driver_id'], $title, $msg . ' ادخل صفحة المتطوع واقبل الطلب خلال ' . DRIVER_OFFER_MIN . ' دقايق.');
    }
    return count($cands) > 0;
}

// ---------------------------------------------------------------------
// المهام التلقائية للتوصيل (من run_housekeeping)
// ---------------------------------------------------------------------
function delivery_housekeeping() {
    // أ) بعد 15 دقيقة بدون قبول: ينلغي الطلب، والعربة ترجع متاحة
    foreach (rows("SELECT booking_id FROM BOOKING WHERE service IS NOT NULL AND status = 'pending_pickup' AND driver_id IS NULL
                   AND search_started_at < NOW() - INTERVAL " . DELIVERY_MAX_WAIT_MIN . " MINUTE") as $r) {
        $b = booking_detail((int)$r['booking_id']);
        $ok = in_tx(function () use ($b) {
            $u = q("UPDATE BOOKING SET status='cancelled', ended_at=NOW(), driver_status='none_available' WHERE booking_id=? AND status='pending_pickup' AND driver_id IS NULL", 'i', [(int)$b['booking_id']]);
            if ($u->affected_rows !== 1) return false;
            q("UPDATE CART SET status='available', light_status='green' WHERE cart_id=? AND status='booked'", 'i', [(int)$b['cart_id']]);
            q("UPDATE DRIVER_REQUEST SET status='expired', responded_at=NOW() WHERE booking_id=? AND status='offered'", 'i', [(int)$b['booking_id']]);
            return true;
        });
        if (!$ok) continue;
        notify((int)$b['renter_id'], 'expired', 'ما توفر متطوع', 'نعتذر منك، ما قبل أي متطوع طلبك خلال ' . DELIVERY_MAX_WAIT_MIN . ' دقيقة، فانلغى الحجز. تقدر تطلب مرة ثانية الحين.', (int)$b['booking_id']);
        notify_staff((int)$b['zone_id'], 'delivery', 'طلب انلغى بدون متطوع', 'حاج عند «' . ($b['pickup_note'] ?: $b['zone_name']) . '» انتظر ' . DELIVERY_MAX_WAIT_MIN . ' دقيقة وما قبل أحد طلبه. راجعوا عدد المتطوعين المتاحين.', (int)$b['booking_id']);
    }
    // ب) بعد 5 دقايق بدون قبول: نوسّع البحث لكل متطوعي الحرم، وننبّه المشرف
    foreach (rows("SELECT booking_id FROM BOOKING WHERE service IS NOT NULL AND status = 'pending_pickup' AND driver_id IS NULL AND dispatch_phase = 1
                   AND search_started_at < NOW() - INTERVAL " . DISPATCH_PHASE1_MIN . " MINUTE") as $r) {
        $b = booking_detail((int)$r['booking_id']);
        q("UPDATE DRIVER_REQUEST SET status='expired', responded_at=NOW() WHERE booking_id=? AND status='offered'", 'i', [(int)$b['booking_id']]);
        dispatch_delivery($b, 2);
        notify((int)$b['renter_id'], 'trip', 'وسّعنا البحث', 'ما قبل أحد من المتطوعين القريبين بعد، فأرسلنا طلبك لكل متطوعي الحرم.', (int)$b['booking_id']);
        notify_staff((int)$b['zone_id'], 'delivery', 'حاج ينتظر متطوع', 'مرّت ' . DISPATCH_PHASE1_MIN . ' دقايق وما قبل أحد توصيل العربة #' . $b['cart_id'] . ' للحاج عند «' . ($b['pickup_note'] ?: $b['zone_name']) . '».', (int)$b['booking_id']);
    }
    // ج-1) تنبيه قبل السحب: مرّت 7 دقايق وما مسح العربة → «باقي 3 دقايق» (يوصله بالتنبيهات وبالبريد)
    foreach (rows("SELECT t.booking_id, t.driver_id, t.cart_id, z.zone_name FROM TRIP_ASSIGNMENT t JOIN BOOKING b ON b.booking_id = t.booking_id
                   JOIN `ZONE` z ON z.zone_id = b.zone_id
                   WHERE b.service IS NOT NULL AND b.status = 'pending_pickup' AND t.stage = 'accepted' AND t.warned_at IS NULL
                   AND t.accepted_at < NOW() - INTERVAL " . (TRIP_CART_MAX_MIN - 3) . " MINUTE") as $r) {
        q("UPDATE TRIP_ASSIGNMENT SET warned_at = NOW() WHERE booking_id = ? AND driver_id = ?", 'ii', [(int)$r['booking_id'], (int)$r['driver_id']]);
        notify_volunteer((int)$r['driver_id'], 'تنبيه: باقي 3 دقايق', 'ما استلمت العربة #' . (int)$r['cart_id'] . ' من «' . $r['zone_name'] . '» للحين. امسح الـ QR الملصق عليها خلال 3 دقايق، وإلا تنتقل المهمة لمتطوع ثاني.', (int)$r['booking_id']);
    }
    // ج) متطوع قبل وما استلم العربة خلال 10 دقايق: تنسحب منه ونرسل لغيره
    foreach (rows("SELECT t.booking_id, t.driver_id FROM TRIP_ASSIGNMENT t JOIN BOOKING b ON b.booking_id = t.booking_id
                   WHERE b.service IS NOT NULL AND b.status = 'pending_pickup' AND t.stage = 'accepted'
                   AND t.accepted_at < NOW() - INTERVAL " . TRIP_CART_MAX_MIN . " MINUTE") as $r) {
        trip_unassign((int)$r['booking_id'], (int)$r['driver_id'], 'timeout');
    }
    // د) المتطوع معه العربة وتأخر كثير: تنبيه للمشرف مرة وحدة
    foreach (rows("SELECT b.booking_id FROM BOOKING b JOIN TRIP_ASSIGNMENT t ON t.booking_id = b.booking_id
                   WHERE b.service IS NOT NULL AND b.status = 'pending_pickup' AND t.stage = 'cart_assigned' AND b.late_alert_at IS NULL
                   AND t.cart_assigned_at < NOW() - INTERVAL 25 MINUTE") as $r) {
        q("UPDATE BOOKING SET late_alert_at = NOW() WHERE booking_id = ?", 'i', [(int)$r['booking_id']]);
        $b = booking_detail((int)$r['booking_id']);
        notify_volunteer((int)$b['driver_id'], 'الحاج ينتظرك', 'العربة #' . $b['cart_id'] . ' معك من 25 دقيقة والحاج للحين ينتظر. لو فيه مشكلة اتصل عليه أو على المشرف.', (int)$b['booking_id']);
        notify_staff((int)$b['zone_id'], 'delivery', 'توصيل متأخر', 'المتطوع ' . $b['driver_name'] . ' استلم العربة #' . $b['cart_id'] . ' من 25 دقيقة وما سلّمها للحاج للحين. تواصلوا معه.', (int)$b['booking_id']);
    }
    shift_housekeeping();
}

// خصوصية الحاج: المتطوع يشوف بياناته (الجوال، الحالة الصحية، جهات الطوارئ) بس وهو في المهمة.
// توصيل فقط: تختفي أول ما يستلم الحاج العربة. مع دفّاع: تختفي لما تنتهي الرحلة.
// فريق العمليات (المدير ومشرف المنطقة) يشوفها دائمًا لأن العربة مسؤوليتهم.
function volunteer_sees_pilgrim(array $b) {
    $t = trip_by_booking((int)$b['booking_id']);
    if ($t) return in_array($t['stage'], ['accepted', 'cart_assigned', 'met'], true);
    return in_array($b['status'], ['pending_pickup', 'active', 'overdue'], true);
}
// العربات اللي استلمها المتطوع من الحجاج آخر 24 ساعة: يشوف اسم الحاج وجواله لو لقى غرض نسيه في العربة
function recent_collections_contacts($driver_id) {
    return rows("SELECT cc.cart_id, cc.done_at, u.full_name, u.phone, u.country_code FROM CART_COLLECTION cc
                 JOIN BOOKING b ON b.booking_id = cc.booking_id JOIN `USER` u ON u.user_id = b.renter_id
                 WHERE cc.driver_id = ? AND cc.status = 'done' AND cc.done_at > NOW() - INTERVAL 24 HOUR ORDER BY cc.done_at DESC LIMIT 5", 'i', [(int)$driver_id]);
}

// تنبيه للمتطوع: داخل الموقع/التطبيق + بريد إلكتروني (يوصله حتى لو الموقع مو مفتوح عنده).
// البريد يعتمد على إن الاستضافة تسمح بالإرسال (mail)، ولو ما سمحت يكفي التنبيه الداخلي.
function notify_volunteer($driver_id, $title, $body, $booking_id = null) {
    notify((int)$driver_id, 'delivery', $title, $body, $booking_id);
    send_alert_email((int)$driver_id, $title, $body);
}
function send_alert_email($user_id, $title, $body) {
    if (!EMAIL_ALERTS || !function_exists('mail')) return false;
    $email = scalar("SELECT email FROM `USER` WHERE user_id = ?", 'i', [(int)$user_id]);
    if (!$email || !filter_var($email, FILTER_VALIDATE_EMAIL) || preg_match('/@khatwa-hajj\.sa$/i', $email)) return false; // الحسابات التجريبية ما نرسل لها
    $host = preg_replace('/[^a-z0-9.\-]/i', '', $_SERVER['HTTP_HOST'] ?? 'khotwat-haj.atwebpages.com');
    $link = 'http://' . $host . '/website/driver_requests.php';
    $headers = "From: =?UTF-8?B?" . base64_encode('خطوة حاج') . "?= <noreply@" . $host . ">\r\nMIME-Version: 1.0\r\nContent-Type: text/plain; charset=UTF-8";
    return @mail($email, '=?UTF-8?B?' . base64_encode('خطوة حاج: ' . $title) . '?=', $body . "\n\nافتح صفحة المتطوع: " . $link, $headers);
}

// المتطوع ينسحب من المهمة (اعتذر أو تأخر): الحاج يرجع للبحث، والبحث يبدأ لكل الحرم مع 15 دقيقة جديدة
function trip_unassign($booking_id, $driver_id, $why = 'release') {
    $done = in_tx(function () use ($booking_id, $driver_id) {
        $u = q("UPDATE BOOKING SET driver_id = NULL, driver_status = 'searching', search_started_at = NOW(), dispatch_phase = 2,
                pickup_deadline = NOW() + INTERVAL " . DELIVERY_DEADLINE_MIN . " MINUTE
                WHERE booking_id = ? AND driver_id = ? AND status = 'pending_pickup'", 'ii', [(int)$booking_id, (int)$driver_id]);
        if ($u->affected_rows !== 1) return false;
        q("DELETE FROM TRIP_ASSIGNMENT WHERE booking_id = ? AND driver_id = ? AND stage = 'accepted'", 'ii', [(int)$booking_id, (int)$driver_id]);
        q("UPDATE DRIVER_REQUEST SET status = 'rejected', responded_at = NOW() WHERE booking_id = ? AND driver_id = ?", 'ii', [(int)$booking_id, (int)$driver_id]);
        return true;
    });
    if (!$done) return false;
    $b = booking_detail($booking_id);
    if ($why === 'timeout') {
        notify_volunteer((int)$driver_id, 'انسحبت منك المهمة', 'ما استلمت العربة #' . $b['cart_id'] . ' خلال ' . TRIP_CART_MAX_MIN . ' دقايق، فأرسلنا الطلب لمتطوع ثاني.', (int)$booking_id);
        notify_staff((int)$b['zone_id'], 'delivery', 'متطوع ما تحرك', 'متطوع قبل توصيل العربة #' . $b['cart_id'] . ' وما استلمها خلال ' . TRIP_CART_MAX_MIN . ' دقايق، وانسحبت منه المهمة.', (int)$booking_id);
    }
    notify((int)$b['renter_id'], 'trip', 'نبحث لك عن متطوع ثاني', 'المتطوع السابق ما قدر يكمل، وأرسلنا طلبك لكل متطوعي الحرم الحين.', (int)$booking_id);
    dispatch_delivery($b, 2);
    return true;
}
function trip_release($driver_id) {
    $b = trip_driver_booking($driver_id);
    if (!$b || !booking_is_delivery($b)) return [false, 'ما عندك مهمة تقدر تعتذر عنها.', null];
    $t = trip_by_booking($b['booking_id']);
    if (!$t || $t['stage'] !== 'accepted') return [false, 'استلمت العربة خلاص. لو صار عندك ظرف تواصل مع مشرف المنطقة يسند المهمة لغيرك.', null];
    if (!trip_unassign((int)$b['booking_id'], (int)$driver_id, 'release')) return [false, 'تعذّر الاعتذار، حاول مرة ثانية.', null];
    return [true, 'تم الاعتذار عن المهمة، ورجع الطلب لباقي المتطوعين.', null];
}

// ---------------------------------------------------------------------
// خطوات التوصيل
// ---------------------------------------------------------------------
// المتطوع وصل لمكان الحاج ومعه العربة
function trip_arrive($driver_id) {
    $b = trip_driver_booking($driver_id);
    if (!$b || !booking_is_delivery($b)) return [false, 'ما عندك مهمة توصيل مفتوحة.', null];
    $t = trip_by_booking($b['booking_id']);
    if (!$t || (int)$t['driver_id'] !== (int)$driver_id || $t['stage'] !== 'cart_assigned') return [false, 'امسح QR العربة أول من نقطة التوزيع.', null];
    if (!$t['arrived_at']) {
        q("UPDATE TRIP_ASSIGNMENT SET arrived_at = NOW() WHERE booking_id = ?", 'i', [(int)$b['booking_id']]);
        $d = load_user($driver_id);
        notify((int)$b['renter_id'], 'trip', 'المتطوع وصل عندك', $d['full_name'] . ' وصل لمكانك بالعربة #' . (int)$t['cart_id'] . '. امسح QR الملصق على العربة من تذكرتك عشان تأكد الاستلام.', (int)$b['booking_id']);
    }
    return [true, 'تم. خلّ الحاج يمسح QR العربة من تذكرته، أو امسح أنت رمز الحاج من تذكرته.', null];
}
// تسليم العربة للحاج: by = pilgrim_scan (الحاج مسح QR العربة) | driver_scan (المتطوع مسح رمز الحاج)
function delivery_handover(array $b, $by) {
    $t = trip_by_booking($b['booking_id']);
    if (!$t || $t['stage'] !== 'cart_assigned') return [false, 'المتطوع لسّا ما استلم العربة من نقطة التوزيع.', null];
    $push = $b['service'] === 'push';
    $ok = in_tx(function () use ($b, $by, $push) {
        $u = q("UPDATE BOOKING SET status='active', picked_up_at=NOW(), due_at=NOW() + INTERVAL " . RETURN_DUE_HOURS . " HOUR, delivered_at=NOW(), delivered_by=?
                WHERE booking_id=? AND status='pending_pickup'", 'si', [$by, (int)$b['booking_id']]);
        if ($u->affected_rows !== 1) return false;
        if ($push) q("UPDATE TRIP_ASSIGNMENT SET stage='met', met_at=NOW(), arrived_at=COALESCE(arrived_at, NOW()), delivered_at=NOW() WHERE booking_id=?", 'i', [(int)$b['booking_id']]);
        else q("UPDATE TRIP_ASSIGNMENT SET stage='delivered', met_at=NOW(), arrived_at=COALESCE(arrived_at, NOW()), delivered_at=NOW(), ended_at=NOW(), ended_by=driver_id WHERE booking_id=?", 'i', [(int)$b['booking_id']]);
        return true;
    });
    if (!$ok) return [false, 'تم تأكيد الاستلام من قبل.', null];
    $cid = (int)$b['cart_id']; $did = (int)$t['driver_id'];
    if ($push) {
        notify((int)$b['renter_id'], 'trip', 'استلمت العربة', 'استلمت العربة #' . $cid . ' والمتطوع ' . $t['driver_name'] . ' معك. رحلة موفقة.', (int)$b['booking_id']);
        notify($did, 'trip', 'تم تسليم العربة للحاج', 'الحاج استلم العربة #' . $cid . '. كمّل معه، ولما توصله وجهته اضغط «إنهاء الرحلة».', (int)$b['booking_id']);
        return [true, 'تم تأكيد الاستلام. المتطوع معك الحين.', null];
    }
    notify((int)$b['renter_id'], 'trip', 'استلمت العربة', 'استلمت العربة #' . $cid . '. لما تخلص اضغط «أبي أسلّم العربة هنا» في تذكرتك، ونرسل لك متطوع يستلمها من مكانك.', (int)$b['booking_id']);
    notify($did, 'trip', 'تم التسليم، شكرًا لك', 'الحاج استلم العربة #' . $cid . ' وانتهت مهمتك. صرت متاح لطلب جديد.', (int)$b['booking_id']);
    return [true, 'تم تأكيد استلام العربة #' . $cid . '. تقدر تستخدمها ' . RETURN_DUE_HOURS . ' ساعات.', null];
}
// الحاج يمسح QR العربة (الملصق عليها) لما يجيه المتطوع
function pilgrim_confirm_cart($user_id, $booking_id, $code) {
    run_housekeeping();
    $b = booking_detail($booking_id);
    if (!$b || (int)$b['renter_id'] !== (int)$user_id) return [false, 'الحجز غير موجود.', null];
    if (!booking_is_delivery($b) || $b['status'] !== 'pending_pickup') return [false, 'هذا الحجز مو بانتظار توصيل العربة.', null];
    $c = cart_by_code($code);
    if (!$c) return [false, 'الكود غير صحيح. امسح QR الملصق على العربة (يبدأ بـ KC).', null];
    if ((int)$c['cart_id'] !== (int)$b['cart_id']) return [false, 'هذي العربة رقم ' . (int)$c['cart_id'] . '، وعربتك رقم ' . (int)$b['cart_id'] . '. تأكد من المتطوع.', null];
    [$ok, $msg] = delivery_handover($b, 'pilgrim_scan');
    return [$ok, $msg, booking_public(booking_detail($booking_id))];
}
// الحاج يحدّث موقعه وهو ينتظر (تحرك، أو الدبوس مو دقيق)
function booking_update_location($user_id, $booking_id, $lat, $lng, $note = null) {
    [$lat, $lng] = demo_map_point($lat, $lng);
    $b = booking_detail($booking_id);
    if (!$b || (int)$b['renter_id'] !== (int)$user_id) return [false, 'الحجز غير موجود.', null];
    if (!booking_is_delivery($b) || $b['status'] !== 'pending_pickup') return [false, 'تقدر تحدّث موقعك قبل ما توصلك العربة فقط.', null];
    if (!in_service_area($lat, $lng)) return [false, service_area_msg(), null];
    $note = $note !== null ? clean_place_note($note) : $b['pickup_note'];
    q("UPDATE BOOKING SET pickup_lat = ?, pickup_lng = ?, pickup_note = ? WHERE booking_id = ?", 'ddsi', [(float)$lat, (float)$lng, $note, (int)$booking_id]);
    if ($b['driver_id']) notify((int)$b['driver_id'], 'trip', 'الحاج حدّث موقعه', 'موقع الحاج الجديد: «' . ($note ?: 'على الخريطة') . '». افتح المهمة وشوف الطريق.', (int)$booking_id);
    return [true, 'تم تحديث موقعك' . ($b['driver_id'] ? '، ووصل للمتطوع.' : '.'), booking_public(booking_detail($booking_id))];
}

// ---------------------------------------------------------------------
// الحالة الحية (الخريطة): للحاج والمتطوع والفريق
// ---------------------------------------------------------------------
function delivery_live(array $b, $viewer = 'pilgrim') {
    $t = trip_by_booking($b['booking_id']);
    $pt = delivery_point($b);
    $depot = row("SELECT zone_id, zone_name, lat, lng FROM `ZONE` WHERE zone_id = ?", 'i', [(int)$b['zone_id']]);
    $stage = $b['status'] === 'pending_pickup' ? ($t ? $t['stage'] : 'searching') : ($t ? $t['stage'] : $b['status']);
    if (in_array($b['status'], ['cancelled', 'expired'], true)) $stage = 'cancelled';
    if ($stage === 'cart_assigned' && !empty($t['arrived_at'])) $stage = 'arrived';
    $out = ['booking_id' => (int)$b['booking_id'], 'status' => $b['status'], 'stage' => $stage, 'service' => $b['service'] ?? null,
            'pilgrim' => $pt ? ['lat' => $pt[0], 'lng' => $pt[1], 'note' => $b['pickup_note'] ?? null] : null,
            'depot' => $depot && $depot['lat'] !== null ? ['name' => $depot['zone_name'], 'lat' => (float)$depot['lat'], 'lng' => (float)$depot['lng']] : null,
            'cart_id' => (int)$b['cart_id'], 'volunteer' => null, 'distance_m' => null, 'eta_min' => null, 'nearby' => [],
            'search_seconds_left' => null, 'phase' => (int)($b['dispatch_phase'] ?? 0)];
    if ($stage === 'searching' && $b['status'] === 'pending_pickup') {
        $out['search_seconds_left'] = max(0, DELIVERY_MAX_WAIT_MIN * 60 - (time() - strtotime($b['search_started_at'] ?: $b['created_at'])));
        // نقاط المتطوعين المتاحين حولك (بدون أسماء — خصوصية)، مقرّبة لـ ~30 متر
        if ($pt) foreach (available_volunteers() as $v) {
            if ($v['lat'] === null) continue;
            $m = meters_between($pt[0], $pt[1], (float)$v['lat'], (float)$v['lng']);
            if ($m <= 1500) $out['nearby'][] = ['lat' => round((float)$v['lat'], 4), 'lng' => round((float)$v['lng'], 4), 'm' => $m];
        }
        usort($out['nearby'], function ($a, $c) { return $a['m'] <=> $c['m']; });
        $out['nearby'] = array_slice($out['nearby'], 0, 25);
    }
    if ($t && in_array($stage, ['accepted', 'cart_assigned', 'arrived'], true)) {
        $p = driver_point((int)$t['driver_id']);
        $fresh = scalar("SELECT TIMESTAMPDIFF(SECOND, loc_at, NOW()) FROM DRIVER WHERE driver_id = ?", 'i', [(int)$t['driver_id']]);
        $d = load_user((int)$t['driver_id']);
        $avg = scalar("SELECT ROUND(AVG(stars),1) FROM RATING WHERE target_type = 'driver' AND target_id = ?", 'i', [(int)$t['driver_id']]);
        $out['volunteer'] = ['name' => $d['full_name'], 'phone' => full_phone($d), 'photo_url' => $d['photo_url'],
            'sign_language' => (bool)$d['sign_language'], 'first_aid' => (bool)$d['first_aid'], 'rating' => $avg !== null ? (float)$avg : null,
            'tasks' => volunteer_task_count((int)$t['driver_id']), 'organization' => $d['organization_name'],
            'lat' => $p && $p['lat'] !== null ? (float)$p['lat'] : null, 'lng' => $p && $p['lat'] !== null ? (float)$p['lng'] : null,
            'loc_age_sec' => $fresh !== null ? (int)$fresh : null];
        if ($pt && $p && $p['lat'] !== null) {
            $toPilgrim = meters_between((float)$p['lat'], (float)$p['lng'], $pt[0], $pt[1]);
            if ($stage === 'accepted' && $out['depot']) {
                $a = meters_between((float)$p['lat'], (float)$p['lng'], $out['depot']['lat'], $out['depot']['lng']);
                $c = meters_between($out['depot']['lat'], $out['depot']['lng'], $pt[0], $pt[1]);
                $out['distance_m'] = $a + $c;
                $out['eta_min'] = max(1, (int)ceil($a / WALK_M_PER_MIN + $c / CART_M_PER_MIN) + 1); // +1 دقيقة لاستلام العربة
            } elseif ($stage === 'cart_assigned') {
                $out['distance_m'] = $toPilgrim;
                $out['eta_min'] = max(1, (int)ceil($toPilgrim / CART_M_PER_MIN));
            } else {
                $out['distance_m'] = $toPilgrim; $out['eta_min'] = 0;
            }
        }
    }
    return $out;
}
function delivery_stage_label($stage, $service = 'deliver') {
    return ['searching' => 'نبحث لك عن متطوع', 'accepted' => 'المتطوع رايح ياخذ العربة', 'cart_assigned' => 'المتطوع استلم العربة وجايك',
            'arrived' => 'المتطوع عندك', 'delivered' => 'استلمت العربة', 'met' => 'استلمت العربة والمتطوع معك', 'ended' => 'انتهت الرحلة',
            'closed' => 'انتهت الرحلة', 'cancelled' => 'أُلغي الطلب', 'active' => 'العربة معك'][$stage] ?? $stage;
}
// مراحل التوصيل (للحاج والمتطوع)
function delivery_steps_html($stage, array $t = null) {
    $steps = [['searching', 'magnifying-glass', 'البحث عن متطوع', null], ['accepted', 'user-check', 'قبل المتطوع', 'accepted_at'],
              ['cart_assigned', 'person-walking-arrow-right', 'استلم العربة وفي الطريق', 'cart_assigned_at'], ['arrived', 'location-dot', 'وصل لمكانك', 'arrived_at'],
              ['delivered', 'handshake', 'استلمت العربة', 'delivered_at']];
    if ($stage === 'cancelled') return '<div class="trip-steps cancelled"><i class="fa-solid fa-ban"></i> أُلغي الطلب</div>';
    $order = ['searching' => 1, 'accepted' => 2, 'cart_assigned' => 3, 'arrived' => 4, 'delivered' => 5, 'met' => 5, 'ended' => 6, 'closed' => 6, 'active' => 6];
    $cur = $order[$stage] ?? 1;
    $h = '<ol class="trip-steps">';
    foreach ($steps as $i => [$k, $icon, $label, $tk]) {
        $state = $cur > $i + 1 ? 'done' : ($cur === $i + 1 ? 'on' : '');
        $time = $tk && $t && !empty($t[$tk]) ? $t[$tk] : null;
        $h .= '<li class="' . $state . '"><span><i class="fa-solid fa-' . $icon . '"></i></span><b>' . e($label) . '</b>' . ($time ? '<small>' . e(date('H:i', strtotime($time))) . '</small>' : '') . '</li>';
    }
    return $h . '</ol>';
}

// ---------------------------------------------------------------------
// المناوبات وساعات التطوع
// ---------------------------------------------------------------------
function shift_hours_options() { return [1 => 'ساعة', 2 => 'ساعتين', 3 => '3 ساعات', 4 => '4 ساعات']; }
function open_shift($driver_id) {
    return row("SELECT * FROM VOLUNTEER_SHIFT WHERE driver_id = ? AND ended_at IS NULL ORDER BY shift_id DESC LIMIT 1", 'i', [(int)$driver_id]);
}
function shift_start($driver_id, $hours) {
    $hours = array_key_exists((int)$hours, shift_hours_options()) ? (int)$hours : 2;
    q("UPDATE VOLUNTEER_SHIFT SET ended_at = NOW() WHERE driver_id = ? AND ended_at IS NULL", 'i', [(int)$driver_id]);
    q("INSERT INTO VOLUNTEER_SHIFT (driver_id, started_at, planned_end_at) VALUES (?, NOW(), NOW() + INTERVAL ? HOUR)", 'ii', [(int)$driver_id, $hours]);
    q("UPDATE DRIVER SET shift_end_at = NOW() + INTERVAL ? HOUR WHERE driver_id = ?", 'ii', [$hours, (int)$driver_id]);
    return $hours;
}
function shift_end($driver_id) {
    q("UPDATE VOLUNTEER_SHIFT SET ended_at = NOW() WHERE driver_id = ? AND ended_at IS NULL", 'i', [(int)$driver_id]);
    q("UPDATE DRIVER SET shift_end_at = NULL WHERE driver_id = ?", 'i', [(int)$driver_id]);
}
function shift_extend($driver_id, $hours = 1) {
    $s = open_shift($driver_id);
    if (!$s) return [false, 'ما عندك مناوبة مفتوحة. فعّل «متاح» أول.', null];
    $hours = max(1, min(4, (int)$hours));
    q("UPDATE VOLUNTEER_SHIFT SET planned_end_at = GREATEST(planned_end_at, NOW()) + INTERVAL ? HOUR WHERE shift_id = ?", 'ii', [$hours, (int)$s['shift_id']]);
    q("UPDATE DRIVER SET shift_end_at = (SELECT planned_end_at FROM VOLUNTEER_SHIFT WHERE shift_id = ?) WHERE driver_id = ?", 'ii', [(int)$s['shift_id'], (int)$driver_id]);
    return [true, 'تم تمديد مناوبتك ' . ar_hours($hours * 60) . '. جزاك الله خير.', null];
}
function set_daily_goal($driver_id, $hours) {
    $min = (float)$hours > 0 ? (int)round(min(12, (float)$hours) * 60) : null;
    q("UPDATE DRIVER SET daily_goal_min = ? WHERE driver_id = ?", 'ii', [$min, (int)$driver_id]);
    return [true, $min ? 'تم حفظ هدفك اليومي: ' . ar_hours($min) . '.' : 'تم إلغاء الهدف اليومي.', null];
}
// صياغة عربية صحيحة لعدد الساعات: ساعة، ساعتين، 3 ساعات، 11 ساعة، ساعة ونص…
function ar_hours($min) {
    $min = (int)$min; $h = intdiv($min, 60); $m = $min % 60;
    $hs = $h === 0 ? '' : ($h === 1 ? 'ساعة' : ($h === 2 ? 'ساعتين' : ($h <= 10 ? $h . ' ساعات' : $h . ' ساعة')));
    if (!$m) return $hs;
    if ($m === 30) return $h ? $hs . ' ونص' : 'نص ساعة';
    return $h ? $hs . ' و' . $m . ' دقيقة' : $m . ' دقيقة';
}
// يُستدعى مع كل تحديث لموقع المتطوع: نحسب الوقت بس لو هو داخل منطقة الخدمة وموقعه متصل
function shift_ping($driver_id, $lat, $lng) {
    $s = open_shift($driver_id);
    if (!$s) return;
    $add = 0;
    if ($s['last_ping_at'] && in_service_area($lat, $lng)) {
        $gap = time() - strtotime($s['last_ping_at']);
        $add = max(0, min(SHIFT_PING_MAX_SEC, $gap));
    }
    q("UPDATE VOLUNTEER_SHIFT SET active_seconds = active_seconds + ?, last_ping_at = NOW() WHERE shift_id = ?", 'ii', [$add, (int)$s['shift_id']]);
}
// انتهت المدة اللي اختارها المتطوع: يصير غير متاح (ما تنقطع مهمته الحالية)
function shift_housekeeping() {
    foreach (rows("SELECT d.driver_id FROM DRIVER d WHERE d.is_online = 1 AND d.shift_end_at IS NOT NULL AND d.shift_end_at < NOW()") as $d) {
        q("UPDATE DRIVER SET is_online = 0 WHERE driver_id = ?", 'i', [(int)$d['driver_id']]);
        shift_end((int)$d['driver_id']);
        notify((int)$d['driver_id'], 'volunteer', 'انتهت مناوبتك', 'خلصت المدة اللي اخترتها، وصرت غير متاح للطلبات الجديدة. جزاك الله خير على وقتك. تقدر تبدأ مناوبة ثانية متى ما حبيت.');
    }
}
function volunteer_task_count($driver_id) {
    return (int)scalar("SELECT COUNT(*) FROM TRIP_ASSIGNMENT WHERE driver_id = ? AND stage IN ('delivered','met','ended','closed')", 'i', [(int)$driver_id])
         + (int)scalar("SELECT COUNT(*) FROM CART_COLLECTION WHERE driver_id = ? AND status = 'done'", 'i', [(int)$driver_id]);
}
// ساعات التطوع: اليوم + الإجمالي + الهدف اليومي + المناوبة الحالية
function volunteer_stats($driver_id) {
    $today = (int)scalar("SELECT COALESCE(SUM(active_seconds),0) FROM VOLUNTEER_SHIFT WHERE driver_id = ? AND started_at >= CURDATE()", 'i', [(int)$driver_id]);
    $total = (int)scalar("SELECT COALESCE(SUM(active_seconds),0) FROM VOLUNTEER_SHIFT WHERE driver_id = ?", 'i', [(int)$driver_id]);
    $d = row("SELECT daily_goal_min, shift_end_at, TIMESTAMPDIFF(SECOND, NOW(), shift_end_at) AS shift_left FROM DRIVER WHERE driver_id = ?", 'i', [(int)$driver_id]);
    $goal = $d && $d['daily_goal_min'] ? (int)$d['daily_goal_min'] * 60 : null;
    return ['today_seconds' => $today, 'total_seconds' => $total, 'goal_seconds' => $goal,
            'goal_pct' => $goal ? min(100, (int)round($today * 100 / $goal)) : null,
            'tasks' => volunteer_task_count($driver_id),
            'tasks_today' => (int)scalar("SELECT COUNT(*) FROM TRIP_ASSIGNMENT WHERE driver_id = ? AND stage IN ('delivered','met','ended','closed') AND accepted_at >= CURDATE()", 'i', [(int)$driver_id])
                           + (int)scalar("SELECT COUNT(*) FROM CART_COLLECTION WHERE driver_id = ? AND status = 'done' AND done_at >= CURDATE()", 'i', [(int)$driver_id]),
            'shift_end_at' => $d['shift_end_at'] ?? null, 'shift_seconds_left' => isset($d['shift_left']) && $d['shift_left'] !== null ? max(0, (int)$d['shift_left']) : null];
}
function fmt_hours($sec) {
    $sec = (int)$sec; $h = intdiv($sec, 3600); $m = intdiv($sec % 3600, 60);
    if ($h && $m) return $h . ' س ' . $m . ' د';
    return $h ? $h . ' ساعة' : $m . ' دقيقة';
}

// ---------------------------------------------------------------------
// لوحة الفريق: الخريطة الحية
// ---------------------------------------------------------------------
function ops_live_data(array $staff) {
    run_housekeeping();
    [$bw, $bt, $bp] = staff_zone_filter($staff, 'b.zone_id');
    $deliveries = [];
    foreach (rows("SELECT b.booking_id FROM BOOKING b WHERE b.service IS NOT NULL AND b.status = 'pending_pickup' AND $bw ORDER BY b.booking_id", $bt, $bp) as $r) {
        $b = booking_detail((int)$r['booking_id']);
        $l = delivery_live($b, 'staff');
        $l['pilgrim_name'] = $b['renter_name']; $l['phone'] = full_phone(['phone' => $b['renter_phone'], 'country_code' => $b['renter_cc']]);
        $l['stage_label'] = delivery_stage_label($l['stage']); $l['waited_min'] = (int)floor((time() - strtotime($b['created_at'])) / 60);
        $l['access_text'] = access_needs_text($b['renter_access'] ?? null);
        $deliveries[] = $l;
    }
    $vols = [];
    foreach (rows("SELECT d.driver_id, u.full_name, d.loc_at, " . driver_loc_sql() . ", d.driver_id IN (" . driver_busy_ids_sql() . ") AS busy
                   FROM DRIVER d JOIN `USER` u ON u.user_id = d.driver_id LEFT JOIN `ZONE` z ON z.zone_id = d.current_zone_id
                   WHERE d.status = 'approved' AND d.is_online = 1") as $v) {
        if ($v['lat'] === null) continue;
        $vols[] = ['name' => $v['full_name'], 'lat' => (float)$v['lat'], 'lng' => (float)$v['lng'], 'busy' => (bool)$v['busy']];
    }
    $depots = array_map(function ($z) { return ['name' => $z['zone_name'], 'lat' => (float)$z['lat'], 'lng' => (float)$z['lng'], 'carts' => (int)$z['carts_available']]; },
                        array_values(array_filter(zone_overview(), function ($z) { return $z['zone_type'] === 'gate' && $z['lat'] !== null && $z['status'] !== 'closed'; })));
    return ['deliveries' => $deliveries, 'collections' => list_collections(), 'volunteers' => $vols, 'depots' => $depots,
            'center' => ['lat' => MAKKAH_LAT, 'lng' => MAKKAH_LNG], 'radius_m' => SERVICE_RADIUS_M];
}
