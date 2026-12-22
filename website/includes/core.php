<?php
// كل الأوقات بتوقيت مكة (نفس قاعدة البيانات: SET time_zone = +03:00)
date_default_timezone_set('Asia/Riyadh');
// =====================================================================
// core.php — منطق النظام المشترك بين الموقع (website/) والتطبيق (api/)
// أي قاعدة (مهلة الاستلام، مدة الإرجاع، اعتماد المتطوعين...) مكتوبة هنا مرة وحدة،
// عشان الموقع والتطبيق يتصرفون بنفس الطريقة بالضبط على نفس قاعدة البيانات.
// كل دالة عملية ترجّع: [bool نجاح, string رسالة, mixed بيانات]
// =====================================================================

const PICKUP_TIMEOUT_MIN = 30;  // الحجز ينلغي لو ما تأكد الاستلام خلال 30 دقيقة
const RETURN_DUE_HOURS   = 4;   // بعد 4 ساعات من الاستلام بدون تسليم → «لم تُسلَّم» (العمرة كاملة في الذروة ~3 ساعات حسب الهيئة)
const DRIVER_OFFER_MIN   = 5;   // مهلة رد المتطوع على طلب المساعدة

require_once __DIR__ . '/schema.php';
require_once __DIR__ . '/ai.php';
require_once __DIR__ . '/trip.php';
require_once __DIR__ . '/handover.php'; // تسليم العربة في مكان الحاج: مراحل وأوقات انتظار وموقع المتطوع الحي
require_once __DIR__ . '/delivery.php'; // العربة تروح للحاج: البحث عن متطوع، التوصيل، المناوبات وساعات التطوع

// ---------------------------------------------------------------------
// أدوات قاعدة البيانات
// ---------------------------------------------------------------------
if (!function_exists('e')) {
    function e($s) { return htmlspecialchars((string)$s, ENT_QUOTES, 'UTF-8'); }
}
function q($sql, $types = '', $params = []) {
    global $conn;
    $st = $conn->prepare($sql);
    if ($types !== '') $st->bind_param($types, ...$params);
    $st->execute();
    return $st;
}
function rows($sql, $types = '', $params = []) {
    $r = q($sql, $types, $params)->get_result();
    return $r ? $r->fetch_all(MYSQLI_ASSOC) : [];
}
function row($sql, $types = '', $params = []) {
    $r = rows($sql, $types, $params);
    return $r[0] ?? null;
}
function scalar($sql, $types = '', $params = []) {
    $r = q($sql, $types, $params)->get_result();
    $v = $r ? $r->fetch_row() : null;
    return $v[0] ?? null;
}
function in_tx(callable $fn) {
    global $conn;
    $conn->begin_transaction();
    try {
        $out = $fn();
        $conn->commit();
        return $out;
    } catch (Throwable $ex) {
        $conn->rollback();
        throw $ex;
    }
}

// ---------------------------------------------------------------------
// ترجمة الحالات (نفس النصوص في الموقع والتطبيق)
// ---------------------------------------------------------------------
function translate_status($status) {
    $map = [
        'available' => 'متاحة', 'booked' => 'محجوزة', 'maintenance' => 'صيانة', 'lost' => 'مفقودة', 'hajj' => 'مع حملة حج',
        'pending_pickup' => 'بانتظار الاستلام', 'active' => 'قيد الاستخدام', 'overdue' => 'لم تُسلَّم', 'handover' => 'بانتظار استلام المتطوع',
        'completed' => 'مكتمل', 'cancelled' => 'ملغي', 'expired' => 'انتهت مهلة الاستلام',
        'closed' => 'مغلقة', 'good' => 'جيدة', 'bad' => 'تحتاج فحص',
        'pending' => 'قيد المراجعة', 'approved' => 'معتمد', 'rejected' => 'مرفوض', 'suspended' => 'موقوف',
        'new' => 'جديدة', 'answered' => 'تم الرد', 'closed' => 'مغلقة',
    ];
    return $map[$status] ?? $status;
}
function role_label($role) {
    return ['pilgrim' => 'حاج', 'driver' => 'متطوع دفّاع', 'admin' => 'مدير النظام', 'supervisor' => 'مشرف العربات', 'support' => 'موظف الدعم',
            'campaign' => 'حملة حج', 'hajj_volunteer' => 'متطوع حج'][$role] ?? $role;
}
function driver_status_label($s) {
    return ['not_requested' => 'بدون دفّاع', 'searching' => 'جاري البحث عن متطوع',
            'assigned' => 'تم تعيين متطوع', 'none_available' => 'لا يوجد متطوع متاح حاليًا'][$s] ?? $s;
}
function full_phone($u) {
    $cc = $u['country_code'] ?? '';
    $ph = $u['phone'] ?? '';
    if ($ph === '' || $ph === null) return 'غير مسجّل';
    return ($cc && strpos($ph, '+') !== 0 ? $cc . ' ' : '') . $ph;
}

// ---------------------------------------------------------------------
// قوائم التسجيل
// ---------------------------------------------------------------------
function nationality_list() {
    return ['السعودية','سوريا','اليمن','مصر','الأردن','فلسطين','لبنان','العراق','الكويت','قطر',
            'البحرين','الإمارات','عُمان','السودان','ليبيا','تونس','الجزائر','المغرب','موريتانيا','الصومال',
            'جيبوتي','جزر القمر','باكستان','الهند','بنغلاديش','إندونيسيا','ماليزيا','تركيا','إيران','أفغانستان',
            'نيجيريا','إثيوبيا','النيجر','السنغال','أوزبكستان','الفلبين','الصين','روسيا','بريطانيا','فرنسا',
            'ألمانيا','الولايات المتحدة','كندا','أخرى'];
}
function condition_types() {
    return ['سكري','ضغط الدم','أمراض القلب','الربو / ضيق التنفس','أمراض الكلى','إعاقة حركية / صعوبة المشي','ضعف النظر','ألزهايمر / نسيان','أخرى'];
}
// احتياجات التواصل (سهولة الوصول): يختارها الحاج، وتظهر للمتطوع وفريق العمليات عشان يتواصلون معه بالطريقة المناسبة
function access_needs_list() {
    return ['deaf' => 'إعاقة سمعية (لا يسمع)', 'mute' => 'صعوبة في النطق', 'blind' => 'كفيف', 'low_vision' => 'ضعف نظر',
            'elderly' => 'كبير سن', 'cognitive' => 'صعوبة إدراك أو تذكّر'];
}
function parse_access_needs($v) {
    $v = is_array($v) ? $v : explode(',', (string)$v);
    $ok = array_values(array_intersect(array_keys(access_needs_list()), array_map('trim', $v)));
    return $ok ? implode(',', $ok) : null;
}
function access_needs_array($csv) { return $csv ? array_values(array_filter(explode(',', $csv))) : []; }
// نص للمتطوع: «إعاقة سمعية، كفيف — تواصل معه بالكتابة / عرّفه بنفسك بصوت واضح»
function access_needs_text($csv) {
    $a = access_needs_array($csv);
    if (!$a) return null;
    $l = access_needs_list();
    $t = implode('، ', array_map(function ($k) use ($l) { return $l[$k] ?? $k; }, $a));
    $tips = [];
    if (in_array('deaf', $a, true) || in_array('mute', $a, true)) $tips[] = 'تواصل معه بالكتابة (رسالة نصية)';
    if (in_array('blind', $a, true) || in_array('low_vision', $a, true)) $tips[] = 'عرّفه بنفسك بصوت واضح وساعده يوصل للعربة';
    if (in_array('elderly', $a, true)) $tips[] = 'امشِ بهدوء وخذ استراحات';
    if (in_array('cognitive', $a, true)) $tips[] = 'لا تتركه لحاله، ولو ضاع تواصل مع جهة الطوارئ';
    return $t . ($tips ? ' · ' . implode('، ', $tips) : '');
}
function blood_types() { return ['A+','A-','B+','B-','AB+','AB-','O+','O-']; }
function country_codes() {
    return ['+966' => 'السعودية +966', '+971' => 'الإمارات +971', '+965' => 'الكويت +965', '+974' => 'قطر +974',
            '+973' => 'البحرين +973', '+968' => 'عُمان +968', '+967' => 'اليمن +967', '+20' => 'مصر +20',
            '+962' => 'الأردن +962', '+963' => 'سوريا +963', '+961' => 'لبنان +961', '+964' => 'العراق +964',
            '+249' => 'السودان +249', '+212' => 'المغرب +212', '+213' => 'الجزائر +213', '+216' => 'تونس +216',
            '+90' => 'تركيا +90', '+92' => 'باكستان +92', '+91' => 'الهند +91', '+880' => 'بنغلاديش +880',
            '+62' => 'إندونيسيا +62', '+60' => 'ماليزيا +60', '+234' => 'نيجيريا +234', '+98' => 'إيران +98',
            '+44' => 'بريطانيا +44', '+1' => 'أمريكا/كندا +1'];
}

// =====================================================================
// المستخدمين والأدوار
// =====================================================================
// الأدوار: pilgrim (حاج) | driver (متطوع دفّاع) | admin (مدير النظام) | supervisor (مشرف العربات) | support (موظف الدعم)
const STAFF_ROLES = ['admin', 'supervisor', 'support'];

