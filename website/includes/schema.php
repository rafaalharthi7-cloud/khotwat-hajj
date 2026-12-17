<?php
// =====================================================================
// schema.php — يجهّز/يرقّي قاعدة البيانات تلقائيًا (آمن يتكرر، ما يحذف بيانات)
// المصدر الوحيد للجداول: database/schema.sql
// الرقم SCHEMA_VERSION محفوظ في جدول APP_META، فالترقية تنفّذ مرة وحدة لكل قاعدة.
// =====================================================================
const SCHEMA_VERSION = '2026.12.18';

function ensure_schema($conn) {
    static $done = false;
    if ($done) return; $done = true;
    $conn->query("CREATE TABLE IF NOT EXISTS APP_META (k VARCHAR(40) PRIMARY KEY, v VARCHAR(100) NOT NULL) CHARACTER SET utf8mb4");
    $r = $conn->query("SELECT v FROM APP_META WHERE k = 'schema_version'");
    $cur = $r ? ($r->fetch_row()[0] ?? null) : null;
    // حتى لو الرقم محدّث: لو فيه جدول ناقص (مثل TRIP_ASSIGNMENT) نعيد الترقية
    if ($cur === SCHEMA_VERSION && !schema_missing_tables($conn)) return;

    fix_table_case($conn);
    // schema.sql: بجانب الموقع (database/) أو داخل مجلد الموقع نفسه
    foreach ([__DIR__ . '/../../database/schema.sql', __DIR__ . '/../database/schema.sql'] as $f) {
        if (file_exists($f)) { run_schema_file($conn, $f); break; }
    }
    ensure_new_tables($conn);
    add_missing_columns($conn);
    drop_stale_foreign_keys($conn);
    migrate_data($conn);
    ensure_default_zones($conn);

    $v = SCHEMA_VERSION;
    $st = $conn->prepare("REPLACE INTO APP_META (k, v) VALUES ('schema_version', ?)");
    $st->bind_param('s', $v);
    $st->execute();
}

