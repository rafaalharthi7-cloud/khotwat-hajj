<?php
// ===========================================
// functions.php — طبقة الموقع: الجلسة، اللغة، الصلاحيات، وأدوات العرض
// منطق النظام نفسه في core.php (مشترك مع التطبيق)
// ===========================================
if (session_status() === PHP_SESSION_NONE) {
    $https = (!empty($_SERVER['HTTPS']) && $_SERVER['HTTPS'] !== 'off') || (($_SERVER['HTTP_X_FORWARDED_PROTO'] ?? '') === 'https');
    session_set_cookie_params(['httponly' => true, 'samesite' => 'Lax', 'secure' => $https]);
    session_start();
}
require_once __DIR__ . '/core.php';
require_once __DIR__ . '/i18n.php';

if (isset($conn) && $conn instanceof mysqli) {
    // لو ملف الاتصال قديم (config/db.php من النسخة السابقة): نضبط الترميز وتوقيت مكة هنا
    try { $conn->set_charset('utf8mb4'); $conn->query("SET time_zone = '+03:00'"); } catch (Throwable $ex) {}
    try { ensure_schema($conn); } catch (Throwable $ex) { error_log('khatwa schema: ' . $ex->getMessage()); }
    try { run_housekeeping(); } catch (Throwable $ex) { error_log('khatwa housekeeping: ' . $ex->getMessage()); }
}

// ---------- اللغة (عربي / إنجليزي) ----------
$GLOBALS['__translations'] = [
    'ar' => [
        'nav_home' => 'الرئيسية', 'nav_carts' => 'احجز عربة', 'nav_cart' => 'حجوزاتي',
        'nav_map' => 'الخريطة', 'nav_about' => 'من نحن', 'nav_driver_requests' => 'لوحة المتطوع',
        'nav_ratings' => 'التقييمات', 'nav_support' => 'الدعم', 'nav_ops' => 'مركز العمليات',
        'btn_login' => 'دخول', 'btn_register' => 'تسجيل', 'btn_logout' => 'خروج',
        'hero_badge' => 'خدمة مجانية للحجاج والمعتمرين',
        'hero_title' => 'يا ضيف الرحمن، خطوتك علينا',
        'hero_desc' => 'عربات مجهّزة تنتظرك عند أبواب المسجد الحرام، ومتطوعون معتمدون يرافقونك ويعينونك، لتؤدي مناسكك براحة وطمأنينة.',
        'hero_cta' => 'تصفّح العربات المتاحة',
        'stat_available' => 'عربة متاحة الآن', 'stat_total' => 'إجمالي العربات',
        'stat_points' => 'منطقة خدمة', 'stat_users' => 'متطوع دفّاع',
    ],
    'en' => [
        'nav_home' => 'Home', 'nav_carts' => 'Book a cart', 'nav_cart' => 'My bookings',
        'nav_map' => 'Map', 'nav_about' => 'About Us', 'nav_driver_requests' => 'Volunteer desk',
        'nav_ratings' => 'Ratings', 'nav_support' => 'Support', 'nav_ops' => 'Operations Center',
        'btn_login' => 'Login', 'btn_register' => 'Register', 'btn_logout' => 'Logout',
        'hero_badge' => 'Free service for pilgrims',
        'hero_title' => 'Guest of the Most Merciful, your steps are on us',
        'hero_desc' => 'Equipped carts wait for you at the gates of the Grand Mosque, and certified volunteers accompany and assist you, so you can perform your rites in comfort and peace.',
        'hero_cta' => 'Browse available carts',
        'stat_available' => 'carts available now', 'stat_total' => 'total carts',
        'stat_points' => 'service zones', 'stat_users' => 'volunteers',
    ],
];
if (isset($_GET['lang']) && in_array($_GET['lang'], ['ar', 'en'], true)) $_SESSION['lang'] = $_GET['lang'];
function current_lang() { return $_SESSION['lang'] ?? 'ar'; }
function t($key) {
    $l = current_lang();
    return $GLOBALS['__translations'][$l][$key] ?? $GLOBALS['__translations']['ar'][$key] ?? $key;
}

