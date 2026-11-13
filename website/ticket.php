<?php
require_once 'includes/db_connect.php';
require_once 'includes/functions.php';
$me = require_role('pilgrim', 'driver');

$b = booking_detail((int)($_GET['id'] ?? 0));
if (!$b || !booking_actor_ok($b, $me['user_id'])) { flash('الحجز غير موجود.', 'error'); redirect(home_for_role($me['role'])); }
$is_renter = (int)$b['renter_id'] === (int)$me['user_id'];

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    csrf_check();
    $a = $_POST['action'] ?? '';
    if ($a === 'cancel' && $is_renter)        [$ok, $msg] = cancel_booking($me['user_id'], $b['booking_id']);
    elseif ($a === 'driver' && $is_renter)    [$ok, $msg] = request_driver($me['user_id'], $b['booking_id']);
    elseif ($a === 'rate' && $is_renter)      [$ok, $msg] = rate_booking($me['user_id'], $b['booking_id'], $_POST['stars'] ?? 5, $_POST['comment'] ?? null, $_POST['driver_stars'] ?? null);
    else { $ok = false; $msg = 'إجراء غير صحيح.'; }
    flash($msg, $ok ? 'success' : 'error');
    redirect('ticket.php?id=' . $b['booking_id']);
}
$rated = $is_renter && row("SELECT 1 FROM RATING WHERE booking_id = ? AND user_id = ?", 'ii', [(int)$b['booking_id'], (int)$me['user_id']]);
$st = $b['status'];
$page_title = 'تذكرة الحجز #' . $b['booking_id'];
require_once 'includes/header.php';
?>
<div class="kz-wrap">
    <?php if ($is_renter && in_array($st, ['pending_pickup', 'active', 'overdue'], true)): ?>
    <div class="stepper"><div class="step done"><b><i class="fa-solid fa-check"></i></b>بيانات الحجز</div><div class="step done"><b><i class="fa-solid fa-check"></i></b>تأكيد الحجز</div><div class="step on"><b>3</b>التذكرة</div></div>
    <?php endif; ?>
    <div class="ticket">
        <div class="ticket-head">
            <div><small>تذكرة حجز #<?php echo (int)$b['booking_id']; ?></small><h2>العربة رقم <?php echo (int)$b['cart_id']; ?></h2></div>
            <?php echo status_badge($st); ?>
        </div>
        <div class="ticket-body">
            <div class="summary-row"><span>منطقة الاستلام</span><strong><?php echo e($b['zone_name']); ?></strong></div>
            <?php if (!$is_renter): ?>
                <div class="summary-row"><span>الحاج</span><strong><?php echo e($b['renter_name']); ?></strong></div>
                <div class="summary-row"><span>جوال الحاج</span><strong dir="ltr"><a href="tel:<?php echo e(preg_replace('/\s/', '', full_phone(['phone' => $b['renter_phone'], 'country_code' => $b['renter_cc']]))); ?>"><?php echo e(full_phone(['phone' => $b['renter_phone'], 'country_code' => $b['renter_cc']])); ?></a></strong></div>
                <?php echo emergency_rows(emergency_contacts((int)$b['renter_id'])); ?>
                <?php if ($b['renter_has_condition']): ?><div class="summary-row"><span>حالة صحية</span><strong class="text-red"><?php echo e(condition_text(['has_condition' => 1, 'condition_type' => $b['renter_condition'], 'condition_note' => $b['renter_condition_note']]) ?: 'نعم'); ?></strong></div><?php endif; ?>
            <?php endif; ?>
            <div class="summary-row"><span>وقت الحجز</span><strong><?php echo fmt_time($b['created_at']); ?></strong></div>
            <?php if ($b['picked_up_at']): ?><div class="summary-row"><span>وقت الاستلام</span><strong><?php echo fmt_time($b['picked_up_at']); ?></strong></div><?php endif; ?>
            <?php if ($b['ended_at']): ?><div class="summary-row"><span>وقت الانتهاء</span><strong><?php echo fmt_time($b['ended_at']); ?></strong></div><?php endif; ?>
            <?php if ($b['return_zone_name']): ?><div class="summary-row"><span>أُرجعت إلى</span><strong><?php echo e($b['return_zone_name']); ?></strong></div><?php endif; ?>
        </div>

        <?php if ($st === 'pending_pickup'): ?>
            <div class="countdown-box">
                <span>باقي على انتهاء مهلة الاستلام</span>
                <strong data-countdown="<?php echo max(0, (int)$b['pickup_seconds_left']); ?>" data-reload="1"></strong>
                <small>لو ما تأكد الاستلام خلال <?php echo PICKUP_TIMEOUT_MIN; ?> دقيقة ينلغي الحجز تلقائيًا</small>
            </div>
            <div class="step-guide">
                <h4><i class="fa-solid fa-qrcode"></i> كيف تستلم العربة؟</h4>
                <ol>
                    <li>توجّه لنقطة <strong><?php echo e($b['zone_name']); ?></strong>.</li>
                    <li>خذ العربة رقم <strong><?php echo (int)$b['cart_id']; ?></strong>.</li>
                    <li>امسح QR المنطقة الموجود في النقطة بكاميرا الجوال (أو من الزر تحت).</li>
                </ol>
            </div>
        <?php elseif ($st === 'active'): ?>
            <div class="countdown-box">
                <span>الوقت المتبقي لإرجاع العربة</span>
                <strong data-countdown="<?php echo max(0, (int)$b['due_seconds_left']); ?>" data-reload="1"></strong>
                <small>رجّعها لأي منطقة خلال <?php echo RETURN_DUE_HOURS; ?> ساعات من الاستلام</small>
            </div>
            <div class="step-guide">
                <h4><i class="fa-solid fa-rotate-left"></i> خلصت من العربة؟</h4>
                <ol>
                    <li>رجّع العربة لأقرب منطقة خدمة (أي باب من أبواب الحرم المتاحة).</li>
                    <li>امسح QR المنطقة وحدد حالة العربة (سليمة أو فيها عطل).</li>
                    <li>يقفل الحجز تلقائيًا وتقدر تقيّم الخدمة.</li>
                </ol>
            </div>
        <?php elseif ($st === 'overdue'): ?>
            <?php echo show_alert('مرّت أكثر من ' . RETURN_DUE_HOURS . ' ساعات على استلام العربة ولم تُسلَّم. رجّعها لأقرب منطقة وامسح QR، وفريق خطوة حاج بيتواصل معك.', 'error'); ?>
        <?php elseif ($st === 'expired'): ?>
            <?php echo show_alert('انتهت مهلة الاستلام (' . PICKUP_TIMEOUT_MIN . ' دقيقة) وانلغى الحجز، والعربة رجعت متاحة.', 'warning'); ?>
        <?php endif; ?>

        <?php if (in_array($st, ['pending_pickup', 'active', 'overdue'], true)): $pick = $st === 'pending_pickup'; ?>
            <div class="action-row">
                <button type="button" class="btn btn-primary btn-lg" onclick="openScan()"><i class="fa-solid fa-<?php echo $pick ? 'hand-holding' : 'flag-checkered'; ?>"></i> <?php echo $pick ? 'استلام العربة' : 'تسليم العربة'; ?></button>
                <?php if ($pick && $is_renter): ?>
                    <form method="POST" onsubmit="return confirm('متأكد تبي تلغي الحجز؟ العربة بترجع متاحة لغيرك.');"><?php echo csrf_field(); ?><input type="hidden" name="action" value="cancel">
                        <button class="btn btn-outline btn-lg text-red"><i class="fa-solid fa-xmark"></i> إلغاء الحجز</button></form>
                <?php endif; ?>
            </div>
            <div class="scan-box" id="scanBox" hidden>
                <h4><i class="fa-solid fa-qrcode"></i> <?php echo $pick ? 'امسح QR نقطة الاستلام (' . e($b['zone_name']) . ')' : 'امسح QR نقطة التسليم (أي منطقة)'; ?></h4>
                <p class="muted small-text">QR معلّق في كل نقطة. افتحي الكاميرا ووجّهيها عليه، أو اكتبي الكود المطبوع تحته.</p>
                <button type="button" class="btn btn-primary btn-block" onclick="startScan()"><i class="fa-solid fa-camera"></i> فتح الكاميرا</button>
                <div id="reader" hidden></div>
                <form method="GET" action="scan.php" class="manual-code">
                    <input name="code" class="form-control" placeholder="أو اكتب كود النقطة (يبدأ بـ KZ)" required>
                    <button class="btn btn-outline">متابعة</button>
                </form>
            </div>
        <?php endif; ?>

        <?php if ($is_renter && in_array($st, ['active', 'overdue'], true)):
            $busPoints = array_values(array_filter(zone_overview(), function ($z) { return $z['zone_type'] === 'bus' && $z['status'] !== 'closed'; })); ?>
            <?php if ($busPoints): ?>
            <div class="driver-box bus-box">
                <h4><i class="fa-solid fa-bus"></i> خلصت وتبي تركب الحافلة؟</h4>
                <p class="muted small-text">كمل بالعربة لأقرب نقطة حافلات (تودي لمواقف السيارات والفنادق)، واتركها هناك بـ<b>التسليم الذاتي</b>: امسح QR النقطة. متطوع بيستلم العربة ويرجّعها.</p>
                <?php foreach ($busPoints as $bp): ?>
                    <div class="summary-row"><span><i class="fa-solid fa-location-dot"></i> <?php echo e($bp['zone_name']); ?></span>
                        <?php if ($bp['lat'] !== null): ?><strong><a target="_blank" rel="noopener" href="https://www.google.com/maps/dir/?api=1&destination=<?php echo $bp['lat'] . ',' . $bp['lng']; ?>">الطريق</a></strong><?php endif; ?></div>
                <?php endforeach; ?>
                <button type="button" class="btn btn-outline btn-block" onclick="openScan()"><i class="fa-solid fa-qrcode"></i> تسليم ذاتي في نقطة الحافلات</button>
            </div>
            <?php endif; ?>
        <?php endif; ?>

        <?php if ($is_renter): ?>
        <div class="driver-box">
            <h4><i class="fa-solid fa-hand-holding-heart"></i> المتطوع الدفّاع</h4>
            <?php if ($b['driver_id']): ?>
                <div class="person-row">
                    <?php echo render_avatar($b['driver_photo'], 52); ?>
                    <div><strong><?php echo e($b['driver_name']); ?></strong>
                        <a dir="ltr" href="tel:<?php echo e(preg_replace('/\s/', '', full_phone(['phone' => $b['driver_phone'], 'country_code' => $b['driver_cc']]))); ?>"><?php echo e(full_phone(['phone' => $b['driver_phone'], 'country_code' => $b['driver_cc']])); ?></a></div>
                </div>
            <?php elseif ($b['driver_status'] === 'searching'): ?>
                <p class="muted"><i class="fa-solid fa-spinner fa-spin"></i> جاري البحث عن أقرب متطوع متاح…</p>
            <?php else: ?>
                <p class="muted"><?php echo e(driver_status_label($b['driver_status'])); ?></p>
                <?php if (in_array($st, ['pending_pickup', 'active'], true)): ?>
                <form method="POST"><?php echo csrf_field(); ?><input type="hidden" name="action" value="driver">
                    <button class="btn btn-outline btn-block"><i class="fa-solid fa-person-walking-luggage"></i> اطلب متطوع دفّاع</button></form>
                <?php endif; ?>
            <?php endif; ?>
        </div>


        <?php if ($st === 'completed' && !$rated): ?>
            <form method="POST" class="rate-box"><?php echo csrf_field(); ?><input type="hidden" name="action" value="rate">
                <h4>قيّم تجربتك</h4>
                <div class="star-input"><?php for ($i = 5; $i >= 1; $i--): ?><input type="radio" id="s<?php echo $i; ?>" name="stars" value="<?php echo $i; ?>" <?php echo $i === 5 ? 'checked' : ''; ?>><label for="s<?php echo $i; ?>"><i class="fa-solid fa-star"></i></label><?php endfor; ?></div>
                <?php if ($b['driver_id']): ?>
                    <label class="muted">تقييم المتطوع <?php echo e($b['driver_name']); ?></label>
                    <div class="star-input"><?php for ($i = 5; $i >= 1; $i--): ?><input type="radio" id="d<?php echo $i; ?>" name="driver_stars" value="<?php echo $i; ?>" <?php echo $i === 5 ? 'checked' : ''; ?>><label for="d<?php echo $i; ?>"><i class="fa-solid fa-star"></i></label><?php endfor; ?></div>
                <?php endif; ?>
                <textarea name="comment" class="form-control" rows="2" placeholder="ملاحظاتك (اختياري)" maxlength="500"></textarea>
                <button class="btn btn-primary btn-block">إرسال التقييم</button>
            </form>
        <?php endif; ?>
        <?php endif; ?>
    </div>
    <a href="<?php echo e(home_for_role($me['role'])); ?>" class="btn btn-ghost btn-block"><i class="fa-solid fa-arrow-right"></i> رجوع</a>
</div>

<script src="<?php echo asset('assets/vendor/qr/html5-qrcode.min.js'); ?>"></script>
<script>
if (location.hash === '#scan') setTimeout(function () { openScan(); }, 200);
function openScan() { var b = document.getElementById('scanBox'); b.hidden = false; b.scrollIntoView({ behavior: 'smooth', block: 'center' }); }
function startScan() {
    var el = document.getElementById('reader');
    el.hidden = false;
    if (typeof Html5Qrcode === 'undefined') { alert('افتح كاميرا الجوال وامسح QR المنطقة مباشرة، أو اكتب الكود.'); return; }
    var qr = new Html5Qrcode('reader');
    qr.start({ facingMode: 'environment' }, { fps: 10, qrbox: 230 }, function (text) {
        qr.stop();
        var m = text.match(/KZ[0-9A-Z]{4,18}/i);
        location.href = 'scan.php?code=' + encodeURIComponent(m ? m[0] : text);
    }).catch(function () { alert('ما قدرنا نفتح الكاميرا. اسمح بالوصول للكاميرا أو اكتب الكود.'); });
}
</script>
<?php require_once 'includes/footer.php'; ?>