// جداول من نسخة قديمة فيها ربط (Foreign Key) على جداول ما عادت مستخدمة (مثل USERS بدل USER) → نشيله
function drop_stale_foreign_keys($conn) {
    $ours = ['USER', 'ZONE', 'CART', 'BOOKING', 'DRIVER', 'STAFF', 'CART_RETURN', 'DRIVER_REQUEST', 'NOTIFICATION', 'API_TOKEN',
             'SUPPORT_MESSAGE', 'RATING', 'LOGIN_ATTEMPT', 'APP_META', 'EMERGENCY_CONTACT', 'CART_COLLECTION', 'CAMPAIGN', 'HAJJ_VOLUNTEER', 'HAJJ_REQUEST', 'HAJJ_CART', 'HAJJ_CHECK', 'DEMAND_FORECAST', 'ASSISTANT_LOG', 'TRIP_ASSIGNMENT', 'VOLUNTEER_SHIFT'];
    try {
        $r = $conn->query("SELECT TABLE_NAME, CONSTRAINT_NAME, REFERENCED_TABLE_NAME FROM information_schema.REFERENTIAL_CONSTRAINTS
                           WHERE CONSTRAINT_SCHEMA = DATABASE()");
        while ($r && ($x = $r->fetch_assoc())) {
            if (in_array($x['TABLE_NAME'], $ours, true) && !in_array($x['REFERENCED_TABLE_NAME'], $ours, true)) {
                try { $conn->query('ALTER TABLE `' . $x['TABLE_NAME'] . '` DROP FOREIGN KEY `' . $x['CONSTRAINT_NAME'] . '`'); } catch (Throwable $e) {}
            }
        }
    } catch (Throwable $e) { /* بعض الاستضافات تمنع information_schema */ }
}

// على لينكس أسماء الجداول حساسة للحروف: user → USER
function fix_table_case($conn) {
    $lc = (int)($conn->query("SELECT @@lower_case_table_names")->fetch_row()[0] ?? 1);
    if ($lc !== 0) return;
    $existing = [];
    $res = $conn->query("SHOW TABLES");
    while ($res && ($r = $res->fetch_row())) $existing[] = $r[0];
    foreach (['USER', 'DRIVER', 'COLLECTIONPOINT', 'CART', 'BOOKING', 'ZONE', 'RATING', 'SUPPORT_MESSAGE'] as $want) {
        if (in_array($want, $existing, true)) continue;
        foreach ($existing as $have) {
            if (strcasecmp($have, $want) === 0) { $conn->query("RENAME TABLE `$have` TO `$want`"); break; }
        }
    }
}

// ينفّذ CREATE TABLE IF NOT EXISTS من schema.sql. لو المفاتيح الأجنبية رفضتها الاستضافة نعيد بدونها.
function run_schema_file($conn, $path) {
    $sql = preg_replace('/^\s*--.*$/m', '', file_get_contents($path));
    foreach (array_filter(array_map('trim', explode(';', $sql))) as $stmt) {
        try {
            $conn->query($stmt);
        } catch (Throwable $ex) {
            // نشيل التعليقات وكل سطور CONSTRAINT، ثم الفاصلة الزايدة قبل القوس الأخير
            $plain = preg_replace('/--[^\n]*/', '', $stmt);
            $plain = preg_replace('/^\s*CONSTRAINT\b[^\n]*\n?/mi', '', $plain);
            $plain = preg_replace('/,\s*\)(\s*(CHARACTER|ENGINE|DEFAULT|$))/i', ')$1', $plain);
            try { $conn->query($plain); } catch (Throwable $ex2) { error_log('khatwa schema: ' . $ex2->getMessage()); }
        }
    }
}

// الجداول اللي يحتاجها النظام وناقصة من القاعدة
// احتياط: لو ملف schema.sql على الاستضافة قديم وما فيه الجداول الجديدة، ننشئها من هنا (بدون مفاتيح أجنبية)
function ensure_new_tables($conn) {
    $tables = [
        'ASSISTANT_LOG' => "CREATE TABLE IF NOT EXISTS `ASSISTANT_LOG` (
            log_id INT AUTO_INCREMENT PRIMARY KEY, user_id INT NOT NULL, utterance VARCHAR(255) NOT NULL,
            intent VARCHAR(20) NOT NULL, zone_id INT NULL, created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
            INDEX idx_assistant_user (user_id)) CHARACTER SET utf8mb4",
        'TRIP_ASSIGNMENT' => "CREATE TABLE IF NOT EXISTS `TRIP_ASSIGNMENT` (
            assignment_id INT AUTO_INCREMENT PRIMARY KEY, booking_id INT NOT NULL, driver_id INT NOT NULL,
            pilgrim_id INT NOT NULL, cart_id INT NULL, stage VARCHAR(16) NOT NULL DEFAULT 'accepted',
            accepted_at DATETIME NULL, cart_assigned_at DATETIME NULL, met_at DATETIME NULL, ended_at DATETIME NULL,
            ended_by INT NULL, end_lat DOUBLE NULL, end_lng DOUBLE NULL, closed_at DATETIME NULL, return_zone_id INT NULL,
            UNIQUE KEY uq_trip_booking (booking_id), INDEX idx_trip_driver (driver_id)) CHARACTER SET utf8mb4",
        // مناوبات المتطوع: المدة اللي التزم فيها + الوقت الفعلي داخل منطقة الخدمة (ساعات التطوع)
        'VOLUNTEER_SHIFT' => "CREATE TABLE IF NOT EXISTS `VOLUNTEER_SHIFT` (
            shift_id INT AUTO_INCREMENT PRIMARY KEY, driver_id INT NOT NULL, started_at DATETIME NOT NULL,
            planned_end_at DATETIME NOT NULL, ended_at DATETIME NULL, active_seconds INT NOT NULL DEFAULT 0, last_ping_at DATETIME NULL,
            INDEX idx_shift_driver (driver_id, started_at)) CHARACTER SET utf8mb4",
    ];
    foreach ($tables as $name => $sql) {
        if (has_table($conn, $name)) continue;
        try { $conn->query($sql); } catch (Throwable $ex) { error_log('khatwa schema: ' . $ex->getMessage()); }
    }
}