// ---------- الجلسة والصلاحيات ----------
function login_session(array $u) {
    session_regenerate_id(true);
    $_SESSION['user_id'] = (int)$u['user_id'];
    $_SESSION['role'] = $u['role'];
    $_SESSION['username'] = $u['full_name'];
    $_SESSION['photo_url'] = $u['photo_url'] ?? null;
}
function is_logged_in() { return current_user() !== null; }
// المستخدم الحالي من قاعدة البيانات (عشان أي تغيير بالصلاحية أو إيقاف الحساب ينطبق فورًا)
function current_user() {
    static $u = false;
    if ($u !== false) return $u;
    $u = null;
    if (!empty($_SESSION['user_id'])) {
        $u = load_user($_SESSION['user_id']);
        if ($u && $u['role'] === 'driver' && $u['driver_account_status'] !== 'approved') $u = null; // متطوع موقوف
        if ($u && is_staff_role($u['role']) && ($u['staff_status'] ?? 'approved') !== 'approved') $u = null; // موظف غير معتمد
        if (!$u) { unset($_SESSION['user_id'], $_SESSION['role'], $_SESSION['username']); }
        else $_SESSION['role'] = $u['role'];
    }
    return $u;
}
function current_role() { $u = current_user(); return $u ? $u['role'] : null; }
function is_admin() { return current_role() === 'admin'; }
function is_staff() { return is_staff_role(current_role()); }
function home_for_role($role) {
    return ['pilgrim' => 'profile.php', 'driver' => 'driver_requests.php', 'admin' => 'ops.php', 'supervisor' => 'ops.php', 'support' => 'ops.php',
            'campaign' => 'campaign.php', 'hajj_volunteer' => 'hajj_volunteer.php'][$role] ?? 'index.php';
}
// يمنع دخول الصفحة لغير الأدوار المسموحة
function require_role(...$roles) {
    $u = current_user();
    if (!$u) {
        $type = array_intersect($roles, STAFF_ROLES) && !in_array('pilgrim', $roles, true) ? 'staff' : (in_array('pilgrim', $roles, true) ? 'pilgrim'
              : (in_array('campaign', $roles, true) ? 'campaign' : (in_array('hajj_volunteer', $roles, true) ? 'hajjvol' : 'driver')));
        $_SESSION['after_login'] = $_SERVER['REQUEST_URI'] ?? '';
        header('Location: login.php?type=' . $type); exit;
    }
    if (!in_array($u['role'], $roles, true)) { header('Location: ' . home_for_role($u['role'])); exit; }
    return $u;
}
// صفحات فريق العمل: كل صفحة لها صلاحية (staff_can في core.php)
function require_staff($perm) {
    $u = require_role(...STAFF_ROLES);
    if (!staff_can($u['role'], $perm)) { flash('هذي الصفحة مو ضمن صلاحيات حسابك.', 'error'); redirect('ops.php'); }
    return $u;
}
function flash($msg = null, $type = 'success') {
    if ($msg !== null) { $_SESSION['flash'] = [$msg, $type]; return null; }
    $f = $_SESSION['flash'] ?? null; unset($_SESSION['flash']);
    return $f ? show_alert(e($f[0]), $f[1]) : '';
}
function redirect($url) { header('Location: ' . $url); exit; }

// رابط ملف ثابت مع رقم نسخة (تاريخ تعديل الملف) عشان المتصفح يجيب الجديد بعد أي تحديث
function asset($path) {
    $f = __DIR__ . '/../' . $path;
    return $path . (file_exists($f) ? '?v=' . filemtime($f) : '');
}

