<?php
require_once 'config/db.php';
require_once 'includes/functions.php';
$me = require_role('pilgrim');

$open = open_booking_for_renter($me['user_id']);
if ($open) { flash('عندك حجز مفتوح، هذي تذكرتك.', 'info'); redirect('ticket.php?id=' . $open['booking_id']); }

$zone_id = (int)($_SESSION['booking_zone'] ?? 0);
$zone = $zone_id ? row("SELECT zone_name FROM `ZONE` WHERE zone_id = ?", 'i', [$zone_id]) : null;
if (!$zone) redirect('carts.php');
$online = (int)scalar("SELECT COUNT(*) FROM DRIVER WHERE status='approved' AND is_online=1");
$error = '';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    csrf_check();
    [$ok, $msg, $b] = create_booking($me['user_id'], $zone_id, ($_POST['want_driver'] ?? 'no') === 'yes');
    if ($ok) { unset($_SESSION['booking_zone']); flash($msg); redirect('ticket.php?id=' . $b['booking_id']); }
    $error = $msg;
}
$page_title = 'تأكيد الحجز';
require_once 'includes/header.php';
?>
<div class="kz-wrap">
    <h2 class="section-title"><i class="fa-solid fa-circle-check"></i> تأكيد الحجز</h2>
    <?php if ($error) echo show_alert(e($error), 'error'); ?>
    <div class="form-card">
        <div class="summary-row"><span>المنطقة</span><strong><?php echo e($zone['zone_name']); ?></strong></div>
        <div class="summary-row"><span>العربة</span><strong>النظام يختارها لك تلقائيًا</strong></div>
        <div class="summary-row"><span>التكلفة</span><strong class="text-green">مجانًا</strong></div>

        <form method="POST" style="margin-top:18px;">
            <?php echo csrf_field(); ?>
            <div class="form-group">
                <label>تحتاج متطوع يدفع لك العربة (دفّاع)؟</label>
                <label class="choice"><input type="radio" name="want_driver" value="no" checked>
                    <span><strong>لا، بدفعها بنفسي</strong></span></label>
                <label class="choice"><input type="radio" name="want_driver" value="yes">
                    <span><strong>نعم، أبي متطوع يساعدني</strong>
                    <small>النظام يرسل طلبك لأقرب متطوع متاح (<?php echo $online; ?> متاح الآن) — مجانًا</small></span></label>
            </div>

            <div class="rules-box">
                <div><i class="fa-solid fa-stopwatch"></i> استلم العربة خلال <strong><?php echo PICKUP_TIMEOUT_MIN; ?> دقيقة</strong> بمسح QR المنطقة، وإلا ينلغي الحجز تلقائيًا.</div>
                <div><i class="fa-solid fa-rotate-left"></i> رجّع العربة لأي منطقة خلال <strong><?php echo RETURN_DUE_HOURS; ?> ساعات</strong> وامسح QR المنطقة.</div>
                <div><i class="fa-solid fa-triangle-exclamation"></i> لو ما رجعت العربة، تُسجَّل «لم تُسلَّم» ويتواصل معك فريق خطوة حاج.</div>
            </div>
            <button class="btn btn-primary btn-block btn-lg"><i class="fa-solid fa-check"></i> تأكيد الحجز</button>
            <a href="carts.php" class="btn btn-ghost btn-block">تغيير المنطقة</a>
        </form>
    </div>
</div>
<?php require_once 'includes/footer.php'; ?>
