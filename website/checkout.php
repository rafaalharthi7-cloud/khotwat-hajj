<?php
require_once 'includes/db_connect.php';
require_once 'includes/functions.php';
$me = require_role('pilgrim');

$open = open_booking_for_renter($me['user_id']);
if ($open) { flash('عندك حجز مفتوح، هذي تذكرتك.', 'info'); redirect('ticket.php?id=' . $open['booking_id']); }

$zone_id = (int)($_SESSION['booking_zone'] ?? 0);
$zone = $zone_id ? row("SELECT zone_name FROM `ZONE` WHERE zone_id = ?", 'i', [$zone_id]) : null;
if (!$zone) redirect('carts.php');
$dz = zones_for_dropoff();
$pv = function ($k, $d = '') { return $_POST[$k] ?? $d; };
$online = (int)scalar("SELECT COUNT(*) FROM DRIVER WHERE status='approved' AND is_online=1");
$error = '';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    csrf_check();
    if (empty($_POST['accept_terms'])) {
        $error = 'الرجاء الموافقة على الشروط والأحكام';
    } else {
        $dt = $_POST['dropoff_type'] ?? 'zone';
        $drop = ['dropoff_type' => $dt, 'dropoff_zone_id' => (int)($dt === 'bus' ? ($_POST['dropoff_bus'] ?? 0) : ($dt === 'hotel' ? ($_POST['dropoff_hotel_zone'] ?? 0) : ($_POST['dropoff_zone'] ?? 0))),
                 'dropoff_place' => $dt === 'hotel' ? ($_POST['dropoff_hotel'] ?? '') : ($_POST['dropoff_other'] ?? '')];
        [$ok, $msg, $b] = create_booking($me['user_id'], $zone_id, ($_POST['want_driver'] ?? 'no') === 'yes', $drop);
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
    <?php if ($vb = verify_block_reason($me)): ?><div class="form-card"><?php echo show_alert($vb, 'error'); ?><a href="account.php#verify" class="btn btn-primary btn-block"><i class="fa-solid fa-id-card"></i> ارفع الإثبات الحين</a></div><?php endif; ?>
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

            <div class="form-group dropoff-box">
                <label>وين بتسلّم العربة لما تخلص؟</label>
                <small class="muted">لما توصل تضغط «أبي أسلّم العربة هنا» في تذكرتك، ونرسل موقعك لأقرب المتطوعين يجون يستلمونها.</small>
                <?php $dt = $pv('dropoff_type', 'zone'); foreach (['zone' => ['fa-mosque', 'نفس منطقة الاستلام أو أي باب حرم'], 'bus' => ['fa-bus', 'نقطة حافلات (توديك لمواقف السيارات)'], 'hotel' => ['fa-hotel', 'فندقي (الفنادق حول الحرم)'], 'other' => ['fa-location-dot', 'مكان آخر']] as $k => $v): ?>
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
                <div><i class="fa-solid fa-stopwatch"></i> استلم العربة خلال <strong><?php echo PICKUP_TIMEOUT_MIN; ?> دقيقة</strong> بمسح QR المنطقة، وإلا ينلغي الحجز تلقائيًا.</div>
                <div><i class="fa-solid fa-rotate-left"></i> سلّم العربة خلال <strong><?php echo RETURN_DUE_HOURS; ?> ساعات</strong>: في أي منطقة بمسح QR، أو في مكانك بزر «أبي أسلّم العربة هنا».</div>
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
