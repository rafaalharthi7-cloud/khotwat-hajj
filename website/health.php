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

$conn = null; $source = '—';
$s = kh_db_settings();
try {
    if ($s) { $conn = kh_db_open($s); $source = 'config/db.local.php'; }
    elseif (kh_legacy_db_file()) {
        $lg = kh_legacy_db_parse(kh_legacy_db_file());
        if ($lg) { $conn = kh_db_open($lg); $source = 'config/db.php'; }
        else $add(false, 'ملف config/db.php', 'ما قدرنا نقرأ الهوست واليوزر والباس منه. افتحي install.php واكتبيها من جديد.');
    }
} catch (Throwable $ex) { $add(false, 'الاتصال بقاعدة البيانات', $ex->getMessage()); $conn = null; }
if ($conn instanceof mysqli) {
    $add(true, 'الاتصال بقاعدة البيانات', 'من ' . $source);
    $tables = [];
    $r = $conn->query('SHOW TABLES');
    while ($r && ($row = $r->fetch_row())) $tables[] = $row[0];
    foreach (['USER', 'ZONE', 'CART', 'BOOKING', 'DRIVER', 'STAFF', 'CART_RETURN', 'DRIVER_REQUEST', 'NOTIFICATION', 'API_TOKEN', 'SUPPORT_MESSAGE'] as $t) {
        $add(in_array($t, $tables, true), 'جدول ' . $t, in_array($t, $tables, true) ? '' : 'يتسوّى تلقائيًا أول ما تفتحين أي صفحة');
    }
    $v = null; try { $v = $conn->query("SELECT v FROM APP_META WHERE k='schema_version'")->fetch_row()[0] ?? null; } catch (Throwable $ex) {}
    $add($v !== null, 'نسخة قاعدة البيانات', $v ?: 'لم تُحدّث بعد');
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
