<?php
// ===========================================================
// migrate_zones.php — يجهّز قاعدة البيانات لنظام المناطق:
//   جدول جديد ZONE (المنطقة، الطاقة الاستيعابية، الحالة، حالة المنطقة)
//   CART: أعمدة جديدة zone_id (يربط المنطقة) + maintenance_note + maintenance_since
//   ينشئ منطقة لكل نقطة تجميع موجودة ويربط العربات بها
// افتحيه مرة وحدة بالمتصفح — آمن يتكرر. احذفيه قبل التسليم النهائي.
// ===========================================================
require_once 'config/db.php';
require_once 'includes/functions.php';
$log = []; $ok = true;
try {
    ensure_zones($conn, true);
    $z = $conn->query("SELECT COUNT(*) FROM `ZONE`")->fetch_row()[0];
    $linked = $conn->query("SELECT COUNT(*) FROM CART WHERE zone_id IS NOT NULL")->fetch_row()[0];
    $unlinked = $conn->query("SELECT COUNT(*) FROM CART WHERE zone_id IS NULL")->fetch_row()[0];
    // اختياري: ?demo=1 يوفّر في كل منطقة 4 عربات متاحة على الأقل + عربة تحت الصيانة (للتجربة فقط)
    if (($_GET['demo'] ?? '') === '1') {
        foreach (zone_overview($conn, false) as $zz) {
            foreach (seed_demo_carts($conn, (int)$zz['zone_id']) as $n) $log[] = $zz['zone_name'] . ': ' . $n;
        }
    }
    $log[] = "جدول ZONE جاهز — عدد المناطق: {$z}.";
    foreach (zone_overview($conn, false) as $zz) {
        $log[] = "• {$zz['zone_name']} — عربات: {$zz['carts_total']} (متاحة {$zz['carts_available']}) — " . ($zz['block_reason'] ?: 'متاحة للحجز');
    }
    $log[] = "عربات مربوطة بمناطق: {$linked}" . ($unlinked > 0 ? " — وعربات بدون منطقة: {$unlinked} (حدّدي لها zone_id من phpMyAdmin)." : ".");
} catch (Throwable $ex) { $ok = false; $log[] = 'خطأ: ' . $ex->getMessage(); }
require_once 'includes/header.php';
?>
<h2 class="section-title"><i class="fa-solid fa-screwdriver-wrench"></i> نتيجة تحديث قاعدة البيانات (المناطق)</h2>
<div class="form-card" style="max-width:640px;margin:0 auto;">
    <?php foreach ($log as $line): echo show_alert(e($line), $ok ? 'success' : 'error'); endforeach; ?>
    <p style="margin-top:14px;"><a href="carts.php" class="btn btn-primary">شوفي المناطق</a></p>
    <p style="margin-top:14px;color:var(--red);font-size:.85rem;"><i class="fa-solid fa-triangle-exclamation"></i> احذفي migrate_zones.php قبل التسليم النهائي.</p>
</div>
<?php require_once 'includes/footer.php'; ?>
