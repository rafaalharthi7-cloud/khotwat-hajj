<?php
// رموز QR الثابتة للمناطق — تُطبع وتُعلّق في نقطة الاستلام والإرجاع
require_once 'includes/db_connect.php';
require_once 'includes/functions.php';
$me = require_staff('qr');
$zones = !($me['role'] === 'supervisor' && $me['staff_zone_id'])
    ? rows("SELECT zone_id, zone_name, qr_code, status FROM `ZONE` WHERE zone_type NOT IN ('hotel', 'retired') ORDER BY zone_name")
    : rows("SELECT zone_id, zone_name, qr_code, status FROM `ZONE` WHERE zone_id = ?", 'i', [(int)$me['staff_zone_id']]);
$carts = !($me['role'] === 'supervisor' && $me['staff_zone_id'])
    ? rows("SELECT cart_id, qr_code FROM CART WHERE status <> 'lost' AND qr_code IS NOT NULL ORDER BY cart_id")
    : rows("SELECT cart_id, qr_code FROM CART WHERE zone_id = ? AND status <> 'lost' AND qr_code IS NOT NULL ORDER BY cart_id", 'i', [(int)$me['staff_zone_id']]);
$page_title = 'رموز QR';
require_once 'includes/header.php';
?>
<div class="ops-head no-print">
    <div><h1>رموز QR للمناطق</h1><span class="muted">اطبعها وعلّقها في نقطة كل منطقة. الحاج يمسحها للاستلام والإرجاع (من الكاميرا أو من التطبيق).</span></div>
    <button class="btn btn-primary" onclick="print()"><i class="fa-solid fa-print"></i> طباعة</button>
</div>
<div class="qr-grid">
<?php foreach ($zones as $z): ?>
    <div class="qr-card">
        <img src="<?php echo asset('assets/images/logo.png'); ?>" alt="" class="qr-logo">
        <h3><?php echo e($z['zone_name']); ?></h3>
        <div class="qr-img" data-url="<?php echo e(zone_qr_url($z['qr_code'])); ?>"></div>
        <div class="qr-code" dir="ltr"><?php echo e($z['qr_code']); ?></div>
        <p>امسح الكود لاستلام العربة أو إرجاعها</p>
    </div>
<?php endforeach; ?>
</div>

<div class="ops-head no-print" id="carts" style="margin-top:26px">
    <div><h1>رموز QR للعربات (<?php echo count($carts); ?>)</h1><span class="muted">اطبعها والصق كل ملصق على عربته. المتطوع يمسح QR العربة لما يستلمها من الحاج، وبعدها ينقفل حجز الحاج.</span></div>
</div>
<div class="qr-grid cart-qr-grid">
<?php foreach ($carts as $c): ?>
    <div class="qr-card cart-qr">
        <h3>العربة رقم <?php echo (int)$c['cart_id']; ?></h3>
        <div class="qr-img" data-url="<?php echo e(cart_qr_url($c['qr_code'])); ?>" data-size="150"></div>
        <div class="qr-code" dir="ltr"><?php echo e($c['qr_code']); ?></div>
        <p>للمتطوع: امسحه لما تستلم العربة</p>
    </div>
<?php endforeach; ?>
</div>
<script src="<?php echo asset('assets/vendor/qr/qrcode.min.js'); ?>"></script>
<script>
document.querySelectorAll('.qr-img').forEach(function (el) {
    var n = +(el.dataset.size || 200);
    new QRCode(el, { text: el.dataset.url, width: n, height: n, correctLevel: QRCode.CorrectLevel.M });
});
</script>
<?php require_once 'includes/footer.php'; ?>
