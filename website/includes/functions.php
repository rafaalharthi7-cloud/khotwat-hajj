<?php
// ===========================================
// دوال مساعدة مشتركة
// ===========================================
if (session_status() === PHP_SESSION_NONE) session_start();

// ---------- اللغة (عربي / إنجليزي) ----------
$GLOBALS['__translations'] = [
    'ar' => [
        'nav_home' => 'الرئيسية', 'nav_carts' => 'احجز عربة', 'nav_cart' => 'حجوزاتي',
        'nav_map' => 'الخريطة', 'nav_about' => 'من نحن', 'nav_driver_requests' => 'طلبات المساعدة',
        'nav_ratings' => 'التقييمات', 'nav_support' => 'الدعم',
        'btn_login' => 'دخول', 'btn_register' => 'تسجيل', 'btn_logout' => 'خروج',
        'footer_about_title' => 'عن الموقع', 'footer_links_title' => 'روابط سريعة',
        'footer_account_title' => 'الحساب', 'footer_contact_title' => 'تواصل معنا',
        'footer_mission' => 'هدفنا نساعد الحجاج والمعتمرين يحصلون على تجربة أفضل وأسهل خلال رحلتهم، بأقل وقت انتظار وأكثر راحة.',
        'footer_rights' => 'جميع الحقوق محفوظة',
        'hero_badge' => 'خدمة مجانية للحجاج والمعتمرين',
        'hero_title' => 'خطوة حاج — احجز أقرب عربة نقل متاحة في مكة',
        'hero_desc' => 'تطبيق ذكي يساعد الحجاج والمعتمرين على حجز أقرب عربة متاحة لهم، ويقلل وقت الانتظار خاصة لكبار السن وذوي الاحتياجات الخاصة.',
        'hero_cta' => 'تصفّح العربات المتاحة',
        'stat_available' => 'عربة متاحة الآن', 'stat_total' => 'إجمالي العربات المسجلة',
        'stat_points' => 'نقطة تجميع بمكة', 'stat_users' => 'مستخدم مسجّل',
    ],
    'en' => [
        'nav_home' => 'Home', 'nav_carts' => 'Book a cart', 'nav_cart' => 'My bookings',
        'nav_map' => 'Map', 'nav_about' => 'About Us', 'nav_driver_requests' => 'Help Requests',
        'nav_ratings' => 'Ratings', 'nav_support' => 'Support',
        'btn_login' => 'Login', 'btn_register' => 'Register', 'btn_logout' => 'Logout',
        'footer_about_title' => 'About', 'footer_links_title' => 'Quick Links',
        'footer_account_title' => 'Account', 'footer_contact_title' => 'Contact Us',
        'footer_mission' => 'Our goal is to help pilgrims and Umrah performers have a better, easier journey — with less waiting and more comfort.',
        'footer_rights' => 'All rights reserved',
        'hero_badge' => 'Free service for pilgrims',
        'hero_title' => 'Khatwa Hajj — Book the nearest available transport cart in Makkah',
        'hero_desc' => 'A smart app that helps pilgrims and Umrah performers book the nearest available cart, cutting wait times especially for the elderly and people with special needs.',
        'hero_cta' => 'Browse available carts',
        'stat_available' => 'carts available now', 'stat_total' => 'total registered carts',
        'stat_points' => 'collection points in Makkah', 'stat_users' => 'registered users',
    ],
];

function set_active_lang() {
    if (isset($_GET['lang']) && in_array($_GET['lang'], ['ar', 'en'], true)) {
        $_SESSION['lang'] = $_GET['lang'];
    }
    if (!isset($_SESSION['lang'])) $_SESSION['lang'] = 'ar';
    return $_SESSION['lang'];
}
set_active_lang();

function t($key) {
    $lang = $_SESSION['lang'] ?? 'ar';
    return $GLOBALS['__translations'][$lang][$key]
        ?? $GLOBALS['__translations']['ar'][$key]
        ?? $key;
}

function current_lang() { return $_SESSION['lang'] ?? 'ar'; }

// ---------- صورة المستخدم (أفاتار) ----------
// يطبع صورة المستخدم لو موجودة، أو أيقونة افتراضية لو ما رفع صورة
function render_avatar($photo_url, $size = 44) {
    if (!empty($photo_url) && file_exists(__DIR__ . '/../' . $photo_url)) {
        return '<img src="' . htmlspecialchars($photo_url) . '" alt="صورة المستخدم" '
             . 'style="width:' . $size . 'px;height:' . $size . 'px;border-radius:50%;object-fit:cover;'
             . 'border:2px solid var(--primary-light);">';
    }
    $font = round($size * 0.45);
    return '<span style="display:inline-flex;align-items:center;justify-content:center;'
         . 'width:' . $size . 'px;height:' . $size . 'px;border-radius:50%;background:var(--primary-light);'
         . 'color:var(--primary);font-size:' . $font . 'px;">'
         . '<i class="fa-solid fa-user"></i></span>';
}

function clean_input($data) {
    return htmlspecialchars(strip_tags(trim($data)));
}

function is_logged_in() {
    return isset($_SESSION['user_id']);
}

function is_admin() {
    return isset($_SESSION['role']) && $_SESSION['role'] === 'admin';
}

