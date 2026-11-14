<?php
// ===========================================================
// hajj.php — موسم الحج: الخدمة لحملات الحج فقط
// - الحملة تسجّل (برقم الحملة/الترخيص) والمديرة تعتمدها.
// - متطوع الحج يسجّل برقم تصريحه ورقم الحملة اللي تابع لها، والحملة تعتمده.
// - الحملة تطلب عربات من نقطة حج (ZONE.zone_type = hajj) لأيام محددة → الفريق يعتمد ويسلّم العربات «عهدة».
// - كل عربة مربوطة بحاج معيّن ومتطوع، وتتفقّدها الحملة يوميًا (إجباري). العطل → استبدال من الفريق.
// يستخدمه الموقع والتطبيق (api/hajj.php).
// ===========================================================

const HAJJ_CHECK_REMIND_HOUR = 18;   // بعد الساعة 6 مساءً نذكّر الحملات اللي ما تفقّدت
const HAJJ_MAX_CARTS = 200;

function hajj_meta($k, $v = null) {
    if ($v === null) return scalar("SELECT v FROM APP_META WHERE k = ?", 's', [$k]);
    q("REPLACE INTO APP_META (k, v) VALUES (?, ?)", 'ss', [$k, (string)$v]);
    return $v;
}
// موسم الحج: من تاريخ لتاريخ (تحدده المديرة). خلاله يتوقف الحجز الفردي.
function hajj_season() {
    $s = hajj_meta('hajj_start'); $e = hajj_meta('hajj_end'); $t = date('Y-m-d');
    return ['start' => $s ?: null, 'end' => $e ?: null, 'active' => $s && $e && $t >= $s && $t <= $e];
}
function set_hajj_season(array $admin, $start, $end) {
    if ($admin['role'] !== 'admin') return [false, 'هذي الصلاحية لمدير النظام.'];
    if ($start === '' && $end === '') { hajj_meta('hajj_start', ''); hajj_meta('hajj_end', ''); return [true, 'تم إلغاء موسم الحج. الحجز الفردي متاح.']; }
    $ok = function ($d) { return (bool)preg_match('/^\d{4}-\d{2}-\d{2}$/', (string)$d) && strtotime($d); };
    if (!$ok($start) || !$ok($end) || $end < $start) return [false, 'اختر تاريخ بداية ونهاية صحيحين.'];
    hajj_meta('hajj_start', $start); hajj_meta('hajj_end', $end);
    return [true, 'تم حفظ موسم الحج من ' . $start . ' إلى ' . $end . '. خلاله الخدمة للحملات فقط.'];
}
function hajj_points() {
    return rows("SELECT zone_id, zone_name, lat, lng, capacity, status, (SELECT COUNT(*) FROM CART c WHERE c.zone_id = z.zone_id AND c.status = 'available') AS available
                 FROM `ZONE` z WHERE zone_type = 'hajj' AND status <> 'closed' ORDER BY zone_id");
}
function permit_types() { return ['work' => 'تصريح عمل / تطوع (منصة تصريح)', 'hajj' => 'حاج بتصريح نسك (يحج ويخدم حملته)']; }

// ---------- التسجيل ----------
function register_hajj_account(array $d, $type, $name, $email, $hash, $phone, $cc) {
    if ($type === 'campaign') {
        $cname = mb_substr(trim(strip_tags($d['campaign_name'] ?? '')), 0, 150);
        $lic = strtoupper(preg_replace('/[^0-9A-Za-z\-]/', '', (string)($d['license_no'] ?? '')));
        $cnt = max(0, (int)($d['pilgrims_count'] ?? 0)) ?: null;
        if (mb_strlen($cname) < 3) return [false, 'اكتب اسم الحملة.', null];
        if (strlen($lic) < 3) return [false, 'اكتب رقم الحملة / الترخيص.', null];
        if (row("SELECT 1 FROM CAMPAIGN WHERE license_no = ?", 's', [$lic])) return [false, 'رقم الحملة مسجّل من قبل.', null];
        $uid = in_tx(function () use ($name, $email, $hash, $phone, $cc, $cname, $lic, $cnt) {
            global $conn;
            q("INSERT INTO `USER` (full_name, email, password, phone, country_code, user_type) VALUES (?,?,?,?,?,'campaign')", 'sssss', [$name, $email, $hash, $phone, $cc]);
            $uid = (int)$conn->insert_id;
            q("INSERT INTO CAMPAIGN (campaign_id, campaign_name, license_no, pilgrims_count) VALUES (?,?,?,?)", 'issi', [$uid, $cname, $lic, $cnt]);
            return $uid;
        });
        foreach (rows("SELECT staff_id FROM STAFF WHERE staff_role = 'admin' AND status = 'approved'") as $a) {
            notify((int)$a['staff_id'], 'campaign', 'تسجيل حملة جديدة', 'حملة «' . $cname . '» (رقم ' . $lic . ') تنتظر الاعتماد.');
        }
        return [true, 'تم إرسال طلب تسجيل الحملة. بتقدر تدخل أول ما تعتمده إدارة خطوة حاج.', null];
    }
    // متطوع حج: رقم التصريح + رقم الحملة
    $permit = strtoupper(preg_replace('/[^0-9A-Za-z\-]/', '', (string)($d['permit_no'] ?? '')));
    $ptype = array_key_exists($d['permit_type'] ?? '', permit_types()) ? $d['permit_type'] : 'work';
    $lic = strtoupper(preg_replace('/[^0-9A-Za-z\-]/', '', (string)($d['license_no'] ?? '')));
    $outside = !empty($d['from_outside']) && $d['from_outside'] !== '0' ? 1 : 0;
    if (strlen($permit) < 4) return [false, 'اكتب رقم التصريح.', null];
    $c = row("SELECT campaign_id, campaign_name FROM CAMPAIGN WHERE license_no = ? AND status = 'approved'", 's', [$lic]);
    if (!$c) return [false, 'رقم الحملة غير صحيح أو الحملة غير معتمدة. اطلبه من مشرف حملتك.', null];
    $uid = in_tx(function () use ($name, $email, $hash, $phone, $cc, $c, $permit, $ptype, $outside) {
        global $conn;
        q("INSERT INTO `USER` (full_name, email, password, phone, country_code, user_type, gender) VALUES (?,?,?,?,?,'hajjvol','male')", 'sssss', [$name, $email, $hash, $phone, $cc]);
        $uid = (int)$conn->insert_id;
        q("INSERT INTO HAJJ_VOLUNTEER (volunteer_id, campaign_id, permit_no, permit_type, from_outside) VALUES (?,?,?,?,?)", 'iissi', [$uid, (int)$c['campaign_id'], $permit, $ptype, $outside]);
        return $uid;
    });
    notify((int)$c['campaign_id'], 'hajj_volunteer', 'متطوع حج جديد', $name . ' طلب الانضمام لحملتكم كمتطوع (تصريح ' . $permit . ').');
    return [true, 'تم إرسال طلبك لحملة «' . $c['campaign_name'] . '». بتقدر تدخل أول ما تعتمدك الحملة.', null];
}

// ---------- اعتماد الحملات والمتطوعين ----------
function admin_set_campaign_status(array $staff, $campaign_id, $status) {
    if ($staff['role'] !== 'admin') return [false, 'هذي الصلاحية لمدير النظام.'];
    if (!in_array($status, ['approved', 'rejected', 'suspended'], true)) return [false, 'إجراء غير صحيح.'];
    $c = row("SELECT campaign_name FROM CAMPAIGN WHERE campaign_id = ?", 'i', [(int)$campaign_id]);
    if (!$c) return [false, 'الحملة غير موجودة.'];
    q("UPDATE CAMPAIGN SET status = ?, approved_by = ?, approved_at = NOW() WHERE campaign_id = ?", 'sii', [$status, (int)$staff['user_id'], (int)$campaign_id]);
    if ($status === 'approved') notify((int)$campaign_id, 'campaign', 'تم اعتماد حملتكم', 'تقدرون الحين تطلبون عربات لحجاجكم وتضيفون متطوعيكم.');
    return [true, ['approved' => 'تم اعتماد', 'rejected' => 'تم رفض', 'suspended' => 'تم إيقاف'][$status] . ' حملة «' . $c['campaign_name'] . '».'];
}
function campaign_set_volunteer(array $campaign, $volunteer_id, $status) {
    if (!in_array($status, ['approved', 'rejected'], true)) return [false, 'إجراء غير صحيح.'];
    $r = q("UPDATE HAJJ_VOLUNTEER SET status = ? WHERE volunteer_id = ? AND campaign_id = ?", 'sii', [$status, (int)$volunteer_id, (int)$campaign['user_id']]);
    if ($r->affected_rows < 1) return [false, 'المتطوع غير موجود في حملتكم.'];
    if ($status === 'rejected') q("UPDATE HAJJ_CART SET volunteer_id = NULL WHERE volunteer_id = ? AND status = 'active'", 'i', [(int)$volunteer_id]);
    else notify((int)$volunteer_id, 'hajj_volunteer', 'تم اعتمادك', 'اعتمدتك حملة «' . $campaign['campaign_name'] . '» كمتطوع حج. تقدر تدخل الحين.');
    return [true, $status === 'approved' ? 'تم اعتماد المتطوع.' : 'تم رفض المتطوع.'];
}
// الحملة تضيف متطوع من عندها: حساب جاهز ومعتمد مباشرة، وتعطيه الإيميل وكلمة المرور
function campaign_add_volunteer(array $campaign, array $d) {
    if (($campaign['campaign_status'] ?? '') !== 'approved') return [false, 'الحملة غير معتمدة.'];
    $name  = mb_substr(trim(strip_tags($d['full_name'] ?? '')), 0, 100);
    $email = mb_strtolower(trim($d['email'] ?? ''));
    $phone = preg_replace('/[^0-9]/', '', (string)($d['phone'] ?? ''));
    $cc    = array_key_exists($d['country_code'] ?? '', country_codes()) ? $d['country_code'] : '+966';
    $pass  = (string)($d['password'] ?? '');
    $permit = strtoupper(preg_replace('/[^0-9A-Za-z\-]/', '', (string)($d['permit_no'] ?? '')));
    $ptype = array_key_exists($d['permit_type'] ?? '', permit_types()) ? $d['permit_type'] : 'work';
    $aid = !empty($d['first_aid']) && $d['first_aid'] !== '0' && $d['first_aid'] !== 'false' ? 1 : 0;
    if (mb_strlen($name) < 3) return [false, 'اكتب اسم المتطوع.'];
    if (!filter_var($email, FILTER_VALIDATE_EMAIL)) return [false, 'البريد الإلكتروني غير صحيح.'];
    if (strlen($phone) < 7 || strlen($phone) > 15) return [false, 'رقم الجوال غير صحيح.'];
    if (strlen($pass) < 8) return [false, 'كلمة المرور لازم تكون 8 أحرف على الأقل.'];
    if (strlen($permit) < 4) return [false, 'اكتب رقم التصريح.'];
    if (row("SELECT 1 FROM `USER` WHERE LOWER(email) = ?", 's', [$email])) return [false, 'البريد مسجّل من قبل.'];
    $hash = password_hash($pass, PASSWORD_DEFAULT);
    $cid = (int)$campaign['user_id'];
    in_tx(function () use ($name, $email, $hash, $phone, $cc, $aid, $cid, $permit, $ptype) {
        global $conn;
        q("INSERT INTO `USER` (full_name, email, password, phone, country_code, user_type, gender, first_aid) VALUES (?,?,?,?,?,'hajjvol','male',?)", 'sssssi', [$name, $email, $hash, $phone, $cc, $aid]);
        $uid = (int)$conn->insert_id;
        q("INSERT INTO HAJJ_VOLUNTEER (volunteer_id, campaign_id, permit_no, permit_type, status, added_by_campaign) VALUES (?,?,?,?,'approved',1)", 'iiss', [$uid, $cid, $permit, $ptype]);
    });
    return [true, 'تمت إضافة المتطوع ' . $name . '. يدخل بالبريد ' . $email . ' وكلمة المرور اللي كتبتوها.'];
}

// ---------- طلب العربات ----------
function hajj_request_create(array $campaign, array $d) {
    if (($campaign['campaign_status'] ?? '') !== 'approved') return [false, 'الحملة غير معتمدة.'];
    $n = (int)($d['carts_count'] ?? 0);
    $zone = row("SELECT zone_id, zone_name FROM `ZONE` WHERE zone_id = ? AND zone_type = 'hajj' AND status <> 'closed'", 'i', [(int)($d['zone_id'] ?? 0)]);
    $p = (string)($d['pickup_date'] ?? ''); $r = (string)($d['return_date'] ?? '');
    $date = function ($x) { return (bool)preg_match('/^\d{4}-\d{2}-\d{2}$/', $x) && strtotime($x); };
    if ($n < 1 || $n > HAJJ_MAX_CARTS) return [false, 'عدد العربات من 1 إلى ' . HAJJ_MAX_CARTS . '.'];
    if (!$zone) return [false, 'اختر نقطة الاستلام.'];
    if (!$date($p) || !$date($r) || $r < $p) return [false, 'اختر تاريخ استلام وإرجاع صحيحين.'];
    if ($p < date('Y-m-d')) return [false, 'تاريخ الاستلام لازم يكون اليوم أو بعده.'];
    $note = mb_substr(trim(strip_tags((string)($d['note'] ?? ''))), 0, 255) ?: null;
    q("INSERT INTO HAJJ_REQUEST (campaign_id, zone_id, carts_count, pickup_date, return_date, note) VALUES (?,?,?,?,?,?)", 'iiisss',
      [(int)$campaign['user_id'], (int)$zone['zone_id'], $n, $p, $r, $note]);
    notify_staff(null, 'hajj', 'طلب عربات من حملة', 'حملة «' . $campaign['campaign_name'] . '» طلبت ' . $n . ' عربة من «' . $zone['zone_name'] . '» (' . $p . ' إلى ' . $r . ').');
    return [true, 'تم إرسال طلب ' . $n . ' عربة. بنبلغكم أول ما يعتمده فريق خطوة حاج.'];
}
function hajj_request_cancel(array $campaign, $request_id) {
    $r = q("UPDATE HAJJ_REQUEST SET status = 'cancelled' WHERE request_id = ? AND campaign_id = ? AND status IN ('pending','approved')", 'ii', [(int)$request_id, (int)$campaign['user_id']]);
    return $r->affected_rows ? [true, 'تم إلغاء الطلب.'] : [false, 'ما يمديك تلغي هذا الطلب.'];
}
function hajj_request_decide(array $staff, $request_id, $approve) {
    if (!staff_can($staff['role'], 'fleet')) return [false, 'ما عندك صلاحية.'];
    $r = row("SELECT * FROM HAJJ_REQUEST WHERE request_id = ? AND status = 'pending'", 'i', [(int)$request_id]);
    if (!$r) return [false, 'الطلب غير موجود أو تم البت فيه.'];
    q("UPDATE HAJJ_REQUEST SET status = ?, decided_by = ?, decided_at = NOW() WHERE request_id = ?", 'sii', [$approve ? 'approved' : 'rejected', (int)$staff['user_id'], (int)$request_id]);
    notify((int)$r['campaign_id'], 'hajj', $approve ? 'تم اعتماد طلب العربات' : 'لم يتم اعتماد طلب العربات',
           $approve ? 'طلبكم رقم ' . $r['request_id'] . ' (' . $r['carts_count'] . ' عربة) معتمد. استلموها من النقطة يوم ' . $r['pickup_date'] . '.' : 'للاستفسار تواصلوا مع فريق خطوة حاج.');
    return [true, $approve ? 'تم اعتماد الطلب.' : 'تم رفض الطلب.'];
}
// تسليم العربات للحملة (عهدة): النظام يختار عربات متاحة من النقطة
function hajj_handover(array $staff, $request_id) {
    if (!staff_can($staff['role'], 'fleet')) return [false, 'ما عندك صلاحية.'];
    $r = row("SELECT * FROM HAJJ_REQUEST WHERE request_id = ? AND status = 'approved'", 'i', [(int)$request_id]);
    if (!$r) return [false, 'الطلب لازم يكون معتمد وما تسلّم.'];
    $ids = in_tx(function () use ($r) {
        $carts = rows("SELECT cart_id FROM CART WHERE zone_id = ? AND status = 'available' ORDER BY cart_id LIMIT ? FOR UPDATE", 'ii', [(int)$r['zone_id'], (int)$r['carts_count']]);
        if (count($carts) < (int)$r['carts_count']) return count($carts);
        $ids = [];
        foreach ($carts as $c) {
            q("UPDATE CART SET status = 'hajj', light_status = 'red', zone_id = NULL WHERE cart_id = ?", 'i', [(int)$c['cart_id']]);
            q("INSERT INTO HAJJ_CART (request_id, campaign_id, cart_id) VALUES (?,?,?)", 'iii', [(int)$r['request_id'], (int)$r['campaign_id'], (int)$c['cart_id']]);
            $ids[] = (int)$c['cart_id'];
        }
        q("UPDATE HAJJ_REQUEST SET status = 'handed' WHERE request_id = ?", 'i', [(int)$r['request_id']]);
        return $ids;
    });
    if (!is_array($ids)) return [false, 'العربات المتاحة في النقطة ' . $ids . ' فقط، والطلب ' . $r['carts_count'] . '. وفّر عربات في النقطة أول (المناطق والعربات).'];
    notify((int)$r['campaign_id'], 'hajj', 'استلمتم العربات', 'تم تسليم ' . count($ids) . ' عربة: ' . implode('، ', array_map(function ($i) { return '#' . $i; }, $ids)) . '. اربطوا كل عربة بحاج، وتفقّدوها يوميًا.');
    return [true, 'تم تسليم ' . count($ids) . ' عربة للحملة: ' . implode('، ', array_map(function ($i) { return '#' . $i; }, $ids)) . '.'];
}

// ---------- العربات عند الحملة ----------
function hajj_cart_row($hc_id) {
    return row("SELECT hc.*, c.campaign_name, c.license_no, u.full_name AS campaign_contact, u.phone AS campaign_phone, u.country_code AS campaign_cc,
                       v.full_name AS volunteer_name, v.phone AS volunteer_phone, v.country_code AS volunteer_cc, z.zone_name, r.return_date, r.zone_id
                FROM HAJJ_CART hc JOIN CAMPAIGN c ON c.campaign_id = hc.campaign_id JOIN `USER` u ON u.user_id = hc.campaign_id
                JOIN HAJJ_REQUEST r ON r.request_id = hc.request_id JOIN `ZONE` z ON z.zone_id = r.zone_id
                LEFT JOIN `USER` v ON v.user_id = hc.volunteer_id WHERE hc.hc_id = ?", 'i', [(int)$hc_id]);
}
function hajj_cart_public(array $h) {
    $today = date('Y-m-d');
    return [
        'hc_id' => (int)$h['hc_id'], 'cart_id' => (int)$h['cart_id'], 'request_id' => (int)$h['request_id'], 'status' => $h['status'],
        'campaign_id' => (int)$h['campaign_id'], 'campaign_name' => $h['campaign_name'] ?? null, 'license_no' => $h['license_no'] ?? null,
        'campaign_phone' => isset($h['campaign_phone']) ? full_phone(['phone' => $h['campaign_phone'], 'country_code' => $h['campaign_cc']]) : null,
        'pilgrim_name' => $h['pilgrim_name'], 'pilgrim_phone' => $h['pilgrim_phone'], 'camp_no' => $h['camp_no'], 'pilgrim_note' => $h['pilgrim_note'],
        'pilgrim_nationality' => $h['pilgrim_nationality'] ?? null, 'pilgrim_gender' => $h['pilgrim_gender'] ?? null,
        'pilgrim_age' => isset($h['pilgrim_age']) ? (int)$h['pilgrim_age'] : null, 'pilgrim_condition' => $h['pilgrim_condition'] ?? null,
        'pilgrim_access' => access_needs_array($h['pilgrim_access'] ?? null), 'pilgrim_access_text' => access_needs_text($h['pilgrim_access'] ?? null),
        'volunteer_first_aid' => (bool)($h['volunteer_first_aid'] ?? 0),
        'volunteer_id' => $h['volunteer_id'] ? (int)$h['volunteer_id'] : null, 'volunteer_name' => $h['volunteer_name'] ?? null,
        'volunteer_phone' => !empty($h['volunteer_phone']) ? full_phone(['phone' => $h['volunteer_phone'], 'country_code' => $h['volunteer_cc']]) : null,
        'zone_name' => $h['zone_name'] ?? null, 'return_date' => $h['return_date'] ?? null, 'handed_at' => $h['handed_at'],
        'last_check_date' => $h['last_check_date'], 'last_check_status' => $h['last_check_status'],
        'checked_today' => $h['last_check_date'] === $today, 'needs_replacement' => $h['status'] === 'active' && in_array($h['last_check_status'], ['damaged', 'lost'], true),
    ];
}
function hajj_carts_sql($where) {
    return "SELECT hc.*, c.campaign_name, c.license_no, u.phone AS campaign_phone, u.country_code AS campaign_cc,
                   v.full_name AS volunteer_name, v.phone AS volunteer_phone, v.country_code AS volunteer_cc, v.first_aid AS volunteer_first_aid, z.zone_name, r.return_date
            FROM HAJJ_CART hc JOIN CAMPAIGN c ON c.campaign_id = hc.campaign_id JOIN `USER` u ON u.user_id = hc.campaign_id
            JOIN HAJJ_REQUEST r ON r.request_id = hc.request_id JOIN `ZONE` z ON z.zone_id = r.zone_id
            LEFT JOIN `USER` v ON v.user_id = hc.volunteer_id WHERE $where ORDER BY hc.cart_id";
}
// ربط العربة بحاج ومتطوع (الحملة)
function hajj_assign(array $campaign, $hc_id, array $d) {
    $h = row("SELECT * FROM HAJJ_CART WHERE hc_id = ? AND campaign_id = ? AND status = 'active'", 'ii', [(int)$hc_id, (int)$campaign['user_id']]);
    if (!$h) return [false, 'العربة غير موجودة في عهدتكم.'];
    $name = mb_substr(trim(strip_tags((string)($d['pilgrim_name'] ?? ''))), 0, 100);
    $phone = preg_replace('/[^0-9+]/', '', (string)($d['pilgrim_phone'] ?? '')) ?: null;
    $camp = mb_substr(trim(strip_tags((string)($d['camp_no'] ?? ''))), 0, 30) ?: null;
    $note = mb_substr(trim(strip_tags((string)($d['pilgrim_note'] ?? ''))), 0, 255) ?: null;
    $nat = in_array($d['pilgrim_nationality'] ?? '', nationality_list(), true) ? $d['pilgrim_nationality'] : null;
    $gender = in_array($d['pilgrim_gender'] ?? '', ['male', 'female'], true) ? $d['pilgrim_gender'] : null;
    $age = (int)($d['pilgrim_age'] ?? 0); $age = $age >= 1 && $age <= 120 ? $age : null;
    $cond = in_array($d['pilgrim_condition'] ?? '', condition_types(), true) ? $d['pilgrim_condition'] : null;
    $acc = parse_access_needs($d['pilgrim_access'] ?? null);
    $vid = (int)($d['volunteer_id'] ?? 0) ?: null;
    if (mb_strlen($name) < 2) return [false, 'اكتب اسم الحاج.'];
    if ($vid && !row("SELECT 1 FROM HAJJ_VOLUNTEER WHERE volunteer_id = ? AND campaign_id = ? AND status = 'approved'", 'ii', [$vid, (int)$campaign['user_id']])) return [false, 'اختر متطوع معتمد من حملتكم.'];
    q("UPDATE HAJJ_CART SET pilgrim_name = ?, pilgrim_phone = ?, camp_no = ?, pilgrim_note = ?, pilgrim_nationality = ?, pilgrim_gender = ?, pilgrim_age = ?, pilgrim_condition = ?, pilgrim_access = ?, volunteer_id = ? WHERE hc_id = ?",
      'ssssssissii', [$name, $phone, $camp, $note, $nat, $gender, $age, $cond, $acc, $vid, (int)$hc_id]);
    if ($vid && (int)$h['volunteer_id'] !== $vid) notify($vid, 'hajj', 'عربة جديدة معك', 'العربة #' . $h['cart_id'] . ' مع الحاج ' . $name . ($camp ? ' (مخيم ' . $camp . ')' : '') . '. تفقّدها يوميًا.');
    return [true, 'تم ربط العربة #' . $h['cart_id'] . ' بالحاج ' . $name . '.'];
}
// التفقّد اليومي: الحملة أو المتطوع المسؤول عن العربة
function hajj_check(array $user, $hc_id, $status, $note = null) {
    if (!in_array($status, ['good', 'damaged', 'lost'], true)) return [false, 'اختر حالة العربة.'];
    $h = hajj_cart_row($hc_id);
    $allowed = $h && $h['status'] === 'active' && ((int)$h['campaign_id'] === (int)$user['user_id'] || ((int)$h['volunteer_id'] === (int)$user['user_id'] && $user['role'] === 'hajj_volunteer'));
    if (!$allowed) return [false, 'العربة غير موجودة في عهدتكم.'];
    $note = $note !== null ? (mb_substr(trim(strip_tags($note)), 0, 255) ?: null) : null;
    $today = date('Y-m-d');
    q("INSERT INTO HAJJ_CHECK (hc_id, check_date, status, note, checked_by) VALUES (?,?,?,?,?)
       ON DUPLICATE KEY UPDATE status = VALUES(status), note = VALUES(note), checked_by = VALUES(checked_by), created_at = NOW()", 'isssi',
      [(int)$hc_id, $today, $status, $note, (int)$user['user_id']]);
    q("UPDATE HAJJ_CART SET last_check_date = ?, last_check_status = ? WHERE hc_id = ?", 'ssi', [$today, $status, (int)$hc_id]);
    if ($status !== 'good') {
        notify_staff(null, 'hajj', $status === 'lost' ? 'عربة مفقودة عند حملة' : 'عربة تحتاج استبدال',
            'العربة #' . $h['cart_id'] . ' عند حملة «' . $h['campaign_name'] . '» (' . ($status === 'lost' ? 'مفقودة' : 'فيها عطل') . ')' . ($note ? ': ' . $note : '') . '. الحاج: ' . ($h['pilgrim_name'] ?: '—') . ($h['camp_no'] ? '، مخيم ' . $h['camp_no'] : '') . '.');
        return [true, $status === 'lost' ? 'تم تسجيل العربة مفقودة، وبلغنا فريق خطوة حاج.' : 'تم تسجيل العطل. فريق خطوة حاج بيجيب لكم عربة بدالها.'];
    }
    return [true, 'تم تفقّد العربة #' . $h['cart_id'] . ': سليمة.'];
}
function hajj_check_all_good(array $campaign) {
    $n = 0;
    foreach (rows("SELECT hc_id FROM HAJJ_CART WHERE campaign_id = ? AND status = 'active' AND (last_check_date IS NULL OR last_check_date < CURDATE())", 'i', [(int)$campaign['user_id']]) as $h) {
        hajj_check($campaign, $h['hc_id'], 'good'); $n++;
    }
    return [true, $n ? 'تم تسجيل ' . $n . ' عربة سليمة لليوم.' : 'كل العربات متفقّدة اليوم.'];
}
// الاستبدال: الفريق يجيب عربة بدال العطلانة أو المفقودة
function hajj_replace(array $staff, $hc_id) {
    if (!staff_can($staff['role'], 'fleet')) return [false, 'ما عندك صلاحية.'];
    $h = hajj_cart_row($hc_id);
    if (!$h || $h['status'] !== 'active') return [false, 'العربة غير موجودة.'];
    $lost = $h['last_check_status'] === 'lost';
    $new = in_tx(function () use ($h, $lost) {
        $c = row("SELECT cart_id FROM CART WHERE zone_id = ? AND status = 'available' ORDER BY cart_id LIMIT 1 FOR UPDATE", 'i', [(int)$h['zone_id']]);
        if (!$c) $c = row("SELECT c.cart_id FROM CART c JOIN `ZONE` z ON z.zone_id = c.zone_id WHERE z.zone_type = 'hajj' AND c.status = 'available' ORDER BY c.cart_id LIMIT 1 FOR UPDATE");
        if (!$c) return null;
        q("UPDATE HAJJ_CART SET status = ?, returned_at = NOW() WHERE hc_id = ?", 'si', [$lost ? 'lost' : 'replaced', (int)$h['hc_id']]);
        if ($lost) q("UPDATE CART SET status = 'lost', zone_id = NULL WHERE cart_id = ?", 'i', [(int)$h['cart_id']]);
        else q("UPDATE CART SET status = 'maintenance', light_status = 'yellow', zone_id = ?, maintenance_note = 'عطل عند حملة حج', maintenance_since = NOW() WHERE cart_id = ?", 'ii', [(int)$h['zone_id'], (int)$h['cart_id']]);
        q("UPDATE CART SET status = 'hajj', light_status = 'red', zone_id = NULL WHERE cart_id = ?", 'i', [(int)$c['cart_id']]);
        q("INSERT INTO HAJJ_CART (request_id, campaign_id, cart_id, pilgrim_name, pilgrim_phone, camp_no, pilgrim_note, volunteer_id) VALUES (?,?,?,?,?,?,?,?)", 'iiissssi',
          [(int)$h['request_id'], (int)$h['campaign_id'], (int)$c['cart_id'], $h['pilgrim_name'], $h['pilgrim_phone'], $h['camp_no'], $h['pilgrim_note'], $h['volunteer_id']]);
        return (int)$c['cart_id'];
    });
    if (!$new) return [false, 'ما فيه عربات متاحة في نقاط الحج للاستبدال.'];
    notify((int)$h['campaign_id'], 'hajj', 'عربة بديلة', 'العربة #' . $new . ' بدال #' . $h['cart_id'] . ($h['pilgrim_name'] ? ' للحاج ' . $h['pilgrim_name'] : '') . '.');
    if ($h['volunteer_id']) notify((int)$h['volunteer_id'], 'hajj', 'عربة بديلة', 'العربة #' . $new . ' بدال #' . $h['cart_id'] . '.');
    return [true, 'تم الاستبدال: العربة #' . $new . ' بدال #' . $h['cart_id'] . ($lost ? ' (المفقودة سُجّلت مفقودة).' : ' (العطلانة تحولت للصيانة).')];
}
// الإرجاع في النقطة: عربة وحدة أو كل عربات الطلب
function hajj_return(array $staff, $hc_id, $condition = 'good') {
    if (!staff_can($staff['role'], 'fleet')) return [false, 'ما عندك صلاحية.'];
    $h = hajj_cart_row($hc_id);
    if (!$h || $h['status'] !== 'active') return [false, 'العربة غير موجودة.'];
    in_tx(function () use ($h, $condition) {
        q("UPDATE HAJJ_CART SET status = 'returned', returned_at = NOW() WHERE hc_id = ?", 'i', [(int)$h['hc_id']]);
        if ($condition === 'damaged') q("UPDATE CART SET status = 'maintenance', light_status = 'yellow', zone_id = ?, maintenance_note = 'رجعت من حملة حج بعطل', maintenance_since = NOW() WHERE cart_id = ?", 'ii', [(int)$h['zone_id'], (int)$h['cart_id']]);
        else q("UPDATE CART SET status = 'available', light_status = 'green', zone_id = ? WHERE cart_id = ?", 'ii', [(int)$h['zone_id'], (int)$h['cart_id']]);
        if (!row("SELECT 1 FROM HAJJ_CART WHERE request_id = ? AND status = 'active'", 'i', [(int)$h['request_id']])) q("UPDATE HAJJ_REQUEST SET status = 'returned' WHERE request_id = ?", 'i', [(int)$h['request_id']]);
    });
    return [true, 'تم استلام العربة #' . $h['cart_id'] . ' من حملة «' . $h['campaign_name'] . '».'];
}
function hajj_return_request(array $staff, $request_id) {
    $n = 0;
    foreach (rows("SELECT hc_id FROM HAJJ_CART WHERE request_id = ? AND status = 'active'", 'i', [(int)$request_id]) as $h) {
        [$ok] = hajj_return($staff, $h['hc_id']); if ($ok) $n++;
    }
    return $n ? [true, 'تم استلام ' . $n . ' عربة.'] : [false, 'ما فيه عربات مع الحملة في هذا الطلب.'];
}
// البحث برقم العربة: مع أي حملة وأي حاج
function hajj_find_cart($cart_id) {
    $h = row(hajj_carts_sql("hc.cart_id = " . (int)$cart_id . " AND hc.status = 'active'"));
    return $h ? hajj_cart_public($h) : null;
}

// ---------- لوحات ----------
function campaign_dashboard(array $campaign) {
    $cid = (int)$campaign['user_id'];
    $carts = array_map('hajj_cart_public', rows(hajj_carts_sql("hc.campaign_id = $cid AND hc.status = 'active'")));
    $requests = rows("SELECT r.*, z.zone_name, (SELECT COUNT(*) FROM HAJJ_CART h WHERE h.request_id = r.request_id AND h.status = 'active') AS active_carts
                      FROM HAJJ_REQUEST r JOIN `ZONE` z ON z.zone_id = r.zone_id WHERE r.campaign_id = ? ORDER BY r.request_id DESC LIMIT 30", 'i', [$cid]);
    $vols = rows("SELECT hv.volunteer_id, hv.permit_no, hv.permit_type, hv.from_outside, hv.added_by_campaign, hv.status, u.full_name, u.email, u.phone, u.country_code, u.first_aid,
                         (SELECT COUNT(*) FROM HAJJ_CART h WHERE h.volunteer_id = hv.volunteer_id AND h.status = 'active') AS carts
                  FROM HAJJ_VOLUNTEER hv JOIN `USER` u ON u.user_id = hv.volunteer_id WHERE hv.campaign_id = ? ORDER BY hv.status = 'pending' DESC, u.full_name", 'i', [$cid]);
    foreach ($vols as &$v) { $v['volunteer_id'] = (int)$v['volunteer_id']; $v['carts'] = (int)$v['carts']; $v['phone'] = full_phone($v); $v['from_outside'] = (bool)$v['from_outside']; $v['added_by_campaign'] = (bool)$v['added_by_campaign']; $v['first_aid'] = (bool)$v['first_aid']; $v['permit_label'] = permit_types()[$v['permit_type']] ?? $v['permit_type']; }
    unset($v);
    foreach ($requests as &$r) { foreach (['request_id', 'zone_id', 'carts_count', 'active_carts'] as $k) $r[$k] = (int)$r[$k]; }
    unset($r);
    return [
        'campaign' => ['campaign_id' => $cid, 'campaign_name' => $campaign['campaign_name'], 'license_no' => $campaign['license_no']],
        'season' => hajj_season(), 'points' => array_map(function ($p) { return ['zone_id' => (int)$p['zone_id'], 'zone_name' => $p['zone_name'], 'available' => (int)$p['available'], 'lat' => $p['lat'] !== null ? (float)$p['lat'] : null, 'lng' => $p['lng'] !== null ? (float)$p['lng'] : null]; }, hajj_points()),
        'carts' => $carts, 'requests' => $requests, 'volunteers' => $vols,
        'unchecked_today' => count(array_filter($carts, function ($c) { return !$c['checked_today']; })),
    ];
}
function hajj_volunteer_dashboard(array $v) {
    $vid = (int)$v['user_id'];
    $carts = array_map('hajj_cart_public', rows(hajj_carts_sql("hc.volunteer_id = $vid AND hc.status = 'active'")));
    $c = row("SELECT c.campaign_name, c.license_no, u.full_name, u.phone, u.country_code FROM CAMPAIGN c JOIN `USER` u ON u.user_id = c.campaign_id WHERE c.campaign_id = ?", 'i', [(int)$v['hv_campaign_id']]);
    return ['campaign' => $c ? ['campaign_name' => $c['campaign_name'], 'license_no' => $c['license_no'], 'contact' => $c['full_name'], 'phone' => full_phone($c)] : null,
            'permit_no' => $v['permit_no'], 'permit_label' => permit_types()[$v['permit_type']] ?? $v['permit_type'], 'carts' => $carts,
            'unchecked_today' => count(array_filter($carts, function ($x) { return !$x['checked_today']; }))];
}
function ops_hajj_dashboard() {
    $campaigns = rows("SELECT c.*, u.full_name, u.email, u.phone, u.country_code,
                              (SELECT COUNT(*) FROM HAJJ_CART h WHERE h.campaign_id = c.campaign_id AND h.status = 'active') AS carts,
                              (SELECT COUNT(*) FROM HAJJ_CART h WHERE h.campaign_id = c.campaign_id AND h.status = 'active' AND (h.last_check_date IS NULL OR h.last_check_date < CURDATE())) AS unchecked,
                              (SELECT COUNT(*) FROM HAJJ_VOLUNTEER v WHERE v.campaign_id = c.campaign_id AND v.status = 'approved') AS volunteers
                       FROM CAMPAIGN c JOIN `USER` u ON u.user_id = c.campaign_id ORDER BY c.status = 'pending' DESC, c.campaign_name");
    foreach ($campaigns as &$c) { foreach (['campaign_id', 'carts', 'unchecked', 'volunteers'] as $k) $c[$k] = (int)$c[$k]; $c['phone'] = full_phone($c); unset($c['country_code']); }
    unset($c);
    $requests = rows("SELECT r.*, z.zone_name, c.campaign_name, (SELECT COUNT(*) FROM CART x WHERE x.zone_id = r.zone_id AND x.status = 'available') AS point_available,
                             (SELECT COUNT(*) FROM HAJJ_CART h WHERE h.request_id = r.request_id AND h.status = 'active') AS active_carts
                      FROM HAJJ_REQUEST r JOIN `ZONE` z ON z.zone_id = r.zone_id JOIN CAMPAIGN c ON c.campaign_id = r.campaign_id
                      WHERE r.status IN ('pending','approved','handed') ORDER BY FIELD(r.status,'pending','approved','handed'), r.pickup_date");
    foreach ($requests as &$r) { foreach (['request_id', 'campaign_id', 'zone_id', 'carts_count', 'point_available', 'active_carts'] as $k) $r[$k] = (int)$r[$k]; }
    unset($r);
    $issues = array_map('hajj_cart_public', rows(hajj_carts_sql("hc.status = 'active' AND hc.last_check_status IN ('damaged','lost')")));
    return ['season' => hajj_season(), 'points' => hajj_points(), 'campaigns' => $campaigns, 'requests' => $requests, 'issues' => $issues,
            'active_carts' => (int)scalar("SELECT COUNT(*) FROM HAJJ_CART WHERE status = 'active'")];
}

// تذكير يومي (مرة باليوم بعد الساعة 6): الحملات اللي ما تفقّدت كل عرباتها + ملخص للفريق
function hajj_check_reminders() {
    if ((int)date('G') < HAJJ_CHECK_REMIND_HOUR) return;
    try {
        $today = date('Y-m-d');
        if (hajj_meta('hajj_remind_day') === $today) return;
        hajj_meta('hajj_remind_day', $today);
        $miss = rows("SELECT h.campaign_id, c.campaign_name, COUNT(*) n FROM HAJJ_CART h JOIN CAMPAIGN c ON c.campaign_id = h.campaign_id
                      WHERE h.status = 'active' AND (h.last_check_date IS NULL OR h.last_check_date < CURDATE()) GROUP BY h.campaign_id, c.campaign_name");
        foreach ($miss as $m) notify((int)$m['campaign_id'], 'hajj', 'التفقّد اليومي ناقص', 'باقي ' . $m['n'] . ' عربة ما تفقّدتوها اليوم. التفقّد اليومي إجباري.');
        if ($miss) notify_staff(null, 'hajj', 'حملات ما تفقّدت عرباتها', implode('، ', array_map(function ($m) { return $m['campaign_name'] . ' (' . $m['n'] . ')'; }, $miss)) . '.');
    } catch (Throwable $e) { /* الجداول ما انضافت بعد */ }
}
