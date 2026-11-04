<?php
require_once 'config/db.php';
require_once 'includes/functions.php';
ensure_zones($conn);

if (isset($_GET['zone'])) {
    $zid = (int)$_GET['zone'];
    $zone = null;
    foreach (zone_overview($conn, true) as $z) {
        if ((int)$z['zone_id'] === $zid) { $zone = $z; break; }
    }
    if ($zone) {
        $_SESSION['booking_zone'] = $zid;
        unset($_SESSION['booking_qty']);
        // مباشرة لإتمام الحجز (النظام يختار العربة)، أو لتسجيل الدخول أول
        header("Location: " . (is_logged_in() ? "checkout.php" : "login.php?portal=users"));
        exit;
    }
    $_SESSION['booking_error'] = 'هذه المنطقة غير متاحة للحجز حاليًا.';
    header("Location: carts.php");
    exit;
}

$err = $_SESSION['booking_error'] ?? '';
unset($_SESSION['booking_error']);
$zone = null;
if (!empty($_SESSION['booking_zone'])) {
    foreach (zone_overview($conn, true) as $z) {
        if ((int)$z['zone_id'] === (int)$_SESSION['booking_zone']) { $zone = $z; break; }
    }
}
if (!$zone) {
    unset($_SESSION['booking_zone']);
    header("Location: carts.php");
    exit;
}

require_once 'includes/header.php';
?>
<h2 class="section-title"><i class="fa-solid fa-wheelchair-move"></i> تأكيد منطقة الحجز</h2>
<?php if ($err) echo show_alert(e($err), 'error'); ?>
<div class="form-card" style="max-width:560px;margin:0 auto;text-align:center;">
    <div style="font-size:42px;color:var(--primary);margin-bottom:12px;"><i class="fa-solid fa-location-dot"></i></div>
    <h3 style="margin-bottom:8px;">المنطقة المحددة</h3>
    <p style="font-size:1.2rem;font-weight:bold;margin-bottom:18px;"><?php echo e($zone['zone_name']); ?></p>
    <div style="background:var(--primary-light);padding:16px;border-radius:10px;margin-bottom:20px;">
        <i class="fa-solid fa-wand-magic-sparkles"></i>
        <strong>لا تحتاج إلى اختيار العربة</strong>
        <p style="font-size:.9rem;margin-top:8px;color:var(--muted);">
            سيختار النظام تلقائيًا عربة متاحة وسليمة من هذه المنطقة عند تأكيد الحجز.
        </p>
    </div>
    <div style="display:flex;gap:10px;justify-content:center;flex-wrap:wrap;">
        <a href="carts.php" class="btn btn-outline">تغيير المنطقة</a>
        <?php if (is_logged_in()): ?>
            <a href="checkout.php" class="btn btn-primary btn-lg"><i class="fa-solid fa-check"></i> متابعة الحجز</a>
        <?php else: ?>
            <a href="login.php?portal=users" class="btn btn-primary btn-lg">تسجيل الدخول للمتابعة</a>
        <?php endif; ?>
    </div>
</div>
<?php require_once 'includes/footer.php'; ?>