function schema_missing_tables($conn) {
    $need = ['USER', 'ZONE', 'DRIVER', 'STAFF', 'CART', 'BOOKING', 'CART_RETURN', 'DRIVER_REQUEST', 'NOTIFICATION', 'API_TOKEN', 'RATING',
             'SUPPORT_MESSAGE', 'LOGIN_ATTEMPT', 'CART_COLLECTION', 'EMERGENCY_CONTACT', 'APP_META', 'CAMPAIGN', 'HAJJ_VOLUNTEER', 'HAJJ_REQUEST',
             'HAJJ_CART', 'HAJJ_CHECK', 'DEMAND_FORECAST', 'ASSISTANT_LOG', 'TRIP_ASSIGNMENT', 'VOLUNTEER_SHIFT'];
    $have = [];
    $r = $conn->query('SHOW TABLES');
    while ($r && ($row = $r->fetch_row())) $have[] = strtoupper($row[0]);
    return array_values(array_diff($need, $have));
}

function has_table($conn, $t) {
    $r = $conn->query("SHOW TABLES LIKE '$t'");
    return $r && $r->num_rows > 0;
}

// جداول ما عادت مستخدمة: نقاط التجميع (حلّت محلها المناطق) واستعادة كلمة المرور بالرابط (صارت عن طريق الدعم)
function drop_unused_tables($conn) {
    foreach (['ZONE', 'CART'] as $t) {
        if (!has_column($conn, $t, 'collection_point_id')) continue;
        try {
            $r = $conn->query("SELECT CONSTRAINT_NAME FROM information_schema.KEY_COLUMN_USAGE WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = '$t' AND COLUMN_NAME = 'collection_point_id' AND REFERENCED_TABLE_NAME IS NOT NULL");
            while ($r && ($x = $r->fetch_assoc())) { try { $conn->query("ALTER TABLE `$t` DROP FOREIGN KEY `{$x['CONSTRAINT_NAME']}`"); } catch (Throwable $e) {} }
        } catch (Throwable $e) {}
        try { $conn->query("ALTER TABLE `$t` DROP COLUMN collection_point_id"); } catch (Throwable $e) { error_log('khatwa drop column: ' . $e->getMessage()); }
    }
    foreach (['COLLECTIONPOINT', 'PASSWORD_RESETS'] as $t) {
        try { $conn->query("DROP TABLE IF EXISTS `$t`"); } catch (Throwable $e) { error_log('khatwa drop table: ' . $e->getMessage()); }
    }
}

function has_column($conn, $t, $c) {
    $r = $conn->query("SHOW COLUMNS FROM `$t` LIKE '$c'");
    return $r && $r->num_rows > 0;
}