// ---------- أدوات العرض ----------
function render_avatar($photo_url, $size = 44) {
    if (!empty($photo_url) && file_exists(__DIR__ . '/../' . $photo_url)) {
        return '<img src="' . e($photo_url) . '" alt="" class="avatar" style="width:' . (int)$size . 'px;height:' . (int)$size . 'px;">';
    }
    return '<span class="avatar avatar-empty" style="width:' . (int)$size . 'px;height:' . (int)$size . 'px;font-size:' . round($size * 0.45) . 'px;"><i class="fa-solid fa-user"></i></span>';
}
function show_alert($message, $type = 'info') {
    $icon = ['info' => 'circle-info', 'error' => 'circle-exclamation', 'success' => 'circle-check', 'warning' => 'triangle-exclamation'][$type] ?? 'circle-info';
    return '<div class="alert alert-' . e($type) . '" role="status"><i class="fa-solid fa-' . $icon . '"></i><span>' . $message . '</span></div>';
}
// نافذة تنبيه في نص الشاشة (مثل: «الرجاء الموافقة على الشروط والأحكام»)
// جهات اتصال الطوارئ للحاج (تظهر للدفّاع المعيّن وفريق العمليات)
function emergency_rows(array $contacts) {
    if (!$contacts) return '<div class="summary-row"><span>جهات الطوارئ</span><strong class="muted">لم يضف الحاج جهات اتصال</strong></div>';
    $h = '';
    foreach ($contacts as $c) {
        $h .= '<div class="summary-row"><span>طوارئ: ' . e($c['contact_name']) . ($c['relation'] ? ' (' . e($c['relation']) . ')' : '') . '</span>'
            . '<strong dir="ltr"><a href="tel:' . e(preg_replace('/\s/', '', $c['phone'])) . '">' . e($c['phone']) . '</a></strong></div>';
    }
    return $h;
}
function modal_alert(array $messages) {
    $p = '';
    foreach ($messages as $m) $p .= '<p>' . e($m) . '</p>';
    return '<div class="modal-back" onclick="if(event.target===this)this.remove()"><div class="modal-box" role="alertdialog">'
         . '<button type="button" class="modal-close" aria-label="إغلاق" onclick="this.closest(\'.modal-back\').remove()">&times;</button>'
         . '<div class="modal-icon"><i class="fa-solid fa-triangle-exclamation"></i></div>' . $p . '</div></div>';
}
function status_badge($status) {
    return '<span class="badge-status st-' . e($status) . '">' . e(translate_status($status)) . '</span>';
}
function render_stars($avg) {
    $n = (int)round((float)$avg); $o = '<span class="star-static">';
    for ($i = 1; $i <= 5; $i++) $o .= '<i class="fa-solid fa-star' . ($i <= $n ? '' : ' off') . '"></i>';
    return $o . '</span>';
}
function password_field($name, $label, $id = null, $extra = '') {
    $id = $id ?: $name;
    return '<div class="form-group"><label for="' . $id . '">' . $label . '</label>'
         . '<div class="pw-wrap"><input type="password" id="' . $id . '" name="' . $name . '" class="form-control" ' . $extra . ' required>'
         . '<button type="button" class="pw-toggle" data-target="' . $id . '" aria-label="إظهار/إخفاء كلمة المرور"><i class="fa-solid fa-eye"></i></button></div></div>';
}
function csrf_field() {
    if (empty($_SESSION['csrf'])) $_SESSION['csrf'] = bin2hex(random_bytes(16));
    return '<input type="hidden" name="csrf" value="' . $_SESSION['csrf'] . '">';
}
function csrf_check() {
    if (!hash_equals($_SESSION['csrf'] ?? '', $_POST['csrf'] ?? '')) {
        http_response_code(400);
        die('طلب غير صالح، أعد تحميل الصفحة');
    }
}
// الوقت: اليوم = الساعة بس (حجز العمرة كله خلال ساعات)، أمس = «أمس» + الساعة، وغيره بالتاريخ
function fmt_time($dt) {
    if (!$dt) return '—';
    $t = strtotime($dt);
    $clock = date('h:i', $t) . ' ' . (date('G', $t) < 12 ? 'ص' : 'م');
    if (date('Y-m-d', $t) === date('Y-m-d')) return $clock;
    if (date('Y-m-d', $t) === date('Y-m-d', strtotime('-1 day'))) return 'أمس ' . $clock;
    return date('Y/m/d', $t) . ' ' . $clock;
}
function fmt_duration($seconds) {
    $seconds = max(0, (int)$seconds);
    $h = intdiv($seconds, 3600); $m = intdiv($seconds % 3600, 60);
    return $h > 0 ? "$h ساعة و $m دقيقة" : "$m دقيقة";
}