function show_alert($message, $type = 'info') {
    $colors = [
        'info'    => '#0e7c66',
        'error'   => '#e04b4b',
        'success' => '#29a86a',
    ];
    $color = $colors[$type] ?? $colors['info'];
    return "<div style='background:{$color}15;color:{$color};border:1px solid {$color}40;
            padding:14px 18px;border-radius:10px;margin-bottom:20px;font-size:.95rem;'>{$message}</div>";
}

function translate_status($status) {
    $map = [
        'available'   => 'متاحة',
        'booked'      => 'محجوزة',
        'maintenance' => 'صيانة',
        'active'      => 'نشط',
        'completed'   => 'مكتمل',
        'cancelled'   => 'ملغي',
        'pending_pickup' => 'بانتظار تأكيد الاستلام',
        'closed'      => 'مغلقة',
        'good'        => 'جيدة',
        'bad'         => 'تحتاج فحص',
    ];
    return $map[$status] ?? $status;
}

function translate_user_type($type) {
    $map = [
        'renter' => 'حاج',
        'owner'  => 'مالك عربات',
        'driver' => 'دفّاع',
    ];
    return $map[$type] ?? $type;
}

// ---------- قوائم التسجيل (الجنسية / الأمراض / فصائل الدم) ----------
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
function blood_types() { return ['A+','A-','B+','B-','AB+','AB-','O+','O-']; }

// يضيف أعمدة بيانات الحاج لجدول USER لو ناقصة (آمن يتكرر)
function ensure_user_columns($conn) {
    $cols = [
        'nationality'    => "VARCHAR(60) NULL DEFAULT NULL",
        'gender'         => "VARCHAR(10) NULL DEFAULT NULL",
        'has_condition'  => "TINYINT(1) NOT NULL DEFAULT 0",
        'condition_type' => "VARCHAR(100) NULL DEFAULT NULL",
        'blood_type'     => "VARCHAR(5) NULL DEFAULT NULL",
    ];
    foreach ($cols as $name => $def) {
        $r = $conn->query("SHOW COLUMNS FROM `USER` LIKE '$name'");
        if ($r && $r->num_rows === 0) $conn->query("ALTER TABLE `USER` ADD COLUMN `$name` $def");
    }
}

// رفع صورة الدفّاع: يرجّع [مسار|null, خطأ|null]
function save_user_photo($field = 'photo') {
    if (empty($_FILES[$field]['name']) || $_FILES[$field]['error'] !== UPLOAD_ERR_OK) return [null, null];
    $allowed = ['jpg' => 'image/jpeg', 'jpeg' => 'image/jpeg', 'png' => 'image/png', 'webp' => 'image/webp'];
    $ext = strtolower(pathinfo($_FILES[$field]['name'], PATHINFO_EXTENSION));
    $info = @getimagesize($_FILES[$field]['tmp_name']);
    if (!isset($allowed[$ext]) || !$info || $_FILES[$field]['size'] > 5 * 1024 * 1024) {
        return [null, 'صيغة الصورة غير مدعومة أو حجمها أكبر من 5 ميقا (المسموح: jpg, png, webp).'];
    }
    if (!is_dir('assets/uploads')) mkdir('assets/uploads', 0755, true);
    $new = 'user_' . uniqid() . '.' . $ext;
    if (!move_uploaded_file($_FILES[$field]['tmp_name'], 'assets/uploads/' . $new)) return [null, 'تعذّر حفظ الصورة، حاول مرة ثانية.'];
    return ['assets/uploads/' . $new, null];
}

// ---------- مفاتيح الدول للجوال ----------
function country_codes() {
    return ['+966' => 'السعودية +966', '+971' => 'الإمارات +971', '+965' => 'الكويت +965', '+974' => 'قطر +974',
            '+973' => 'البحرين +973', '+968' => 'عُمان +968', '+967' => 'اليمن +967', '+20' => 'مصر +20',
            '+962' => 'الأردن +962', '+963' => 'سوريا +963', '+961' => 'لبنان +961', '+964' => 'العراق +964',
            '+249' => 'السودان +249', '+212' => 'المغرب +212', '+213' => 'الجزائر +213', '+216' => 'تونس +216',
            '+90' => 'تركيا +90', '+92' => 'باكستان +92', '+91' => 'الهند +91', '+880' => 'بنغلاديش +880',
            '+62' => 'إندونيسيا +62', '+60' => 'ماليزيا +60', '+234' => 'نيجيريا +234', '+98' => 'إيران +98',
            '+44' => 'بريطانيا +44', '+1' => 'أمريكا/كندا +1'];
}