function load_user($user_id) {
    $u = row("SELECT u.*, d.status AS driver_account_status, d.is_online, d.current_zone_id, d.national_id, d.organization_name, d.sign_language,
                     s.staff_role, s.status AS staff_status, s.zone_id AS staff_zone_id, s.job_title, sz.zone_name AS staff_zone_name,
                     c.campaign_name, c.license_no, c.status AS campaign_status, c.pilgrims_count,
                     hv.campaign_id AS hv_campaign_id, hv.permit_no, hv.permit_type, hv.from_outside, hv.status AS hv_status,
                     hc.campaign_name AS hv_campaign_name, hc.license_no AS hv_license_no
              FROM `USER` u
              LEFT JOIN DRIVER d ON d.driver_id = u.user_id
              LEFT JOIN STAFF s  ON s.staff_id = u.user_id
              LEFT JOIN `ZONE` sz ON sz.zone_id = s.zone_id
              LEFT JOIN CAMPAIGN c ON c.campaign_id = u.user_id
              LEFT JOIN HAJJ_VOLUNTEER hv ON hv.volunteer_id = u.user_id
              LEFT JOIN CAMPAIGN hc ON hc.campaign_id = hv.campaign_id
              WHERE u.user_id = ?", 'i', [(int)$user_id]);
    if (!$u) return null;
    $u['role'] = user_role($u);
    return $u;
}
function user_role(array $u) {
    if (($u['user_type'] ?? '') === 'staff') return in_array($u['staff_role'] ?? '', STAFF_ROLES, true) ? $u['staff_role'] : 'supervisor';
    if (($u['user_type'] ?? '') === 'driver') return 'driver';
    if (($u['user_type'] ?? '') === 'campaign') return 'campaign';
    if (($u['user_type'] ?? '') === 'hajjvol') return 'hajj_volunteer';
    return 'pilgrim';
}
function is_staff_role($role) { return in_array($role, STAFF_ROLES, true); }

// صلاحيات فريق العمل (نفسها في الموقع والتطبيق)
function staff_can($role, $perm) {
    $map = [
        'dashboard'   => ['admin', 'supervisor', 'support'],  // لوحة العمليات (القراءة)
        'resolve'     => ['admin', 'supervisor'],             // إغلاق حالة «لم تُسلَّم»
        'maintenance' => ['admin', 'supervisor'],             // تحويل عربة للصيانة
        'fleet'       => ['admin', 'supervisor'],             // المناطق والعربات
        'qr'          => ['admin', 'supervisor'],             // رموز QR
        'support'     => ['admin', 'support'],                // رسائل الدعم واستعادة كلمات المرور
        'volunteers'  => ['admin'],                           // اعتماد المتطوعين
        'staff'       => ['admin'],                           // فريق العمل
    ];
    return in_array($role, $map[$perm] ?? [], true);
}

// نص الحالة الصحية كامل: «سكري — يحتاج...» أو شرح «أخرى»
function condition_text(array $u, $prefix = '') {
    $t = $u[$prefix . 'condition_type'] ?? null; $n = $u[$prefix . 'condition_note'] ?? null;
    if (!($u[$prefix . 'has_condition'] ?? 0)) return null;
    if ($t === 'أخرى' && $n) return $n;
    return trim(($t ?: 'حالة صحية') . ($n ? ' — ' . $n : ''));
}

// ---------------------------------------------------------------------
// الأهلية: الخدمة لكبار السن (60 سنة فأكثر) وذوي الاحتياجات الخاصة والحالات الصحية
// ---------------------------------------------------------------------
const ELIGIBLE_AGE = 60;
function parse_birth_date($v) {
    $v = trim((string)$v);
    if (!preg_match('/^(\d{4})-(\d{2})-(\d{2})$/', $v, $m) || !checkdate((int)$m[2], (int)$m[3], (int)$m[1])) return null;
    if ((int)$m[1] < 1900 || $v > date('Y-m-d')) return null;
    return $v;
}
function user_age($birth) {
    if (!$birth) return null;
    try { return (new DateTime($birth))->diff(new DateTime('today'))->y; } catch (Throwable $e) { return null; }
}
// [مؤهل؟, الرسالة]
function booking_eligibility(array $u) {
    $age = user_age($u['birth_date'] ?? null);
    if ($age !== null && $age >= ELIGIBLE_AGE) return [true, 'كبير سن (' . $age . ' سنة)'];
    if (!empty($u['has_condition'])) return [true, condition_text($u) ?: 'حالة صحية'];
    if (access_needs_text($u['access_needs'] ?? null)) return [true, access_needs_text($u['access_needs'])];
    if ($age === null) return [false, 'أضف تاريخ ميلادك من «حسابي» قبل الحجز. الخدمة مخصصة لكبار السن (' . ELIGIBLE_AGE . ' سنة فأكثر) وذوي الاحتياجات الخاصة.'];
    return [false, 'خدمة خطوة حاج مخصصة لكبار السن (' . ELIGIBLE_AGE . ' سنة فأكثر) وذوي الاحتياجات الخاصة والحالات الصحية. لو عندك صعوبة في المشي أو حالة صحية أضفها من «حسابي».'];
}

// بيانات المستخدم اللي تنرسل للتطبيق (بدون كلمة المرور)
function user_public(array $u) {
    return [
        'user_id' => (int)$u['user_id'], 'full_name' => $u['full_name'], 'email' => $u['email'],
        'phone' => $u['phone'], 'country_code' => $u['country_code'], 'full_phone' => full_phone($u),
        'role' => $u['role'], 'role_label' => role_label($u['role']),
        'nationality' => $u['nationality'] ?? null, 'gender' => $u['gender'] ?? null,
        'birth_date' => $u['birth_date'] ?? null, 'age' => user_age($u['birth_date'] ?? null),
        'has_condition' => (bool)($u['has_condition'] ?? 0), 'condition_type' => $u['condition_type'] ?? null,
        'condition_note' => $u['condition_note'] ?? null, 'condition_text' => condition_text($u),
        'blood_type' => $u['blood_type'] ?? null, 'photo_url' => $u['photo_url'] ?? null,
        'access_needs' => access_needs_array($u['access_needs'] ?? null), 'access_text' => access_needs_text($u['access_needs'] ?? null),
        'driver_status' => $u['driver_account_status'] ?? null, 'is_online' => (bool)($u['is_online'] ?? 0),
        'national_id' => $u['national_id'] ?? null, 'organization_name' => $u['organization_name'] ?? null,
        'current_zone_id' => isset($u['current_zone_id']) ? (int)$u['current_zone_id'] : null,
        'staff_zone_id' => isset($u['staff_zone_id']) ? (int)$u['staff_zone_id'] : null,
        'staff_zone_name' => $u['staff_zone_name'] ?? null, 'job_title' => $u['job_title'] ?? null,
        'campaign_name' => $u['campaign_name'] ?? ($u['hv_campaign_name'] ?? null), 'license_no' => $u['license_no'] ?? ($u['hv_license_no'] ?? null),
        'campaign_status' => $u['campaign_status'] ?? null, 'permit_no' => $u['permit_no'] ?? null, 'permit_type' => $u['permit_type'] ?? null,
        'hajj_volunteer_status' => $u['hv_status'] ?? null, 'sign_language' => (bool)($u['sign_language'] ?? 0),
        'first_aid' => (bool)($u['first_aid'] ?? 0),
        'permissions' => is_staff_role($u['role']) ? array_values(array_filter(['dashboard', 'resolve', 'maintenance', 'fleet', 'qr', 'support', 'volunteers', 'staff'], function ($p) use ($u) { return staff_can($u['role'], $p); })) : [],
    ];
}

// حماية من تخمين كلمة المرور: 5 محاولات خاطئة → انتظار 15 دقيقة
function login_throttle_key($email) { return sha1(mb_strtolower(trim((string)$email)) . '|' . ($_SERVER['REMOTE_ADDR'] ?? 'cli')); }
function login_blocked($email) {
    $r = row("SELECT attempts FROM LOGIN_ATTEMPT WHERE k = ? AND last_at > NOW() - INTERVAL 15 MINUTE", 's', [login_throttle_key($email)]);
    return $r && (int)$r['attempts'] >= 5;
}
function login_failed($email) {
    q("INSERT INTO LOGIN_ATTEMPT (k, attempts, last_at) VALUES (?, 1, NOW())
       ON DUPLICATE KEY UPDATE attempts = IF(last_at > NOW() - INTERVAL 15 MINUTE, attempts + 1, 1), last_at = NOW()", 's', [login_throttle_key($email)]);
}

// تسجيل الدخول
//   $portal = 'users' (الحجاج والمتطوعين) أو 'staff' (فريق العمل)
//   $account_type = 'pilgrim' أو 'driver' (اختيار المستخدم في بوابة المستخدمين)
function auth_login($email, $password, $portal, $account_type = null) {
    $email = trim(mb_strtolower((string)$email));
    if ($email === '' || (string)$password === '') return [false, 'اكتب البريد الإلكتروني وكلمة المرور.', null];
    if (login_blocked($email)) return [false, 'محاولات دخول كثيرة. انتظر 15 دقيقة وحاول مرة ثانية.', null];
    $raw = row("SELECT user_id, password FROM `USER` WHERE LOWER(email) = ? LIMIT 1", 's', [$email]);
    $ok = false;
    if ($raw) {
        if (password_verify($password, $raw['password'])) {
            $ok = true;
        } elseif (strlen($raw['password']) < 60 && hash_equals($raw['password'], (string)$password)) {
            // كلمة مرور قديمة محفوظة بدون تشفير: نقبلها مرة وحدة ونشفّرها
            $ok = true;
            q("UPDATE `USER` SET password = ? WHERE user_id = ?", 'si', [password_hash($password, PASSWORD_DEFAULT), (int)$raw['user_id']]);
        }
    }
    if (!$ok) { login_failed($email); return [false, 'البريد الإلكتروني أو كلمة المرور غير صحيحة.', null]; }
    q("DELETE FROM LOGIN_ATTEMPT WHERE k = ?", 's', [login_throttle_key($email)]);

    $u = load_user($raw['user_id']);
    $role = $u['role'];
    if ($portal === 'staff') {
        if (!is_staff_role($role)) return [false, 'هذا الحساب مو من فريق العمل. اختر «حاج» أو «متطوع».', null];
        if (($u['staff_status'] ?? 'approved') === 'pending') return [false, 'طلب انضمامك لفريق العمل قيد المراجعة من مدير النظام.', null];
        if (($u['staff_status'] ?? 'approved') === 'rejected') return [false, 'لم يتم اعتماد طلب الانضمام لفريق العمل.', null];
    } else {
        if (is_staff_role($role)) return [false, 'هذا الحساب من فريق العمل. اختر «فريق خطوة حاج» وادخل.', null];
        $want = is_array($account_type) ? $account_type : (['pilgrim' => 'pilgrim', 'driver' => 'driver', 'campaign' => 'campaign', 'hajj_volunteer' => 'hajj_volunteer'][$account_type] ?? null);
        if ($want && !in_array($role, (array)$want, true)) return [false, 'هذا الحساب مسجّل كـ«' . role_label($role) . '». اختر نوع الحساب الصحيح وادخل.', null];
    }
    if ($role === 'driver') {
        $ds = $u['driver_account_status'] ?? 'pending';
        if ($ds === 'pending')   return [false, 'طلب التطوع قيد المراجعة من إدارة خطوة حاج. بتقدر تدخل أول ما يتم اعتماده.', null];
        if ($ds === 'rejected')  return [false, 'نعتذر، لم يتم اعتماد طلب التطوع. للاستفسار تواصل مع الدعم.', null];
        if ($ds === 'suspended') return [false, 'حساب التطوع موقوف حاليًا. تواصل مع الدعم.', null];
    }
    if ($role === 'campaign') {
        if (($u['campaign_status'] ?? '') === 'pending')   return [false, 'طلب تسجيل الحملة قيد المراجعة من إدارة خطوة حاج.', null];
        if (($u['campaign_status'] ?? '') === 'rejected')  return [false, 'لم يتم اعتماد تسجيل الحملة. للاستفسار تواصل مع الدعم.', null];
        if (($u['campaign_status'] ?? '') === 'suspended') return [false, 'حساب الحملة موقوف حاليًا. تواصل مع الدعم.', null];
    }
    if ($role === 'hajj_volunteer') {
        if (($u['hv_status'] ?? '') === 'pending')  return [false, 'طلبك بانتظار اعتماد الحملة «' . ($u['hv_campaign_name'] ?? '') . '».', null];
        if (($u['hv_status'] ?? '') === 'rejected') return [false, 'لم تعتمد الحملة طلبك.', null];
    }
    return [true, 'أهلًا ' . $u['full_name'], $u];
}

// التحقق من بيانات الحالة الصحية (التسجيل وتعديل الحساب)
function parse_condition(array $d) {
    $has = !empty($d['has_condition']) && $d['has_condition'] !== '0' && $d['has_condition'] !== 'false' ? 1 : 0;
    $type = $has && in_array($d['condition_type'] ?? '', condition_types(), true) ? $d['condition_type'] : null;
    $note = $has ? (mb_substr(trim(strip_tags((string)($d['condition_note'] ?? ''))), 0, 255) ?: null) : null;
    if ($has && !$type) return [false, 'اختر نوع الحالة الصحية.'];
    if ($type === 'أخرى' && !$note) return [false, 'اكتب شرح الحالة الصحية (اخترت «أخرى»).'];
    return [true, [$has, $type, $note]];
}

// تسجيل حساب جديد: $type = pilgrim | driver | staff
// التسجيل + خبرة الإسعافات الأولية (للمتطوعين: عمرة أو حج)
function register_user(array $d, $type) {
    $r = register_user_core($d, $type);
    if ($r[0] && in_array($type, ['driver', 'hajjvol'], true) && !empty($d['first_aid']) && $d['first_aid'] !== '0' && $d['first_aid'] !== 'false') {
        q("UPDATE `USER` SET first_aid = 1 WHERE LOWER(email) = ?", 's', [mb_strtolower(trim($d['email'] ?? ''))]);
        if ($r[2]) $r[2] = load_user((int)$r[2]['user_id']);
    }
    return $r;
}
function register_user_core(array $d, $type) {
    $type = in_array($type, ['pilgrim', 'driver', 'staff', 'campaign', 'hajjvol'], true) ? $type : 'pilgrim';
    $name  = mb_substr(trim(strip_tags($d['full_name'] ?? '')), 0, 100);
    $email = mb_strtolower(trim($d['email'] ?? ''));
    $pass  = (string)($d['password'] ?? '');
    $phone = preg_replace('/[^0-9]/', '', (string)($d['phone'] ?? ''));
    $cc    = array_key_exists($d['country_code'] ?? '', country_codes()) ? $d['country_code'] : '+966';

    if (mb_strlen($name) < 3)                         return [false, 'اكتب الاسم الكامل.', null];
    if (!filter_var($email, FILTER_VALIDATE_EMAIL))   return [false, 'البريد الإلكتروني غير صحيح.', null];
    if (strlen($pass) < 8)                            return [false, 'كلمة المرور لازم تكون 8 أحرف على الأقل.', null];
    if (strlen($phone) < 7 || strlen($phone) > 15)    return [false, 'رقم الجوال غير صحيح.', null];
    if (row("SELECT 1 FROM `USER` WHERE LOWER(email) = ?", 's', [$email])) return [false, 'البريد مسجّل من قبل، سجّل دخول.', null];

    $nat = in_array($d['nationality'] ?? '', nationality_list(), true) ? $d['nationality'] : null;
    $gender = in_array($d['gender'] ?? '', ['male', 'female'], true) ? $d['gender'] : null;
    $photo = $d['photo_url'] ?? null;
    $hash = password_hash($pass, PASSWORD_DEFAULT);

    if ($type === 'pilgrim') {
        if (!$nat) return [false, 'اختر الجنسية.', null];
        $birth = parse_birth_date($d['birth_date'] ?? '');
        if (!$birth) return [false, 'اكتب تاريخ ميلادك (نتحقق منه لأن الخدمة لكبار السن وذوي الاحتياجات الخاصة).', null];
        [$cok, $c] = parse_condition($d);
        if (!$cok) return [false, $c, null];
        [$has, $cond, $note] = $c;
        $blood = in_array($d['blood_type'] ?? '', blood_types(), true) ? $d['blood_type'] : null;
        $uid = in_tx(function () use ($name, $email, $hash, $phone, $cc, $nat, $gender, $has, $cond, $note, $blood, $photo) {
            q("INSERT INTO `USER` (full_name, email, password, phone, country_code, user_type, nationality, gender, has_condition, condition_type, condition_note, blood_type, photo_url)
               VALUES (?,?,?,?,?,'renter',?,?,?,?,?,?,?)", 'sssssssissss',
               [$name, $email, $hash, $phone, $cc, $nat, $gender, $has, $cond, $note, $blood, $photo]);
            global $conn; return (int)$conn->insert_id;
        });
        if ($acc = parse_access_needs($d['access_needs'] ?? null)) q("UPDATE `USER` SET access_needs=? WHERE user_id=?", 'si', [$acc, $uid]);
        q("UPDATE `USER` SET birth_date=? WHERE user_id=?", 'si', [$birth, $uid]);
        return [true, 'تم إنشاء حسابك بنجاح.', load_user($uid)];
    }

    if ($type === 'campaign' || $type === 'hajjvol') return register_hajj_account($d, $type, $name, $email, $hash, $phone, $cc);

    if ($type === 'staff') {
        $first = admin_count() === 0;                       // أول حساب في الفريق = مدير النظام مباشرة
        $role = $first ? 'admin' : (in_array($d['staff_role'] ?? '', STAFF_ROLES, true) ? $d['staff_role'] : 'support');
        $title = mb_substr(trim(strip_tags($d['job_title'] ?? '')), 0, 100) ?: role_label($role);
        $uid = in_tx(function () use ($name, $email, $hash, $phone, $cc, $role, $title, $first) {
            global $conn;
            q("INSERT INTO `USER` (full_name, email, password, phone, country_code, user_type) VALUES (?,?,?,?,?,'staff')", 'sssss', [$name, $email, $hash, $phone, $cc]);
            $uid = (int)$conn->insert_id;
            q("INSERT INTO STAFF (staff_id, staff_role, status, job_title) VALUES (?,?,?,?)", 'isss', [$uid, $role, $first ? 'approved' : 'pending', $title]);
            return $uid;
        });
        if ($first) return [true, 'تم إنشاء حساب مدير النظام.', load_user($uid)];
        foreach (rows("SELECT staff_id FROM STAFF WHERE staff_role = 'admin' AND status = 'approved'") as $a) {
            notify((int)$a['staff_id'], 'staff', 'طلب انضمام لفريق العمل', $name . ' طلب الانضمام كـ«' . role_label($role) . '».');
        }
        return [true, 'تم إرسال طلب الانضمام لفريق العمل. بتقدر تدخل بعد ما يعتمده مدير النظام.', null];
    }

    $gender = 'male'; // التطوع «دفّاع» للرجال فقط
    $nid = preg_replace('/[^0-9]/', '', (string)($d['national_id'] ?? ''));
    $org = mb_substr(trim(strip_tags($d['organization_name'] ?? '')), 0, 150) ?: null;
    if (strlen($nid) !== 10) return [false, 'رقم الهوية / الإقامة لازم يكون 10 أرقام.', null];
    if (row("SELECT 1 FROM DRIVER WHERE national_id = ?", 's', [$nid])) return [false, 'رقم الهوية مسجّل من قبل في طلب تطوع.', null];
    $uid = in_tx(function () use ($name, $email, $hash, $phone, $cc, $nat, $gender, $photo, $nid, $org) {
        global $conn;
        q("INSERT INTO `USER` (full_name, email, password, phone, country_code, user_type, nationality, gender, photo_url)
           VALUES (?,?,?,?,?,'driver',?,?,?)", 'ssssssss', [$name, $email, $hash, $phone, $cc, $nat, $gender, $photo]);
        $uid = (int)$conn->insert_id;
        q("INSERT INTO DRIVER (driver_id, national_id, organization_name, status, sign_language) VALUES (?,?,?,'pending',?)", 'issi', [$uid, $nid, $org, !empty($d['sign_language']) && $d['sign_language'] !== '0' ? 1 : 0]);
        return $uid;
    });
    foreach (rows("SELECT staff_id FROM STAFF WHERE staff_role = 'admin' AND status = 'approved'") as $a) {
        notify((int)$a['staff_id'], 'volunteer', 'طلب تطوع جديد', $name . ' سجّل كمتطوع دفّاع وينتظر الاعتماد.');
    }
    return [true, 'تم إرسال طلب التطوع بنجاح. بتقدر تدخل بعد ما تعتمده إدارة خطوة حاج.', null];
}

// تعديل بيانات الحساب (كل الأدوار)
function update_profile($user_id, array $d) {
    $u = load_user($user_id);
    if (!$u) return [false, 'الحساب غير موجود.', null];
    $name  = mb_substr(trim(strip_tags($d['full_name'] ?? $u['full_name'])), 0, 100);
    $phone = preg_replace('/[^0-9]/', '', (string)($d['phone'] ?? $u['phone']));
    $cc    = array_key_exists($d['country_code'] ?? '', country_codes()) ? $d['country_code'] : ($u['country_code'] ?: '+966');
    if (mb_strlen($name) < 3) return [false, 'اكتب الاسم الكامل.', null];
    if (strlen($phone) < 7 || strlen($phone) > 15) return [false, 'رقم الجوال غير صحيح.', null];
    $nat = array_key_exists('nationality', $d) ? (in_array($d['nationality'], nationality_list(), true) ? $d['nationality'] : null) : $u['nationality'];
    $gender = array_key_exists('gender', $d) ? (in_array($d['gender'], ['male', 'female'], true) ? $d['gender'] : null) : $u['gender'];
    if (in_array($u['role'], ['driver', 'hajj_volunteer'], true)) $gender = 'male';
    $photo = !empty($d['photo_url']) ? $d['photo_url'] : $u['photo_url'];
    if ($u['role'] === 'pilgrim') {
        if (!$nat) return [false, 'اختر الجنسية.', null];
        [$cok, $c] = parse_condition($d);
        if (!$cok) return [false, $c, null];
    }
    q("UPDATE `USER` SET full_name=?, phone=?, country_code=?, nationality=?, gender=?, photo_url=? WHERE user_id=?", 'ssssssi',
      [$name, $phone, $cc, $nat, $gender, $photo, (int)$user_id]);
    if ($u['role'] === 'pilgrim') {
        [$has, $cond, $note] = $c;
        $blood = in_array($d['blood_type'] ?? '', blood_types(), true) ? $d['blood_type'] : null;
        q("UPDATE `USER` SET has_condition=?, condition_type=?, condition_note=?, blood_type=? WHERE user_id=?", 'isssi', [$has, $cond, $note, $blood, (int)$user_id]);
        if (array_key_exists('birth_date', $d)) {
            $birth = parse_birth_date($d['birth_date']);
            if ($birth) q("UPDATE `USER` SET birth_date=? WHERE user_id=?", 'si', [$birth, (int)$user_id]);
            elseif (trim((string)$d['birth_date']) !== '') return [false, 'تاريخ الميلاد غير صحيح.', null];
        }
        if (array_key_exists('access_needs', $d)) q("UPDATE `USER` SET access_needs=? WHERE user_id=?", 'si', [parse_access_needs($d['access_needs']), (int)$user_id]);
    } elseif ($u['role'] === 'driver') {
        $org = mb_substr(trim(strip_tags($d['organization_name'] ?? '')), 0, 150) ?: null;
        q("UPDATE DRIVER SET organization_name=? WHERE driver_id=?", 'si', [$org, (int)$user_id]);
        if (array_key_exists('sign_language', $d)) q("UPDATE DRIVER SET sign_language=? WHERE driver_id=?", 'ii', [!empty($d['sign_language']) && $d['sign_language'] !== '0' && $d['sign_language'] !== 'false' ? 1 : 0, (int)$user_id]);
    }
    if (in_array($u['role'], ['driver', 'hajj_volunteer'], true) && array_key_exists('first_aid', $d)) {
        q("UPDATE `USER` SET first_aid=? WHERE user_id=?", 'ii', [!empty($d['first_aid']) && $d['first_aid'] !== '0' && $d['first_aid'] !== 'false' ? 1 : 0, (int)$user_id]);
    }
    if (is_staff_role($u['role'])) {
        $title = mb_substr(trim(strip_tags($d['job_title'] ?? '')), 0, 100) ?: $u['job_title'];
        q("UPDATE STAFF SET job_title=? WHERE staff_id=?", 'si', [$title, (int)$user_id]);
    }
    return [true, 'تم حفظ التعديلات.', load_user($user_id)];
}
function change_password($user_id, $current, $new) {
    $r = row("SELECT password FROM `USER` WHERE user_id = ?", 'i', [(int)$user_id]);
    if (!$r || !password_verify((string)$current, $r['password'])) return [false, 'كلمة المرور الحالية غير صحيحة.', null];
    if (strlen((string)$new) < 8) return [false, 'كلمة المرور الجديدة 8 أحرف على الأقل.', null];
    q("UPDATE `USER` SET password=? WHERE user_id=?", 'si', [password_hash($new, PASSWORD_DEFAULT), (int)$user_id]);
    q("DELETE FROM API_TOKEN WHERE user_id = ?", 'i', [(int)$user_id]); // تسجيل خروج من التطبيق في كل الأجهزة
    return [true, 'تم تغيير كلمة المرور.', null];
}

// =====================================================================
// التنبيهات
// =====================================================================
function notify($user_id, $type, $title, $body = null, $booking_id = null) {
    q("INSERT INTO NOTIFICATION (user_id, type, title, body, booking_id) VALUES (?,?,?,?,?)", 'isssi',
      [(int)$user_id, $type, $title, $body, $booking_id]);
}
// كل مدراء النظام + مشرف المنطقة المعنية
function notify_staff($zone_id, $type, $title, $body = null, $booking_id = null) {
    foreach (rows("SELECT staff_id FROM STAFF WHERE status = 'approved' AND (staff_role = 'admin' OR (staff_role = 'supervisor' AND (zone_id IS NULL OR zone_id = ?)))", 'i', [(int)$zone_id]) as $s) {
        notify((int)$s['staff_id'], $type, $title, $body, $booking_id);
    }
}
function list_notifications($user_id, $limit = 30) {
    return rows("SELECT notification_id, type, title, body, booking_id, is_read, created_at FROM NOTIFICATION
                 WHERE user_id = ? ORDER BY notification_id DESC LIMIT ?", 'ii', [(int)$user_id, (int)$limit]);
}
function unread_count($user_id) {
    return (int)scalar("SELECT COUNT(*) FROM NOTIFICATION WHERE user_id = ? AND is_read = 0", 'i', [(int)$user_id]);
}
function mark_notifications_read($user_id) {
    q("UPDATE NOTIFICATION SET is_read = 1 WHERE user_id = ? AND is_read = 0", 'i', [(int)$user_id]);
}

// =====================================================================
// المناطق والعربات
// =====================================================================
function zone_overview($conn = null, $only_bookable = false) {
    $out = [];
    foreach (rows("SELECT z.*, COUNT(c.cart_id) AS carts_total,
                   COALESCE(SUM(c.status = 'available'), 0)   AS carts_available,
                   COALESCE(SUM(c.status = 'booked'), 0)      AS carts_booked,
                   COALESCE(SUM(c.status = 'maintenance'), 0) AS carts_maintenance
            FROM `ZONE` z LEFT JOIN CART c ON c.zone_id = z.zone_id AND c.status <> 'lost'
            GROUP BY z.zone_id ORDER BY z.zone_name") as $z) {
        $z['block_reason'] = zone_block_reason($z);
        $z['bookable'] = ($z['block_reason'] === '');
        if ($only_bookable && !$z['bookable']) continue;
        $out[] = $z;
    }
    return $out;
}
function zone_block_reason(array $z) {
    if (($z['zone_type'] ?? '') === 'bus') return 'نقطة تسليم ذاتي (حافلات)';
    if (($z['zone_type'] ?? '') === 'hotel') return 'فندق (تسليم فقط)';
    if (($z['zone_type'] ?? '') === 'hajj') return 'نقطة حملات الحج';
    if ($z['status'] === 'closed') return (($z['zone_type'] ?? '') === 'mashair') ? 'تتوفر في موسم الحج' : 'مغلقة';
    if ($z['status'] === 'maintenance') return 'تحت الصيانة';
    if ($z['condition_status'] === 'bad') return 'تحتاج فحص';
    if ((int)$z['carts_available'] === 0) {
        if ((int)$z['carts_total'] === 0) return 'لا توجد عربات حاليًا';
        if ((int)$z['carts_maintenance'] === (int)$z['carts_total']) return 'العربات تحت الصيانة';
        return 'العربات كلها محجوزة حاليًا';
    }
    return '';
}
function zone_public(array $z) {
    return [
        'zone_id' => (int)$z['zone_id'], 'zone_name' => $z['zone_name'], 'zone_type' => $z['zone_type'],
        'lat' => $z['lat'] !== null ? (float)$z['lat'] : null, 'lng' => $z['lng'] !== null ? (float)$z['lng'] : null,
        'capacity' => (int)$z['capacity'], 'status' => $z['status'], 'condition_status' => $z['condition_status'],
        'carts_total' => (int)$z['carts_total'], 'carts_available' => (int)$z['carts_available'],
        'carts_booked' => (int)$z['carts_booked'], 'carts_maintenance' => (int)$z['carts_maintenance'],
        'bookable' => (bool)$z['bookable'], 'block_reason' => $z['block_reason'], 'notes' => $z['notes'] ?? null,
    ];
}
function zone_by_code($code) {
    if (!preg_match('/K[ZC][0-9A-Z]{4,18}/i', (string)$code, $m)) return null;
    return row("SELECT * FROM `ZONE` WHERE qr_code = ?", 's', [strtoupper($m[0])]);
}
function zone_distance2($a, $b) {
    if ($a['lat'] === null || $b['lat'] === null) return 1e9;
    return pow($a['lat'] - $b['lat'], 2) + pow($a['lng'] - $b['lng'], 2);
}

// النظام يختار العربة: أول عربة سليمة ومتاحة داخل المنطقة (داخل transaction)
function pick_cart_in_zone($zone_id) {
    $z = row("SELECT status, condition_status FROM `ZONE` WHERE zone_id = ? FOR UPDATE", 'i', [(int)$zone_id]);
    if (!$z || $z['status'] !== 'available' || $z['condition_status'] !== 'good') return null;
    $c = row("SELECT cart_id FROM CART WHERE zone_id = ? AND status = 'available' ORDER BY cart_id LIMIT 1 FOR UPDATE", 'i', [(int)$zone_id]);
    return $c ? (int)$c['cart_id'] : null;
}

// الطاقة الاستيعابية: العربات الموجودة فعليًا (الصيانة تُحسب لأنها تشغل مكان)
function zone_cart_count($zone_id, $exclude_cart_id = 0) {
    return (int)scalar("SELECT COUNT(*) FROM CART WHERE zone_id = ? AND cart_id <> ? AND status <> 'lost'", 'ii', [(int)$zone_id, (int)$exclude_cart_id]);
}
function zone_has_room($zone_id, $exclude_cart_id = 0) {
    $z = row("SELECT capacity FROM `ZONE` WHERE zone_id = ?", 'i', [(int)$zone_id]);
    return $z && zone_cart_count($zone_id, $exclude_cart_id) < (int)$z['capacity'];
}
// أقرب منطقة (غير مغلقة) فيها مكان لعربة إضافية
function nearest_zone_with_room($from_zone, $cart_id) {
    $best = null; $bd = null;
    foreach (rows("SELECT * FROM `ZONE` WHERE status <> 'closed' AND zone_id <> ?", 'i', [(int)$from_zone['zone_id']]) as $z) {
        if (!zone_has_room($z['zone_id'], $cart_id)) continue;
        $d = zone_distance2($from_zone, $z);
        if ($bd === null || $d < $bd) { $bd = $d; $best = $z; }
    }
    return $best;
}
function move_cart_to_zone($cart_id, $zone_id) {
    $c = row("SELECT status, zone_id FROM CART WHERE cart_id = ?", 'i', [(int)$cart_id]);
    if (!$c) return [false, 'العربة غير موجودة'];
    if ($c['status'] === 'booked') return [false, 'العربة محجوزة حاليًا ولا يمكن نقلها'];
    if ($c['status'] === 'hajj') return [false, 'العربة في عهدة حملة حج. ترجع من صفحة «موسم الحج».'];
    if ((int)$zone_id === 0) {
        q("UPDATE CART SET zone_id = NULL WHERE cart_id = ?", 'i', [(int)$cart_id]);
        return [true, 'تم إخراج العربة من المنطقة'];
    }
    $z = row("SELECT zone_name FROM `ZONE` WHERE zone_id = ?", 'i', [(int)$zone_id]);
    if (!$z) return [false, 'المنطقة غير موجودة'];
    if (!zone_has_room($zone_id, $cart_id)) return [false, 'المنطقة «' . $z['zone_name'] . '» وصلت للطاقة القصوى'];
    q("UPDATE CART SET zone_id = ? WHERE cart_id = ?", 'ii', [(int)$zone_id, (int)$cart_id]);
    return [true, 'تم نقل العربة إلى «' . $z['zone_name'] . '»'];
}
function add_carts_to_zone($conn, $zone_id, $count) {
    $count = max(1, min(50, (int)$count));
    $z = row("SELECT zone_name, capacity FROM `ZONE` WHERE zone_id = ?", 'i', [(int)$zone_id]);
    if (!$z) return [false, 'المنطقة غير موجودة'];
    $free = (int)$z['capacity'] - zone_cart_count($zone_id);
    if ($count > $free) return [false, 'المتبقي من الطاقة في «' . $z['zone_name'] . '» ' . max(0, $free) . ' فقط'];
    for ($i = 0; $i < $count; $i++) {
        q("INSERT INTO CART (status, light_status, zone_id) VALUES ('available', 'green', ?)", 'i', [(int)$zone_id]);
        global $conn; $nid = (int)$conn->insert_id;
        q("UPDATE CART SET qr_code = ? WHERE cart_id = ?", 'si', ['KC' . $nid . strtoupper(bin2hex(random_bytes(3))), $nid]);
    }
    return [true, "تمت إضافة $count عربة إلى «" . $z['zone_name'] . "»"];
}
function distribute_carts_evenly($conn) {
    $zs = rows("SELECT zone_id, capacity FROM `ZONE` WHERE status = 'available' ORDER BY zone_id");
    if (!$zs) return [false, 'لا توجد مناطق متاحة للتوزيع'];
    $carts = rows("SELECT cart_id FROM CART WHERE status NOT IN ('booked','lost') ORDER BY cart_id");
    if (!$carts) return [false, 'لا توجد عربات للتوزيع'];
    $room = [];
    foreach ($zs as $z) {
        $room[(int)$z['zone_id']] = (int)$z['capacity'] - (int)scalar("SELECT COUNT(*) FROM CART WHERE zone_id = ? AND status = 'booked'", 'i', [(int)$z['zone_id']]);
    }
    if (array_sum($room) < count($carts)) return [false, 'الطاقة الكلية للمناطق المتاحة أقل من عدد العربات'];
    $ids = array_keys($room); $i = 0; $moved = 0;
    foreach ($carts as $c) {
        $tries = 0;
        while ($room[$ids[$i % count($ids)]] <= 0 && $tries++ < count($ids)) $i++;
        $zid = $ids[$i % count($ids)]; $i++;
        $room[$zid]--;
        q("UPDATE CART SET zone_id = ? WHERE cart_id = ?", 'ii', [$zid, (int)$c['cart_id']]);
        $moved++;
    }
    return [true, "تم توزيع $moved عربة على " . count($ids) . " مناطق"];
}
function set_cart_maintenance($conn, $cart_id, $on, $note = null) {
    if ($on) {
        $st = q("UPDATE CART SET status='maintenance', light_status='yellow', maintenance_note=?, maintenance_since=NOW() WHERE cart_id=? AND status IN ('available','lost')", 'si', [$note, (int)$cart_id]);
    } else {
        $st = q("UPDATE CART SET status='available', light_status='green', maintenance_note=NULL, maintenance_since=NULL WHERE cart_id=? AND status IN ('maintenance','lost')", 'i', [(int)$cart_id]);
    }
    return $st->affected_rows > 0;
}

// =====================================================================
// الحجوزات
// =====================================================================
const OPEN_STATUSES = "'pending_pickup','active','overdue'";
// الحاج ما يقدر يحجز من جديد ولا «يمشي» لين المتطوع يأكد استلام العربة (handover)
const RENTER_OPEN_STATUSES = "'pending_pickup','active','overdue','handover'";

function booking_detail($booking_id) {
    $b = row("SELECT b.*, z.zone_name, z.zone_type,
                     TIMESTAMPDIFF(SECOND, NOW(), b.pickup_deadline) AS pickup_seconds_left,
                     TIMESTAMPDIFF(SECOND, NOW(), b.due_at)          AS due_seconds_left,
                     TIMESTAMPDIFF(MINUTE, b.due_at, NOW())          AS overdue_minutes,
                     r.full_name AS renter_name, r.email AS renter_email, r.phone AS renter_phone, r.country_code AS renter_cc,
                     r.nationality AS renter_nationality, r.has_condition AS renter_has_condition, r.condition_type AS renter_condition, r.condition_note AS renter_condition_note,
                     r.blood_type AS renter_blood, r.access_needs AS renter_access, r.birth_date AS renter_birth,
                     d.full_name AS driver_name, d.phone AS driver_phone, d.country_code AS driver_cc, d.photo_url AS driver_photo,
                     (SELECT dr.sign_language FROM DRIVER dr WHERE dr.driver_id = b.driver_id) AS driver_sign,
                     cr.zone_id AS return_zone_id, rz.zone_name AS return_zone_name, cr.cart_condition AS return_condition,
                     cr.method AS return_method, cr.returned_at,
                     dz.zone_name AS dropoff_zone_name, dz.zone_type AS dropoff_zone_type, dz.lat AS dropoff_lat, dz.lng AS dropoff_lng,
                     (SELECT cc.status FROM CART_COLLECTION cc WHERE cc.booking_id = b.booking_id ORDER BY cc.collection_id DESC LIMIT 1) AS coll_status,
                     (SELECT cu.full_name FROM CART_COLLECTION cc JOIN `USER` cu ON cu.user_id = cc.driver_id WHERE cc.booking_id = b.booking_id ORDER BY cc.collection_id DESC LIMIT 1) AS coll_driver_name,
                     (SELECT CONCAT(COALESCE(cu.country_code,'+966'), ' ', cu.phone) FROM CART_COLLECTION cc JOIN `USER` cu ON cu.user_id = cc.driver_id WHERE cc.booking_id = b.booking_id ORDER BY cc.collection_id DESC LIMIT 1) AS coll_driver_phone
              FROM BOOKING b
              LEFT JOIN `ZONE` z ON z.zone_id = b.zone_id
              LEFT JOIN `ZONE` dz ON dz.zone_id = b.dropoff_zone_id
              JOIN `USER` r ON r.user_id = b.renter_id
              LEFT JOIN `USER` d ON d.user_id = b.driver_id
              LEFT JOIN CART_RETURN cr ON cr.booking_id = b.booking_id
              LEFT JOIN `ZONE` rz ON rz.zone_id = cr.zone_id
              WHERE b.booking_id = ?", 'i', [(int)$booking_id]);
    return $b;
}
// ---------- مكان التسليم (يختاره الحاج وقت الحجز) ----------
function dropoff_types() {
    return ['zone' => 'منطقة عربات (باب الحرم)', 'bus' => 'نقطة حافلات', 'hotel' => 'فندق', 'other' => 'مكان آخر'];
}
function dropoff_label(array $b) {
    $t = $b['dropoff_type'] ?? null;
    if (!$t) return null;
    if ($t === 'zone' || $t === 'bus') return $b['dropoff_zone_name'] ?? null;
    if ($t === 'hotel') {
        if (!empty($b['dropoff_zone_name'])) return $b['dropoff_zone_name'];   // فندق من القائمة
        $p = (string)($b['dropoff_place'] ?? ''); return mb_strpos($p, 'فندق') === 0 ? $p : 'فندق ' . $p;
    }
    return $b['dropoff_place'] ?? null;
}
// يتحقق من اختيار الحاج ويرجع [ok, msg, [type, zone_id, place]]
function parse_dropoff($d, $pickup_zone_id) {
    $d = is_array($d) ? $d : [];
    $type = $d['dropoff_type'] ?? 'zone';
    if (!isset(dropoff_types()[$type])) return [false, 'اختر مكان تسليم العربة.', null];
    $zid = (int)($d['dropoff_zone_id'] ?? 0);
    $place = mb_substr(trim(strip_tags((string)($d['dropoff_place'] ?? ''))), 0, 150);
    if ($type === 'zone' || $type === 'bus') {
        if (!$zid && $type === 'zone') $zid = (int)$pickup_zone_id;
        $z = row("SELECT zone_type FROM `ZONE` WHERE zone_id = ? AND status <> 'closed'", 'i', [$zid]);
        if (!$z || in_array($z['zone_type'], ['hajj', 'hotel'], true)) return [false, 'اختر مكان تسليم العربة.', null];
        if (($z['zone_type'] === 'bus') !== ($type === 'bus')) return [false, $type === 'bus' ? 'اختر نقطة حافلات.' : 'اختر منطقة عربات.', null];
        return [true, '', [$type, $zid, null]];
    }
    // فندق من قائمة الفنادق حول الحرم (له موقع محفوظ)، أو فندق ثاني يكتب اسمه
    if ($type === 'hotel' && $zid > 0) {
        $z = row("SELECT zone_type FROM `ZONE` WHERE zone_id = ? AND status <> 'closed'", 'i', [$zid]);
        if (!$z || $z['zone_type'] !== 'hotel') return [false, 'اختر الفندق من القائمة أو اكتب اسمه.', null];
        return [true, '', ['hotel', $zid, null]];
    }
    if (mb_strlen($place) < 2) return [false, $type === 'hotel' ? 'اختر الفندق من القائمة أو اكتب اسمه.' : 'اكتب وصف مكان التسليم.', null];
    return [true, '', [$type, null, $place]];
}
function zones_for_dropoff() {
    return rows("SELECT zone_id, zone_name, zone_type, lat, lng FROM `ZONE` WHERE status <> 'closed' AND zone_type <> 'hajj' ORDER BY zone_type = 'hotel', zone_type = 'bus', zone_name");
}

// ---------- جهات اتصال الطوارئ (للحاج، حتى 3) ----------
const EMERGENCY_MAX = 3;
function emergency_contacts($user_id) {
    return array_map(function ($c) {
        return ['contact_id' => (int)$c['contact_id'], 'contact_name' => $c['contact_name'], 'relation' => $c['relation'],
                'country_code' => $c['country_code'], 'contact_phone' => $c['contact_phone'],
                'phone' => full_phone(['phone' => $c['contact_phone'], 'country_code' => $c['country_code']])];
    }, rows("SELECT * FROM EMERGENCY_CONTACT WHERE user_id = ? ORDER BY contact_id", 'i', [(int)$user_id]));
}
function add_emergency_contact($user_id, array $d) {
    $name = mb_substr(trim(strip_tags($d['contact_name'] ?? '')), 0, 100);
    $rel = mb_substr(trim(strip_tags($d['relation'] ?? '')), 0, 40) ?: null;
    $phone = preg_replace('/[^0-9]/', '', (string)($d['contact_phone'] ?? ''));
    $cc = array_key_exists($d['country_code'] ?? '', country_codes()) ? $d['country_code'] : '+966';
    if (mb_strlen($name) < 2) return [false, 'اكتب اسم جهة الاتصال.', null];
    if (strlen($phone) < 7 || strlen($phone) > 15) return [false, 'رقم جوال جهة الاتصال غير صحيح.', null];
    if ((int)scalar("SELECT COUNT(*) FROM EMERGENCY_CONTACT WHERE user_id = ?", 'i', [(int)$user_id]) >= EMERGENCY_MAX)
        return [false, 'تقدر تضيف ' . EMERGENCY_MAX . ' جهات اتصال بحد أقصى. احذف وحدة عشان تضيف غيرها.', null];
    q("INSERT INTO EMERGENCY_CONTACT (user_id, contact_name, relation, country_code, contact_phone) VALUES (?,?,?,?,?)", 'issss',
      [(int)$user_id, $name, $rel, $cc, $phone]);
    return [true, 'تمت إضافة جهة الاتصال.', null];
}
function delete_emergency_contact($user_id, $contact_id) {
    q("DELETE FROM EMERGENCY_CONTACT WHERE contact_id = ? AND user_id = ?", 'ii', [(int)$contact_id, (int)$user_id]);
    return [true, 'تم حذف جهة الاتصال.', null];
}

// نفس شكل البيانات للموقع والتطبيق. $with_contact = بيانات تواصل الحاج (للفريق والمتطوع المعيّن فقط)
function booking_public(array $b, $with_contact = false) {
    $out = [
        'booking_id' => (int)$b['booking_id'], 'cart_id' => (int)$b['cart_id'],
        'zone_id' => $b['zone_id'] !== null ? (int)$b['zone_id'] : null, 'zone_name' => $b['zone_name'],
        'status' => $b['status'], 'status_label' => translate_status($b['status']),
        'driver_status' => $b['driver_status'], 'driver_status_label' => driver_status_label($b['driver_status']),
        'created_at' => $b['created_at'], 'pickup_deadline' => $b['pickup_deadline'],
        'picked_up_at' => $b['picked_up_at'], 'due_at' => $b['due_at'], 'ended_at' => $b['ended_at'],
        'pickup_seconds_left' => $b['status'] === 'pending_pickup' ? max(0, (int)$b['pickup_seconds_left']) : null,
        'due_seconds_left' => $b['status'] === 'active' ? max(0, (int)$b['due_seconds_left']) : null,
        'overdue_minutes' => $b['status'] === 'overdue' ? max(0, (int)$b['overdue_minutes']) : null,
        'driver' => $b['driver_id'] ? ['user_id' => (int)$b['driver_id'], 'full_name' => $b['driver_name'],
                     'phone' => full_phone(['phone' => $b['driver_phone'], 'country_code' => $b['driver_cc']]), 'photo_url' => $b['driver_photo'],
                     'sign_language' => (bool)($b['driver_sign'] ?? 0)] : null,
        'return_zone_name' => $b['return_zone_name'] ?? null, 'return_condition' => $b['return_condition'] ?? null,
        'returned_at' => $b['returned_at'] ?? null,
        'renter_name' => $b['renter_name'],
        'renter_access_text' => access_needs_text($b['renter_access'] ?? null),
        'dropoff_type' => $b['dropoff_type'] ?? null, 'dropoff_zone_id' => !empty($b['dropoff_zone_id']) ? (int)$b['dropoff_zone_id'] : null,
        'dropoff_place' => $b['dropoff_place'] ?? null, 'dropoff_label' => dropoff_label($b),
        'dropoff_lat' => isset($b['dropoff_lat']) ? (float)$b['dropoff_lat'] : null, 'dropoff_lng' => isset($b['dropoff_lng']) ? (float)$b['dropoff_lng'] : null,
        'return_method' => $b['return_method'] ?? null,
        // توصيل العربة لمكان الحاج
        'service' => $b['service'] ?? null,
        'pickup_lat' => isset($b['pickup_lat']) ? (float)$b['pickup_lat'] : null, 'pickup_lng' => isset($b['pickup_lng']) ? (float)$b['pickup_lng'] : null,
        'pickup_note' => $b['pickup_note'] ?? null, 'delivered_at' => $b['delivered_at'] ?? null,
        'delivery' => !empty($b['service']) ? delivery_live($b) : null,
        // التسليم في المكان: مين المتطوع اللي جاي يستلم (الحاج ينتظر لين يأكد)
        // إسناد الرحلة (لو فيه متطوع): المرحلة الحالية ورقم العربة وأوقات كل مرحلة
        'trip' => trip_public(trip_by_booking((int)$b['booking_id']), $b),
        'pilgrim_code' => (!$with_contact && !empty($b['qr_token'])) ? pilgrim_code($b) : null,
        'collection' => !empty($b['coll_status']) ? array_merge(['status' => $b['coll_status'], 'driver_name' => $b['coll_driver_name'] ?? null, 'driver_phone' => $b['coll_driver_phone'] ?? null], handover_public((int)$b['booking_id']) ?? []) : null,
    ];
    if ($with_contact) {
        $out['renter'] = [
            'user_id' => (int)$b['renter_id'], 'full_name' => $b['renter_name'], 'email' => $b['renter_email'],
            'phone' => full_phone(['phone' => $b['renter_phone'], 'country_code' => $b['renter_cc']]),
            'nationality' => $b['renter_nationality'], 'has_condition' => (bool)$b['renter_has_condition'],
            'condition_type' => $b['renter_condition'], 'condition_note' => $b['renter_condition_note'] ?? null,
            'condition_text' => condition_text(['has_condition' => $b['renter_has_condition'], 'condition_type' => $b['renter_condition'], 'condition_note' => $b['renter_condition_note'] ?? null]),
            'blood_type' => $b['renter_blood'], 'age' => user_age($b['renter_birth'] ?? null),
            'access_needs' => access_needs_array($b['renter_access'] ?? null), 'access_text' => access_needs_text($b['renter_access'] ?? null),
            'emergency_contacts' => emergency_contacts((int)$b['renter_id']),
        ];
    }
    return $out;
}
function open_booking_for_renter($user_id) {
    $r = row("SELECT booking_id FROM BOOKING WHERE renter_id = ? AND status IN (" . RENTER_OPEN_STATUSES . ") ORDER BY booking_id DESC LIMIT 1", 'i', [(int)$user_id]);
    return $r ? booking_detail($r['booking_id']) : null;
}
function bookings_for_renter($user_id, $limit = 30) {
    $out = [];
    foreach (rows("SELECT booking_id FROM BOOKING WHERE renter_id = ? ORDER BY booking_id DESC LIMIT ?", 'ii', [(int)$user_id, (int)$limit]) as $r) {
        $out[] = booking_detail($r['booking_id']);
    }
    return $out;
}
// من يقدر يتعامل مع الحجز: الحاج صاحبه، أو المتطوع المعيّن له
function booking_actor_ok(array $b, $user_id) {
    return (int)$b['renter_id'] === (int)$user_id || ((int)$b['driver_id'] === (int)$user_id && $b['driver_id']);
}

// الحجز: الحاج يحدد موقعه ($loc = lat, lng, note)، والنظام يحجز عربة من أقرب نقطة توزيع فيها عربات،
// ويرسل الطلب لأقرب المتطوعين يوصلونها له. بدون $loc (التطبيق القديم/المساعد): موقعه = المنطقة اللي اختارها.
function create_booking($user_id, $zone_id, $want_driver = false, $dropoff = null, $loc = null) {
    run_housekeeping();
    $u = load_user($user_id);
    if (!$u || $u['role'] !== 'pilgrim') return [false, 'الحجز متاح لحسابات الحجاج فقط.', null];
    $open = open_booking_for_renter($user_id);
    if ($open) {
        $msg = $open['status'] === 'overdue'
            ? 'عندك عربة لم تُسلَّم (حجز #' . $open['booking_id'] . '). رجّعها أول قبل ما تحجز من جديد.'
            : 'عندك حجز مفتوح (#' . $open['booking_id'] . '). أنهِه أول قبل حجز جديد.';
        return [false, $msg, booking_public($open)];
    }
    if (hajj_season()['active']) return [false, 'في موسم الحج خدمة خطوة حاج متاحة لحملات الحج فقط. تقدر تطلب العربة من حملتك.', null];
    [$elig, $emsg] = booking_eligibility($u);
    if (!$elig) return [false, $emsg, null];

    $loc = is_array($loc) ? $loc : [];
    $lat = $loc['lat'] ?? null; $lng = $loc['lng'] ?? null;
    $note = clean_place_note($loc['note'] ?? '');
    if (!valid_point($lat, $lng)) {
        $zone = (int)$zone_id ? row("SELECT zone_name, zone_type, lat, lng FROM `ZONE` WHERE zone_id = ?", 'i', [(int)$zone_id]) : null;
        if (!$zone || $zone['lat'] === null) return [false, 'حدد موقعك عشان نوصّل لك العربة.', null];
        if (in_array($zone['zone_type'], ['hajj', 'mashair'], true)) return [false, 'هذي النقطة مو للحجز، اختر مكانك داخل الحرم.', null];
        $lat = (float)$zone['lat']; $lng = (float)$zone['lng']; $note = $note ?: 'عند ' . $zone['zone_name'];
    }
    [$lat, $lng] = demo_map_point((float)$lat, (float)$lng);
    $lat = (float)$lat; $lng = (float)$lng;
    if (!in_service_area($lat, $lng)) return [false, service_area_msg(), null];
    $depots = nearest_depots($lat, $lng);
    if (!$depots) return [false, 'نقاط توزيع العربات مغلقة حاليًا. حاول بعد شوي.', null];
    [$dok, $dmsg, $drop] = parse_dropoff($dropoff, (int)$depots[0]['zone_id']);
    if (!$dok) return [false, $dmsg, null];
    $service = $want_driver ? 'push' : 'deliver';

    $res = in_tx(function () use ($user_id, $depots, $service, $drop, $lat, $lng, $note) {
        global $conn;
        foreach ($depots as $d) {
            $cid = pick_cart_in_zone((int)$d['zone_id']);
            if (!$cid) continue;
            q("INSERT INTO BOOKING (cart_id, renter_id, zone_id, status, driver_status, qr_token, pickup_deadline, dropoff_type, dropoff_zone_id, dropoff_place,
                                   service, pickup_lat, pickup_lng, pickup_note, search_started_at, dispatch_phase)
               VALUES (?, ?, ?, 'pending_pickup', 'searching', ?, NOW() + INTERVAL " . DELIVERY_DEADLINE_MIN . " MINUTE, ?, ?, ?, ?, ?, ?, ?, NOW(), 1)", 'iiississdds',
              [$cid, (int)$user_id, (int)$d['zone_id'], bin2hex(random_bytes(12)), $drop[0], $drop[1], $drop[2], $service, $lat, $lng, $note]);
            $bid = (int)$conn->insert_id;
            $upd = q("UPDATE CART SET status='booked', light_status='red' WHERE cart_id=? AND status='available'", 'i', [$cid]);
            if ($upd->affected_rows !== 1) throw new RuntimeException('cart taken');
            return [$bid, $d];
        }
        return null;
    });
    if (!$res) {
        notify_staff((int)$depots[0]['zone_id'], 'fleet', 'نفدت العربات', 'حاج حاول يحجز وما فيه عربات متاحة في كل نقاط التوزيع. وزّعوا العربات أو رجّعوا المتروكة.');
        return [false, 'نعتذر، العربات كلها محجوزة حاليًا في نقاط التوزيع. حاول بعد دقايق.', null];
    }
    [$bid, $depot] = $res;
    // أقرب نقطة كانت فاضية: أخذنا من اللي بعدها، وننبّه مشرف النقطة الفاضية
    if ((int)$depot['zone_id'] !== (int)$depots[0]['zone_id']) {
        notify_staff((int)$depots[0]['zone_id'], 'fleet', 'نفدت العربات في ' . $depots[0]['zone_name'], 'حجز #' . $bid . ' أخذ عربة من «' . $depot['zone_name'] . '» لأن «' . $depots[0]['zone_name'] . '» ما فيها عربات متاحة. انقلوا لها عربات.', $bid);
    } elseif ((int)scalar("SELECT COUNT(*) FROM CART WHERE zone_id = ? AND status = 'available'", 'i', [(int)$depot['zone_id']]) === 0) {
        notify_staff((int)$depot['zone_id'], 'fleet', 'آخر عربة في ' . $depot['zone_name'], 'انحجزت آخر عربة متاحة في «' . $depot['zone_name'] . '». الحجوزات الجاية بتاخذ من النقطة اللي بعدها، انقلوا لها عربات.', $bid);
    }
    $b = booking_detail($bid);
    dispatch_delivery($b, 1);
    notify((int)$user_id, 'trip', 'تم استلام طلبك', 'حجزنا لك العربة #' . $b['cart_id'] . ' من «' . $depot['zone_name'] . '»، ونبحث الحين عن أقرب متطوع يوصلها لك.', $bid);
    return [true, 'تم حجز العربة #' . $b['cart_id'] . ' من «' . $depot['zone_name'] . '». نبحث لك الحين عن أقرب متطوع يوصلها لمكانك.', booking_public(booking_detail($bid))];
}

function cancel_booking($user_id, $booking_id) {
    run_housekeeping();
    $b = booking_detail($booking_id);
    if (!$b || (int)$b['renter_id'] !== (int)$user_id) return [false, 'الحجز غير موجود.', null];
    if ($b['status'] !== 'pending_pickup') return [false, 'تقدر تلغي الحجز قبل الاستلام فقط.', null];
    $t = trip_by_booking((int)$b['booking_id']);
    $withCart = $t && $t['stage'] === 'cart_assigned';   // المتطوع ماسك العربة: يرجّعها لنقطتها
    in_tx(function () use ($b) {
        q("UPDATE BOOKING SET status='cancelled', ended_at=NOW(), driver_status=IF(driver_id IS NULL, 'not_requested', driver_status) WHERE booking_id=? AND status='pending_pickup'", 'i', [(int)$b['booking_id']]);
        q("UPDATE CART SET status='available', light_status='green' WHERE cart_id=? AND status='booked'", 'i', [(int)$b['cart_id']]);
        q("UPDATE DRIVER_REQUEST SET status='expired', responded_at=NOW() WHERE booking_id=? AND status='offered'", 'i', [(int)$b['booking_id']]);
    });
    if ($b['driver_id']) notify((int)$b['driver_id'], 'booking', 'الحاج ألغى الطلب', 'الحاج ألغى حجز العربة #' . $b['cart_id'] . '.' . ($withCart ? ' رجّع العربة لـ«' . $b['zone_name'] . '». شكرًا لك.' : ' صرت متاح لطلب جديد.'), (int)$b['booking_id']);
    return [true, 'تم إلغاء الحجز.', booking_public(booking_detail($booking_id))];
}

// تأكيد الاستلام: مسح QR الثابت عند منطقة الاستلام
function confirm_pickup($user_id, $booking_id, $code) {
    run_housekeeping();
    $b = booking_detail($booking_id);
    if (!$b || !booking_actor_ok($b, $user_id)) return [false, 'الحجز غير موجود.', null];
    if ($b['status'] === 'expired') return [false, 'انتهت مهلة الاستلام (' . PICKUP_TIMEOUT_MIN . ' دقيقة) وانلغى الحجز. احجز من جديد.', booking_public($b)];
    if ($b['status'] !== 'pending_pickup') return [false, 'هذا الحجز مو بانتظار الاستلام.', booking_public($b)];
    if (booking_is_delivery($b)) return [false, 'العربة بتوصلك مع متطوع لمكانك. لما يوصل امسح QR الملصق على العربة.', booking_public($b)];
    $z = zone_by_code($code);
    if (!$z) return [false, 'الكود غير صحيح. امسح QR المنطقة الموجود في نقطة الاستلام.', null];
    if ((int)$z['zone_id'] !== (int)$b['zone_id']) {
        return [false, 'هذا QR منطقة «' . $z['zone_name'] . '»، وعربتك في منطقة «' . $b['zone_name'] . '».', null];
    }
    q("UPDATE BOOKING SET status='active', picked_up_at=NOW(), due_at=NOW() + INTERVAL " . RETURN_DUE_HOURS . " HOUR
       WHERE booking_id=? AND status='pending_pickup'", 'i', [(int)$booking_id]);
    // لو فيه متطوع قابل الطلب والحاج استلم بنفسه: العربة تنسند للرحلة مباشرة
    q("UPDATE TRIP_ASSIGNMENT SET cart_id=?, stage='cart_assigned', cart_assigned_at=NOW() WHERE booking_id=? AND stage='accepted'", 'ii', [(int)$b['cart_id'], (int)$booking_id]);
    return [true, 'تم استلام العربة #' . $b['cart_id'] . '. سلّمها خلال ' . RETURN_DUE_HOURS . ' ساعات: في مكانك بزر «أبي أسلّم العربة هنا»، أو لأي باب حرم.', booking_public(booking_detail($booking_id))];
}

// إنهاء الاستخدام وإرجاع العربة: مسح QR أي منطقة فيها مكان
function return_cart($user_id, $booking_id, $code, $condition = 'good', $note = null) {
    run_housekeeping();
    $b = booking_detail($booking_id);
    if (!$b || !booking_actor_ok($b, $user_id)) return [false, 'الحجز غير موجود.', null];
    if (!in_array($b['status'], ['active', 'overdue'], true)) return [false, 'العربة مو مستلمة حاليًا.', booking_public($b)];
    $z = zone_by_code($code);
    if (!$z) return [false, 'الكود غير صحيح. امسح QR المنطقة الموجود في نقطة الإرجاع.', null];
    if ($z['zone_type'] === 'hajj') return [false, 'هذي نقطة حملات الحج. رجّع العربة لأي باب حرم.', null];
    return finish_booking($b, $z, $user_id, 'zone_qr', $condition, $note);
}

// تسليم العربة في مكان الحاج (فندق، نقطة حافلات…): يضغط «أبي أسلّم العربة هنا»
// نحفظ موقعه (GPS) ونرسل تنبيه لأقرب المتطوعين، وواحد منهم يستلمها ويأكد.
function handover_here($user_id, $booking_id, $lat = null, $lng = null, $condition = 'good', $note = null) {
    run_housekeeping();
    $b = booking_detail($booking_id);
    if (!$b || !booking_actor_ok($b, $user_id)) return [false, 'الحجز غير موجود.', null];
    if (!in_array($b['status'], ['active', 'overdue'], true)) return [false, 'العربة مو مستلمة حاليًا.', booking_public($b)];
    $lat = is_numeric($lat) ? (float)$lat : null; $lng = is_numeric($lng) ? (float)$lng : null;
    if ($lat !== null && (abs($lat) > 90 || abs($lng) > 180 || ($lat == 0 && $lng == 0))) { $lat = $lng = null; }
    // بدون GPS: نستخدم موقع المكان اللي اختاره وقت الحجز (لو منطقة أو نقطة حافلات)
    if ($lat === null && isset($b['dropoff_lat'])) { $lat = (float)$b['dropoff_lat']; $lng = (float)$b['dropoff_lng']; }
    $place = dropoff_label($b) ?: 'مكان الحاج';
    if ($lat === null && !in_array($b['dropoff_type'], ['hotel', 'other'], true)) {
        return [false, 'ما قدرنا نحدد موقعك. شغّل خدمة الموقع (GPS) وحاول مرة ثانية.', null];
    }
    $condition = $condition === 'damaged' ? 'damaged' : 'good';
    $note = $note !== null ? mb_substr(trim(strip_tags($note)), 0, 255) : null;
    if ($condition === 'damaged' && !$note) $note = 'بلاغ عطل عند التسليم';
    $zone_id = in_array($b['dropoff_type'], ['zone', 'bus'], true) ? (int)$b['dropoff_zone_id'] : null;

    $cid = in_tx(function () use ($b, $user_id, $lat, $lng, $place, $condition, $note, $zone_id) {
        global $conn;
        // الحجز يبقى مفتوح (handover) لين المتطوع يأكد الاستلام
        $u = q("UPDATE BOOKING SET status='handover', fault_flag=? WHERE booking_id=? AND status IN ('active','overdue')",
               'ii', [$condition === 'damaged' ? 1 : 0, (int)$b['booking_id']]);
        if ($u->affected_rows !== 1) return false;
        q("INSERT INTO CART_RETURN (booking_id, cart_id, zone_id, returned_by, method, cart_condition, issue_note) VALUES (?,?,?,?,'handover',?,?)",
          'iiiiss', [(int)$b['booking_id'], (int)$b['cart_id'], $zone_id, (int)$user_id, $condition, $note]);
        q("UPDATE CART SET zone_id=?, status='collection', light_status='red', maintenance_note=? WHERE cart_id=?",
          'isi', [$zone_id, $condition === 'damaged' ? $note : null, (int)$b['cart_id']]);
        // لو معه متطوع دفّاع، هو اللي يستلمها ويأكد (المهمة له مباشرة)
        $own = booking_has_pusher($b) ? (int)$b['driver_id'] : null;
        q("INSERT INTO CART_COLLECTION (cart_id, from_zone_id, booking_id, cart_condition, lat, lng, place_note, driver_id, status, assigned_at) VALUES (?,?,?,?,?,?,?,?,?,IF(? IS NULL, NULL, NOW()))",
          'iiisddsisi', [(int)$b['cart_id'], $zone_id, (int)$b['booking_id'], $condition, $lat, $lng, $place, $own, $own ? 'assigned' : 'waiting', $own]);
        $cid = (int)$conn->insert_id;
        q("UPDATE DRIVER_REQUEST SET status='expired', responded_at=NOW() WHERE booking_id=? AND status='offered'", 'i', [(int)$b['booking_id']]);
        return $cid;
    });
    if (!$cid) return [false, 'تم إنهاء هذا الحجز من قبل.', booking_public(booking_detail($b['booking_id']))];
    if (booking_has_pusher($b)) {
        if ((int)$b['driver_id'] !== (int)$user_id) notify((int)$b['driver_id'], 'collection', 'أكّد استلام العربة', 'الحاج يبي يسلّمك العربة #' . $b['cart_id'] . ' عند «' . $place . '». استلمها وامسح QR العربة.', (int)$b['booking_id']);
        $msg = 'طلبنا من متطوعك ' . $b['driver_name'] . ' يستلم العربة. انتظر لين يأكد الاستلام، وبعدها تقدر تمشي.';
    } else {
        $n = notify_collection_drivers_at($lat, $lng, $place, (int)$b['cart_id'], $zone_id);
        $msg = 'أرسلنا تنبيه لـ' . ($n ?: 'فريق') . ($n ? ' من المتطوعين القريبين' : ' خطوة حاج') . '. انتظر عند العربة لين يوصل المتطوع ويأكد الاستلام، وبعدها تقدر تمشي.';
    }
    return [true, $msg, booking_public(booking_detail($b['booking_id']))];
}

// منطق الإرجاع المشترك (من الحاج/المتطوع، أو من الفريق للعربات المتأخرة)
function finish_booking(array $b, array $z, $by_user, $method, $condition, $note) {
    if ($z['status'] === 'closed') return [false, 'منطقة «' . $z['zone_name'] . '» مغلقة حاليًا، رجّع العربة لمنطقة ثانية.', null];
    if (!zone_has_room($z['zone_id'], $b['cart_id'])) {
        $alt = nearest_zone_with_room($z, $b['cart_id']);
        return [false, 'منطقة «' . $z['zone_name'] . '» ممتلئة.' . ($alt ? ' أقرب منطقة فيها مكان: «' . $alt['zone_name'] . '».' : ''), null];
    }
    $condition = $condition === 'damaged' ? 'damaged' : 'good';
    $note = $note !== null ? mb_substr(trim(strip_tags($note)), 0, 255) : null;
    if ($condition === 'damaged' && !$note) $note = 'بلاغ عطل عند الإرجاع';
    $was_overdue = $b['status'] === 'overdue';

    $is_bus = ($z['zone_type'] ?? '') === 'bus';
    $done = in_tx(function () use ($b, $z, $by_user, $method, $condition, $note, $is_bus) {
        $u = $is_bus
            ? q("UPDATE BOOKING SET status='handover', fault_flag=? WHERE booking_id=? AND status IN ('active','overdue')", 'ii', [$condition === 'damaged' ? 1 : 0, (int)$b['booking_id']])
            : q("UPDATE BOOKING SET status='completed', ended_at=NOW(), driver_status=IF(driver_id IS NULL, 'not_requested', driver_status), fault_flag=? WHERE booking_id=? AND status IN ('active','overdue')",
               'ii', [$condition === 'damaged' ? 1 : 0, (int)$b['booking_id']]);
        if ($u->affected_rows !== 1) return false;
        q("INSERT INTO CART_RETURN (booking_id, cart_id, zone_id, returned_by, method, cart_condition, issue_note) VALUES (?,?,?,?,?,?,?)",
          'iiiisss', [(int)$b['booking_id'], (int)$b['cart_id'], (int)$z['zone_id'], (int)$by_user, $method, $condition, $note]);
        if ($is_bus) {
            // تسليم ذاتي في نقطة حافلات: العربة تنتظر دفّاع يرجّعها لمنطقة
            q("UPDATE CART SET zone_id=?, status='collection', light_status='red', maintenance_note=? WHERE cart_id=?",
              'isi', [(int)$z['zone_id'], $condition === 'damaged' ? $note : null, (int)$b['cart_id']]);
            q("INSERT INTO CART_COLLECTION (cart_id, from_zone_id, booking_id, cart_condition) VALUES (?,?,?,?)",
              'iiis', [(int)$b['cart_id'], (int)$z['zone_id'], (int)$b['booking_id'], $condition]);
        } elseif ($condition === 'damaged') {
            q("UPDATE CART SET zone_id=?, status='maintenance', light_status='yellow', maintenance_note=?, maintenance_since=NOW() WHERE cart_id=?",
              'isi', [(int)$z['zone_id'], $note, (int)$b['cart_id']]);
        } else {
            q("UPDATE CART SET zone_id=?, status='available', light_status='green' WHERE cart_id=?", 'ii', [(int)$z['zone_id'], (int)$b['cart_id']]);
        }
        q("UPDATE DRIVER_REQUEST SET status='expired', responded_at=NOW() WHERE booking_id=? AND status='offered'", 'i', [(int)$b['booking_id']]);
        return true;
    });
    if (!$done) return [false, 'تم إنهاء هذا الحجز من قبل.', booking_public(booking_detail($b['booking_id']))];
    trip_close((int)$b['booking_id'], (int)$z['zone_id'], (int)$by_user);

    if ($is_bus) {
        notify_collection_drivers($z, (int)$b['cart_id']);
        if (booking_has_pusher($b) && (int)$b['driver_id'] !== (int)$by_user) notify((int)$b['driver_id'], 'booking', 'انتهت المهمة', 'الحاج سلّم العربة #' . $b['cart_id'] . ' في «' . $z['zone_name'] . '». شكرًا لتطوعك.', (int)$b['booking_id']);
        return [true, 'سجّلنا العربة عند «' . $z['zone_name'] . '». انتظر لين يوصل المتطوع ويأكد الاستلام، وبعدها تقدر تركب الحافلة.', booking_public(booking_detail($b['booking_id']))];
    }
    if ($condition === 'damaged') notify_staff($z['zone_id'], 'maintenance', 'عربة تحتاج صيانة', 'العربة #' . $b['cart_id'] . ' رجعت لـ«' . $z['zone_name'] . '» وفيها: ' . $note, (int)$b['booking_id']);
    if ($was_overdue && $method === 'zone_qr') notify_staff($b['zone_id'], 'returned', 'رجعت عربة متأخرة', 'العربة #' . $b['cart_id'] . ' رجعت لـ«' . $z['zone_name'] . '».', (int)$b['booking_id']);
    if ($method === 'staff') notify((int)$b['renter_id'], 'returned', 'تم استلام العربة', 'فريق خطوة حاج استلم العربة #' . $b['cart_id'] . ' وأُغلق الحجز.', (int)$b['booking_id']);
    if (booking_has_pusher($b) && (int)$b['driver_id'] !== (int)$by_user) notify((int)$b['driver_id'], 'booking', 'انتهت المهمة', 'تم إرجاع العربة #' . $b['cart_id'] . '. شكرًا لتطوعك.', (int)$b['booking_id']);
    return [true, 'تم إرجاع العربة إلى «' . $z['zone_name'] . '». شكرًا لك!', booking_public(booking_detail($b['booking_id']))];
}

// =====================================================================
// المتطوعين (الدفّاعين)
// =====================================================================
function driver_is_busy($driver_id) {
    return (bool)row("SELECT 1 FROM (" . driver_busy_ids_sql() . ") busy WHERE busy.driver_id = ? LIMIT 1", 'i', [(int)$driver_id]);
}

// ---------- استلام العربات من نقاط الحافلات (تسليم ذاتي) ----------
function notify_collection_drivers(array $z, $cart_id) {
    return notify_collection_drivers_at($z['lat'] ?? null, $z['lng'] ?? null, $z['zone_name'], $cart_id, (int)$z['zone_id']);
}
// المسافة بالمتر بين نقطتين (تقريبية، تكفي لمسافات المشي)
function meters_between($lat1, $lng1, $lat2, $lng2) {
    if ($lat1 === null || $lat2 === null) return null;
    $x = deg2rad($lng2 - $lng1) * cos(deg2rad(($lat1 + $lat2) / 2));
    $y = deg2rad($lat2 - $lat1);
    return (int)round(sqrt($x * $x + $y * $y) * 6371000);
}
const COLLECTION_NEAR_M = 2000;   // المتطوعين ضمن 2 كم ياخذون التنبيه
// تنبيه المتطوعين المتاحين القريبين من مكان العربة (لو ما فيه أحد قريب: كل المتاحين). يرجع عددهم.
function notify_collection_drivers_at($lat, $lng, $place, $cart_id, $zone_id = null, $except = 0) {
    $free = [];
    // المسافة من موقع المتطوع الحي (GPS جواله) لو حديث، وإلا من النقطة اللي اختارها
    foreach (rows("SELECT d.driver_id, " . driver_loc_sql() . " FROM DRIVER d LEFT JOIN `ZONE` z ON z.zone_id = d.current_zone_id
                   WHERE d.status = 'approved' AND d.is_online = 1") as $d) {
        if ((int)$d['driver_id'] === (int)$except || driver_is_busy((int)$d['driver_id'])) continue;
        $m = meters_between($lat, $lng, $d['lat'] !== null ? (float)$d['lat'] : null, $d['lng'] !== null ? (float)$d['lng'] : null);
        $free[] = ['id' => (int)$d['driver_id'], 'm' => $m];
    }
    $near = array_values(array_filter($free, function ($d) { return $d['m'] !== null && $d['m'] <= COLLECTION_NEAR_M; }));
    $send = $near ?: $free;
    foreach ($send as $d) {
        $dist = $d['m'] !== null ? ' (تقريبًا ' . ($d['m'] < 1000 ? $d['m'] . ' م' : round($d['m'] / 1000, 1) . ' كم') . ' منك)' : '';
        notify($d['id'], 'collection', 'عربة بانتظار الاستلام', 'حاج سلّم العربة #' . $cart_id . ' عند «' . $place . '»' . $dist . '. اقبل المهمة واستلمها.');
    }
    notify_staff($zone_id, 'collection', 'عربة بانتظار الاستلام', 'العربة #' . $cart_id . ' عند «' . $place . '» بانتظار متطوع يستلمها.');
    return count($send);
}
// المتطوع اللي يستلم العربة يشوف اسم الحاج وجواله (عشان يتواصل معه أو لو نسي شي في العربة)
function collection_with_pilgrim($c) {
    if (!$c || !$c['booking_id']) return $c;
    $p = row("SELECT u.full_name, u.phone, u.country_code FROM BOOKING b JOIN `USER` u ON u.user_id = b.renter_id WHERE b.booking_id = ?", 'i', [(int)$c['booking_id']]);
    if ($p) { $c['pilgrim_name'] = $p['full_name']; $c['pilgrim_phone'] = full_phone($p); }
    return $c;
}
function collection_public(array $c) {
    return ['collection_id' => (int)$c['collection_id'], 'booking_id' => $c['booking_id'] !== null ? (int)$c['booking_id'] : null, 'cart_id' => (int)$c['cart_id'], 'status' => $c['status'],
            'from_zone_id' => $c['from_zone_id'] !== null ? (int)$c['from_zone_id'] : null,
            'from_zone_name' => $c['place_note'] ?: ($c['from_zone_name'] ?: 'مكان الحاج'), 'place_note' => $c['place_note'] ?? null,
            'lat' => $c['lat'] !== null ? (float)$c['lat'] : null, 'lng' => $c['lng'] !== null ? (float)$c['lng'] : null,
            'cart_condition' => $c['cart_condition'], 'created_at' => $c['created_at'], 'note' => $c['issue_note'] ?? null, 'distance_m' => null,
            'minutes_waiting' => (int)$c['minutes_waiting'], 'driver_name' => $c['driver_name'] ?? null, 'arrived' => !empty($c['arrived_at']),
            // احتياط: الفندق اللي اختاره الحاج وقت الحجز (المتطوع يتأكد منه لو موقع الـ GPS مو دقيق)
            'hotel_name' => $c['hotel_name'] ?? null,
            'hotel_lat' => isset($c['hotel_lat']) ? (float)$c['hotel_lat'] : null, 'hotel_lng' => isset($c['hotel_lng']) ? (float)$c['hotel_lng'] : null];
}
function list_collections($status_sql = "'waiting','assigned'", $driver_id = null) {
    $sql = "SELECT cc.*, cr.issue_note, z.zone_name AS from_zone_name, COALESCE(cc.lat, z.lat) AS lat, COALESCE(cc.lng, z.lng) AS lng, u.full_name AS driver_name,
                   TIMESTAMPDIFF(MINUTE, cc.created_at, NOW()) AS minutes_waiting, hz.zone_name AS hotel_name, hz.lat AS hotel_lat, hz.lng AS hotel_lng
            FROM CART_COLLECTION cc LEFT JOIN `ZONE` z ON z.zone_id = cc.from_zone_id LEFT JOIN `USER` u ON u.user_id = cc.driver_id
            LEFT JOIN BOOKING bk ON bk.booking_id = cc.booking_id LEFT JOIN `ZONE` hz ON hz.zone_id = bk.dropoff_zone_id AND hz.zone_type = 'hotel'
            LEFT JOIN CART_RETURN cr ON cr.booking_id = cc.booking_id
            WHERE cc.status IN ($status_sql)" . ($driver_id ? ' AND cc.driver_id = ' . (int)$driver_id : '') . " ORDER BY cc.collection_id";
    return array_map('collection_public', rows($sql));
}
// العربات المنتظرة مرتبة بالأقرب لمنطقة المتطوع
function collections_near_driver(array $u) {
    $z = driver_point((int)$u['user_id']);
    if ($z && $z['lat'] === null) $z = null;
    $list = list_collections("'waiting'");
    foreach ($list as &$c) {
        $c['distance_m'] = $z ? meters_between($c['lat'], $c['lng'], $z['lat'] !== null ? (float)$z['lat'] : null, $z['lng'] !== null ? (float)$z['lng'] : null) : null;
    }
    unset($c);
    usort($list, function ($a, $b) { return ($a['distance_m'] ?? PHP_INT_MAX) <=> ($b['distance_m'] ?? PHP_INT_MAX); });
    return $list;
}
function collection_accept($driver_id, $collection_id) {
    $u = load_user($driver_id);
    if (!$u || $u['role'] !== 'driver' || $u['driver_account_status'] !== 'approved') return [false, 'الحساب غير معتمد.', null];
    if (driver_is_busy($driver_id)) return [false, 'عندك مهمة مفتوحة، أنهِها أول.', null];
    $r = q("UPDATE CART_COLLECTION SET status='assigned', driver_id=?, assigned_at=NOW() WHERE collection_id=? AND status='waiting'", 'ii', [(int)$driver_id, (int)$collection_id]);
    if ($r->affected_rows !== 1) return [false, 'أخذها متطوع ثاني.', null];
    $c = row("SELECT cc.booking_id, cc.cart_id, b.renter_id FROM CART_COLLECTION cc LEFT JOIN BOOKING b ON b.booking_id = cc.booking_id WHERE cc.collection_id = ?", 'i', [(int)$collection_id]);
    if ($c && $c['renter_id']) notify((int)$c['renter_id'], 'collection', 'متطوع في الطريق', $u['full_name'] . ' جاي يستلم العربة #' . $c['cart_id'] . ' (جواله ' . full_phone($u) . '). انتظره عند العربة.', (int)$c['booking_id']);
    return [true, 'المهمة لك: افتح «الطريق» وتوجّه لمكان الحاج، وأول ما تستلم العربة امسح QR الملصق عليها.', null];
}
function collection_release($driver_id, $collection_id) {
    $r = q("UPDATE CART_COLLECTION SET status='waiting', driver_id=NULL, assigned_at=NULL, arrived_at=NULL WHERE collection_id=? AND driver_id=? AND status='assigned'", 'ii', [(int)$collection_id, (int)$driver_id]);
    if ($r->affected_rows === 1) {
        $c = row("SELECT cc.*, b.renter_id FROM CART_COLLECTION cc LEFT JOIN BOOKING b ON b.booking_id = cc.booking_id WHERE cc.collection_id = ?", 'i', [(int)$collection_id]);
        if ($c && $c['renter_id'] && !$c['left_at']) notify((int)$c['renter_id'], 'collection', 'اعتذر المتطوع', 'المتطوع اعتذر عن استلام العربة #' . $c['cart_id'] . '، ونبحث لك الحين عن متطوع ثاني.', (int)$c['booking_id']);
        if ($c && $c['lat'] !== null) notify_collection_drivers_at((float)$c['lat'], (float)$c['lng'], $c['place_note'] ?: 'مكان الحاج', (int)$c['cart_id'], $c['from_zone_id'] ? (int)$c['from_zone_id'] : null, (int)$driver_id);
    }
    return [true, 'تم الاعتذار عن المهمة، ورجعت لباقي المتطوعين.', null];
}
// الدفّاع يأكد إنه استلم العربة. العربة ترجع متاحة في منطقته (أو أقرب منطقة فيها مكان).
// لو مسح QR منطقة (من الموقع) ترجع لنفس المنطقة.
// QR العربة: كود مطبوع على ملصق العربة (KC…)، يفتح scan.php لو انمسح بكاميرا الجوال
function cart_by_code($code) {
    if (!preg_match('/KC[0-9A-Z]{4,18}/i', (string)$code, $m)) return null;
    return row("SELECT * FROM CART WHERE qr_code = ?", 's', [strtoupper($m[0])]);
}

// المتطوع يأكد إنه استلم العربة من الحاج: لازم يمسح QR نفس العربة
function collection_finish($driver_id, $collection_id, $code = '') {
    $c = row("SELECT * FROM CART_COLLECTION WHERE collection_id=? AND driver_id=? AND status='assigned'", 'ii', [(int)$collection_id, (int)$driver_id]);
    if (!$c) return [false, 'المهمة غير موجودة.', null];
    $cart = cart_by_code($code);
    if (trim((string)$code) === '') return [false, 'امسح QR العربة رقم ' . (int)$c['cart_id'] . ' (الملصق اللي على العربة) عشان تأكد إنك استلمتها.', null];
    if (!$cart) return [false, 'الكود غير صحيح. امسح QR الملصق على العربة رقم ' . (int)$c['cart_id'] . '.', null];
    if ((int)$cart['cart_id'] !== (int)$c['cart_id']) return [false, 'هذي العربة رقم ' . (int)$cart['cart_id'] . '، والمطلوب تستلم العربة رقم ' . (int)$c['cart_id'] . '.', null];
    {
        $z = row("SELECT z.* FROM DRIVER d JOIN `ZONE` z ON z.zone_id = d.current_zone_id WHERE d.driver_id = ?", 'i', [(int)$driver_id]);
        if (!$z || in_array($z['zone_type'], ['bus', 'hajj', 'hotel'], true) || $z['status'] === 'closed' || !zone_has_room($z['zone_id'], $c['cart_id'])) {
            $from = $z ?: ['zone_id' => 0, 'lat' => $c['lat'], 'lng' => $c['lng']];
            $z = null;
            foreach (rows("SELECT * FROM `ZONE` WHERE status <> 'closed' AND zone_type NOT IN ('bus','hajj','hotel')") as $cand) {
                if (!zone_has_room($cand['zone_id'], $c['cart_id'])) continue;
                if (!$z || zone_distance2($from, $cand) < zone_distance2($from, $z)) $z = $cand;
            }
            if (!$z) return [false, 'كل المناطق ممتلئة حاليًا. تواصل مع فريق العمليات.', null];
        }
    }
    if (in_array($z['zone_type'], ['bus', 'hotel'], true)) return [false, 'رجّع العربة لمنطقة عربات (باب حرم)، مو نقطة حافلات أو فندق.', null];
    if ($z['status'] === 'closed') return [false, 'منطقة «' . $z['zone_name'] . '» مغلقة حاليًا، رجّع العربة لمنطقة ثانية.', null];
    if (!zone_has_room($z['zone_id'], $c['cart_id'])) {
        $alt = nearest_zone_with_room($z, $c['cart_id']);
        return [false, 'منطقة «' . $z['zone_name'] . '» ممتلئة.' . ($alt ? ' أقرب منطقة فيها مكان: «' . $alt['zone_name'] . '».' : ''), null];
    }
    $damaged = $c['cart_condition'] === 'damaged';
    in_tx(function () use ($c, $z, $damaged) {
        if ($damaged) q("UPDATE CART SET zone_id=?, status='maintenance', light_status='yellow', maintenance_since=NOW() WHERE cart_id=?", 'ii', [(int)$z['zone_id'], (int)$c['cart_id']]);
        else q("UPDATE CART SET zone_id=?, status='available', light_status='green', maintenance_note=NULL WHERE cart_id=?", 'ii', [(int)$z['zone_id'], (int)$c['cart_id']]);
        q("UPDATE CART_COLLECTION SET status='done', to_zone_id=?, done_at=NOW() WHERE collection_id=?", 'ii', [(int)$z['zone_id'], (int)$c['collection_id']]);
    });
    if ($damaged) notify_staff($z['zone_id'], 'maintenance', 'عربة تحتاج صيانة', 'العربة #' . $c['cart_id'] . ' رجعت لـ«' . $z['zone_name'] . '» وفيها عطل.');
    if ($c['booking_id']) {
        $done = q("UPDATE BOOKING SET status='completed', ended_at=NOW(), driver_status=IF(driver_id IS NULL, 'not_requested', driver_status) WHERE booking_id=? AND status='handover'", 'i', [(int)$c['booking_id']]);
        $rid = scalar("SELECT renter_id FROM BOOKING WHERE booking_id = ?", 'i', [(int)$c['booking_id']]);
        if ($done->affected_rows && $rid) notify((int)$rid, 'returned', 'المتطوع استلم العربة', 'تم استلام العربة #' . $c['cart_id'] . ' وأُغلق الحجز. تقدر تمشي الحين، تقبّل الله منك.', (int)$c['booking_id']);
    }
    return [true, 'تم استلام العربة #' . $c['cart_id'] . ' وتسجيلها في «' . $z['zone_name'] . '». شكرًا لتطوعك.', null];
}
// «أحتاج مساعدة الحين»: تنبيه عاجل للمتطوع المعيّن وفريق العمليات (مع الموقع لو متاح)
function booking_sos($user_id, $booking_id, $lat = null, $lng = null, $note = null) {
    $b = booking_detail($booking_id);
    if (!$b || (int)$b['renter_id'] !== (int)$user_id) return [false, 'الحجز غير موجود.', null];
    if (!in_array($b['status'], ['pending_pickup', 'active', 'overdue', 'handover'], true)) return [false, 'الحجز منتهي.', null];
    if (row("SELECT 1 FROM NOTIFICATION WHERE type = 'sos' AND booking_id = ? AND created_at > NOW() - INTERVAL 2 MINUTE LIMIT 1", 'i', [(int)$booking_id])) {
        return [true, 'وصل طلبك قبل شوي، الفريق يتواصل معك. لو الحالة خطيرة اتصل على 911.', null];
    }
    $where = (is_numeric($lat) && is_numeric($lng)) ? ' الموقع: https://maps.google.com/?q=' . round((float)$lat, 6) . ',' . round((float)$lng, 6) : '';
    $note = $note !== null ? mb_substr(trim(strip_tags($note)), 0, 200) : '';
    $acc = access_needs_text($b['renter_access'] ?? null);
    $body = $b['renter_name'] . ' (العربة #' . $b['cart_id'] . '، جوال ' . full_phone(['phone' => $b['renter_phone'], 'country_code' => $b['renter_cc']]) . ') يحتاج مساعدة الحين.'
          . ($note ? ' «' . $note . '»' : '') . ($acc ? ' طريقة التواصل: ' . $acc . '.' : '') . $where;
    $withVol = $b['driver_id'] && (booking_has_pusher($b) || $b['status'] === 'pending_pickup');
    if ($withVol) notify((int)$b['driver_id'], 'sos', 'الحاج يحتاج مساعدة الحين', $body, (int)$booking_id);
    notify_staff($b['zone_id'], 'sos', 'طلب مساعدة عاجل', $body, (int)$booking_id);
    return [true, 'وصل طلبك لفريق خطوة حاج' . ($withVol ? ' ومتطوعك' : '') . '، وبيتواصلون معك الحين. لو الحالة خطيرة اتصل على 911.', null];
}

// يرسل الطلب لأقرب المتطوعين المتاحين (نفس المنطقة أولًا)، بحد أقصى 5
function dispatch_driver($booking_id) {
    $b = booking_detail($booking_id);
    if (!$b || !in_array($b['status'], ['pending_pickup', 'active'], true) || $b['driver_id']) return false;
    if (booking_is_delivery($b)) return $b['status'] === 'pending_pickup' ? dispatch_delivery($b) : false;
    $bz = row("SELECT * FROM `ZONE` WHERE zone_id = ?", 'i', [(int)$b['zone_id']]);
    $deaf = (bool)array_intersect(['deaf', 'mute'], access_needs_array($b['renter_access'] ?? null));
    $sick = (int)(row("SELECT u.has_condition FROM BOOKING b JOIN `USER` u ON u.user_id = b.renter_id WHERE b.booking_id = ?", 'i', [(int)$booking_id])['has_condition'] ?? 0) === 1;
    $cands = rows("SELECT d.driver_id, d.current_zone_id, d.sign_language, u.first_aid, " . driver_loc_sql() . " FROM DRIVER d
                   JOIN `USER` u ON u.user_id = d.driver_id
                   LEFT JOIN `ZONE` z ON z.zone_id = d.current_zone_id
                   WHERE d.status = 'approved' AND d.is_online = 1
                     AND d.driver_id NOT IN (" . driver_busy_ids_sql() . ")
                     AND d.driver_id NOT IN (SELECT driver_id FROM DRIVER_REQUEST WHERE booking_id = ?)", 'i', [(int)$booking_id]);
    usort($cands, function ($x, $y) use ($bz, $deaf, $sick) {
        // الحاج ذو الإعاقة السمعية أو صعوبة النطق: المتطوع اللي يعرف لغة الإشارة أول
        if ($deaf && (int)$x['sign_language'] !== (int)$y['sign_language']) return (int)$y['sign_language'] <=> (int)$x['sign_language'];
        // الحاج اللي عنده حالة صحية: المتطوع اللي عنده خبرة بالإسعافات الأولية أول
        if ($sick && (int)$x['first_aid'] !== (int)$y['first_aid']) return (int)$y['first_aid'] <=> (int)$x['first_aid'];
        $dx = (int)$x['current_zone_id'] === (int)$bz['zone_id'] ? -1 : zone_distance2($bz, $x);
        $dy = (int)$y['current_zone_id'] === (int)$bz['zone_id'] ? -1 : zone_distance2($bz, $y);
        return $dx <=> $dy;
    });
    $cands = array_slice($cands, 0, 5);
    if (!$cands) {
        q("UPDATE BOOKING SET driver_status='none_available' WHERE booking_id=?", 'i', [(int)$booking_id]);
        notify((int)$b['renter_id'], 'driver', 'لا يوجد متطوع متاح حاليًا', 'كل المتطوعين مشغولين الحين. تقدر تطلب مرة ثانية من صفحة الحجز.', (int)$booking_id);
        return false;
    }
    $first = (int)scalar("SELECT COUNT(*) FROM DRIVER_REQUEST WHERE booking_id = ?", 'i', [(int)$booking_id]) === 0;
    q("UPDATE BOOKING SET driver_status='searching' WHERE booking_id=?", 'i', [(int)$booking_id]);
    if ($first) notify((int)$b['renter_id'], 'trip', 'تم استلام طلبك', 'نبحث لك الحين عن أقرب متطوع، وبيوصلك تنبيه أول ما يقبل طلبك.', (int)$booking_id);
    foreach ($cands as $c) {
        q("INSERT INTO DRIVER_REQUEST (booking_id, driver_id) VALUES (?, ?)", 'ii', [(int)$booking_id, (int)$c['driver_id']]);
        notify((int)$c['driver_id'], 'driver_request', 'طلب مساعدة جديد', 'حاج يحتاج دفّاع في «' . $b['zone_name'] . '». رد خلال ' . DRIVER_OFFER_MIN . ' دقائق.', (int)$booking_id);
    }
    return true;
}
function request_driver($user_id, $booking_id) {
    run_housekeeping();
    $b = booking_detail($booking_id);
    if (!$b || (int)$b['renter_id'] !== (int)$user_id) return [false, 'الحجز غير موجود.', null];
    if (!in_array($b['status'], ['pending_pickup', 'active'], true)) return [false, 'الحجز منتهي.', null];
    if (booking_is_delivery($b)) return [false, $b['status'] === 'pending_pickup' ? 'طلبك قيد المعالجة، ونبحث لك عن أقرب متطوع.' : 'تم توصيل العربة لك. للمساعدة استخدم «أحتاج مساعدة الحين».', booking_public($b)];
    if ($b['driver_id'] || $b['driver_status'] === 'searching') return [false, 'طلبك قيد المعالجة.', booking_public($b)];
    // نسمح بإعادة الطلب للجميع من جديد
    q("DELETE FROM DRIVER_REQUEST WHERE booking_id = ? AND status IN ('expired','rejected')", 'i', [(int)$booking_id]);
    $ok = dispatch_driver($booking_id);
    return [$ok, $ok ? 'أرسلنا طلبك لأقرب المتطوعين.' : 'لا يوجد متطوع متاح حاليًا، حاول بعد شوي.', booking_public(booking_detail($booking_id))];
}
// متاح للتطوع: يختار نقطته ومدة مناوبته (ساعة إلى 4). بعد المدة يصير غير متاح تلقائيًا.
function driver_set_online($driver_id, $online, $zone_id = null, $hours = 2) {
    $u = load_user($driver_id);
    if (!$u || $u['role'] !== 'driver' || $u['driver_account_status'] !== 'approved') return [false, 'الحساب غير معتمد.', null];
    if ($online) {
        $z = row("SELECT zone_id FROM `ZONE` WHERE zone_id = ?", 'i', [(int)$zone_id]);
        if (!$z) return [false, 'اختر المنطقة اللي أنت فيها.', null];
        q("UPDATE DRIVER SET is_online = 1, current_zone_id = ? WHERE driver_id = ?", 'ii', [(int)$zone_id, (int)$driver_id]);
        $h = shift_start($driver_id, $hours);
        return [true, 'بدأت مناوبتك (' . shift_hours_options()[$h] . '). أنت الآن متاح لاستقبال الطلبات، وخلّ الصفحة مفتوحة والموقع مفعّل.', null];
    }
    q("UPDATE DRIVER SET is_online = 0 WHERE driver_id = ?", 'i', [(int)$driver_id]);
    shift_end($driver_id);
    return [true, 'انتهت مناوبتك وتم إيقاف استقبال الطلبات. جزاك الله خير.', null];
}
function driver_dashboard($driver_id) {
    run_housekeeping();
    $offers = rows("SELECT r.request_id, r.booking_id, r.offered_at,
                           GREATEST(0, " . (DRIVER_OFFER_MIN * 60) . " - TIMESTAMPDIFF(SECOND, r.offered_at, NOW())) AS seconds_left,
                           z.zone_name, z.lat AS depot_lat, z.lng AS depot_lng, u.full_name AS renter_name, u.has_condition, u.condition_type, u.condition_note, u.access_needs, b.status AS booking_status,
                           b.service, b.cart_id, b.pickup_lat, b.pickup_lng, b.pickup_note
                    FROM DRIVER_REQUEST r JOIN BOOKING b ON b.booking_id = r.booking_id
                    JOIN `USER` u ON u.user_id = b.renter_id LEFT JOIN `ZONE` z ON z.zone_id = b.zone_id
                    WHERE r.driver_id = ? AND r.status = 'offered' ORDER BY r.request_id DESC", 'i', [(int)$driver_id]);
    $me = driver_point($driver_id);
    foreach ($offers as &$o) {
        $o['request_id'] = (int)$o['request_id']; $o['booking_id'] = (int)$o['booking_id'];
        $o['seconds_left'] = (int)$o['seconds_left']; $o['condition_text'] = condition_text($o); $o['has_condition'] = (bool)$o['has_condition'];
        $o['access_text'] = access_needs_text($o['access_needs']); unset($o['access_needs']);
        // اسم أول فقط قبل القبول (خصوصية الحاج)
        $o['renter_name'] = explode(' ', trim($o['renter_name']))[0];
        // المسافة: منك لنقطة العربة، ومنها لمكان الحاج
        $o['cart_id'] = (int)$o['cart_id'];
        $o['distance_m'] = null; $o['route_m'] = null;
        if ($me && $me['lat'] !== null && $o['pickup_lat'] !== null) {
            $o['distance_m'] = meters_between((float)$me['lat'], (float)$me['lng'], (float)$o['pickup_lat'], (float)$o['pickup_lng']);
            $o['route_m'] = $o['depot_lat'] !== null ? meters_between((float)$me['lat'], (float)$me['lng'], (float)$o['depot_lat'], (float)$o['depot_lng'])
                          + meters_between((float)$o['depot_lat'], (float)$o['depot_lng'], (float)$o['pickup_lat'], (float)$o['pickup_lng']) : $o['distance_m'];
        }
        unset($o['pickup_lat'], $o['pickup_lng'], $o['depot_lat'], $o['depot_lng']);
    }
    unset($o);
    $cur = row("SELECT b.booking_id FROM BOOKING b WHERE b.driver_id = ? AND b.status IN (" . OPEN_STATUSES . ")
                AND NOT EXISTS (SELECT 1 FROM TRIP_ASSIGNMENT t WHERE t.booking_id = b.booking_id AND t.stage = 'delivered') ORDER BY b.booking_id DESC LIMIT 1", 'i', [(int)$driver_id]);
    $done = (int)scalar("SELECT COUNT(*) FROM BOOKING WHERE driver_id = ? AND status = 'completed'", 'i', [(int)$driver_id]);
    $avg = scalar("SELECT ROUND(AVG(stars),1) FROM RATING WHERE target_type = 'driver' AND target_id = ?", 'i', [(int)$driver_id]);
    $u = load_user($driver_id);
    return [
        'is_online' => (bool)$u['is_online'], 'current_zone_id' => $u['current_zone_id'] ? (int)$u['current_zone_id'] : null,
        'offers' => $offers,
        'current_task' => $cur ? booking_public(booking_detail($cur['booking_id']), true) : null,
        'completed_count' => $done, 'rating' => $avg !== null ? (float)$avg : null,
        'collections' => $u['is_online'] ? collections_near_driver($u) : [],
        'current_collection' => collection_with_pilgrim(list_collections("'assigned'", $driver_id)[0] ?? null),
        // آخر العربات اللي استلمها (24 ساعة): اسم الحاج وجواله لو لقى غرض نسيه
        'recent_pilgrims' => array_map(function ($r) { return ['cart_id' => (int)$r['cart_id'], 'name' => $r['full_name'], 'phone' => full_phone($r), 'done_at' => $r['done_at']]; }, recent_collections_contacts($driver_id)),
        'stats' => volunteer_stats($driver_id),
    ];
}
function driver_respond($driver_id, $request_id, $accept) {
    run_housekeeping();
    $res = in_tx(function () use ($driver_id, $request_id, $accept) {
        $r = row("SELECT * FROM DRIVER_REQUEST WHERE request_id = ? AND driver_id = ? FOR UPDATE", 'ii', [(int)$request_id, (int)$driver_id]);
        if (!$r || $r['status'] !== 'offered') return [false, 'الطلب انتهى أو أخذه متطوع ثاني.', null];
        $b = row("SELECT * FROM BOOKING WHERE booking_id = ? FOR UPDATE", 'i', [(int)$r['booking_id']]);
        if (!$accept) {
            q("UPDATE DRIVER_REQUEST SET status='rejected', responded_at=NOW() WHERE request_id=?", 'i', [(int)$request_id]);
            return [true, 'تم الاعتذار عن الطلب.', ['redispatch' => (int)$r['booking_id']]];
        }
        if (!$b || $b['driver_id'] || !in_array($b['status'], ['pending_pickup', 'active'], true)) {
            q("UPDATE DRIVER_REQUEST SET status='taken', responded_at=NOW() WHERE request_id=?", 'i', [(int)$request_id]);
            return [false, 'الطلب أخذه متطوع ثاني أو انتهى.', null];
        }
        if (driver_is_busy($driver_id)) return [false, 'عندك مهمة مفتوحة، أنهِها أول.', null];
        q("UPDATE BOOKING SET driver_id=?, driver_status='assigned' WHERE booking_id=?", 'ii', [(int)$driver_id, (int)$b['booking_id']]);
        if (!empty($b['service'])) q("UPDATE BOOKING SET pickup_deadline = NOW() + INTERVAL " . DELIVERY_DEADLINE_MIN . " MINUTE WHERE booking_id=?", 'i', [(int)$b['booking_id']]);
        q("UPDATE DRIVER_REQUEST SET status='accepted', responded_at=NOW() WHERE request_id=?", 'i', [(int)$request_id]);
        q("UPDATE DRIVER_REQUEST SET status='taken', responded_at=NOW() WHERE booking_id=? AND request_id<>? AND status='offered'", 'ii', [(int)$b['booking_id'], (int)$request_id]);
        trip_create((int)$b['booking_id'], (int)$driver_id);
        $zn = scalar("SELECT zone_name FROM `ZONE` WHERE zone_id = ?", 'i', [(int)$b['zone_id']]);
        return [true, 'تم قبول المهمة. روح لـ«' . $zn . '» وخذ العربة #' . (int)$b['cart_id'] . ' وامسح الـ QR الملصق عليها خلال ' . TRIP_CART_MAX_MIN . ' دقايق، وبعدها وصّلها للحاج.', ['booking_id' => (int)$b['booking_id'], 'renter_id' => (int)$b['renter_id']]];
    });
    if ($res[0] && $accept) {
        $d = load_user($driver_id);
        $cid = (int)scalar("SELECT cart_id FROM BOOKING WHERE booking_id = ?", 'i', [(int)$res[2]['booking_id']]);
        notify($res[2]['renter_id'], 'trip', 'قبل المتطوع طلبك', $d['full_name'] . ' قبل طلبك، ورايح ياخذ العربة #' . $cid . ' ويجيك فيها — جواله: ' . full_phone($d), $res[2]['booking_id']);
    }
    if ($res[0] && !$accept) {
        $left = (int)scalar("SELECT COUNT(*) FROM DRIVER_REQUEST WHERE booking_id=? AND status='offered'", 'i', [$res[2]['redispatch']]);
        if ($left === 0) dispatch_driver($res[2]['redispatch']);
    }
    return $res;
}

// =====================================================================
// المهام التلقائية: تنفّذ مع كل طلب (موقع أو تطبيق) — ما تحتاج cron
// =====================================================================
function run_housekeeping() {
    static $ran = false;
    if ($ran) return; $ran = true;
    hajj_check_reminders();

    // 1) حجز ما تأكد استلامه خلال 30 دقيقة → ينلغي والعربة ترجع متاحة
    // (طلبات التوصيل: المتطوع اللي ماسك العربة ما ينلغى حجزه، ينبّه المشرف بدالها)
    foreach (rows("SELECT b.booking_id, b.cart_id, b.renter_id, b.driver_id FROM BOOKING b WHERE b.status='pending_pickup' AND b.pickup_deadline < NOW()
                   AND NOT EXISTS (SELECT 1 FROM TRIP_ASSIGNMENT t WHERE t.booking_id = b.booking_id AND t.stage = 'cart_assigned')") as $b) {
        $ok = in_tx(function () use ($b) {
            $u = q("UPDATE BOOKING SET status='expired', ended_at=NOW(), driver_status=IF(driver_id IS NULL, 'not_requested', driver_status) WHERE booking_id=? AND status='pending_pickup'", 'i', [(int)$b['booking_id']]);
            if ($u->affected_rows !== 1) return false;
            q("UPDATE CART SET status='available', light_status='green' WHERE cart_id=? AND status='booked'", 'i', [(int)$b['cart_id']]);
            q("UPDATE DRIVER_REQUEST SET status='expired', responded_at=NOW() WHERE booking_id=? AND status='offered'", 'i', [(int)$b['booking_id']]);
            return true;
        });
        if (!$ok) continue;
        notify((int)$b['renter_id'], 'expired', 'انلغى الحجز', 'ما تم تأكيد استلام العربة خلال ' . PICKUP_TIMEOUT_MIN . ' دقيقة، فرجعت العربة متاحة لغيرك.', (int)$b['booking_id']);
        if ($b['driver_id']) notify((int)$b['driver_id'], 'booking', 'انلغت المهمة', 'الحاج ما استلم العربة خلال المهلة.', (int)$b['booking_id']);
    }

    // 2) عربة مستلمة من أكثر من RETURN_DUE_HOURS ساعات وما رجعت → «لم تُسلَّم» وتنبيه الفريق مع بيانات الحاج
    foreach (rows("SELECT b.booking_id, b.cart_id, b.renter_id, b.zone_id, u.full_name FROM BOOKING b JOIN `USER` u ON u.user_id = b.renter_id
                   WHERE b.status='active' AND b.due_at < NOW()") as $b) {
        $u = q("UPDATE BOOKING SET status='overdue', overdue_at=NOW() WHERE booking_id=? AND status='active'", 'i', [(int)$b['booking_id']]);
        if ($u->affected_rows !== 1) continue;
        notify((int)$b['renter_id'], 'overdue', 'العربة لم تُسلَّم', 'مرّت ' . RETURN_DUE_HOURS . ' ساعات على استلام العربة #' . $b['cart_id'] . '. سلّمها في مكانك بزر «أبي أسلّم العربة هنا» أو رجّعها لأي باب حرم.', (int)$b['booking_id']);
        notify_staff($b['zone_id'], 'overdue', 'عربة لم تُسلَّم', 'العربة #' . $b['cart_id'] . ' مع ' . $b['full_name'] . ' تجاوزت ' . RETURN_DUE_HOURS . ' ساعات.', (int)$b['booking_id']);
    }

    // 2ب) تسليم في مكان الحاج بدون قبول خلال 5 دقايق → لكل المتطوعين + الفريق
    handover_escalate();

    // 2ج) توصيل العربة للحاج: توسيع البحث بعد 5 دقايق، والإلغاء بعد 15، وسحب المهمة من المتطوع اللي ما تحرك، والمناوبات
    delivery_housekeeping();

    // 3) طلبات المتطوعين اللي ما انرد عليها → تنتهي، ونرسل لغيرهم
    q("UPDATE DRIVER_REQUEST SET status='expired', responded_at=NOW() WHERE status='offered' AND offered_at < NOW() - INTERVAL " . DRIVER_OFFER_MIN . " MINUTE");
    foreach (rows("SELECT b.booking_id FROM BOOKING b WHERE b.driver_status='searching' AND b.driver_id IS NULL
                   AND b.status IN ('pending_pickup','active')
                   AND NOT EXISTS (SELECT 1 FROM DRIVER_REQUEST r WHERE r.booking_id=b.booking_id AND r.status='offered')") as $b) {
        dispatch_driver((int)$b['booking_id']);
    }
}

// =====================================================================
// مركز العمليات (فريق خطوة حاج)
// =====================================================================
// المشرف يشوف منطقته فقط، والمدير يشوف الكل
// مشرف العربات المربوط بمنطقة يشوف منطقته فقط، والباقي يشوفون الكل
function staff_zone_filter(array $staff, $col = 'b.zone_id') {
    return ($staff['role'] === 'supervisor' && $staff['staff_zone_id']) ? ["$col = ?", 'i', [(int)$staff['staff_zone_id']]] : ['1=1', '', []];
}
function staff_can_booking(array $staff, array $b) {
    return !($staff['role'] === 'supervisor' && $staff['staff_zone_id']) || (int)$b['zone_id'] === (int)$staff['staff_zone_id'];
}
function ops_dashboard(array $staff) {
    run_housekeeping();
    [$bw, $bt, $bp] = staff_zone_filter($staff, 'b.zone_id');
    [$cw, $ct, $cp] = staff_zone_filter($staff, 'c.zone_id');
    $carts = row("SELECT COUNT(*) total, COALESCE(SUM(status='available'),0) available, COALESCE(SUM(status='booked'),0) booked,
                         COALESCE(SUM(status='maintenance'),0) maintenance, COALESCE(SUM(status='lost'),0) lost
                  FROM CART c WHERE $cw", $ct, $cp);
    $list = function ($status, $order) use ($bw, $bt, $bp) {
        $out = [];
        foreach (rows("SELECT b.booking_id FROM BOOKING b WHERE b.status = ? AND $bw ORDER BY $order LIMIT 100", 's' . $bt, array_merge([$status], $bp)) as $r) {
            $out[] = booking_public(booking_detail($r['booking_id']), true);
        }
        return $out;
    };
    $maint = rows("SELECT c.cart_id, c.maintenance_note, c.maintenance_since, z.zone_name FROM CART c LEFT JOIN `ZONE` z ON z.zone_id = c.zone_id
                   WHERE c.status = 'maintenance' AND $cw ORDER BY c.maintenance_since", $ct, $cp);
    return [
        'scope' => ($staff['role'] === 'supervisor' && $staff['staff_zone_id']) ? ('منطقة ' . $staff['staff_zone_name']) : 'كل المناطق',
        'carts' => array_map('intval', $carts),
        'overdue' => $list('overdue', 'b.due_at'),
        'active' => $list('active', 'b.due_at'),
        'pending' => $list('pending_pickup', 'b.pickup_deadline'),
        'maintenance' => $maint,
        'online_drivers' => (int)scalar("SELECT COUNT(*) FROM DRIVER WHERE status='approved' AND is_online=1"),
        'pending_volunteers' => $staff['role'] === 'admin' ? (int)scalar("SELECT COUNT(*) FROM DRIVER WHERE status='pending'") : 0,
        'pending_staff' => $staff['role'] === 'admin' ? (int)scalar("SELECT COUNT(*) FROM STAFF WHERE status='pending'") : 0,
        'new_support' => staff_can($staff['role'], 'support') ? (int)scalar("SELECT COUNT(*) FROM SUPPORT_MESSAGE WHERE status='new'") : 0,
        'collections' => staff_can($staff['role'], 'resolve') ? list_collections() : [],
        'role' => $staff['role'], 'permissions' => user_public($staff)['permissions'],
        'rules' => ['pickup_timeout_min' => PICKUP_TIMEOUT_MIN, 'return_due_hours' => RETURN_DUE_HOURS],
    ];
}
// الفريق يقفل حجز عربة متأخرة: recovered = تم استلامها | lost = مفقودة
function staff_resolve_booking(array $staff, $booking_id, $action, $zone_id = 0, $condition = 'good', $note = null) {
    run_housekeeping();
    if (!staff_can($staff['role'], 'resolve')) return [false, 'هذا الإجراء لمدير النظام ومشرف العربات.', null];
    $b = booking_detail($booking_id);
    if (!$b || !staff_can_booking($staff, $b)) return [false, 'الحجز غير موجود ضمن صلاحياتك.', null];
    if (!in_array($b['status'], ['active', 'overdue'], true)) return [false, 'الحجز مو مفتوح.', null];
    if ($action === 'lost') {
        in_tx(function () use ($b) {
            q("UPDATE BOOKING SET status='lost', ended_at=NOW(), driver_status=IF(driver_id IS NULL, 'not_requested', driver_status) WHERE booking_id=?", 'i', [(int)$b['booking_id']]);
            q("UPDATE CART SET status='lost', light_status='red' WHERE cart_id=?", 'i', [(int)$b['cart_id']]);
        });
        return [true, 'تم تسجيل العربة #' . $b['cart_id'] . ' كمفقودة.', null];
    }
    $zid = (int)$zone_id ?: (int)($staff['staff_zone_id'] ?: $b['zone_id']);
    if ($staff['role'] === 'supervisor' && $staff['staff_zone_id']) $zid = (int)$staff['staff_zone_id'];
    $z = row("SELECT * FROM `ZONE` WHERE zone_id = ?", 'i', [$zid]);
    if (!$z) return [false, 'اختر منطقة الإرجاع.', null];
    return finish_booking($b, $z, (int)$staff['user_id'], 'staff', $condition, $note);
}
function staff_cart_maintenance(array $staff, $cart_id, $on, $note = null) {
    if (!staff_can($staff['role'], 'maintenance')) return [false, 'هذا الإجراء لمدير النظام ومشرف العربات.', null];
    $c = row("SELECT zone_id FROM CART WHERE cart_id = ?", 'i', [(int)$cart_id]);
    if (!$c) return [false, 'العربة غير موجودة.', null];
    if ($staff['role'] === 'supervisor' && $staff['staff_zone_id'] && (int)$c['zone_id'] !== (int)$staff['staff_zone_id']) return [false, 'العربة ليست ضمن منطقتك.', null];
    $ok = set_cart_maintenance(null, (int)$cart_id, $on, $note);
    return [$ok, $ok ? ($on ? 'العربة الآن تحت الصيانة.' : 'رجعت العربة للخدمة.') : 'ما تغيّرت الحالة (العربة محجوزة أو الحالة نفسها).', null];
}
function list_volunteers() {
    $out = rows("SELECT u.user_id, u.full_name, u.email, u.phone, u.country_code, u.nationality, u.photo_url, u.created_at, u.first_aid, d.sign_language,
                        d.national_id, d.organization_name, d.status, d.is_online, d.approved_at, z.zone_name AS current_zone,
                        (SELECT COUNT(*) FROM BOOKING b WHERE b.driver_id = u.user_id AND b.status='completed') AS completed_count
                 FROM DRIVER d JOIN `USER` u ON u.user_id = d.driver_id LEFT JOIN `ZONE` z ON z.zone_id = d.current_zone_id
                 ORDER BY FIELD(d.status,'pending','approved','suspended','rejected'), u.created_at DESC");
    foreach ($out as &$v) { $v['full_phone'] = full_phone($v); $v['status_label'] = translate_status($v['status']); $v['is_online'] = (bool)$v['is_online']; $v['first_aid'] = (bool)$v['first_aid']; $v['sign_language'] = (bool)$v['sign_language']; }
    return $out;
}
function admin_set_volunteer_status(array $admin, $driver_id, $status) {
    if ($admin['role'] !== 'admin') return [false, 'هذا الإجراء لمدير النظام فقط.', null];
    if (!in_array($status, ['approved', 'rejected', 'suspended'], true)) return [false, 'إجراء غير صحيح.', null];
    $d = row("SELECT d.status, u.full_name FROM DRIVER d JOIN `USER` u ON u.user_id = d.driver_id WHERE d.driver_id = ?", 'i', [(int)$driver_id]);
    if (!$d) return [false, 'المتطوع غير موجود.', null];
    // المتطوع أول ما ينعتمد يصير متاح مباشرة (بنقطة افتراضية لو ما اختار)، ويقدر يوقف نفسه من لوحته
    q("UPDATE DRIVER SET status = ?, is_online = IF(? = 'approved', 1, 0),
       current_zone_id = COALESCE(current_zone_id, (SELECT zone_id FROM (SELECT zone_id FROM `ZONE` WHERE zone_type = 'gate' AND status = 'available' ORDER BY zone_id LIMIT 1) g)),
       approved_by = ?, approved_at = NOW() WHERE driver_id = ?",
      'ssii', [$status, $status, (int)$admin['user_id'], (int)$driver_id]);
    $msg = ['approved' => 'تم اعتماد حسابك كمتطوع دفّاع. أهلًا بك في فريق خطوة حاج!',
            'rejected' => 'نعتذر، لم يتم اعتماد طلب التطوع.', 'suspended' => 'تم إيقاف حساب التطوع مؤقتًا.'][$status];
    notify((int)$driver_id, 'volunteer', 'تحديث حساب التطوع', $msg);
    return [true, $d['full_name'] . ': ' . translate_status($status), null];
}
function list_staff() {
    return rows("SELECT u.user_id, u.full_name, u.email, u.phone, u.country_code, s.staff_role, s.status, s.job_title, s.zone_id, z.zone_name, s.created_at
                 FROM STAFF s JOIN `USER` u ON u.user_id = s.staff_id LEFT JOIN `ZONE` z ON z.zone_id = s.zone_id
                 ORDER BY FIELD(s.status,'pending','approved','rejected'), FIELD(s.staff_role,'admin','supervisor','support'), u.full_name");
}
// إنشاء حساب موظف من المدير (يكون معتمد مباشرة). الدور محفوظ في الحساب.
function admin_create_staff(?array $admin, array $d) {
    if ($admin !== null && $admin['role'] !== 'admin') return [false, 'هذا الإجراء لمدير النظام فقط.', null];
    $role = in_array($d['staff_role'] ?? '', STAFF_ROLES, true) ? $d['staff_role'] : 'support';
    $name = mb_substr(trim(strip_tags($d['full_name'] ?? '')), 0, 100);
    $email = mb_strtolower(trim($d['email'] ?? ''));
    $pass = (string)($d['password'] ?? '');
    $phone = preg_replace('/[^0-9]/', '', (string)($d['phone'] ?? ''));
    $title = mb_substr(trim(strip_tags($d['job_title'] ?? '')), 0, 100) ?: role_label($role);
    $zone = $role === 'supervisor' ? ((int)($d['zone_id'] ?? 0) ?: null) : null;
    if (mb_strlen($name) < 3) return [false, 'اكتب اسم الموظف.', null];
    if (!filter_var($email, FILTER_VALIDATE_EMAIL)) return [false, 'البريد الإلكتروني غير صحيح.', null];
    if (strlen($pass) < 8) return [false, 'كلمة المرور 8 أحرف على الأقل.', null];
    if ($zone && !row("SELECT 1 FROM `ZONE` WHERE zone_id = ?", 'i', [$zone])) return [false, 'المنطقة غير موجودة.', null];
    if (row("SELECT 1 FROM `USER` WHERE LOWER(email) = ?", 's', [$email])) return [false, 'البريد مستخدم من قبل.', null];
    in_tx(function () use ($name, $email, $pass, $phone, $role, $zone, $title, $admin) {
        global $conn;
        q("INSERT INTO `USER` (full_name, email, password, phone, user_type) VALUES (?,?,?,?,'staff')", 'ssss',
          [$name, $email, password_hash($pass, PASSWORD_DEFAULT), $phone ?: null]);
        $uid = (int)$conn->insert_id;
        q("INSERT INTO STAFF (staff_id, staff_role, status, zone_id, job_title, created_by) VALUES (?,?,'approved',?,?,?)", 'isisi',
          [$uid, $role, $zone, $title, $admin ? (int)$admin['user_id'] : null]);
    });
    return [true, 'تم إنشاء حساب ' . role_label($role) . ': ' . $name, null];
}
// المدير يعتمد/يرفض طلب انضمام، أو يغيّر دور موظف ومنطقته
function admin_update_staff(array $admin, $staff_id, $status, $role, $zone_id = null) {
    if ($admin['role'] !== 'admin') return [false, 'هذا الإجراء لمدير النظام فقط.', null];
    $s = row("SELECT s.*, u.full_name FROM STAFF s JOIN `USER` u ON u.user_id = s.staff_id WHERE s.staff_id = ?", 'i', [(int)$staff_id]);
    if (!$s) return [false, 'الموظف غير موجود.', null];
    $status = in_array($status, ['approved', 'rejected'], true) ? $status : $s['status'];
    $role = in_array($role, STAFF_ROLES, true) ? $role : $s['staff_role'];
    if ((int)$staff_id === (int)$admin['user_id'] && ($role !== 'admin' || $status !== 'approved')) return [false, 'ما تقدر تغيّر صلاحيتك أنت.', null];
    if ($s['staff_role'] === 'admin' && ($role !== 'admin' || $status !== 'approved') && admin_count() <= 1) return [false, 'لازم يبقى مدير نظام واحد على الأقل.', null];
    $zone = $role === 'supervisor' ? ((int)$zone_id ?: null) : null;
    q("UPDATE STAFF SET status=?, staff_role=?, zone_id=? WHERE staff_id=?", 'ssii', [$status, $role, $zone, (int)$staff_id]);
    if ($status !== $s['status']) {
        notify((int)$staff_id, 'staff', 'تحديث حساب فريق العمل', $status === 'approved' ? 'تم اعتماد حسابك كـ«' . role_label($role) . '». تقدر تدخل الحين.' : 'لم يتم اعتماد طلب الانضمام.');
    }
    q("DELETE FROM API_TOKEN WHERE user_id = ? AND ? <> 'approved'", 'is', [(int)$staff_id, $status]);
    return [true, $s['full_name'] . ': ' . role_label($role) . ' — ' . translate_status($status), null];
}
function admin_count() { return (int)scalar("SELECT COUNT(*) FROM STAFF WHERE staff_role = 'admin' AND status = 'approved'"); }

// =====================================================================
// التقييم والدعم
// =====================================================================
function rate_booking($user_id, $booking_id, $stars, $comment = null, $driver_stars = null) {
    $b = booking_detail($booking_id);
    $tripDone = in_array(row("SELECT stage FROM TRIP_ASSIGNMENT WHERE booking_id = ?", 'i', [(int)$booking_id])['stage'] ?? '', ['ended', 'closed'], true);
    if (!$b || (int)$b['renter_id'] !== (int)$user_id || ($b['status'] !== 'completed' && !$tripDone)) return [false, 'تقدر تقيّم بعد انتهاء الرحلة.', null];
    if (row("SELECT 1 FROM RATING WHERE booking_id = ? AND user_id = ?", 'ii', [(int)$booking_id, (int)$user_id])) return [false, 'قيّمت هذا الحجز من قبل.', null];
    $stars = max(1, min(5, (int)$stars));
    $comment = $comment ? mb_substr(trim(strip_tags($comment)), 0, 500) : null;
    q("INSERT INTO RATING (user_id, target_type, target_id, booking_id, stars, comment) VALUES (?, 'service', NULL, ?, ?, ?)", 'iiis',
      [(int)$user_id, (int)$booking_id, $stars, $comment]);
    if ($b['driver_id'] && $driver_stars) {
        q("INSERT INTO RATING (user_id, target_type, target_id, booking_id, stars) VALUES (?, 'driver', ?, ?, ?)", 'iiii',
          [(int)$user_id, (int)$b['driver_id'], (int)$booking_id, max(1, min(5, (int)$driver_stars))]);
    }
    return [true, 'شكرًا على تقييمك!', null];
}
function recent_ratings($limit = 20) {
    return rows("SELECT r.stars, r.comment, r.created_at, u.full_name FROM RATING r JOIN `USER` u ON u.user_id = r.user_id
                 WHERE r.target_type = 'service' ORDER BY r.rating_id DESC LIMIT ?", 'i', [(int)$limit]);
}
function rating_summary() {
    $r = row("SELECT COUNT(*) n, ROUND(AVG(stars),1) avg FROM RATING WHERE target_type = 'service'");
    return ['count' => (int)$r['n'], 'avg' => $r['avg'] !== null ? (float)$r['avg'] : null];
}
function send_support($user_id, $name, $email, $subject, $message) {
    $name = mb_substr(trim(strip_tags($name ?? '')), 0, 100);
    $email = mb_substr(trim($email ?? ''), 0, 150);
    $subject = mb_substr(trim(strip_tags($subject ?? '')), 0, 150);
    $message = mb_substr(trim(strip_tags($message ?? '')), 0, 2000);
    if ($name === '' || $message === '') return [false, 'الاسم والرسالة مطلوبين.', null];
    if ($email !== '' && !filter_var($email, FILTER_VALIDATE_EMAIL)) return [false, 'البريد الإلكتروني غير صحيح.', null];
    q("INSERT INTO SUPPORT_MESSAGE (user_id, name, email, subject, message) VALUES (?,?,?,?,?)", 'issss',
      [$user_id, $name, $email ?: null, $subject ?: null, $message]);
    foreach (rows("SELECT staff_id FROM STAFF WHERE status='approved' AND staff_role IN ('admin','support')") as $st) {
        notify((int)$st['staff_id'], 'support', 'رسالة دعم جديدة', ($subject ?: 'رسالة') . ' — ' . $name);
    }
    return [true, 'وصلتنا رسالتك، بنتواصل معك قريبًا.', null];
}
// نسيت كلمة المرور: يوصل طلب لفريق الدعم، وهم يعيّنون كلمة مؤقتة ويتواصلون معك
function request_password_reset($email) {
    $email = mb_strtolower(trim((string)$email));
    if (!filter_var($email, FILTER_VALIDATE_EMAIL)) return [false, 'البريد الإلكتروني غير صحيح.', null];
    $u = row("SELECT user_id, full_name FROM `USER` WHERE LOWER(email) = ?", 's', [$email]);
    // نفس الرد سواء الحساب موجود أو لا (عشان ما نكشف الحسابات)
    if ($u && !row("SELECT 1 FROM SUPPORT_MESSAGE WHERE email = ? AND subject = 'استعادة كلمة المرور' AND status = 'new'", 's', [$email])) {
        send_support((int)$u['user_id'], $u['full_name'], $email, 'استعادة كلمة المرور', 'طلب تعيين كلمة مرور جديدة للحساب.');
    }
    return [true, 'إذا البريد مسجّل عندنا، بيتواصل معك فريق الدعم بكلمة مرور مؤقتة.', null];
}
function list_support($status = null) {
    return $status ? rows("SELECT m.*, u.full_name AS replier FROM SUPPORT_MESSAGE m LEFT JOIN `USER` u ON u.user_id = m.replied_by WHERE m.status = ? ORDER BY m.support_id DESC LIMIT 200", 's', [$status])
                   : rows("SELECT m.*, u.full_name AS replier FROM SUPPORT_MESSAGE m LEFT JOIN `USER` u ON u.user_id = m.replied_by ORDER BY FIELD(m.status,'new','answered','closed'), m.support_id DESC LIMIT 200");
}
function support_reply(array $staff, $support_id, $reply, $close = false) {
    if (!staff_can($staff['role'], 'support')) return [false, 'هذا القسم لموظف الدعم ومدير النظام.', null];
    $m = row("SELECT * FROM SUPPORT_MESSAGE WHERE support_id = ?", 'i', [(int)$support_id]);
    if (!$m) return [false, 'الرسالة غير موجودة.', null];
    $reply = mb_substr(trim(strip_tags((string)$reply)), 0, 2000);
    if ($reply === '' && !$close) return [false, 'اكتب الرد.', null];
    q("UPDATE SUPPORT_MESSAGE SET reply = COALESCE(NULLIF(?, ''), reply), replied_by = ?, replied_at = NOW(), status = ? WHERE support_id = ?", 'sisi',
      [$reply, (int)$staff['user_id'], $close ? 'closed' : 'answered', (int)$support_id]);
    if ($m['user_id'] && $reply !== '') notify((int)$m['user_id'], 'support', 'رد فريق الدعم', mb_substr($reply, 0, 400));
    return [true, $close ? 'تم إغلاق الرسالة.' : 'تم إرسال الرد.', null];
}
// كلمة مرور مؤقتة لحساب (موظف الدعم أو المدير) — تظهر للموظف عشان يرسلها لصاحب الحساب
function support_reset_password(array $staff, $email) {
    if (!staff_can($staff['role'], 'support')) return [false, 'هذا الإجراء لموظف الدعم ومدير النظام.', null];
    $u = row("SELECT u.user_id, u.full_name, s.staff_role FROM `USER` u LEFT JOIN STAFF s ON s.staff_id = u.user_id WHERE LOWER(u.email) = ?", 's', [mb_strtolower(trim((string)$email))]);
    if (!$u) return [false, 'ما فيه حساب بهذا البريد.', null];
    if ($u['staff_role'] === 'admin' && $staff['role'] !== 'admin') return [false, 'كلمة مرور مدير النظام يغيّرها مدير فقط.', null];
    $temp = 'Kh-' . substr(str_replace(['+', '/', '='], '', base64_encode(random_bytes(9))), 0, 8);
    q("UPDATE `USER` SET password = ? WHERE user_id = ?", 'si', [password_hash($temp, PASSWORD_DEFAULT), (int)$u['user_id']]);
    q("DELETE FROM API_TOKEN WHERE user_id = ?", 'i', [(int)$u['user_id']]);
    q("UPDATE SUPPORT_MESSAGE SET status='closed', reply='تم تعيين كلمة مرور مؤقتة', replied_by=?, replied_at=NOW() WHERE LOWER(email)=? AND subject='استعادة كلمة المرور' AND status='new'", 'is', [(int)$staff['user_id'], mb_strtolower(trim((string)$email))]);
    notify((int)$u['user_id'], 'support', 'تم تغيير كلمة المرور', 'فريق الدعم عيّن لك كلمة مرور مؤقتة. غيّرها من «حسابي» بعد الدخول.');
    return [true, 'كلمة المرور المؤقتة لـ' . $u['full_name'] . ': ' . $temp . ' — أرسلها له وخلّه يغيّرها من «حسابي».', ['temp' => $temp]];
}
// الأسئلة الشائعة (نفسها في الموقع والتطبيق)
function faq_list() {
    return [
        ['كيف أحجز عربة؟', 'حدد موقعك (تلقائيًا أو على الخريطة) واكتب وصف مكانك، وأكّد الحجز. النظام يحجز لك عربة من أقرب نقطة توزيع، ويرسل طلبك لأقرب المتطوعين.'],
        ['كيف توصلني العربة؟', 'ما تحتاج تروح لأي مكان: المتطوع ياخذ العربة من نقطة التوزيع ويجيبها لمكانك. تشوفه على الخريطة مع اسمه وجواله والوقت المتوقع. لما يوصل امسح QR الملصق على العربة من تذكرتك.'],
        ['كم أنتظر؟', 'أول ' . DISPATCH_PHASE1_MIN . ' دقايق يوصل طلبك للمتطوعين القريبين منك، وبعدها لكل متطوعي الحرم. لو ما قبل أحد خلال ' . DELIVERY_MAX_WAIT_MIN . ' دقيقة ينلغي الطلب وتقدر تطلب من جديد.'],
        ['كيف أسلّم العربة؟', 'وقت الحجز تختار مكان التسليم (باب حرم، نقطة حافلات، الفندق…). لما توصل اضغط «أبي أسلّم العربة هنا» في تذكرتك: نحدد موقعك وأقرب متطوع يجي يستلمها. أو رجّعها لأي باب حرم وامسح QR المنطقة.'],
        ['كم مدة الاستخدام؟', 'لازم تسلّم العربة خلال ' . RETURN_DUE_HOURS . ' ساعات من الاستلام. بعدها تُسجَّل «لم تُسلَّم» ويتواصل معك فريق خطوة حاج على جوالك أو بريدك.'],
        ['هل الخدمة مجانية؟', 'نعم، العربات والمتطوعين مجانًا بالكامل.'],
        ['وش هو الدفّاع؟', 'لو اخترت «مع دفّاع» المتطوع يوصلك العربة ويكمل معك ويدفعها. ولو اخترت «بدون دفّاع» يسلّمك العربة في مكانك بس، وتكمل بنفسك أو مع مرافقك.'],
        ['كيف أصير متطوع؟', 'سجّل من «انضم كمتطوع دفّاع»، وبعد ما تعتمد الإدارة طلبك تقدر تدخل وتستقبل الطلبات.'],
    ];
}

// تعبئة تجريبية: 4 عربات متاحة على الأقل + عربة صيانة في المنطقة (للتجربة فقط)
function seed_demo_carts($conn, $zone_id) {
    $notes = [];
    $r = row("SELECT COALESCE(SUM(status='available'),0) a, COALESCE(SUM(status='maintenance'),0) m FROM CART WHERE zone_id = ?", 'i', [(int)$zone_id]);
    if ((int)$r['a'] < 4) { [, $m] = add_carts_to_zone($conn, $zone_id, 4 - (int)$r['a']); $notes[] = $m; }
    if ((int)$r['m'] === 0) {
        [$ok] = add_carts_to_zone($conn, $zone_id, 1);
        if ($ok) {
            $c = row("SELECT cart_id FROM CART WHERE zone_id = ? AND status = 'available' ORDER BY cart_id DESC LIMIT 1", 'i', [(int)$zone_id]);
            if ($c) set_cart_maintenance($conn, (int)$c['cart_id'], true, 'صيانة دورية');
            $notes[] = 'عربة تحت الصيانة (تجريبية)';
        }
    }
    return $notes;
}

function public_stats() {
    return [
        'carts_available' => (int)scalar("SELECT COUNT(*) FROM CART WHERE status='available'"),
        'carts_total' => (int)scalar("SELECT COUNT(*) FROM CART WHERE status <> 'lost'"),
        'zones' => (int)scalar("SELECT COUNT(*) FROM `ZONE` WHERE status <> 'closed'"),
        'volunteers' => (int)scalar("SELECT COUNT(*) FROM DRIVER WHERE status='approved'"),
    ];
}

// =====================================================================
// جلسات التطبيق (Bearer token)
// =====================================================================
function api_issue_token($user_id) {
    $raw = bin2hex(random_bytes(32));
    q("INSERT INTO API_TOKEN (user_id, token_hash, expires_at) VALUES (?, ?, NOW() + INTERVAL 30 DAY)", 'is', [(int)$user_id, hash('sha256', $raw)]);
    return $raw;
}
function api_user_from_token($raw) {
    if (!$raw || !preg_match('/^[a-f0-9]{64}$/', $raw)) return null;
    $t = row("SELECT token_id, user_id FROM API_TOKEN WHERE token_hash = ? AND expires_at > NOW()", 's', [hash('sha256', $raw)]);
    if (!$t) return null;
    q("UPDATE API_TOKEN SET last_used_at = NOW() WHERE token_id = ?", 'i', [(int)$t['token_id']]);
    return load_user($t['user_id']);
}
function api_revoke_token($raw) {
    q("DELETE FROM API_TOKEN WHERE token_hash = ?", 's', [hash('sha256', (string)$raw)]);
}

require_once __DIR__ . '/hajj.php';