// رفع صورة المستخدم: يرجّع [مسار|null, خطأ|null]
function save_user_photo($field = 'photo') {
    if (empty($_FILES[$field]['name']) || $_FILES[$field]['error'] !== UPLOAD_ERR_OK) return [null, null];
    $allowed = ['jpg' => 'image/jpeg', 'jpeg' => 'image/jpeg', 'png' => 'image/png', 'webp' => 'image/webp'];
    $ext = strtolower(pathinfo($_FILES[$field]['name'], PATHINFO_EXTENSION));
    $info = @getimagesize($_FILES[$field]['tmp_name']);
    if (!isset($allowed[$ext]) || !$info || $_FILES[$field]['size'] > 5 * 1024 * 1024) {
        return [null, 'صيغة الصورة غير مدعومة أو حجمها أكبر من 5 ميقا (المسموح: jpg, png, webp).'];
    }
    $dir = __DIR__ . '/../assets/uploads';
    if (!is_dir($dir)) mkdir($dir, 0755, true);
    $new = 'user_' . bin2hex(random_bytes(8)) . '.' . $ext;
    if (!move_uploaded_file($_FILES[$field]['tmp_name'], $dir . '/' . $new)) return [null, 'تعذّر حفظ الصورة، حاول مرة ثانية.'];
    return ['assets/uploads/' . $new, null];
}

// مراحل الرحلة مع المتطوع (مثل تطبيقات التوصيل) — تظهر للحاج والمتطوع والفريق
function trip_steps_html($trip) {
    if (!$trip) return '';
    $steps = [['accepted', 'user-check', 'قبل المتطوع'], ['cart_assigned', 'wheelchair', 'اختار العربة' . ($trip['cart_id'] ? ' #' . (int)$trip['cart_id'] : '')],
              ['met', 'handshake', 'وصل لك'], ['ended', 'flag-checkered', 'انتهت الرحلة']];
    if ($trip['stage'] === 'cancelled') return '<div class="trip-steps cancelled"><i class="fa-solid fa-ban"></i> أُلغيت الرحلة</div>';
    $h = '<ol class="trip-steps">';
    foreach ($steps as $i => [$k, $icon, $label]) {
        $state = $trip['step'] > $i + 1 || $trip['stage'] === 'closed' ? 'done' : ($trip['step'] === $i + 1 ? 'on' : '');
        $time = $trip[$k === 'cart_assigned' ? 'cart_assigned_at' : ($k === 'met' ? 'met_at' : ($k === 'ended' ? 'ended_at' : 'accepted_at'))];
        $h .= '<li class="' . $state . '"><span><i class="fa-solid fa-' . $icon . '"></i></span><b>' . e($label) . '</b>' . ($time ? '<small>' . e(date('H:i', strtotime($time))) . '</small>' : '') . '</li>';
    }
    return $h . '</ol>';
}

// حقول إثبات الاستحقاق (حسابي + التسجيل)
function verify_fields(array $v, $required = true) {
    $t = $v['verify_type'] ?? 'age'; $req = $required ? 'required' : '';
    $h = '<div class="form-group"><label>نوع الإثبات' . ($required ? ' *' : '') . '</label>';
    foreach (verify_types() as $k => $l) {
        $h .= '<label class="choice choice-sm"><span><strong>' . e($l) . '</strong></span><input type="radio" name="verify_type" value="' . $k . '" ' . ($t === $k ? 'checked' : '') . '></label>';
    }
    $h .= '</div><div class="grid-2">'
        . '<div class="form-group"><label for="fun_birth_year_1">سنة الميلاد (مطلوبة لكبار السن)</label><input type="text" id="fun_birth_year_1" name="birth_year" class="form-control" inputmode="numeric" maxlength="4" placeholder="مثال: 1955" value="' . e($v['birth_year'] ?? '') . '" dir="ltr"></div>'
        . '<div class="form-group"><label for="fun_verify_doc_2">صورة الإثبات' . ($required ? ' *' : '') . '</label><input id="fun_verify_doc_2" type="file" name="verify_doc" accept="image/jpeg,image/png,image/webp,application/pdf" class="form-control" ' . $req . '><small class="muted">صورة واضحة أو PDF، حتى 6 ميقا</small></div></div>';
    return $h;
}

