<?php
// =====================================================================
// scan.php — صفحة QR المنطقة. كل منطقة لها QR ثابت يفتح هذي الصفحة:
//   - لو الحجز بانتظار الاستلام → تأكيد الاستلام
//   - لو العربة مستلمة (أو متأخرة) → إرجاع العربة + حالتها
// =====================================================================
require_once 'includes/db_connect.php';
require_once 'includes/functions.php';

$code = trim($_GET['code'] ?? $_POST['code'] ?? '');
$cart = cart_by_code($code);          // QR العربة (ملصق عليها)
$zone = $cart ? null : zone_by_code($code);
$me = current_user();
if (!$me) {
    $_SESSION['after_login'] = 'scan.php?code=' . urlencode($code);
    flash('سجّل دخولك عشان نكمل الاستلام أو الإرجاع.', 'info');
    redirect('login.php?portal=users');
}
if (is_staff_role($me['role'])) redirect('ops_qr.php');

// الحجز المفتوح: للحاج حجزه، وللمتطوع مهمته الحالية
$bid = $me['role'] === 'driver'
    ? scalar("SELECT booking_id FROM BOOKING WHERE driver_id = ? AND status IN (" . OPEN_STATUSES . ") ORDER BY booking_id DESC LIMIT 1", 'i', [(int)$me['user_id']])
    : (open_booking_for_renter($me['user_id'])['booking_id'] ?? null);
$b = $bid ? booking_detail($bid) : null;
// المتطوع: عربة سلّمها حاج في مكانه وهو رايح يستلمها
$coll = $me['role'] === 'driver' ? (list_collections("'assigned'", $me['user_id'])[0] ?? null) : null;