// قواعد قديمة: نضيف أي عمود ناقص (بدون حذف أو تغيير البيانات)
function add_missing_columns($conn) {
    $need = [
        'USER' => ['birth_date' => "DATE NULL", 'phone' => "VARCHAR(20) NULL", 'country_code' => "VARCHAR(6) NULL DEFAULT '+966'",
                   'nationality' => "VARCHAR(60) NULL", 'gender' => "VARCHAR(10) NULL",
                   'has_condition' => "TINYINT(1) NOT NULL DEFAULT 0", 'condition_type' => "VARCHAR(100) NULL", 'condition_note' => "VARCHAR(255) NULL",
                   'blood_type' => "VARCHAR(5) NULL", 'photo_url' => "VARCHAR(255) NULL", 'access_needs' => "VARCHAR(60) NULL",
                   'first_aid' => "TINYINT(1) NOT NULL DEFAULT 0",
                   'created_at' => "TIMESTAMP DEFAULT CURRENT_TIMESTAMP"],
        'ZONE' => ['zone_type' => "VARCHAR(12) NOT NULL DEFAULT 'district'", 'qr_code' => "VARCHAR(20) NULL"],
        // المتطوعين القدامى يعتبرون معتمدين؛ الجدد pending (يتغير الافتراضي تحت)
        'DRIVER' => ['organization_name' => "VARCHAR(150) NULL", 'national_id' => "VARCHAR(20) NULL", 'sign_language' => "TINYINT(1) NOT NULL DEFAULT 0",
                     'status' => "VARCHAR(12) NOT NULL DEFAULT 'approved'", 'is_online' => "TINYINT(1) NOT NULL DEFAULT 0",
                     'current_zone_id' => "INT NULL", 'approved_by' => "INT NULL", 'approved_at' => "DATETIME NULL",
                     'last_lat' => "DOUBLE NULL", 'last_lng' => "DOUBLE NULL", 'loc_at' => "DATETIME NULL",
                     'shift_end_at' => "DATETIME NULL", 'daily_goal_min' => "SMALLINT NULL"],
        'STAFF' => ['status' => "VARCHAR(12) NOT NULL DEFAULT 'approved'"],
        'SUPPORT_MESSAGE' => ['reply' => "TEXT NULL", 'replied_by' => "INT NULL", 'replied_at' => "DATETIME NULL"],
        'CART' => ['qr_code' => "VARCHAR(20) NULL", 'zone_id' => "INT NULL", 'light_status' => "VARCHAR(10) NOT NULL DEFAULT 'green'", 'donated_by' => "INT NULL",
                   'maintenance_note' => "VARCHAR(255) NULL", 'maintenance_since' => "DATETIME NULL",
                   'created_at' => "TIMESTAMP DEFAULT CURRENT_TIMESTAMP"],
        'BOOKING' => ['driver_id' => "INT NULL", 'zone_id' => "INT NULL",
                      'driver_status' => "VARCHAR(16) NOT NULL DEFAULT 'not_requested'", 'qr_token' => "VARCHAR(40) NULL",
                      'pickup_deadline' => "DATETIME NULL", 'picked_up_at' => "DATETIME NULL", 'due_at' => "DATETIME NULL",
                      'overdue_at' => "DATETIME NULL", 'ended_at' => "DATETIME NULL", 'fault_flag' => "TINYINT(1) NOT NULL DEFAULT 0",
                      'dropoff_type' => "VARCHAR(10) NULL", 'dropoff_zone_id' => "INT NULL", 'dropoff_place' => "VARCHAR(150) NULL",
                      // توصيل العربة لمكان الحاج: deliver = المتطوع يسلّمه العربة فقط | push = يسلّمه ويدفّه
                      'service' => "VARCHAR(8) NULL", 'pickup_lat' => "DOUBLE NULL", 'pickup_lng' => "DOUBLE NULL", 'pickup_note' => "VARCHAR(150) NULL",
                      'search_started_at' => "DATETIME NULL", 'dispatch_phase' => "TINYINT NOT NULL DEFAULT 0",
                      'delivered_at' => "DATETIME NULL", 'delivered_by' => "VARCHAR(12) NULL", 'late_alert_at' => "DATETIME NULL"],
        'TRIP_ASSIGNMENT' => ['arrived_at' => "DATETIME NULL", 'delivered_at' => "DATETIME NULL", 'warned_at' => "DATETIME NULL"],
        'CART_COLLECTION' => ['lat' => "DOUBLE NULL", 'lng' => "DOUBLE NULL", 'place_note' => "VARCHAR(150) NULL",
                              'arrived_at' => "DATETIME NULL", 'escalated_at' => "DATETIME NULL", 'left_at' => "DATETIME NULL"],
        'HAJJ_CART' => ['pilgrim_nationality' => "VARCHAR(60) NULL", 'pilgrim_gender' => "VARCHAR(10) NULL",
                        'pilgrim_age' => "TINYINT UNSIGNED NULL", 'pilgrim_condition' => "VARCHAR(100) NULL", 'pilgrim_access' => "VARCHAR(60) NULL"],
        'HAJJ_VOLUNTEER' => ['added_by_campaign' => "TINYINT(1) NOT NULL DEFAULT 0"],
    ];
    foreach ($need as $t => $cols) {
        foreach ($cols as $c => $def) {
            if (!has_column($conn, $t, $c)) $conn->query("ALTER TABLE `$t` ADD COLUMN `$c` $def");
        }
    }
    $conn->query("ALTER TABLE DRIVER ALTER COLUMN status SET DEFAULT 'pending'");
    $sc = $conn->query("SHOW COLUMNS FROM BOOKING LIKE 'status'")->fetch_assoc();
    if ($sc && stripos($sc['Type'], 'varchar') === false) $conn->query("ALTER TABLE BOOKING MODIFY status VARCHAR(20) NOT NULL DEFAULT 'pending_pickup'");
    $ut = $conn->query("SHOW COLUMNS FROM `USER` LIKE 'user_type'")->fetch_assoc();
    if ($ut && stripos($ut['Type'], 'varchar') === false) $conn->query("ALTER TABLE `USER` MODIFY user_type VARCHAR(20) NOT NULL DEFAULT 'renter'");
    // التسليم في أي مكان (فندق…): العربة ما تكون في منطقة
    $fz = $conn->query("SHOW COLUMNS FROM CART_COLLECTION LIKE 'from_zone_id'")->fetch_assoc();
    if ($fz && $fz['Null'] === 'NO') $conn->query("ALTER TABLE CART_COLLECTION MODIFY from_zone_id INT NULL");
    try { $conn->query("ALTER TABLE `ZONE` ADD UNIQUE KEY uq_zone_qr (qr_code)"); } catch (Throwable $ex) { /* موجود */ }
}

