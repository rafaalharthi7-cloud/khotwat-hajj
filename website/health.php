<?php
// =====================================================================
// health.php — فحص الموقع: يبيّن وش الناقص لو طلع خطأ (بدون كشف كلمات المرور)
// =====================================================================
require_once __DIR__ . '/includes/errors.php';
require_once __DIR__ . '/includes/db_connect_helpers.php';

$checks = [];
$add = function ($ok, $title, $detail = '') use (&$checks) { $checks[] = [$ok, $title, $detail]; };

$add(version_compare(PHP_VERSION, '7.4', '>='), 'نسخة PHP', PHP_VERSION);
foreach (['mysqli', 'mbstring', 'json', 'session'] as $ext) $add(extension_loaded($ext), 'إضافة PHP: ' . $ext);
foreach (['includes/core.php', 'includes/schema.php', 'includes/functions.php', 'includes/header.php', 'includes/footer.php', 'assets/css/style.css', 'assets/images/logo.png'] as $f) {
    $add(is_file(__DIR__ . '/' . $f), 'ملف ' . $f);
}
$schemaFile = null;
foreach ([__DIR__ . '/../database/schema.sql', __DIR__ . '/database/schema.sql'] as $f) if (is_file($f)) $schemaFile = $f;
$add((bool)$schemaFile, 'ملف قاعدة البيانات database/schema.sql', $schemaFile ? '' : 'ارفعي مجلد database بجانب مجلد website');
$add(is_writable(__DIR__ . '/config'), 'مجلد config قابل للكتابة', 'لحفظ إعدادات الاتصال وسجل الأخطاء');
// ربط التطبيق: التطبيق يكلّم مجلد api اللي جنب website، ويستخدم نفس قاعدة البيانات ونفس الاتصال
$apiDir = is_dir(__DIR__ . '/../api') ? __DIR__ . '/../api' : null;
$add($apiDir && is_file($apiDir . '/config.php') && is_file($apiDir . '/auth_login.php'), 'ملفات التطبيق (مجلد api)', $apiDir ? 'التطبيق يتصل على: ' . ((isset($_SERVER['HTTP_HOST']) ? (((!empty($_SERVER['HTTPS']) && $_SERVER['HTTPS'] !== 'off') ? 'https://' : 'http://') . $_SERVER['HTTP_HOST'] . rtrim(dirname(dirname($_SERVER['SCRIPT_NAME'])), '/')) : '') . '/api/') : 'ارفعي مجلد api بجانب مجلد website');