$error = '';
// المتطوع في رحلة ولسّا ما استلم العربة: مسح QR العربة يسندها له
$tripRow = ($me['role'] === 'driver' && $b) ? trip_by_booking($b['booking_id']) : null;
$tripCart = $tripRow && $tripRow['stage'] === 'accepted';
if ($_SERVER['REQUEST_METHOD'] === 'POST' && $tripCart && $cart && ($_POST['action'] ?? '') === 'trip_cart') {
    csrf_check();
    [$ok, $msg] = trip_scan_cart($me['user_id'], $code);
    if ($ok) { flash($msg); redirect('driver_requests.php'); }
    $error = $msg;
}
// الحاج يمسح QR العربة اللي جابها له المتطوع (توصيل العربة لمكانه)
$pilDel = $me['role'] === 'pilgrim' && $b && booking_is_delivery($b) && $b['status'] === 'pending_pickup';
if ($_SERVER['REQUEST_METHOD'] === 'POST' && $pilDel && $cart && ($_POST['action'] ?? '') === 'confirm_cart') {
    csrf_check();
    [$ok, $msg] = pilgrim_confirm_cart($me['user_id'], $b['booking_id'], $code);
    if ($ok) { flash($msg); redirect('ticket.php?id=' . $b['booking_id']); }
    $error = $msg;
}
if ($_SERVER['REQUEST_METHOD'] === 'POST' && $coll && ($_POST['action'] ?? '') === 'collect') {
    csrf_check();
    [$ok, $msg] = collection_finish($me['user_id'], $coll['collection_id'], $code);
    if ($ok) { flash($msg); redirect('driver_requests.php'); }
    $error = $msg;
}
if ($_SERVER['REQUEST_METHOD'] === 'POST' && $b && !$cart) {
    csrf_check();
    if (($_POST['action'] ?? '') === 'pickup') {
        [$ok, $msg] = confirm_pickup($me['user_id'], $b['booking_id'], $code);
    } else {
        [$ok, $msg] = return_cart($me['user_id'], $b['booking_id'], $code, $_POST['condition'] ?? 'good', $_POST['note'] ?? null);
    }
    if ($ok) { flash($msg); redirect('ticket.php?id=' . $b['booking_id']); }
    $error = $msg;
}
$page_title = 'مسح QR المنطقة';
require_once 'includes/header.php';
?>
<div class="kz-wrap">
    <h2 class="section-title"><i class="fa-solid fa-qrcode"></i> <?php echo $cart ? 'العربة رقم ' . (int)$cart['cart_id'] : ($zone ? e($zone['zone_name']) : ($code === '' ? 'امسح QR' : 'كود غير صحيح')); ?></h2>
    <?php if ($error) echo show_alert(e($error), 'error'); ?>

    <?php if ($code === ''): ?>
        <div class="form-card scan-box">
            <p class="muted">QR معلّق في كل نقطة استلام وتسليم. افتح الكاميرا ووجّهها عليه، أو اكتب الكود المطبوع تحته.</p>
            <button type="button" class="btn btn-primary btn-block btn-lg" onclick="startScan()"><i class="fa-solid fa-camera"></i> فتح الكاميرا</button>
            <div id="reader" hidden></div>
            <form method="GET" class="manual-code"><input type="text" name="code" class="form-control" placeholder="أو اكتب كود النقطة (يبدأ بـ KZ)" required><button class="btn btn-outline">متابعة</button></form>
        </div>
        <script src="<?php echo asset('assets/vendor/qr/html5-qrcode.min.js'); ?>"></script>
        <script>
        function startScan() {
            var el = document.getElementById('reader'); el.hidden = false;
            if (typeof Html5Qrcode === 'undefined') { alert('افتح كاميرا الجوال وامسح QR المنطقة مباشرة، أو اكتب الكود.'); return; }
            var qr = new Html5Qrcode('reader');
            qr.start({ facingMode: 'environment' }, { fps: 10, qrbox: 230 }, function (text) {
                qr.stop(); var m = text.match(/K[ZC][0-9A-Z]{4,18}/i);
                location.href = 'scan.php?code=' + encodeURIComponent(m ? m[0] : text);
            }).catch(function () { alert('ما قدرنا نفتح الكاميرا. اسمح بالوصول للكاميرا أو اكتب الكود.'); });
        }
        </script>

    <?php elseif ($cart): ?>
        <?php if ($pilDel): $tst = trip_by_booking((int)$b['booking_id'])['stage'] ?? null; ?>
        <?php if ($tst === 'cart_assigned'): ?>
        <form method="POST" class="form-card">
            <?php echo csrf_field(); ?>
            <input type="hidden" name="code" value="<?php echo e($code); ?>"><input type="hidden" name="action" value="confirm_cart">
            <div class="big-icon"><i class="fa-solid fa-wheelchair"></i></div>
            <h3 class="center">استلام العربة رقم <?php echo (int)$cart['cart_id']; ?></h3>
            <p class="center muted">تأكد إن المتطوع سلّمك العربة، وبعدها تصير معك لمدة <?php echo RETURN_DUE_HOURS; ?> ساعات.</p>
            <button class="btn btn-primary btn-block btn-lg"><i class="fa-solid fa-circle-check"></i> استلمت العربة</button>
        </form>
        <?php else: ?>
        <div class="form-card empty-state"><i class="fa-solid fa-hourglass-half"></i>
            <p>المتطوع لسّا ما استلم عربتك من نقطة التوزيع. لما يوصلك بالعربة امسح الـ QR الملصق عليها.</p>
            <a href="ticket.php?id=<?php echo (int)$b['booking_id']; ?>" class="btn btn-outline">رجوع لتذكرتي</a></div>
        <?php endif; ?>
        <?php elseif ($tripCart): ?>
        <form method="POST" class="form-card">
            <?php echo csrf_field(); ?>
            <input type="hidden" name="code" value="<?php echo e($code); ?>"><input type="hidden" name="action" value="trip_cart">
            <div class="big-icon"><i class="fa-solid fa-wheelchair"></i></div>
            <h3 class="center">استلام العربة رقم <?php echo (int)$cart['cart_id']; ?> لمهمتك</h3>
            <p class="center muted">العربة بتنسند لك، والحاج يوصله تنبيه برقمها.</p>
            <button class="btn btn-primary btn-block btn-lg"><i class="fa-solid fa-circle-check"></i> أكّد استلام العربة</button>
        </form>
        <?php elseif ($coll && (int)$coll['cart_id'] === (int)$cart['cart_id']): ?>
        <form method="POST" class="form-card">
            <?php echo csrf_field(); ?>
            <input type="hidden" name="code" value="<?php echo e($code); ?>">
            <input type="hidden" name="action" value="collect">
            <div class="big-icon"><i class="fa-solid fa-wheelchair"></i></div>
            <h3 class="center">تأكيد استلام العربة رقم <?php echo (int)$cart['cart_id']; ?></h3>
            <p class="center muted">من الحاج عند «<?php echo e($coll['from_zone_name']); ?>». بعد التأكيد ينقفل حجزه ويقدر يمشي، والعربة تتسجل في منطقتك.</p>
            <button class="btn btn-primary btn-block btn-lg"><i class="fa-solid fa-circle-check"></i> استلمت العربة</button>
        </form>
        <?php elseif ($coll): ?>
        <div class="form-card empty-state"><i class="fa-solid fa-triangle-exclamation"></i>
            <p>هذي العربة رقم <?php echo (int)$cart['cart_id']; ?>، والمطلوب تستلم العربة رقم <?php echo (int)$coll['cart_id']; ?>. تأكد من رقم العربة وامسح الملصق اللي عليها.</p>
            <a href="driver_requests.php" class="btn btn-outline">رجوع لمهمتي</a></div>
        <?php else: ?>
        <div class="form-card empty-state"><i class="fa-solid fa-wheelchair"></i>
            <p>هذا QR العربة رقم <?php echo (int)$cart['cart_id']; ?>. يمسحه المتطوع لما يستلم العربة من الحاج.<?php echo $me['role'] === 'pilgrim' ? ' للاستلام والتسليم استخدم تذكرتك.' : ''; ?></p>
            <a href="<?php echo e(home_for_role($me['role'])); ?>" class="btn btn-outline">رجوع</a></div>
        <?php endif; ?>

    <?php elseif (!$zone): ?>
        <div class="form-card empty-state"><i class="fa-solid fa-circle-xmark"></i>
            <p>ما تعرّفنا على هذا الكود. امسح QR المنطقة الموجود في نقطة الاستلام/الإرجاع، أو اكتب الكود المطبوع تحته.</p>
            <form method="GET" class="manual-code"><input type="text" name="code" class="form-control" placeholder="كود المنطقة" required><button class="btn btn-primary">متابعة</button></form>
        </div>

    <?php elseif (!$b && $coll): ?>
        <div class="form-card empty-state"><i class="fa-solid fa-qrcode"></i>
            <p>هذا QR منطقة. عشان تأكد استلام العربة رقم <?php echo (int)$coll['cart_id']; ?> امسح QR الملصق على العربة نفسها.</p>
            <a href="scan.php" class="btn btn-primary">مسح QR العربة</a></div>

    <?php elseif (!$b): ?>
        <div class="form-card empty-state"><i class="fa-solid fa-ticket"></i>
            <p>ما عندك حجز مفتوح حاليًا.</p>
            <?php if ($me['role'] === 'pilgrim'): ?><a href="carts.php" class="btn btn-primary">احجز عربة</a><?php endif; ?>
        </div>

    <?php elseif ($pilDel): ?>
        <div class="form-card empty-state"><i class="fa-solid fa-person-walking-luggage"></i>
            <p>ما تحتاج تروح لنقطة التوزيع: المتطوع بيجيب لك العربة لمكانك. لما يوصل امسح الـ QR الملصق على العربة نفسها.</p>
            <a href="ticket.php?id=<?php echo (int)$b['booking_id']; ?>" class="btn btn-primary">تابع المتطوع في تذكرتك</a></div>

    <?php elseif ($b['status'] === 'pending_pickup'): ?>
        <form method="POST" class="form-card">
            <?php echo csrf_field(); ?>
            <input type="hidden" name="code" value="<?php echo e($code); ?>">
            <input type="hidden" name="action" value="pickup">
            <div class="big-icon"><i class="fa-solid fa-wheelchair"></i></div>
            <h3 class="center">تأكيد استلام العربة رقم <?php echo (int)$b['cart_id']; ?></h3>
            <p class="center muted">من منطقة <?php echo e($b['zone_name']); ?>. بعد التأكيد عندك <?php echo RETURN_DUE_HOURS; ?> ساعات لإرجاعها.</p>
            <button class="btn btn-primary btn-block btn-lg"><i class="fa-solid fa-check"></i> استلمت العربة</button>
        </form>

    <?php else: ?>
        <form method="POST" class="form-card">
            <?php echo csrf_field(); ?>
            <input type="hidden" name="code" value="<?php echo e($code); ?>">
            <input type="hidden" name="action" value="return">
            <div class="big-icon"><i class="fa-solid fa-rotate-left"></i></div>
            <?php if ($zone['zone_type'] === 'bus'): ?>
                <h3 class="center">تسليم ذاتي للعربة رقم <?php echo (int)$b['cart_id']; ?> في <?php echo e($zone['zone_name']); ?></h3>
                <p class="center muted">اترك العربة في النقطة واركب الحافلة. متطوع بيستلمها ويرجّعها.</p>
            <?php else: ?>
                <h3 class="center">إرجاع العربة رقم <?php echo (int)$b['cart_id']; ?> إلى <?php echo e($zone['zone_name']); ?></h3>
            <?php endif; ?>
            <div class="form-group">
                <label>وش حالة العربة؟</label>
                <label class="choice"><input type="radio" name="condition" value="good" checked onchange="noteBox.hidden=true"><span><strong><i class="fa-solid fa-circle-check text-green"></i> سليمة</strong></span></label>
                <label class="choice"><input type="radio" name="condition" value="damaged" onchange="noteBox.hidden=false"><span><strong><i class="fa-solid fa-screwdriver-wrench text-red"></i> فيها عطل</strong><small>بتتحول للصيانة وما تنحجز لين تنصلح</small></span></label>
            </div>
            <div class="form-group" id="noteBox" hidden><label for="sca_note_1">وش العطل؟</label><input type="text" id="sca_note_1" name="note" class="form-control" maxlength="255" placeholder="مثال: عجلة مكسورة"></div>
            <button class="btn btn-primary btn-block btn-lg"><i class="fa-solid fa-flag-checkered"></i> تأكيد الإرجاع</button>
        </form>
    <?php endif; ?>
</div>
<?php require_once 'includes/footer.php'; ?>