// يضيف جداول/أعمدة المرحلة الحالية لو ناقصة (آمن يتكرر) — نفس فكرة migrate3.php لكن تلقائي
function ensure_phase3($conn) {
    static $done = false; if ($done) return; $done = true;
    if (!empty($_SESSION['phase3_ok'])) return;
    $has = function($t, $c) use ($conn) { $r = $conn->query("SHOW COLUMNS FROM `$t` LIKE '$c'"); return $r && $r->num_rows > 0; };
    if (!$has('USER', 'country_code')) $conn->query("ALTER TABLE `USER` ADD COLUMN country_code VARCHAR(6) NULL DEFAULT '+966'");
    foreach (['qr_token' => "VARCHAR(40) NULL DEFAULT NULL", 'pilgrim_confirmed_at' => "DATETIME NULL DEFAULT NULL",
              'driver_confirmed_at' => "DATETIME NULL DEFAULT NULL", 'ended_at' => "DATETIME NULL DEFAULT NULL",
              'fault_flag' => "TINYINT(1) NOT NULL DEFAULT 0"] as $c => $d) {
        if (!$has('BOOKING', $c)) $conn->query("ALTER TABLE BOOKING ADD COLUMN `$c` $d");
    }
    $sc = $conn->query("SHOW COLUMNS FROM BOOKING LIKE 'status'");
    $sr = $sc ? $sc->fetch_assoc() : null;
    if ($sr && stripos($sr['Type'], 'varchar') === false) $conn->query("ALTER TABLE BOOKING MODIFY status VARCHAR(20) NOT NULL DEFAULT 'active'");
    $conn->query("CREATE TABLE IF NOT EXISTS RATING (
        rating_id INT AUTO_INCREMENT PRIMARY KEY, user_id INT NOT NULL,
        target_type VARCHAR(10) NOT NULL, target_id INT NULL, booking_id INT NULL,
        stars TINYINT NOT NULL, comment VARCHAR(500) NULL, created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
        INDEX (target_type, target_id), INDEX (user_id)) CHARACTER SET utf8mb4");
    $conn->query("CREATE TABLE IF NOT EXISTS SUPPORT_MESSAGE (
        support_id INT AUTO_INCREMENT PRIMARY KEY, user_id INT NULL, name VARCHAR(100) NOT NULL,
        email VARCHAR(150) NULL, subject VARCHAR(150) NULL, message TEXT NOT NULL,
        status VARCHAR(12) NOT NULL DEFAULT 'new', created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP) CHARACTER SET utf8mb4");
    $conn->query("CREATE TABLE IF NOT EXISTS PASSWORD_RESETS (
        reset_id INT AUTO_INCREMENT PRIMARY KEY, user_id INT NOT NULL, token VARCHAR(64) NOT NULL,
        expires_at DATETIME NOT NULL, used TINYINT(1) NOT NULL DEFAULT 0, INDEX (token)) CHARACTER SET utf8mb4");
    $_SESSION['phase3_ok'] = true;
}

// نجوم ثابتة للعرض
function render_stars($avg) {
    $n = (int)round($avg); $o = '<span class="star-static">';
    for ($i = 1; $i <= 5; $i++) $o .= $i <= $n ? '<i class="fa-solid fa-star"></i>' : '<i class="fa-solid fa-star off"></i>';
    return $o . '</span>';
}

// حقل كلمة مرور مع أيقونة إظهار/إخفاء
function password_field($name, $label, $id = null, $extra = '') {
    $id = $id ?: $name;
    return '<div class="form-group"><label for="' . $id . '">' . $label . '</label>'
         . '<div class="pw-wrap"><input type="password" id="' . $id . '" name="' . $name . '" class="form-control" ' . $extra . ' required>'
         . '<button type="button" class="pw-toggle" data-target="' . $id . '" aria-label="إظهار/إخفاء كلمة المرور"><i class="fa-solid fa-eye"></i></button></div></div>';
}

// ---------- دوال مساعدة عامة (آمنة من التكرار) ----------
if (!function_exists('e')) {
    function e($s) { return htmlspecialchars((string)$s, ENT_QUOTES, 'UTF-8'); }
}
// استعلام محضّر مختصر: $types مثل 'isi' و $params مصفوفة القيم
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
function full_phone($u) {
    $cc = $u['country_code'] ?? '';
    $ph = $u['phone'] ?? '';
    if ($ph === '' || $ph === null) return 'غير مسجّل';
    return ($cc && strpos($ph, '+') !== 0 ? $cc . ' ' : '') . $ph;
}

// اسم نقطة التجميع (نكتشف اسم العمود تلقائيًا مثل map.php)
function collection_point_name($conn, $cp_id) {
    if (!$cp_id) return 'غير محددة';
    $pk = 'collection_point_id'; $name = null;
    $res = $conn->query("DESCRIBE COLLECTIONPOINT");
    while ($res && ($c = $res->fetch_assoc())) {
        if ($c['Key'] === 'PRI') $pk = $c['Field'];
        if ($name === null && stripos($c['Field'], 'name') !== false) $name = $c['Field'];
    }
    if (!$name) return 'نقطة تجميع #' . (int)$cp_id;
    $r = row("SELECT `$name` AS n FROM COLLECTIONPOINT WHERE `$pk` = ?", 'i', [(int)$cp_id]);
    return $r['n'] ?? ('نقطة تجميع #' . (int)$cp_id);
}

// رابط أساس الموقع (يُستخدم داخل QR)
function site_base_url() {
    $https = (!empty($_SERVER['HTTPS']) && $_SERVER['HTTPS'] !== 'off') || (($_SERVER['HTTP_X_FORWARDED_PROTO'] ?? '') === 'https');
    $dir = rtrim(str_replace('\\', '/', dirname($_SERVER['SCRIPT_NAME'])), '/');
    return ($https ? 'https' : 'http') . '://' . $_SERVER['HTTP_HOST'] . $dir;
}