$conn = null; $source = '—';
$s = kh_db_settings();
try {
    if ($s) { $conn = kh_db_open($s); $source = is_file(__DIR__ . '/config/db.local.php') ? 'config/db.local.php' : 'متغيرات البيئة KH_DB'; }
    elseif (kh_legacy_db_file()) {
        $lg = kh_legacy_db_parse(kh_legacy_db_file());
        if ($lg) { $conn = kh_db_open($lg); $source = 'config/db.php'; }
        else $add(false, 'ملف config/db.php', 'ما قدرنا نقرأ الهوست واليوزر والباس منه. افتحي install.php واكتبيها من جديد.');
    }
} catch (Throwable $ex) { $add(false, 'الاتصال بقاعدة البيانات', $ex->getMessage()); $conn = null; }
if ($conn instanceof mysqli) {
    $add(true, 'الاتصال بقاعدة البيانات', 'من ' . $source);
    // محاولة مباشرة لإنشاء الجدولين الجداد، ونعرض سبب الفشل لو صار
    $newTables = [
        'ASSISTANT_LOG' => "CREATE TABLE IF NOT EXISTS `ASSISTANT_LOG` (log_id INT AUTO_INCREMENT PRIMARY KEY, user_id INT NOT NULL, utterance VARCHAR(255) NOT NULL, intent VARCHAR(20) NOT NULL, zone_id INT NULL, created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, INDEX idx_assistant_user (user_id)) CHARACTER SET utf8mb4",
        'TRIP_ASSIGNMENT' => "CREATE TABLE IF NOT EXISTS `TRIP_ASSIGNMENT` (assignment_id INT AUTO_INCREMENT PRIMARY KEY, booking_id INT NOT NULL, driver_id INT NOT NULL, pilgrim_id INT NOT NULL, cart_id INT NULL, stage VARCHAR(16) NOT NULL DEFAULT 'accepted', accepted_at DATETIME NULL, cart_assigned_at DATETIME NULL, met_at DATETIME NULL, ended_at DATETIME NULL, ended_by INT NULL, end_lat DOUBLE NULL, end_lng DOUBLE NULL, closed_at DATETIME NULL, return_zone_id INT NULL, UNIQUE KEY uq_trip_booking (booking_id), INDEX idx_trip_driver (driver_id)) CHARACTER SET utf8mb4",
    ];
    foreach ($newTables as $tn => $sql) {
        try { $ex0 = $conn->query("SHOW TABLES LIKE '$tn'"); if ($ex0 && $ex0->num_rows) continue; } catch (Throwable $ex) {}
        try { $ok = $conn->query($sql); $add((bool)$ok, 'إنشاء جدول ' . $tn, $ok ? 'انخلق الحين ✓' : $conn->error); }
        catch (Throwable $ex) { $add(false, 'إنشاء جدول ' . $tn, $ex->getMessage()); }
    }
    $tables = [];
    $r = $conn->query('SHOW TABLES');
    while ($r && ($row = $r->fetch_row())) $tables[] = $row[0];
    // الجداول الـ 24 (نفس database/schema.sql والـ ERD)
    $need = ['USER', 'ZONE', 'DRIVER', 'STAFF', 'CART', 'BOOKING', 'CART_RETURN', 'DRIVER_REQUEST', 'NOTIFICATION', 'API_TOKEN', 'RATING',
             'SUPPORT_MESSAGE', 'LOGIN_ATTEMPT', 'CART_COLLECTION', 'EMERGENCY_CONTACT', 'APP_META', 'CAMPAIGN', 'HAJJ_VOLUNTEER', 'HAJJ_REQUEST', 'HAJJ_CART', 'HAJJ_CHECK',
             'DEMAND_FORECAST', 'ASSISTANT_LOG', 'TRIP_ASSIGNMENT'];
    $missing = array_values(array_diff($need, $tables));
    $add(!$missing, 'جداول قاعدة البيانات (' . (count($need) - count($missing)) . ' من ' . count($need) . ')', $missing ? 'ناقص: ' . implode('، ', $missing) . ' — تتسوّى تلقائيًا أول ما تفتحين أي صفحة' : '');
    $extra = array_values(array_intersect(['COLLECTIONPOINT', 'PASSWORD_RESETS'], $tables));
    $add(!$extra, 'ما فيه جداول زايدة', $extra ? 'موجود: ' . implode('، ', $extra) . ' — تنشال تلقائيًا أول ما تفتحين أي صفحة' : '');
    // جداول من نسخة قديمة للمشروع (أسماء بالجمع) ما يستخدمها النظام الحالي — تنحذف يدويًا بعد أخذ نسخة احتياطية
    $old = array_values(array_diff($tables, $need, ['COLLECTIONPOINT', 'PASSWORD_RESETS']));
    $add(!$old, 'جداول قديمة ما يستخدمها النظام', $old ? count($old) . ' جدول: ' . implode('، ', $old) . ' — خذي نسخة (Export) واحذفيها من phpMyAdmin' : '');
    $v = null; try { $v = $conn->query("SELECT v FROM APP_META WHERE k='schema_version'")->fetch_row()[0] ?? null; } catch (Throwable $ex) {}
    $want = preg_match("/SCHEMA_VERSION = '([^']+)'/", (string)@file_get_contents(__DIR__ . '/includes/schema.php'), $m) ? $m[1] : null;
    $add($v !== null && $v === $want, 'نسخة قاعدة البيانات', ($v ?: 'لم تُحدّث بعد') . ($want && $v !== $want ? ' — المطلوب ' . $want . '، افتحي الصفحة الرئيسية مرة وارجعي هنا' : ''));
    try { $carts = (int)$conn->query("SELECT COUNT(*) FROM CART")->fetch_row()[0]; $zones = (int)$conn->query("SELECT COUNT(*) FROM `ZONE` WHERE status <> 'closed'")->fetch_row()[0]; $add($carts > 0 && $zones > 0, 'العربات والمناطق', "$carts عربة · $zones منطقة مفتوحة"); } catch (Throwable $ex) {}
    try { $n = (int)$conn->query("SELECT COUNT(*) FROM STAFF WHERE staff_role='admin'")->fetch_row()[0]; $add($n > 0, 'حساب مدير النظام', $n > 0 ? "$n مدير" : 'سوّي حساب من register.php?type=staff'); } catch (Throwable $ex) {}
} elseif (!$s && !kh_legacy_db_file()) {
    $add(false, 'إعدادات الاتصال', 'افتحي install.php واكتبي الهوست واليوزر والباس');
}

$log = __DIR__ . '/config/errors.log';
$last = is_file($log) ? array_slice(file($log, FILE_IGNORE_NEW_LINES), -5) : [];
// نخفي أي مسار كامل للسيرفر
$last = array_map(function ($l) { return preg_replace('#/[^ :]*/#', '…/', $l); }, $last);
?><!DOCTYPE html><html lang="ar" dir="rtl"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>فحص الموقع</title>
<style>body{font-family:Tahoma,sans-serif;background:#F3EDE3;color:#292A27;margin:0;padding:24px 16px}.box{max-width:640px;margin:0 auto}
.r{display:flex;gap:10px;align-items:flex-start;background:#FAF7F1;border:1px solid #D9CFC1;border-radius:12px;padding:10px 14px;margin-bottom:6px}.r b{flex:1}.r small{display:block;color:#655D54;font-weight:normal}
.y{color:#3F4935}.n{color:#B5483D}pre{direction:ltr;text-align:left;background:#fff;border:1px solid #D9CFC1;padding:12px;border-radius:12px;white-space:pre-wrap;font-size:12px}</style></head>
<body><div class="box"><h1>فحص موقع خطوة حاج</h1>
<?php foreach ($checks as [$ok, $t, $d]): ?><div class="r"><span class="<?php echo $ok ? 'y' : 'n'; ?>"><?php echo $ok ? '✔' : '✖'; ?></span><b><?php echo htmlspecialchars($t); ?><?php if ($d): ?><small><?php echo htmlspecialchars($d); ?></small><?php endif; ?></b></div><?php endforeach; ?>
<h3>آخر الأخطاء</h3><?php echo $last ? '<pre>' . htmlspecialchars(implode("\n", $last)) . '</pre>' : '<p>ما فيه أخطاء مسجّلة ✓</p>'; ?>
<p><a href="index.php" style="color:#A87552">الرجوع للموقع</a></p></div></body></html>
