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
    elseif ($a === 'sos' && $is_renter)       [$ok, $msg] = booking_sos($me['user_id'], $b['booking_id'], $_POST['lat'] ?? null, $_POST['lng'] ?? null);
    elseif ($a === 'handover')                [$ok, $msg] = handover_here($me['user_id'], $b['booking_id'], $_POST['lat'] ?? null, $_POST['lng'] ?? null, $_POST['condition'] ?? 'good', $_POST['note'] ?? null);
    elseif ($a === 'handover_leave' && $is_renter) [$ok, $msg] = handover_leave($me['user_id'], $b['booking_id']);
    elseif ($a === 'rate' && $is_renter)      [$ok, $msg] = rate_booking($me['user_id'], $b['booking_id'], $_POST['stars'] ?? 5, $_POST['comment'] ?? null, $_POST['driver_stars'] ?? null);
    else { $ok = false; $msg = 'إجراء غير صحيح.'; }
    flash($msg, $ok ? 'success' : 'error');
    redirect('ticket.php?id=' . $b['booking_id']);
}
$rated = $is_renter && row("SELECT 1 FROM RATING WHERE booking_id = ? AND user_id = ?", 'ii', [(int)$b['booking_id'], (int)$me['user_id']]);
$st = $b['status'];
// رحلة مع متطوع: المتطوع هو اللي يمسح ويسلّم، فالحاج يشوف المراحل ورمزه بس
$trip = trip_public(trip_by_booking((int)$b['booking_id']), $b);
$tripOn = $trip && !in_array($trip['stage'], ['cancelled', 'closed'], true);
// وقت البحث عن متطوع يظل عند الحاج خيار الاستلام بنفسه والمهلة
$selfFlow = !($tripOn && $is_renter && $trip['stage'] !== 'searching');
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
            <?php if (dropoff_label($b)): ?><div class="summary-row"><span>مكان التسليم</span><strong><?php echo e(dropoff_label($b)); ?></strong></div><?php endif; ?>
            <?php if (!$is_renter): ?>
                <div class="summary-row"><span>الحاج</span><strong><?php echo e($b['renter_name']); ?></strong></div>
                <div class="summary-row"><span>جوال الحاج</span><strong dir="ltr"><a href="tel:<?php echo e(preg_replace('/\s/', '', full_phone(['phone' => $b['renter_phone'], 'country_code' => $b['renter_cc']]))); ?>"><?php echo e(full_phone(['phone' => $b['renter_phone'], 'country_code' => $b['renter_cc']])); ?></a></strong></div>
                <?php echo emergency_rows(emergency_contacts((int)$b['renter_id'])); ?>
                <?php echo access_row(access_needs_text($b['renter_access'] ?? null), full_phone(['phone' => $b['renter_phone'], 'country_code' => $b['renter_cc']])); ?>
                <?php if ($b['renter_has_condition']): ?><div class="summary-row"><span>حالة صحية</span><strong class="text-red"><?php echo e(condition_text(['has_condition' => 1, 'condition_type' => $b['renter_condition'], 'condition_note' => $b['renter_condition_note']]) ?: 'نعم'); ?></strong></div><?php endif; ?>
            <?php endif; ?>
            <div class="summary-row"><span>وقت الحجز</span><strong><?php echo fmt_time($b['created_at']); ?></strong></div>
            <?php if ($b['picked_up_at']): ?><div class="summary-row"><span>وقت الاستلام</span><strong><?php echo fmt_time($b['picked_up_at']); ?></strong></div><?php endif; ?>
            <?php if (!empty($b['due_at']) && in_array($st, ['active', 'overdue'], true)): ?><div class="summary-row"><span>آخر وقت للتسليم</span><strong><?php echo fmt_time($b['due_at']); ?></strong></div><?php endif; ?>
            <?php if ($b['ended_at']): ?><div class="summary-row"><span>وقت الانتهاء</span><strong><?php echo fmt_time($b['ended_at']); ?></strong></div><?php endif; ?>
            <?php if (($b['return_method'] ?? '') === 'handover' && $st === 'completed'): ?><div class="summary-row"><span>سُلّمت عند</span><strong><?php echo e(dropoff_label($b) ?: 'مكان الحاج'); ?></strong></div>
            <?php elseif ($b['return_zone_name']): ?><div class="summary-row"><span>أُرجعت إلى</span><strong><?php echo e($b['return_zone_name']); ?></strong></div><?php endif; ?>
            <button type="button" class="btn btn-ghost btn-sm" onclick="khA11y.read(document.querySelector('.ticket'))"><i class="fa-solid fa-volume-high"></i> اقرأ التذكرة بصوت</button>
        </div>

        <?php if ($tripOn || ($trip && $trip['stage'] === 'closed')): ?>
            <div class="form-card trip-card">
                <h4><i class="fa-solid fa-route"></i> رحلتك مع المتطوع<?php echo $trip['driver_name'] ? ': ' . e($trip['driver_name']) : ''; ?></h4>
                <?php echo trip_steps_html($trip); ?>
                <?php if ($is_renter && $trip['stage'] === 'searching'): ?>
                    <p class="muted center"><i class="fa-solid fa-spinner fa-spin"></i> نبحث لك عن أقرب متطوع. العربة #<?php echo (int)$b['cart_id']; ?> محجوزة لك في <?php echo e($b['zone_name']); ?>، وبيوصلك تنبيه أول ما يقبل متطوع طلبك.</p>
                <?php elseif ($is_renter && in_array($trip['stage'], ['accepted', 'cart_assigned'], true)): $pc = pilgrim_code($b); ?>
                    <div class="pilgrim-code">
                        <p class="muted"><?php echo $trip['stage'] === 'accepted' ? 'تم قبول طلبك، وانسندت للمتطوع العربة #' . (int)$trip['cart_id'] . '. هو رايح يستلمها من ' . e($b['zone_name']) . '، وما تحتاج تمسح شي.' : 'المتطوع جايك بالعربة #' . (int)$trip['cart_id'] . '. لما يوصل وريه هذا الرمز عشان يتأكد إنك صاحب الطلب.'; ?></p>
                        <div id="pcQr" data-code="<?php echo e($pc); ?>"></div>
                        <div class="muted">رمز الحاج</div><div class="code"><?php echo e($pc); ?></div>
                    </div>
                    <script src="<?php echo asset('assets/vendor/qr/qrcode.min.js'); ?>"></script>
                    <script>(function () { var el = document.getElementById('pcQr'); new QRCode(el, { text: el.dataset.code, width: 170, height: 170 }); el.setAttribute('role', 'img'); el.setAttribute('aria-label', 'رمز الحاج ' + el.dataset.code); setTimeout(function () { el.querySelectorAll('img').forEach(function (i) { i.alt = 'رمز الحاج'; }); }, 50); })();</script>
                <?php elseif ($is_renter && $trip['stage'] === 'met'): ?>
                    <p class="muted">المتطوع معك. لما توصل وجهتك هو اللي ينهي الرحلة ويرجّع العربة.</p>
                <?php elseif ($is_renter && in_array($trip['stage'], ['ended', 'closed'], true)): ?>
                    <p class="text-green"><i class="fa-solid fa-circle-check"></i> وصلت بالسلامة. المتطوع يرجّع العربة.</p>
                <?php endif; ?>
                <?php if ($tripOn): ?><script>setTimeout(function () { location.reload(); }, 25000);</script><?php endif; ?>
            </div>
        <?php endif; ?>

        <?php if ($selfFlow && $st === 'pending_pickup'): ?>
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
        <?php elseif ($selfFlow && $st === 'active'): ?>
            <div class="countdown-box">
                <span>الوقت المتبقي لتسليم العربة</span>
                <strong data-countdown="<?php echo max(0, (int)$b['due_seconds_left']); ?>" data-reload="1"></strong>
                <small>سلّمها في مكانك أو لأي باب حرم خلال <?php echo RETURN_DUE_HOURS; ?> ساعات من الاستلام</small>
            </div>
            <div class="step-guide">
                <h4><i class="fa-solid fa-rotate-left"></i> خلصت من العربة؟</h4>
                <ol>
                    <li>وصلت مكان التسليم (الفندق، نقطة الحافلات…)؟ اضغط <strong>«أبي أسلّم العربة هنا»</strong> تحت.</li>
                    <li>نحدد موقعك ونرسل تنبيه لأقرب المتطوعين، وتقدر تمشي على طول.</li>
                    <li>أو رجّعها لأي باب حرم وامسح QR المنطقة.</li>
                </ol>
            </div>
        <?php elseif ($st === 'overdue'): ?>
            <?php echo show_alert('مرّت أكثر من ' . RETURN_DUE_HOURS . ' ساعات على استلام العربة ولم تُسلَّم. سلّمها في مكانك بزر «أبي أسلّم العربة هنا» أو رجّعها لأي باب حرم، وفريق خطوة حاج بيتواصل معك.', 'error'); ?>
        <?php elseif ($st === 'handover'): $cl = booking_public($b)['collection']; ?>
            <div class="handover-wait">
                <h4><i class="fa-solid fa-hand-holding"></i> تسليم العربة في مكانك</h4>
                <?php echo handover_steps_html($cl); ?>
                <?php if ($cl && $cl['stage'] === 'searching'): ?>
                    <p class="muted"><i class="fa-solid fa-spinner fa-spin"></i> أرسلنا طلبك لأقرب المتطوعين. انتظر عند العربة.</p>
                <?php elseif ($cl && in_array($cl['stage'], ['on_way', 'arrived'], true)): ?>
                    <div class="summary-row"><span><?php echo $cl['stage'] === 'arrived' ? 'المتطوع عندك' : 'المتطوع الجاي'; ?></span><strong><?php echo e($cl['driver_name']); ?><br><a dir="ltr" style="white-space:nowrap" href="tel:<?php echo e(preg_replace('/\s/', '', (string)$cl['driver_phone'])); ?>"><?php echo e($cl['driver_phone']); ?></a></strong></div>
                    <?php if ($cl['stage'] === 'on_way' && $cl['eta_min']): ?><div class="summary-row"><span>يوصل خلال</span><strong>~<?php echo (int)$cl['eta_min']; ?> دقيقة</strong></div><?php endif; ?>
                <?php endif; ?>
                <?php if ($cl && $is_renter): ?>
                    <?php if ($cl['can_leave']): ?>
                        <?php echo show_alert('مرّت ' . (int)$cl['max_wait_min'] . ' دقيقة. لو ما وصل المتطوع تقدر تترك العربة عند ' . e($cl['place'] ?: 'النقطة') . '، وفريق خطوة حاج يتابعها.', 'warning'); ?>
                        <form method="POST" onsubmit="return confirm('بتترك العربة هنا وينقفل حجزك؟');"><?php echo csrf_field(); ?><input type="hidden" name="action" value="handover_leave">
                            <button class="btn btn-outline btn-block"><i class="fa-solid fa-person-walking"></i> ما وصل المتطوع: أترك العربة عند النقطة</button></form>
                    <?php else: ?>
                        <p class="muted small-text">أقصى انتظار <?php echo (int)$cl['max_wait_min']; ?> دقيقة. لو ما وصل أحد تقدر تترك العربة بعد <span class="wait-timer" data-countdown="<?php echo (int)$cl['leave_in_seconds']; ?>" data-reload="1"></span></p>
                    <?php endif; ?>
                <?php endif; ?>
                <small class="muted">الصفحة تتحدث تلقائيًا.</small>
            </div>
            <script>setTimeout(function () { location.reload(); }, 20000);</script>
        <?php elseif ($st === 'expired'): ?>
            <?php echo show_alert('انتهت مهلة الاستلام (' . PICKUP_TIMEOUT_MIN . ' دقيقة) وانلغى الحجز، والعربة رجعت متاحة.', 'warning'); ?>
        <?php endif; ?>

        <?php if ($tripOn && !$selfFlow && $is_renter && $st === 'pending_pickup'): ?>
            <form method="POST" onsubmit="return confirm('متأكد تبي تلغي الحجز؟');"><?php echo csrf_field(); ?><input type="hidden" name="action" value="cancel">
                <button class="btn btn-outline btn-block text-red"><i class="fa-solid fa-xmark"></i> إلغاء الحجز</button></form>
        <?php endif; ?>
        <?php if ($selfFlow && in_array($st, ['pending_pickup', 'active', 'overdue'], true)): $pick = $st === 'pending_pickup'; ?>
            <div class="action-row">
                <button type="button" class="btn <?php echo $pick ? 'btn-primary' : 'btn-outline'; ?> btn-lg" onclick="openScan()"><i class="fa-solid fa-<?php echo $pick ? 'hand-holding' : 'qrcode'; ?>"></i> <?php echo $pick ? 'استلام العربة' : 'إرجاع لباب حرم (QR)'; ?></button>
                <?php if ($pick && $is_renter): ?>
                    <form method="POST" onsubmit="return confirm('متأكد تبي تلغي الحجز؟ العربة بترجع متاحة لغيرك.');"><?php echo csrf_field(); ?><input type="hidden" name="action" value="cancel">
                        <button class="btn btn-outline btn-lg text-red"><i class="fa-solid fa-xmark"></i> إلغاء الحجز</button></form>
                <?php endif; ?>
            </div>
            <div class="scan-box" id="scanBox" hidden>
                <h4><i class="fa-solid fa-qrcode"></i> <?php echo $pick ? 'امسح QR نقطة الاستلام (' . e($b['zone_name']) . ')' : 'امسح QR نقطة التسليم (أي منطقة)'; ?></h4>
                <p class="muted small-text">QR معلّق في كل نقطة. افتح الكاميرا ووجّهها عليه، أو اكتب الكود المطبوع تحته.</p>
                <button type="button" class="btn btn-primary btn-block" onclick="startScan()"><i class="fa-solid fa-camera"></i> فتح الكاميرا</button>
                <div id="reader" hidden></div>
                <form method="GET" action="scan.php" class="manual-code">
                    <input type="text" name="code" class="form-control" placeholder="أو اكتب كود النقطة (يبدأ بـ KZ)" required>
                    <button class="btn btn-outline">متابعة</button>
                </form>
            </div>
        <?php endif; ?>

        <?php if ($selfFlow && in_array($st, ['active', 'overdue'], true)): $dl = dropoff_label($b); ?>
            <div class="driver-box handover-box">
                <h4><i class="fa-solid fa-location-crosshairs"></i> سلّم العربة في مكانك</h4>
                <?php if ($dl): ?>
                    <div class="summary-row"><span><i class="fa-solid fa-location-dot"></i> <?php echo e($dl); ?></span>
                        <?php if (isset($b['dropoff_lat'])): ?><strong><a target="_blank" rel="noopener" href="https://www.google.com/maps/dir/?api=1&destination=<?php echo $b['dropoff_lat'] . ',' . $b['dropoff_lng']; ?>">الطريق</a></strong><?php endif; ?></div>
                <?php endif; ?>
                <p class="muted small-text">لما توصل وتوقف العربة اضغط الزر. نحدد موقعك ونرسل تنبيه لأقرب المتطوعين، يجون يستلمونها ويأكدون. ما تحتاج تنتظر.</p>
                <form method="POST" id="handoverForm"><?php echo csrf_field(); ?><input type="hidden" name="action" value="handover">
                    <input type="hidden" name="lat" id="hoLat"><input type="hidden" name="lng" id="hoLng">
                    <select name="condition" class="form-control"><option value="good">العربة سليمة</option><option value="damaged">فيها عطل</option></select>
                    <input type="text" name="note" class="form-control" maxlength="255" placeholder="ملاحظة للمتطوع (اختياري): مثال عند بوابة الفندق">
                    <button class="btn btn-primary btn-block btn-lg" id="hoBtn"><i class="fa-solid fa-hand-point-up"></i> أبي أسلّم العربة هنا</button>
                </form>
            </div>
            <script>
            document.getElementById('handoverForm').addEventListener('submit', function (ev) {
                var f = this;
                if (f.dataset.go) return;
                ev.preventDefault();
                if (!confirm('متأكد تبي تسلّم العربة هنا؟ بنرسل موقعك لأقرب المتطوعين.')) return;
                var btn = document.getElementById('hoBtn'); btn.disabled = true; btn.innerHTML = '<i class="fa-solid fa-spinner fa-spin"></i> نحدد موقعك…';
                function send() { f.dataset.go = 1; f.submit(); }
                if (!navigator.geolocation) return send();
                navigator.geolocation.getCurrentPosition(function (p) {
                    document.getElementById('hoLat').value = p.coords.latitude; document.getElementById('hoLng').value = p.coords.longitude; send();
                }, send, { enableHighAccuracy: true, timeout: 10000, maximumAge: 60000 });
            });
            </script>
        <?php endif; ?>

        <?php if ($is_renter && in_array($st, ['pending_pickup', 'active', 'overdue', 'handover'], true)): ?>
        <?php $deafMe = (bool)array_intersect(['deaf', 'mute'], access_needs_array($b['renter_access'] ?? null)); ?>
        <form method="POST" id="sosForm" class="sos-box"><?php echo csrf_field(); ?><input type="hidden" name="action" value="sos">
            <input type="hidden" name="lat" id="sosLat"><input type="hidden" name="lng" id="sosLng">
            <button class="btn btn-block sos-btn"><i class="fa-solid fa-hand"></i> أحتاج مساعدة الحين</button>
            <small class="muted">يوصل تنبيه عاجل لفريق خطوة حاج<?php echo $b['driver_id'] ? ' ولمتطوعك' : ''; ?> مع موقعك. للحالات الخطيرة اتصل على 911.</small>
        </form>
        <script>
        document.getElementById('sosForm').addEventListener('submit', function (ev) {
            var f = this; if (f.dataset.go) return; ev.preventDefault();
            if (!confirm('نرسل طلب مساعدة عاجل لفريق خطوة حاج؟')) return;
            function send() { f.dataset.go = 1; f.submit(); }
            if (!navigator.geolocation) return send();
            navigator.geolocation.getCurrentPosition(function (p) { document.getElementById('sosLat').value = p.coords.latitude; document.getElementById('sosLng').value = p.coords.longitude; send(); }, send, { timeout: 8000 });
        });
        </script>
        <details class="driver-box" <?php echo $deafMe ? 'open' : ''; ?>>
            <summary><strong><i class="fa-solid fa-hands"></i> بطاقة التواصل</strong> <small class="muted">لذوي الإعاقة السمعية وصعوبة النطق: اضغط الصورة وتطلع كبيرة على الشاشة، ورّها للمتطوع</small></summary>
            <div style="margin-top:10px"><?php echo talk_cards((int)$b['cart_id'], 'khTalk'); ?></div>
        </details>
        <div class="talk-big" id="talkBig" hidden onclick="this.hidden=true" role="dialog" aria-label="بطاقة التواصل"></div>
        <script>function khTalk(el) { khTalkFill(document.getElementById('talkBig'), el); }</script>
        <?php endif; ?>

        <?php if ($is_renter): ?>
        <div class="driver-box">
            <h4><i class="fa-solid fa-hand-holding-heart"></i> المتطوع الدفّاع</h4>
            <?php if ($b['driver_id']): ?>
                <div class="person-row">
                    <?php echo render_avatar($b['driver_photo'], 52); ?>
                    <div><strong><?php echo e($b['driver_name']); ?></strong><?php if (!empty(booking_public($b)['driver']['sign_language'])): ?> <span class="pill ok"><i class="fa-solid fa-hands"></i> يعرف لغة الإشارة</span><?php endif; ?>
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


        <?php if ($is_renter && ($st === 'completed' || ($trip && in_array($trip['stage'], ['ended', 'closed'], true))) && !$rated): ?>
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
        var m = text.match(/K[ZC][0-9A-Z]{4,18}/i);
        location.href = 'scan.php?code=' + encodeURIComponent(m ? m[0] : text);
    }).catch(function () { alert('ما قدرنا نفتح الكاميرا. اسمح بالوصول للكاميرا أو اكتب الكود.'); });
}
</script>
<?php require_once 'includes/footer.php'; ?>