// ===========================================================
// المناطق (ZONE): كل منطقة فيها عربات، ولها طاقة استيعابية وحالة
//   ZONE.status           : available (متاحة) | maintenance (صيانة) | closed (مغلقة)
//   ZONE.condition_status : good (جيدة) | bad (تحتاج فحص)
//   CART.zone_id          : يربط العربة بالمنطقة (المفتاح الأجنبي لـ ZONE.zone_id)
//   CART.status           : available | booked | maintenance  (العربة الخربانة = maintenance)
// ===========================================================
function ensure_zones($conn, $force = false) {
    if (!$force && ($_SESSION['zones_ok'] ?? '') === 'v9') return; // رقم النسخة: لو تغيّر الكود يعاد التجهيز حتى للجلسات القديمة
    $has = function ($t, $c) use ($conn) {
        $r = $conn->query("SHOW COLUMNS FROM `$t` LIKE '$c'");
        return $r && $r->num_rows > 0;
    };

    // 1) جدول المناطق
    $conn->query("CREATE TABLE IF NOT EXISTS `ZONE` (
        zone_id INT AUTO_INCREMENT PRIMARY KEY,
        zone_name VARCHAR(150) NOT NULL,
        zone_type VARCHAR(12) NOT NULL DEFAULT 'district',
        collection_point_id INT NULL DEFAULT NULL,
        lat DOUBLE NULL DEFAULT NULL, lng DOUBLE NULL DEFAULT NULL,
        capacity INT NOT NULL DEFAULT 20,
        status VARCHAR(20) NOT NULL DEFAULT 'available',
        condition_status VARCHAR(10) NOT NULL DEFAULT 'good',
        notes VARCHAR(255) NULL DEFAULT NULL,
        created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP) CHARACTER SET utf8mb4");

    if (!$has('ZONE', 'zone_type')) $conn->query("ALTER TABLE `ZONE` ADD COLUMN zone_type VARCHAR(12) NOT NULL DEFAULT 'district' AFTER zone_name");

    // 2) أعمدة جدول العربات: ربط المنطقة + بيانات الصيانة
    foreach (['zone_id' => "INT NULL DEFAULT NULL",
              'maintenance_note' => "VARCHAR(255) NULL DEFAULT NULL",
              'maintenance_since' => "DATETIME NULL DEFAULT NULL"] as $c => $d) {
        if (!$has('CART', $c)) $conn->query("ALTER TABLE CART ADD COLUMN `$c` $d");
    }
    // مفتاح أجنبي (لو الاستضافة ما تدعمه نتجاوزه بدون ما يوقف الموقع)
    try {
        $fk = $conn->query("SELECT 1 FROM information_schema.TABLE_CONSTRAINTS
            WHERE CONSTRAINT_SCHEMA = DATABASE() AND TABLE_NAME = 'CART' AND CONSTRAINT_NAME = 'fk_cart_zone'");
        if ($fk && $fk->num_rows === 0) {
            $conn->query("ALTER TABLE CART ADD CONSTRAINT fk_cart_zone FOREIGN KEY (zone_id) REFERENCES `ZONE`(zone_id) ON DELETE SET NULL");
        }
    } catch (Throwable $ex) { /* تجاهل */ }

    $was_empty = ((int)$conn->query("SELECT COUNT(*) FROM `ZONE`")->fetch_row()[0] === 0);

    // تنظيف أسماء بيانات التجربة القديمة (يمر مرة وحدة، آمن يتكرر)
    $conn->query("UPDATE `ZONE` SET zone_name = 'أجياد' WHERE zone_name = 'موقف أجياد'
                  AND NOT EXISTS (SELECT 1 FROM (SELECT zone_id FROM `ZONE` WHERE zone_name = 'أجياد') t)");
    $conn->query("UPDATE `ZONE` SET zone_name = 'باب الملك عبدالعزيز' WHERE zone_name = 'باب الملك عبدالعزيز - الحرم'
                  AND NOT EXISTS (SELECT 1 FROM (SELECT zone_id FROM `ZONE` WHERE zone_name = 'باب الملك عبدالعزيز') t)");

    // 3) مناطق مكة للعمرة والحج: أبواب الحرم الرئيسية + المشاعر (للحج، مغلقة خارج الموسم)
    //    الإحداثيات تقريبية — تُراجع على الخريطة وتُعدّل من لوحة الإدارة
    $defaults = [
        ['باب الملك عبدالعزيز', 'gate', 'available', 21.4219, 39.8221],
        ['باب الملك فهد',       'gate', 'available', 21.4252, 39.8222],
        ['باب الملك عبدالله',   'gate', 'available', 21.4280, 39.8268],
        ['باب العمرة',          'gate', 'available', 21.4262, 39.8270],
        ['باب الفتح',           'gate', 'available', 21.4268, 39.8295],
        ['منى',                 'mashair', 'closed', 21.4133, 39.8933],
        ['عرفات',               'mashair', 'closed', 21.3549, 39.9842],
        ['مزدلفة',              'mashair', 'closed', 21.3860, 39.9360],
    ];
    foreach ($defaults as $d) {
        $chk = $conn->prepare("SELECT 1 FROM `ZONE` WHERE zone_name = ? LIMIT 1");
        $chk->bind_param('s', $d[0]);
        $chk->execute();
        if ($chk->get_result()->num_rows === 0) {
            $ins = $conn->prepare("INSERT INTO `ZONE` (zone_name, zone_type, status, lat, lng, capacity) VALUES (?, ?, ?, ?, ?, 20)");
            $ins->bind_param('sssdd', $d[0], $d[1], $d[2], $d[3], $d[4]);
            $ins->execute();
        }
        $tp = $conn->prepare("UPDATE `ZONE` SET zone_type = ? WHERE zone_name = ?");
        $tp->bind_param('ss', $d[1], $d[0]);
        $tp->execute();
    }

    // إزالة الأحياء الخمس القديمة (أجياد، المسفلة، الشبيكة، جرول، بطحاء قريش): العربات غير المحجوزة تنتقل لأبواب الحرم،
    // والمنطقة تنحذف لو صارت فاضية (لو فيها عربة محجوزة تبقى مغلقة لين ترجع العربة)
    try {
        $old = ['أجياد', 'المسفلة', 'الشبيكة', 'جرول', 'بطحاء قريش'];
        $in = "'" . implode("','", array_map(function ($n) use ($conn) { return $conn->real_escape_string($n); }, $old)) . "'";
        $cnt = (int)$conn->query("SELECT COUNT(*) FROM `ZONE` WHERE zone_name IN ($in)")->fetch_row()[0];
        if ($cnt > 0) {
            $conn->query("UPDATE `ZONE` SET status = 'closed' WHERE zone_name IN ($in)");
            distribute_carts_evenly($conn);
            $conn->query("DELETE FROM `ZONE` WHERE zone_name IN ($in)
                          AND zone_id NOT IN (SELECT DISTINCT zone_id FROM CART WHERE zone_id IS NOT NULL)");
        }
    } catch (Throwable $ex) { error_log('khatwa zones cleanup: ' . $ex->getMessage()); }

    // 3b) نقاط التجميع الموجودة: لو اسم النقطة يحتوي اسم منطقة (مثل «موقف أجياد») نربطها بنفس المنطقة،
    //     وإلا نعمل لها منطقة خاصة. ما نكرر منطقة سبق ربطها.
    $pk = 'collection_point_id'; $name = null;
    $res = $conn->query("DESCRIBE COLLECTIONPOINT");
    while ($res && ($c = $res->fetch_assoc())) {
        if ($c['Key'] === 'PRI') $pk = $c['Field'];
        if ($name === null && stripos($c['Field'], 'name') !== false) $name = $c['Field'];
    }
    $name_sql = $name ? "`$name`" : "CONCAT('منطقة ', `$pk`)";
    $lat_sql = $has('COLLECTIONPOINT', 'lat') ? 'lat' : 'NULL';
    $lng_sql = $has('COLLECTIONPOINT', 'lng') ? 'lng' : 'NULL';
    $cps = $conn->query("SELECT `$pk` AS pid, $name_sql AS pname, $lat_sql AS plat, $lng_sql AS plng FROM COLLECTIONPOINT");
    while ($cps && ($cp = $cps->fetch_assoc())) {
        $pid = (int)$cp['pid'];
        $linked = $conn->query("SELECT 1 FROM `ZONE` WHERE collection_point_id = $pid LIMIT 1");
        if ($linked && $linked->num_rows > 0) continue;
        $m = $conn->prepare("SELECT zone_id FROM `ZONE` WHERE collection_point_id IS NULL AND ? LIKE CONCAT('%', zone_name, '%') ORDER BY zone_id LIMIT 1");
        $m->bind_param('s', $cp['pname']);
        $m->execute();
        $found = $m->get_result()->fetch_assoc();
        if ($found) {
            $u = $conn->prepare("UPDATE `ZONE` SET collection_point_id = ? WHERE zone_id = ?");
            $u->bind_param('ii', $pid, $found['zone_id']);
            $u->execute();
        } elseif ($was_empty) {
            $ins = $conn->prepare("INSERT INTO `ZONE` (zone_name, collection_point_id, lat, lng, capacity) VALUES (?, ?, ?, ?, 20)");
            $ins->bind_param('sidd', $cp['pname'], $pid, $cp['plat'], $cp['plng']);
            $ins->execute();
        }
    }

    // 4) نربط أي عربة ما لها منطقة بالمنطقة المقابلة لنقطة تجميعها
    $conn->query("UPDATE CART c JOIN `ZONE` z ON z.collection_point_id = c.collection_point_id
                  SET c.zone_id = z.zone_id WHERE c.zone_id IS NULL");
    // الطاقة لازم تكفي العربات الموجودة فعلًا
    $conn->query("UPDATE `ZONE` z JOIN (SELECT zone_id, COUNT(*) n FROM CART WHERE zone_id IS NOT NULL GROUP BY zone_id) t
                  ON t.zone_id = z.zone_id SET z.capacity = t.n WHERE z.capacity < t.n");
    $_SESSION['zones_ok'] = 'v9';
}

// المناطق مع أعداد العربات (متاحة / محجوزة / صيانة)
function zone_overview($conn, $only_bookable = false) {
    $sql = "SELECT z.*, COUNT(c.cart_id) AS carts_total,
                   COALESCE(SUM(c.status = 'available'), 0)   AS carts_available,
                   COALESCE(SUM(c.status = 'booked'), 0)      AS carts_booked,
                   COALESCE(SUM(c.status = 'maintenance'), 0) AS carts_maintenance
            FROM `ZONE` z LEFT JOIN CART c ON c.zone_id = z.zone_id
            GROUP BY z.zone_id ORDER BY z.zone_name";
    $out = [];
    $r = $conn->query($sql);
    while ($r && ($z = $r->fetch_assoc())) {
        $z['block_reason'] = '';
        if ($z['status'] === 'closed') $z['block_reason'] = (($z['zone_type'] ?? '') === 'mashair') ? 'تتوفر في موسم الحج' : 'مغلقة';
        elseif ($z['status'] === 'maintenance') $z['block_reason'] = 'تحت الصيانة';
        elseif ($z['condition_status'] === 'bad') $z['block_reason'] = 'تحتاج فحص';
        elseif ((int)$z['carts_available'] === 0) {
            if ((int)$z['carts_total'] === 0) $z['block_reason'] = 'لا توجد عربات حاليًا';
            elseif ((int)$z['carts_maintenance'] === (int)$z['carts_total']) $z['block_reason'] = 'العربات تحت الصيانة';
            else $z['block_reason'] = 'العربات كلها محجوزة حاليًا';
        }
        $z['bookable'] = ($z['block_reason'] === '');
        if ($only_bookable && !$z['bookable']) continue;
        $out[] = $z;
    }
    return $out;
}

// النظام هو اللي يختار العربة: أول عربة سليمة ومتاحة داخل المنطقة (تُستدعى داخل transaction)
function pick_cart_in_zone($zone_id) {
    $z = row("SELECT status, condition_status FROM `ZONE` WHERE zone_id = ? FOR UPDATE", 'i', [(int)$zone_id]);
    if (!$z || $z['status'] !== 'available' || $z['condition_status'] !== 'good') return null;
    $c = row("SELECT cart_id FROM CART WHERE zone_id = ? AND status = 'available' ORDER BY cart_id LIMIT 1 FOR UPDATE", 'i', [(int)$zone_id]);
    return $c ? (int)$c['cart_id'] : null;
}

// أقرب منطقة فيها عربة متاحة (بحسب موقع الحاج)
function nearest_bookable_zone($conn, $lat, $lng) {
    $best = null; $bd = null;
    foreach (zone_overview($conn, true) as $z) {
        if ($z['lat'] === null || $z['lng'] === null) continue;
        $d = pow($z['lat'] - $lat, 2) + pow($z['lng'] - $lng, 2);
        if ($bd === null || $d < $bd) { $bd = $d; $best = $z; }
    }
    return $best;
}

// ---------- الطاقة الاستيعابية ----------
// عدد العربات الموجودة فعليًا في المنطقة (تحت الصيانة تُحسب لأنها تشغل مكانًا)
function zone_cart_count($zone_id, $exclude_cart_id = 0) {
    $r = row("SELECT COUNT(*) n FROM CART WHERE zone_id = ? AND cart_id <> ?", 'ii', [(int)$zone_id, (int)$exclude_cart_id]);
    return (int)($r['n'] ?? 0);
}
function zone_has_room($zone_id, $exclude_cart_id = 0) {
    $z = row("SELECT capacity FROM `ZONE` WHERE zone_id = ?", 'i', [(int)$zone_id]);
    return $z && zone_cart_count($zone_id, $exclude_cart_id) < (int)$z['capacity'];
}
// نقل عربة لمنطقة (أو إخراجها من المنطقة لو $zone_id = 0). يرفض لو المنطقة ممتلئة أو العربة محجوزة.
// استخدميها كذلك عند إرجاع عربة لمنطقة ثانية.
function move_cart_to_zone($cart_id, $zone_id) {
    global $conn;
    $c = row("SELECT status, zone_id FROM CART WHERE cart_id = ?", 'i', [(int)$cart_id]);
    if (!$c) return [false, 'العربة غير موجودة'];
    if ($c['status'] === 'booked') return [false, 'العربة محجوزة حاليًا ولا يمكن نقلها'];
    if ((int)$zone_id === 0) {
        $st = $conn->prepare("UPDATE CART SET zone_id = NULL WHERE cart_id = ?");
        $st->bind_param('i', $cart_id); $st->execute();
        return [true, 'تم إخراج العربة من المنطقة'];
    }
    $z = row("SELECT zone_name FROM `ZONE` WHERE zone_id = ? FOR UPDATE", 'i', [(int)$zone_id]);
    if (!$z) return [false, 'المنطقة غير موجودة'];
    if (!zone_has_room($zone_id, $cart_id)) return [false, 'المنطقة «' . $z['zone_name'] . '» وصلت للطاقة القصوى'];
    $st = $conn->prepare("UPDATE CART SET zone_id = ? WHERE cart_id = ?");
    $st->bind_param('ii', $zone_id, $cart_id); $st->execute();
    return [true, 'تم نقل العربة إلى «' . $z['zone_name'] . '»'];
}

// إضافة عدد من العربات الجديدة (متاحة) لمنطقة، مع فحص الطاقة القصوى
function add_carts_to_zone($conn, $zone_id, $count) {
    $count = max(1, min(50, (int)$count));
    $z = row("SELECT zone_name, capacity, collection_point_id FROM `ZONE` WHERE zone_id = ? FOR UPDATE", 'i', [(int)$zone_id]);
    if (!$z) return [false, 'المنطقة غير موجودة'];
    $free = (int)$z['capacity'] - zone_cart_count($zone_id);
    if ($count > $free) return [false, 'المتبقي من الطاقة في «' . $z['zone_name'] . '» ' . max(0, $free) . ' فقط'];
    // بعض الجداول تطلب نقطة تجميع للعربة: نأخذ نقطة المنطقة أو أي نقطة مستخدمة
    $cp = $z['collection_point_id'];
    if ($cp === null) { $r = row("SELECT collection_point_id FROM CART WHERE collection_point_id IS NOT NULL LIMIT 1"); $cp = $r['collection_point_id'] ?? null; }
    try {
        $st = $conn->prepare("INSERT INTO CART (collection_point_id, status, light_status, zone_id) VALUES (?, 'available', 'green', ?)");
        for ($i = 0; $i < $count; $i++) { $st->bind_param('ii', $cp, $zone_id); $st->execute(); }
    } catch (Throwable $ex) { return [false, 'تعذرت الإضافة: ' . $ex->getMessage()]; }
    return [true, "تمت إضافة $count عربة إلى «" . $z['zone_name'] . "»"];
}

// تعبئة تجريبية: كل منطقة يصير فيها 4 عربات متاحة على الأقل، وعربة وحدة تحت الصيانة (للعرض والتجربة فقط)
function seed_demo_carts($conn, $zone_id) {
    $notes = [];
    $r = row("SELECT SUM(status='available') a, SUM(status='maintenance') m FROM CART WHERE zone_id = ?", 'i', [(int)$zone_id]);
    $avail = (int)($r['a'] ?? 0); $maint = (int)($r['m'] ?? 0);
    if ($avail < 4) {
        list($ok, $m) = add_carts_to_zone($conn, $zone_id, 4 - $avail);
        $notes[] = $m;
    }
    if ($maint === 0) {
        list($ok, $m) = add_carts_to_zone($conn, $zone_id, 1);
        if ($ok) {
            $c = row("SELECT cart_id FROM CART WHERE zone_id = ? AND status = 'available' ORDER BY cart_id DESC LIMIT 1", 'i', [(int)$zone_id]);
            if ($c) set_cart_maintenance($conn, (int)$c['cart_id'], true, 'صيانة دورية');
            $notes[] = 'عربة تحت الصيانة (تجريبية)';
        }
    }
    return $notes;
}

// توزيع كل العربات غير المحجوزة بالتساوي على المناطق المتاحة (status = available) مع احترام الطاقة القصوى
function distribute_carts_evenly($conn) {
    $zs = rows("SELECT zone_id, capacity FROM `ZONE` WHERE status = 'available' ORDER BY zone_id");
    if (!$zs) return [false, 'لا توجد مناطق متاحة للتوزيع'];
    $carts = rows("SELECT cart_id FROM CART WHERE status <> 'booked' ORDER BY cart_id");
    if (!$carts) return [false, 'لا توجد عربات للتوزيع'];
    // العربات المحجوزة تبقى مكانها وتُحسب ضمن الطاقة
    $room = [];
    foreach ($zs as $z) {
        $r = row("SELECT COUNT(*) n FROM CART WHERE zone_id = ? AND status = 'booked'", 'i', [(int)$z['zone_id']]);
        $room[(int)$z['zone_id']] = (int)$z['capacity'] - (int)($r['n'] ?? 0);
    }
    if (array_sum($room) < count($carts)) return [false, 'الطاقة الكلية للمناطق المتاحة أقل من عدد العربات'];
    $ids = array_keys($room); $i = 0; $moved = 0;
    $st = $conn->prepare("UPDATE CART SET zone_id = ? WHERE cart_id = ?");
    foreach ($carts as $c) {
        $tries = 0;
        while ($room[$ids[$i % count($ids)]] <= 0 && $tries++ < count($ids)) $i++;
        $zid = $ids[$i % count($ids)]; $i++;
        $room[$zid]--;
        $cid = (int)$c['cart_id'];
        $st->bind_param('ii', $zid, $cid); $st->execute(); $moved++;
    }
    return [true, "تم توزيع $moved عربة على " . count($ids) . " مناطق"];
}

// تحويل عربة لحالة صيانة (أو إرجاعها للخدمة). العربة المحجوزة ما نغيّرها.
function set_cart_maintenance($conn, $cart_id, $on, $note = null) {
    if ($on) {
        $st = $conn->prepare("UPDATE CART SET status='maintenance', light_status='yellow', maintenance_note=?, maintenance_since=NOW() WHERE cart_id=? AND status <> 'booked'");
        $st->bind_param('si', $note, $cart_id);
    } else {
        $st = $conn->prepare("UPDATE CART SET status='available', light_status='green', maintenance_note=NULL, maintenance_since=NULL WHERE cart_id=? AND status='maintenance'");
        $st->bind_param('i', $cart_id);
    }
    $st->execute();
    return $st->affected_rows > 0;
}

// ---------- تجهيز قاعدة البيانات تلقائيًا (آمن يتكرر) ----------
// 1) لو الجداول عندك على الاستضافة بأحرف صغيرة (user, cart...) نحوّلها لأحرف كبيرة (USER, CART...) لأن سيرفرات لينكس تفرّق بين الحروف
// 2) ينشئ أي جدول ناقص، ويضيف أي عمود ناقص يحتاجه الموقع (بدل ما يتوقف الموقع بخطأ)
function ensure_base_schema($conn) {
    if (!empty($_SESSION['base_schema_ok'])) return;

    // 1) أسماء الجداول: على لينكس (lower_case_table_names=0) نصلّح الأحرف الصغيرة
    $lc = $conn->query("SELECT @@lower_case_table_names")->fetch_row()[0] ?? 1;
    if ((int)$lc === 0) {
        $existing = [];
        $res = $conn->query("SHOW TABLES");
        while ($res && ($r = $res->fetch_row())) $existing[] = $r[0];
        foreach (['USER', 'DRIVER', 'COLLECTIONPOINT', 'CART', 'BOOKING'] as $want) {
            if (in_array($want, $existing, true)) continue;
            foreach ($existing as $have) {
                if (strcasecmp($have, $want) === 0 && $have !== $want) {
                    $conn->query("RENAME TABLE `$have` TO `$want`");
                    break;
                }
            }
        }
    }

    // 2) إنشاء الجداول الأساسية لو غير موجودة
    $conn->query("CREATE TABLE IF NOT EXISTS `USER` (
        user_id INT AUTO_INCREMENT PRIMARY KEY, full_name VARCHAR(100) NOT NULL, email VARCHAR(150) NOT NULL,
        password VARCHAR(255) NOT NULL, phone VARCHAR(20) NULL, user_type VARCHAR(20) NOT NULL DEFAULT 'renter',
        created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, UNIQUE KEY uq_user_email (email)) CHARACTER SET utf8mb4");
    $conn->query("CREATE TABLE IF NOT EXISTS `DRIVER` (
        driver_id INT PRIMARY KEY, organization_name VARCHAR(150) NULL DEFAULT NULL) CHARACTER SET utf8mb4");
    $conn->query("CREATE TABLE IF NOT EXISTS `COLLECTIONPOINT` (
        collection_point_id INT AUTO_INCREMENT PRIMARY KEY, name VARCHAR(150) NOT NULL, area VARCHAR(150) NULL,
        lat DOUBLE NULL DEFAULT NULL, lng DOUBLE NULL DEFAULT NULL) CHARACTER SET utf8mb4");
    $conn->query("CREATE TABLE IF NOT EXISTS `CART` (
        cart_id INT AUTO_INCREMENT PRIMARY KEY, collection_point_id INT NULL, status VARCHAR(20) NOT NULL DEFAULT 'available',
        light_status VARCHAR(10) NOT NULL DEFAULT 'green', donated_by INT NULL DEFAULT NULL,
        created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP) CHARACTER SET utf8mb4");
    $conn->query("CREATE TABLE IF NOT EXISTS `BOOKING` (
        booking_id INT AUTO_INCREMENT PRIMARY KEY, cart_id INT NOT NULL, renter_id INT NOT NULL, driver_id INT NULL DEFAULT NULL,
        status VARCHAR(20) NOT NULL DEFAULT 'active', created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP) CHARACTER SET utf8mb4");

    // 3) أعمدة ناقصة يحتاجها الكود (نفس ما تسويه migrate.php و migrate2.php لكن تلقائيًا)
    $has = function ($t, $c) use ($conn) {
        $r = $conn->query("SHOW COLUMNS FROM `$t` LIKE '$c'");
        return $r && $r->num_rows > 0;
    };
    $need = [
        'USER'            => ['photo_url' => "VARCHAR(255) NULL DEFAULT NULL"],
        'DRIVER'          => ['organization_name' => "VARCHAR(150) NULL DEFAULT NULL"],
        'COLLECTIONPOINT' => ['lat' => "DOUBLE NULL DEFAULT NULL", 'lng' => "DOUBLE NULL DEFAULT NULL"],
        'CART'            => ['light_status' => "VARCHAR(10) NOT NULL DEFAULT 'green'", 'donated_by' => "INT NULL DEFAULT NULL",
                              'created_at' => "TIMESTAMP DEFAULT CURRENT_TIMESTAMP"],
        'BOOKING'         => ['driver_id' => "INT NULL DEFAULT NULL"],
    ];
    foreach ($need as $table => $cols) {
        foreach ($cols as $c => $def) {
            if (!$has($table, $c)) $conn->query("ALTER TABLE `$table` ADD COLUMN `$c` $def");
        }
    }
    $_SESSION['base_schema_ok'] = true;
}

// تشغيل التجهيز التلقائي مرة وحدة لكل جلسة، وأي فشل ما يوقف الموقع
if (isset($conn) && $conn instanceof mysqli && empty($_SESSION['base_schema_ok'])) {
    try {
        ensure_base_schema($conn);
        ensure_user_columns($conn);
        ensure_phase3($conn);
    } catch (Throwable $ex) {
        unset($_SESSION['base_schema_ok']);
        error_log('khatwa schema check: ' . $ex->getMessage());
    }
}

// تجهيز جدول المناطق (مرة لكل جلسة، وأي فشل ما يوقف الموقع)
if (isset($conn) && $conn instanceof mysqli && ($_SESSION['zones_ok'] ?? '') !== 'v9') {
    try { ensure_zones($conn); }
    catch (Throwable $ex) { error_log('khatwa zones: ' . $ex->getMessage()); }
}
?>
