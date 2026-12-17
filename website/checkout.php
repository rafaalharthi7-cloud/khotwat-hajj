<?php
require_once 'includes/db_connect.php';
require_once 'includes/functions.php';
$me = require_role('pilgrim');

$open = open_booking_for_renter($me['user_id']);
if ($open) { flash('عندك حجز مفتوح، هذي تذكرتك.', 'info'); redirect('ticket.php?id=' . $open['booking_id']); }

// موقع الحاج من الخطوة 1 (أو من رابط منطقة قديم: موقعه = المنطقة)
$loc = $_SESSION['booking_loc'] ?? null;
if (!$loc && !empty($_SESSION['booking_zone'])) {
    $z0 = row("SELECT zone_name, lat, lng FROM `ZONE` WHERE zone_id = ?", 'i', [(int)$_SESSION['booking_zone']]);
    if ($z0 && $z0['lat'] !== null) $loc = $_SESSION['booking_loc'] = ['lat' => (float)$z0['lat'], 'lng' => (float)$z0['lng'], 'note' => 'عند ' . $z0['zone_name']];
}
if (!$loc || !in_service_area($loc['lat'], $loc['lng'])) redirect('carts.php');
$pre = delivery_preview($loc['lat'], $loc['lng']);
$dz = zones_for_dropoff();
$pv = function ($k, $d = '') { return $_POST[$k] ?? $d; };
$error = $pre['ok'] ? '' : $pre['msg'];

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    csrf_check();
    if (empty($_POST['accept_terms'])) {
        $error = 'الرجاء الموافقة على الشروط والأحكام';
    } else {
        $dt = $_POST['dropoff_type'] ?? 'zone';
        $drop = ['dropoff_type' => $dt, 'dropoff_zone_id' => (int)($dt === 'bus' ? ($_POST['dropoff_bus'] ?? 0) : ($dt === 'hotel' ? ($_POST['dropoff_hotel_zone'] ?? 0) : ($_POST['dropoff_zone'] ?? 0))),
                 'dropoff_place' => $dt === 'hotel' ? ($_POST['dropoff_hotel'] ?? '') : ($_POST['dropoff_other'] ?? '')];
        [$ok, $msg, $b] = create_booking($me['user_id'], 0, ($_POST['want_driver'] ?? 'no') === 'yes', $drop, $loc);
        if ($ok) { unset($_SESSION['booking_zone'], $_SESSION['booking_loc']); flash($msg); redirect('ticket.php?id=' . $b['booking_id']); }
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
        <div class="summary-row"><span>نوصّل العربة لـ</span><strong><?php echo e($loc['note'] ?: 'موقعك على الخريطة'); ?> <a href="carts.php" class="small-text">تعديل</a></strong></div>
        <?php if ($pre['ok']): ?>
        <div class="summary-row"><span>العربة من</span><strong><?php echo e($pre['depot']['zone_name']); ?> (<?php echo e(fmt_meters($pre['depot']['distance_m'])); ?> منك)</strong></div>
        <div class="summary-row"><span>المتطوعين المتاحين</span><strong><?php echo $pre['volunteers_near'] ? (int)$pre['volunteers_near'] . ' قريب منك' : (int)$pre['volunteers_online'] . ' في الحرم'; ?></strong></div>
        <?php endif; ?>
        <div class="summary-row"><span>التكلفة</span><strong class="text-green">مجانًا</strong></div>

        <form method="POST" style="margin-top:18px;">
            <?php echo csrf_field(); ?>
            <div class="form-group">
                <label>نوع الخدمة</label>
                <label class="choice"><span class="choice-icon"><i class="fa-solid fa-wheelchair"></i></span>
                    <span><strong>عربة بدون دفّاع</strong><small>المتطوع يوصّل لك العربة لمكانك ويسلّمها لك، وتكمل بنفسك أو مع مرافقك</small><small class="gold">خدمة مجانية</small></span>
                    <input type="radio" name="want_driver" value="no" checked></label>
                <label class="choice"><span class="choice-icon"><i class="fa-solid fa-person-walking-luggage"></i></span>
                    <span><strong>عربة مع متطوع دفّاع</strong><small>المتطوع يوصّل لك العربة ويكمل معك ويدفعها لين وجهتك</small><small class="gold">خدمة مجانية</small></span>
                    <input type="radio" name="want_driver" value="yes"></label>
            </div>

            <div class="form-group dropoff-box">
                <label>وين تتوقع تسلّم العربة لما تخلص؟ <small class="muted">(تقدر تسلّمها في أي مكان داخل منطقة الخدمة)</small></label>
                <small class="muted">لما تخلص تضغط «أبي أسلّم العربة هنا» في تذكرتك، ونرسل موقعك لأقرب المتطوعين يجون يستلمونها منك.</small>
                <?php $dt = $pv('dropoff_type', 'zone'); foreach (['zone' => ['fa-mosque', 'داخل الحرم أو عند أحد أبوابه'], 'bus' => ['fa-bus', 'نقطة حافلات (توديك لمواقف السيارات)'], 'hotel' => ['fa-hotel', 'فندقي (الفنادق حول الحرم)'], 'other' => ['fa-location-dot', 'مكان آخر']] as $k => $v): ?>
                    <label class="choice choice-sm"><span class="choice-icon"><i class="fa-solid <?php echo $v[0]; ?>"></i></span>
                        <span><strong><?php echo $v[1]; ?></strong></span>
                        <input type="radio" name="dropoff_type" value="<?php echo $k; ?>" <?php echo $dt === $k ? 'checked' : ''; ?>></label>
                <?php endforeach; ?>
                <div class="drop-more" data-for="zone"><select name="dropoff_zone" class="form-control">
                    <?php foreach ($dz as $z) if (!in_array($z['zone_type'], ['bus', 'hotel'], true)) echo '<option value="' . (int)$z['zone_id'] . '"' . ((int)$pv('dropoff_zone', $zone_id) === (int)$z['zone_id'] ? ' selected' : '') . '>' . e($z['zone_name']) . '</option>'; ?>
                </select></div>
                <div class="drop-more" data-for="bus"><select name="dropoff_bus" class="form-control">
                    <?php foreach ($dz as $z) if ($z['zone_type'] === 'bus') echo '<option value="' . (int)$z['zone_id'] . '"' . ((int)$pv('dropoff_bus') === (int)$z['zone_id'] ? ' selected' : '') . '>' . e($z['zone_name']) . '</option>'; ?>
                </select></div>
                <div class="drop-more" data-for="hotel">
                    <select name="dropoff_hotel_zone" class="form-control" id="hotelPick">
                        <?php foreach ($dz as $z) if ($z['zone_type'] === 'hotel') echo '<option value="' . (int)$z['zone_id'] . '"' . ((int)$pv('dropoff_hotel_zone') === (int)$z['zone_id'] ? ' selected' : '') . '>' . e($z['zone_name']) . '</option>'; ?>
                        <option value="0" <?php echo $pv('dropoff_hotel_zone') === '0' ? 'selected' : ''; ?>>فندق ثاني (اكتب اسمه)</option>
                    </select>
                    <input type="text" name="dropoff_hotel" id="hotelName" class="form-control" maxlength="150" placeholder="اسم الفندق" value="<?php echo e($pv('dropoff_hotel')); ?>" style="margin-top:8px">
                    <script>(function () { var s = document.getElementById('hotelPick'), t = document.getElementById('hotelName'); function f() { t.style.display = s.value === '0' ? '' : 'none'; } s.addEventListener('change', f); f(); })();</script>
                </div>
                <div class="drop-more" data-for="other"><input type="text" name="dropoff_other" class="form-control" maxlength="150" placeholder="مثال: سكن الحملة، مدخل العمارة…" value="<?php echo e($pv('dropoff_other')); ?>"></div>
            </div>
            <script>
            (function () {
                function sync() {
                    var v = (document.querySelector('input[name=dropoff_type]:checked') || {}).value;
                    document.querySelectorAll('.drop-more').forEach(function (d) { d.style.display = d.dataset.for === v ? '' : 'none'; });
                }
                document.querySelectorAll('input[name=dropoff_type]').forEach(function (r) { r.addEventListener('change', sync); });
                sync();
            })();
            </script>

            <div class="rules-box">
                <div><i class="fa-solid fa-magnifying-glass-location"></i> طلبك يوصل لأقرب المتطوعين، وبعد <?php echo DISPATCH_PHASE1_MIN; ?> دقايق لكل متطوعي الحرم. لو ما قبل أحد خلال <strong><?php echo DELIVERY_MAX_WAIT_MIN; ?> دقيقة</strong> ينلغي الطلب.</div>
                <div><i class="fa-solid fa-qrcode"></i> لما يوصلك المتطوع، <strong>امسح QR الملصق على العربة</strong> من تذكرتك لتأكيد الاستلام.</div>
                <div><i class="fa-solid fa-rotate-left"></i> سلّم العربة خلال <strong><?php echo RETURN_DUE_HOURS; ?> ساعات</strong> في مكانك بزر «أبي أسلّم العربة هنا».</div>
                <div><i class="fa-solid fa-triangle-exclamation"></i> لو ما رجعت العربة، تُسجَّل «لم تُسلَّم» ويتواصل معك فريق خطوة حاج.</div>
            </div>
            <label class="terms-check"><input type="checkbox" name="accept_terms" value="1">
                <span>قرأت وأوافق على <a href="terms.php" target="_blank">الشروط والأحكام</a> وسياسة خصوصية البيانات</span></label>
            <div class="nav-buttons">
                <a href="carts.php" class="btn btn-ghost"><i class="fa-solid fa-arrow-right"></i> السابق</a>
                <button class="btn btn-primary btn-lg" <?php echo $pre['ok'] ? '' : 'disabled'; ?>>تأكيد الحجز <i class="fa-solid fa-arrow-left"></i></button>
            </div>
        </form>
    </div>
</div>
<?php require_once 'includes/footer.php'; ?>