// رابط أساس الموقع (يُستخدم داخل QR المناطق)
function site_base_url() {
    $https = (!empty($_SERVER['HTTPS']) && $_SERVER['HTTPS'] !== 'off') || (($_SERVER['HTTP_X_FORWARDED_PROTO'] ?? '') === 'https');
    $dir = rtrim(str_replace('\\', '/', dirname($_SERVER['SCRIPT_NAME'])), '/');
    return ($https ? 'https' : 'http') . '://' . ($_SERVER['HTTP_HOST'] ?? 'localhost') . $dir;
}
function zone_qr_url($code) { return site_base_url() . '/scan.php?code=' . urlencode($code); }
function cart_qr_url($code) { return site_base_url() . '/scan.php?code=' . urlencode($code); }


// حقول الحالة الصحية (التسجيل وتعديل الحساب): لو اختار «أخرى» لازم يشرحها
function condition_fields(array $v) {
    $has = !empty($v['has_condition']) && $v['has_condition'] !== '0';
    $o = '<div class="form-group"><label>هل عندك حالة صحية نحتاج نعرفها؟</label><div class="radio-row">'
       . '<label><input type="radio" name="has_condition" value="0" ' . ($has ? '' : 'checked') . ' onchange="khCond(false)"> لا</label>'
       . '<label><input type="radio" name="has_condition" value="1" ' . ($has ? 'checked' : '') . ' onchange="khCond(true)"> نعم</label></div>'
       . '<small class="muted">تظهر للمتطوع اللي يساعدك ولفريق العمليات فقط، عشان يخدمونك صح.</small></div>'
       . '<div id="condBox" ' . ($has ? '' : 'hidden') . '><div class="grid-2"><div class="form-group"><label>نوع الحالة</label><select name="condition_type" id="condType" class="form-control" onchange="khCondType()"><option value="">اختر</option>';
    foreach (condition_types() as $c) $o .= '<option ' . (($v['condition_type'] ?? '') === $c ? 'selected' : '') . '>' . e($c) . '</option>';
    $o .= '</select></div><div class="form-group"><label for="fun_blood_type_3">فصيلة الدم</label><select id="fun_blood_type_3" name="blood_type" class="form-control"><option value="">غير معروفة</option>';
    foreach (blood_types() as $b) $o .= '<option ' . (($v['blood_type'] ?? '') === $b ? 'selected' : '') . '>' . e($b) . '</option>';
    $o .= '</select></div></div><div class="form-group"><label id="condNoteLabel">شرح الحالة (اختياري)</label>'
       . '<textarea name="condition_note" id="condNote" class="form-control" rows="2" maxlength="255" placeholder="مثال: أحتاج أستريح كل ربع ساعة، أو عندي حساسية من…">' . e($v['condition_note'] ?? '') . '</textarea></div></div>'
       . '<script>function khCond(on){document.getElementById("condBox").hidden=!on;}function khCondType(){var o=document.getElementById("condType").value==="أخرى";'
       . 'document.getElementById("condNoteLabel").textContent=o?"اشرح الحالة الصحية *":"شرح الحالة (اختياري)";document.getElementById("condNote").required=o;}khCondType();</script>';
    return $o . access_fields($v);
}
// احتياجات التواصل: إعاقة سمعية، صعوبة نطق، كفيف، ضعف نظر (اختياري)
function access_fields(array $v) {
    $cur = $v['access_needs'] ?? [];
    $cur = is_array($cur) ? $cur : access_needs_array($cur);
    $o = '<div class="form-group"><label><i class="fa-solid fa-universal-access"></i> احتياجات التواصل (اختياري)</label>'
       . '<input type="hidden" name="access_needs[]" value=""><div class="chip-row">';
    foreach (access_needs_list() as $k => $label) {
        $o .= '<label class="chip-check"><input type="checkbox" name="access_needs[]" value="' . e($k) . '"' . (in_array($k, $cur, true) ? ' checked' : '') . '> ' . e($label) . '</label>';
    }
    return $o . '</div><small class="muted">نبلّغ المتطوع عشان يتواصل معك بالطريقة اللي تريحك: كتابة بدل الاتصال، أو يعرّفك بنفسه بصوت واضح.</small></div>';
}
// صف «طريقة التواصل» للمتطوع والفريق + زر رسالة نصية لذوي الإعاقة السمعية
function access_row($text, $phone = null) {
    if (!$text) return '';
    $sms = $phone && preg_match('/إعاقة سمعية|صعوبة في النطق/u', $text) ? ' <a class="btn btn-outline btn-sm" href="sms:' . e(preg_replace('/\s/', '', $phone)) . '"><i class="fa-solid fa-comment-sms"></i> رسالة نصية</a>' : '';
    return '<div class="summary-row access-row"><span><i class="fa-solid fa-universal-access"></i> طريقة التواصل</span><strong>' . e($text) . $sms . '</strong></div>';
}

