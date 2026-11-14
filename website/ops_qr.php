<?php
// رموز QR الثابتة للمناطق — تُطبع وتُعلّق في نقطة الاستلام والإرجاع
require_once 'includes/db_connect.php';
require_once 'includes/functions.php';
$me = require_staff('qr');
$zones = !($me['role'] === 'supervisor' && $me['staff_zone_id'])
    ? rows("SELECT zone_id, zone_name, qr_code, status FROM `ZONE` WHERE zone_type NOT IN ('hotel', 'retired') ORDER BY zone_name")
    : rows("SELECT zone_id, zone_name, qr_code, status FROM `ZONE` WHERE zone_id = ?", 'i', [(int)$me['staff_zone_id']]);
$page_title = 'رموز QR للمناطق';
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
<script src="<?php echo asset('assets/vendor/qr/qrcode.min.js'); ?>"></script>
<script>
document.querySelectorAll('.qr-img').forEach(function (el) {
    new QRCode(el, { text: el.dataset.url, width: 200, height: 200, correctLevel: QRCode.CorrectLevel.M });
});
</script>
<?php require_once 'includes/footer.php'; ?>