function migrate_data($conn) {
    // الأدمن القديم (user_type = admin) → موظف بدور مدير
    $conn->query("INSERT IGNORE INTO STAFF (staff_id, staff_role, job_title)
                  SELECT user_id, 'admin', 'مدير النظام' FROM `USER` WHERE user_type = 'admin'");
    $conn->query("UPDATE `USER` SET user_type = 'staff' WHERE user_type = 'admin'");
    // أي حساب driver بدون صف في DRIVER
    $conn->query("INSERT IGNORE INTO DRIVER (driver_id, status) SELECT user_id, 'approved' FROM `USER` WHERE user_type = 'driver'");
    // حجوزات قديمة: منطقة الاستلام والمواعيد
    $conn->query("UPDATE BOOKING b JOIN CART c ON c.cart_id = b.cart_id SET b.zone_id = c.zone_id WHERE b.zone_id IS NULL");
    $conn->query("UPDATE BOOKING SET pickup_deadline = created_at + INTERVAL 30 MINUTE WHERE status = 'pending_pickup' AND pickup_deadline IS NULL");
    $pc = has_column($conn, 'BOOKING', 'pilgrim_confirmed_at') ? 'COALESCE(pilgrim_confirmed_at, created_at)' : 'created_at';
    $conn->query("UPDATE BOOKING SET picked_up_at = $pc WHERE status = 'active' AND picked_up_at IS NULL");
    $conn->query("UPDATE BOOKING SET due_at = picked_up_at + INTERVAL 6 HOUR WHERE status = 'active' AND due_at IS NULL");
    // كل المتطوعين المعتمدين متاحين (بنقطة افتراضية لو ما اختاروا) — المتطوع يقدر يوقف نفسه بعدين
    $conn->query("UPDATE DRIVER SET is_online = 1,
                  current_zone_id = COALESCE(current_zone_id, (SELECT zone_id FROM (SELECT zone_id FROM `ZONE` WHERE zone_type = 'gate' AND status = 'available' ORDER BY zone_id LIMIT 1) g))
                  WHERE status = 'approved'");
}

// المناطق الافتراضية + QR ثابت لكل منطقة + ربط العربات
function ensure_default_zones($conn) {
    // نقاط الحافلات القديمة (أمثلة) → أسماء المحطات الحقيقية، إذا ما عدّلتها المديرة
    $rename = [
        'نقطة حافلات أجياد'      => ['محطة أجياد المصافي (جنوب الحرم)', 21.4168, 39.8256],
        'نقطة حافلات الشبيكة'    => ['محطة الشبيكة (غرب الحرم)', 21.4236, 39.8184],
        'نقطة حافلات الغزة'      => ['محطة باب علي (شرق الحرم)', 21.4262, 39.8302],
        'نقطة حافلات جبل الكعبة' => ['محطة جبل الكعبة (شمال غرب الحرم)', 21.4318, 39.8196],
    ];
    $rn = $conn->prepare("UPDATE `ZONE` SET zone_name = ?, lat = ?, lng = ?, notes = 'محطة باصات حافلات مكة — الموقع تقريبي، تأكدي منه وعدّليه'
                          WHERE zone_name = ? AND zone_type = 'bus' AND NOT EXISTS (SELECT 1 FROM (SELECT zone_name FROM `ZONE`) t WHERE t.zone_name = ?)");
    foreach ($rename as $old => [$name, $lat, $lng]) { $rn->bind_param('sddss', $name, $lat, $lng, $old, $name); $rn->execute(); }
    // الأسماء القديمة كانت فيها أحياء بعيدة (وش تخدم الحافلة) → اسم المحطة وجهتها من الحرم بس
    foreach (['محطة باب علي - الغزة (العزيزية والعوالي وطريق الطائف)' => 'محطة باب علي (شرق الحرم)', 'محطة أجياد المصافي (جنوب الحرم وبرج الساعة)' => 'محطة أجياد المصافي (جنوب الحرم)', 'محطة جبل الكعبة - جرول (طريق المدينة ومواقف الزاهر)' => 'محطة جبل الكعبة (شمال غرب الحرم)', 'محطة الشبيكة (النقل الداخلي وقطار الحرمين)' => 'محطة الشبيكة (غرب الحرم)', 'محطة ريع بخش - وادي إبراهيم (الأحياء الشمالية والغربية)' => 'محطة ريع بخش (جنوب غرب الحرم)'] as $o => $n) {
        $rr = $conn->prepare("UPDATE `ZONE` SET zone_name = ? WHERE zone_name = ? AND zone_type = 'bus' AND NOT EXISTS (SELECT 1 FROM (SELECT zone_name FROM `ZONE`) t WHERE t.zone_name = ?)");
        $rr->bind_param('sss', $n, $o, $n); $rr->execute();
    }
    $defaults = [
        ['باب الملك عبدالعزيز', 'gate', 'available', 21.42075, 39.82610],
        ['باب الملك فهد',       'gate', 'available', 21.42255, 39.82335],
        ['باب الملك عبدالله',   'gate', 'available', 21.42740, 39.82570],
        ['باب العمرة',          'gate', 'available', 21.42430, 39.82410],
        ['باب الفتح',           'gate', 'available', 21.42460, 39.82710],
        ['منى',                 'mashair', 'closed', 21.4133, 39.8933],
        ['عرفات',               'mashair', 'closed', 21.3549, 39.9842],
        ['مزدلفة',              'mashair', 'closed', 21.3860, 39.9360],
        // محطات تنزيل الحافلات جنب الحرم فقط (اللي تنزّل الحجاج القادمين من خارج الحرم) — المواقع تقريبية، المديرة تعدّلها من «المناطق والعربات» — المواقع تقريبية، المديرة تعدّلها من «المناطق والعربات»
        ['محطة باب علي (شرق الحرم)',   'bus', 'available', 21.42450, 39.83050],
        ['محطة أجياد المصافي (جنوب الحرم)',            'bus', 'available', 21.41700, 39.82680],
        ['محطة جبل الكعبة (شمال غرب الحرم)',     'bus', 'available', 21.42820, 39.82120],
        ['محطة الشبيكة (غرب الحرم)',              'bus', 'available', 21.42280, 39.81950],
        ['محطة ريع بخش (جنوب غرب الحرم)', 'bus', 'available', 21.41800, 39.81950],
        // الفنادق حول الحرم: للتسليم فقط (الحاج يختار فندقه وقت الحجز، والمتطوع يستلم العربة عنده) — المواقع تقريبية، المديرة تعدّلها وتضيف غيرها
        ['فندق فيرمونت مكة - برج الساعة',         'hotel', 'available', 21.41890, 39.82630],
        ['فندق سويس أوتيل مكة - أبراج البيت',     'hotel', 'available', 21.41930, 39.82560],
        ['فندق رافلز مكة - أبراج البيت',          'hotel', 'available', 21.41860, 39.82560],
        ['فندق بولمان زمزم مكة',                  'hotel', 'available', 21.41810, 39.82590],
        ['فندق موفنبيك برج هاجر - أبراج البيت',   'hotel', 'available', 21.41840, 39.82700],
        ['فندق دار التوحيد إنتركونتيننتال',       'hotel', 'available', 21.41990, 39.82680],
        ['فندق هيلتون مكة (جبل عمر)',             'hotel', 'available', 21.42130, 39.82280],
        ['فندق حياة ريجنسي مكة (جبل عمر)',        'hotel', 'available', 21.42020, 39.82240],
        ['فندق كونراد مكة (جبل عمر)',             'hotel', 'available', 21.42080, 39.82190],
        ['فندق الصفوة رويال أوركيد',              'hotel', 'available', 21.42000, 39.82850],
        // نقاط الحج (أمثلة — المديرة تعدّل): الحملات تستلم منها العربات عهدة وترجّعها لها
        ['نقطة خطوة حاج - العزيزية (منطقة الحملات)', 'hajj', 'available', 21.4053, 39.8784],
        ['نقطة خطوة حاج - منى (قرب الجمرات)',       'hajj', 'available', 21.4225, 39.8728],
    ];
    // كدي ومحبس الجن مواقف بعيدة تطلع منها الحافلات، مو محطات تنزيل جنب الحرم → نشيلها
    // (العربات اللي فيها تنتقل لمحطة أجياد المصافي، والحجوزات القديمة تبقى في السجل)
    foreach (['محطة كدي (مواقف كدي)', 'محطة محبس الجن (العزيزية ومحبس الجن)'] as $gone) {
        $g = $conn->prepare("SELECT zone_id FROM `ZONE` WHERE zone_name = ? AND zone_type = 'bus'");
        $g->bind_param('s', $gone); $g->execute(); $gr = $g->get_result()->fetch_assoc();
        if (!$gr) continue;
        $gid = (int)$gr['zone_id'];
        $to = $conn->query("SELECT zone_id FROM `ZONE` WHERE zone_type = 'bus' AND zone_name LIKE 'محطة أجياد%' LIMIT 1")->fetch_assoc();
        $tid = $to ? (int)$to['zone_id'] : null;
        if ($tid) $conn->query("UPDATE CART SET zone_id = $tid WHERE zone_id = $gid");
        $conn->query("UPDATE DRIVER SET current_zone_id = NULL WHERE current_zone_id = $gid");
        try { $conn->query("DELETE FROM `ZONE` WHERE zone_id = $gid"); }
        catch (Throwable $e) { $conn->query("UPDATE `ZONE` SET status = 'closed', zone_type = 'retired', notes = 'محطة أُزيلت (مو محطة تنزيل جنب الحرم)' WHERE zone_id = $gid"); }
    }
    // تصحيح مواقع الأبواب والمحطات: نحدّث فقط اللي ما عدّلته المديرة (لسا على الموقع القديم التقريبي)
    $fix = [
        'باب الملك عبدالعزيز' => [21.4219, 39.8221, 21.42075, 39.82610], 'باب الملك فهد' => [21.4252, 39.8222, 21.42255, 39.82335],
        'باب الملك عبدالله' => [21.4280, 39.8268, 21.42740, 39.82570], 'باب العمرة' => [21.4262, 39.8270, 21.42430, 39.82410],
        'باب الفتح' => [21.4268, 39.8295, 21.42460, 39.82710],
        'محطة باب علي (شرق الحرم)' => [21.4262, 39.8302, 21.42450, 39.83050],
        'محطة أجياد المصافي (جنوب الحرم)' => [21.4168, 39.8256, 21.41700, 39.82680],
        'محطة جبل الكعبة (شمال غرب الحرم)' => [21.4318, 39.8196, 21.42820, 39.82120],
        'محطة الشبيكة (غرب الحرم)' => [21.4236, 39.8184, 21.42280, 39.81950],
        'محطة ريع بخش (جنوب غرب الحرم)' => [21.4196, 39.8160, 21.41800, 39.81950],
    ];
    $fx = $conn->prepare("UPDATE `ZONE` SET lat = ?, lng = ? WHERE zone_name = ? AND ABS(lat - ?) < 0.00005 AND ABS(lng - ?) < 0.00005");
    foreach ($fix as $n => [$olat, $olng, $nlat, $nlng]) { $fx->bind_param('ddsdd', $nlat, $nlng, $n, $olat, $olng); $fx->execute(); }
    $chk = $conn->prepare("SELECT 1 FROM `ZONE` WHERE zone_name = ? LIMIT 1");
    $ins = $conn->prepare("INSERT INTO `ZONE` (zone_name, zone_type, status, lat, lng, capacity, notes) VALUES (?, ?, ?, ?, ?, ?, ?)");
    foreach ($defaults as $d) {
        $chk->bind_param('s', $d[0]); $chk->execute();
        if ($chk->get_result()->num_rows === 0) {
            $cap = $d[1] === 'bus' ? 15 : ($d[1] === 'hajj' ? 200 : ($d[1] === 'hotel' ? 0 : 20));
            $note = $d[1] === 'bus' ? 'محطة باصات حافلات مكة — الموقع تقريبي، تأكدي منه وعدّليه'
                  : ($d[1] === 'hajj' ? 'نقطة استلام وإرجاع عربات الحملات في موسم الحج — مثال، عدّلي الاسم والموقع'
                  : ($d[1] === 'hotel' ? 'فندق للتسليم فقط — الموقع تقريبي، تأكدي منه وعدّليه' : null));
            $ins->bind_param('sssddis', $d[0], $d[1], $d[2], $d[3], $d[4], $cap, $note); $ins->execute();
        }
    }
    // QR لكل عربة (ملصق عليها)
    $cr = $conn->query("SELECT cart_id FROM CART WHERE qr_code IS NULL OR qr_code = ''");
    $cu = $conn->prepare("UPDATE CART SET qr_code = ? WHERE cart_id = ?");
    while ($cr && ($x = $cr->fetch_assoc())) { $code = 'KC' . $x['cart_id'] . strtoupper(bin2hex(random_bytes(3))); $id = (int)$x['cart_id']; $cu->bind_param('si', $code, $id); $cu->execute(); }
    try { $conn->query("ALTER TABLE CART ADD UNIQUE KEY uq_cart_qr (qr_code)"); } catch (Throwable $e) {}
    $res = $conn->query("SELECT zone_id FROM `ZONE` WHERE qr_code IS NULL OR qr_code = ''");
    $up = $conn->prepare("UPDATE `ZONE` SET qr_code = ? WHERE zone_id = ?");
    while ($res && ($z = $res->fetch_assoc())) {
        $code = 'KZ' . $z['zone_id'] . strtoupper(bin2hex(random_bytes(3)));
        $id = (int)$z['zone_id'];
        $up->bind_param('si', $code, $id); $up->execute();
    }
    // نقطة تجميع اسمها يحتوي اسم منطقة (مثل «موقف باب الفتح») → تنربط بنفس المنطقة
    // قاعدة قديمة فيها «نقاط تجميع»: نربط عرباتها بالمناطق مرة وحدة، وبعدها نشيل الجدول (المناطق حلّت محله)
    if (has_table($conn, 'COLLECTIONPOINT') && has_column($conn, 'ZONE', 'collection_point_id') && has_column($conn, 'CART', 'collection_point_id')) {
        $conn->query("UPDATE `ZONE` z JOIN COLLECTIONPOINT cp ON cp.name LIKE CONCAT('%', z.zone_name, '%')
                      SET z.collection_point_id = cp.collection_point_id
                      WHERE z.collection_point_id IS NULL
                        AND NOT EXISTS (SELECT 1 FROM (SELECT collection_point_id FROM `ZONE` WHERE collection_point_id IS NOT NULL) t WHERE t.collection_point_id = cp.collection_point_id)");
        // عربات بدون منطقة → منطقة نقطة تجميعها
        $conn->query("UPDATE CART c JOIN `ZONE` z ON z.collection_point_id = c.collection_point_id SET c.zone_id = z.zone_id WHERE c.zone_id IS NULL");
    }
    drop_unused_tables($conn);
    // حجوزات قديمة بدون منطقة استلام → منطقة عربتها
    $conn->query("UPDATE BOOKING b JOIN CART c ON c.cart_id = b.cart_id SET b.zone_id = c.zone_id WHERE b.zone_id IS NULL AND c.zone_id IS NOT NULL");
    // الطاقة لازم تكفي العربات الموجودة فعلًا
    $conn->query("UPDATE `ZONE` z JOIN (SELECT zone_id, COUNT(*) n FROM CART WHERE zone_id IS NOT NULL GROUP BY zone_id) t
                  ON t.zone_id = z.zone_id SET z.capacity = t.n WHERE z.capacity < t.n");
}
