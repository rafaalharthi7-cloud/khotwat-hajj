<?php
require_once 'includes/db_connect.php';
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
    if (empty($_POST['accept_terms'])) {
        $error = 'الرجاء الموافقة على الشروط والأحكام';
    } else {
        [$ok, $msg, $b] = create_booking($me['user_id'], $zone_id, ($_POST['want_driver'] ?? 'no') === 'yes');
        if ($ok) { unset($_SESSION['booking_zone']); flash($msg); redirect('ticket.php?id=' . $b['booking_id']); }
        $error = $msg;
    }
}
$page_title = 'تأكيد الحجز';
require_once 'includes/header.php';
?>
<div class="kz-wrap">
    <div class="stepper"><div class="step done"><b><i class="fa-solid fa-check"></i></b>بيانات الحجز</div><div class="step on"><b>2</b>تأكيد الحجز</div><div class="step"><b>3</b>التذكرة</div></div>
    <h2 class="section-title">اختر الخدمة المناسبة</h2>
    <?php if ($error) echo modal_alert([$error]); ?>
    <div class="form-card">
        <div class="summary-row"><span>نقطة الاستلام</span><strong><?php echo e($zone['zone_name']); ?></strong></div>
        <div class="summary-row"><span>العربة</span><strong>النظام يختارها لك تلقائيًا</strong></div>
        <div class="summary-row"><span>التكلفة</span><strong class="text-green">مجانًا</strong></div>

        <form method="POST" style="margin-top:18px;">
            <?php echo csrf_field(); ?>
            <div class="form-group">
                <label>نوع الخدمة</label>
                <label class="choice"><span class="choice-icon"><i class="fa-solid fa-wheelchair"></i></span>
                    <span><strong>عربة بدون دفّاع</strong><small>تدفع العربة بنفسك أو مع مرافقك</small><small class="gold">خدمة مجانية</small></span>
                    <input type="radio" name="want_driver" value="no" checked></label>
                <label class="choice"><span class="choice-icon"><i class="fa-solid fa-person-walking-luggage"></i></span>
                    <span><strong>عربة مع متطوع دفّاع</strong><small>نرسل طلبك لأقرب متطوع متاح (<?php echo $online; ?> متاح الآن)</small><small class="gold">خدمة مجانية</small></span>
                    <input type="radio" name="want_driver" value="yes"></label>
            </div>

            <div class="rules-box">
                <div><i class="fa-solid fa-stopwatch"></i> استلم العربة خلال <strong><?php echo PICKUP_TIMEOUT_MIN; ?> دقيقة</strong> بمسح QR المنطقة، وإلا ينلغي الحجز تلقائيًا.</div>
                <div><i class="fa-solid fa-rotate-left"></i> رجّع العربة لأي منطقة خلال <strong><?php echo RETURN_DUE_HOURS; ?> ساعات</strong> وامسح QR المنطقة.</div>
                <div><i class="fa-solid fa-triangle-exclamation"></i> لو ما رجعت العربة، تُسجَّل «لم تُسلَّم» ويتواصل معك فريق خطوة حاج.</div>
            </div>
            <label class="terms-check"><input type="checkbox" name="accept_terms" value="1">
                <span>قرأت وأوافق على <a href="terms.php" target="_blank">الشروط والأحكام</a> وسياسة خصوصية البيانات</span></label>
            <div class="nav-buttons">
                <a href="carts.php" class="btn btn-ghost"><i class="fa-solid fa-arrow-right"></i> السابق</a>
                <button class="btn btn-primary btn-lg">تأكيد الحجز <i class="fa-solid fa-arrow-left"></i></button>
            </div>
        </form>
    </div>
</div>
<?php require_once 'includes/footer.php'; ?>