// بطاقة التواصل بالصور (لذوي الإعاقة السمعية وصعوبة النطق): صورة + كلمة، والضغط يكبّر الجملة على الشاشة
function talk_cards($cart_id = null, $handler = 'khA11y.showPhrase') {
    $cards = [
        ['ear-deaf', 'ما أسمع', 'ما أسمع، تكلّم معي بالكتابة', '#3F4935'],
        ['hand', 'ساعدني', 'أحتاج مساعدة', '#B5483D'],
        ['droplet', 'ماء', 'أبي ماء لو سمحت', '#3B6E8F'],
        ['restroom', 'دورة مياه', 'وين أقرب دورة مياه؟', '#655D54'],
        ['couch', 'تعبت', 'أحتاج أرتاح شوي', '#A8742A'],
        ['pills', 'دواء', 'لازم آخذ دوائي الحين', '#8A4F7D'],
        ['location-crosshairs', 'ضعت', 'ضعت، ساعدني أرجع لمكاني', '#B5483D'],
        ['circle-stop', 'وقّف', 'وقّف هنا لو سمحت', '#292A27'],
    ];
    if ($cart_id) $cards[] = ['wheelchair', 'العربة', 'وين العربة رقم ' . (int)$cart_id . '؟', '#A87552'];
    $cards[] = ['right-left', 'أسلّم العربة', 'أبي أسلّم العربة هنا', '#4E4740'];
    $cards[] = ['bus', 'الحافلات', 'وين أقرب نقطة حافلات؟', '#3F4935'];
    $cards[] = ['heart', 'شكرًا', 'شكرًا لك، الله يجزاك خير', '#A87552'];
    $o = '<div class="talk-grid">';
    foreach ($cards as [$ic, $short, $phrase, $color]) {
        $o .= '<button type="button" style="--c:' . $color . '" data-icon="' . $ic . '" data-phrase="' . e($phrase) . '" aria-label="' . e($phrase) . '" onclick="' . $handler . '(this)">'
            . '<i class="fa-solid fa-' . $ic . '"></i><span>' . e($short) . '</span></button>';
    }
    return $o . '</div>';
}


// بيانات حاج الحملة المختصرة (الجنسية والجنس والعمر، الحالة الصحية، طريقة التواصل) — للحملة والمتطوع والفريق
function hajj_pilgrim_rows(array $c) {
    $o = '';
    $info = array_filter([$c['pilgrim_nationality'] ?? null, !empty($c['pilgrim_gender']) ? ($c['pilgrim_gender'] === 'male' ? 'ذكر' : 'أنثى') : null, !empty($c['pilgrim_age']) ? $c['pilgrim_age'] . ' سنة' : null]);
    if ($info) $o .= '<div class="summary-row"><span>بياناته</span><strong>' . e(implode(' · ', $info)) . '</strong></div>';
    if (!empty($c['pilgrim_condition'])) $o .= '<div class="summary-row"><span>الحالة الصحية</span><strong class="text-red"><i class="fa-solid fa-kit-medical"></i> ' . e($c['pilgrim_condition']) . '</strong></div>';
    if (!empty($c['pilgrim_access_text'])) $o .= '<div class="summary-row access-row"><span>التواصل</span><strong>' . e($c['pilgrim_access_text']) . '</strong></div>';
    return $o;
}
