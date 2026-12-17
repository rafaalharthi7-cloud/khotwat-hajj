<?php
require_once 'includes/db_connect.php';
require_once 'includes/functions.php';
$me = require_role('driver');

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    csrf_check();
    $a = $_POST['action'] ?? '';
    if ($a === 'online')       [$ok, $msg] = driver_set_online($me['user_id'], true, (int)($_POST['zone_id'] ?? 0), (int)($_POST['hours'] ?? 2));
    elseif ($a === 'extend')   [$ok, $msg] = shift_extend($me['user_id'], 1);
    elseif ($a === 'goal')     [$ok, $msg] = set_daily_goal($me['user_id'], $_POST['goal'] ?? 0);
    elseif ($a === 'trip_arrive')  [$ok, $msg] = trip_arrive($me['user_id']);
    elseif ($a === 'trip_release') [$ok, $msg] = trip_release($me['user_id']);
    elseif ($a === 'offline')  [$ok, $msg] = driver_set_online($me['user_id'], false);
    elseif ($a === 'accept')   [$ok, $msg] = driver_respond($me['user_id'], (int)$_POST['request_id'], true);
    elseif ($a === 'reject')   [$ok, $msg] = driver_respond($me['user_id'], (int)$_POST['request_id'], false);
    elseif ($a === 'collect_accept')  [$ok, $msg] = collection_accept($me['user_id'], (int)$_POST['collection_id']);
    elseif ($a === 'collect_release') [$ok, $msg] = collection_release($me['user_id'], (int)$_POST['collection_id']);
    elseif ($a === 'trip_cart') [$ok, $msg] = trip_scan_cart($me['user_id'], $_POST['code'] ?? '');
    elseif ($a === 'trip_meet') [$ok, $msg] = trip_meet($me['user_id'], $_POST['code'] ?? '');
    elseif ($a === 'trip_end')  [$ok, $msg] = trip_end($me['user_id'], $_POST['lat'] ?? null, $_POST['lng'] ?? null);
    elseif ($a === 'collect_arrive')  [$ok, $msg] = collection_arrive($me['user_id'], (int)$_POST['collection_id']);
    elseif ($a === 'location') { driver_update_location($me['user_id'], $_POST['lat'] ?? null, $_POST['lng'] ?? null); header('Content-Type: application/json'); echo '{"ok":true}'; exit; }
    elseif ($a === 'collect_finish')  [$ok, $msg] = collection_finish($me['user_id'], (int)$_POST['collection_id'], $_POST['code'] ?? '');
    else { $ok = false; $msg = 'إجراء غير صحيح.'; }
    flash($msg, $ok ? 'success' : 'error');
    redirect('driver_requests.php');
}
$d = driver_dashboard($me['user_id']);
// المتطوع يقف عند أبواب الحرم أو محطات تنزيل الحافلات (نقاط الحج للحملات فقط)
$zones = array_filter(zone_overview(), function ($z) { return $z['status'] !== 'closed' && in_array($z['zone_type'] ?? 'gate', ['gate', 'bus', 'district'], true); });
$task = $d['current_task'];
$hs = $d['stats'];
$isDelTask = $task && !empty($task['service']);
$coll = $d['current_collection'];
$page_title = 'لوحة المتطوع';
require_once 'includes/header.php';
?>
<div class="kz-wrap">
    <div class="profile-head">
        <?php echo render_avatar($me['photo_url'], 64); ?>
        <div><h2><?php echo e($me['full_name']); ?></h2>
            <span class="muted">متطوع دفّاع · <?php echo (int)$d['completed_count']; ?> مهمة منجزة<?php echo $d['rating'] ? ' · ' . render_stars($d['rating']) . ' ' . $d['rating'] : ''; ?></span></div>
    </div>

    <form method="POST" class="form-card availability <?php echo $d['is_online'] ? 'on' : ''; ?>">
        <?php echo csrf_field(); ?>
        <?php if ($d['is_online']): ?>
            <div class="avail-row"><span class="dot-live"></span><div><strong>أنت متاح لاستقبال الطلبات</strong>
                <small>في منطقة <?php echo e(row("SELECT zone_name FROM `ZONE` WHERE zone_id = ?", 'i', [(int)$d['current_zone_id']])['zone_name'] ?? ''); ?>
                <?php if ($hs['shift_seconds_left'] !== null): ?> · باقي على نهاية مناوبتك <b data-countdown="<?php echo (int)$hs['shift_seconds_left']; ?>" data-reload="1"></b><?php endif; ?></small></div></div>
            <div class="btn-row">
                <button class="btn btn-outline" name="action" value="extend" type="submit"><i class="fa-solid fa-clock-rotate-left"></i> مدّد ساعة</button>
                <button class="btn btn-ghost" name="action" value="offline" type="submit">إنهاء المناوبة</button>
            </div>
            <small class="muted">خلّ الصفحة مفتوحة والموقع مفعّل عشان توصلك الطلبات وتنحسب ساعاتك.</small>
        <?php else: ?>
            <div class="avail-row"><span class="dot-off"></span><div><strong>أنت غير متاح حاليًا</strong><small>حدد منطقتك ومدة مناوبتك وابدأ استقبال الطلبات</small></div></div>
            <input type="hidden" name="action" value="online">
            <label class="muted">كم ساعة بتتطوع الحين؟</label>
            <div class="shift-pick">
                <?php foreach (shift_hours_options() as $h => $lbl): ?><label><input type="radio" name="hours" value="<?php echo $h; ?>" <?php echo $h === 2 ? 'checked' : ''; ?>><?php echo e($lbl); ?></label><?php endforeach; ?>
            </div>
            <select name="zone_id" class="form-control" required>
                <option value="">أنا الآن في منطقة…</option>
                <?php foreach ($zones as $z): ?><option value="<?php echo (int)$z['zone_id']; ?>" <?php echo (int)$d['current_zone_id'] === (int)$z['zone_id'] ? 'selected' : ''; ?>><?php echo e($z['zone_name']); ?></option><?php endforeach; ?>
            </select>
            <button class="btn btn-primary btn-block btn-lg"><i class="fa-solid fa-power-off"></i> متاح للتطوع</button>
        <?php endif; ?>
    </form>

    <div class="form-card hours-card">
        <h4><i class="fa-solid fa-hourglass-half"></i> ساعات تطوعك</h4>
        <div class="hours-grid">
            <div><strong><?php echo e(fmt_hours($hs['today_seconds'])); ?></strong><small>اليوم</small></div>
            <div><strong><?php echo e(fmt_hours($hs['total_seconds'])); ?></strong><small>الإجمالي</small></div>
            <div><strong><?php echo (int)$hs['tasks']; ?></strong><small>مهمة منجزة</small></div>
        </div>
        <?php if ($hs['goal_seconds']): ?>
            <div class="bar" role="progressbar" aria-valuenow="<?php echo (int)$hs['goal_pct']; ?>" aria-valuemin="0" aria-valuemax="100"><i style="width:<?php echo (int)$hs['goal_pct']; ?>%"></i></div>
            <small class="muted">هدفك اليوم <?php echo e(fmt_hours($hs['goal_seconds'])); ?> — أنجزت <?php echo (int)$hs['goal_pct']; ?>%<?php echo $hs['goal_pct'] >= 100 ? ' 🎉' : ''; ?></small>
        <?php endif; ?>
        <details style="margin-top:8px"><summary class="muted small-text">هدف يومي (اختياري)</summary>
            <form method="POST" class="manual-code" style="margin-top:6px"><?php echo csrf_field(); ?><input type="hidden" name="action" value="goal">
                <select name="goal" class="form-control" aria-label="الهدف اليومي"><option value="0">بدون هدف</option>
                    <?php foreach ([1, 2, 3, 4, 5, 6] as $g) echo '<option value="' . $g . '"' . ((int)round(($hs['goal_seconds'] ?? 0) / 3600) === $g ? ' selected' : '') . '>' . $g . ' ' . ($g === 1 ? 'ساعة' : ($g === 2 ? 'ساعتين' : 'ساعات')) . '</option>'; ?></select>
                <button class="btn btn-outline">حفظ</button></form>
        </details>
        <small class="muted">تنحسب الساعات وأنت في مناوبة، داخل منطقة الخدمة، والصفحة مفتوحة وموقعك مفعّل.</small>
    </div>

    <?php if ($task): ?>
        <h3 class="section-title small">مهمتك الحالية</h3>
        <div class="ticket">
            <div class="ticket-head"><div><small>حجز #<?php echo $task['booking_id']; ?> · العربة <?php echo $task['cart_id']; ?></small><h2><?php echo e($task['renter']['full_name']); ?></h2></div><?php echo status_badge($task['status']); ?></div>
            <div class="ticket-body">
                <div class="summary-row"><span>المنطقة</span><strong><?php echo e($task['zone_name']); ?></strong></div>
                <?php if (!empty($task['renter']['age'])): ?><div class="summary-row"><span>العمر</span><strong><?php echo (int)$task['renter']['age']; ?> سنة</strong></div><?php endif; ?>
                <div class="summary-row"><span>جوال الحاج</span><strong dir="ltr"><a href="tel:<?php echo e(str_replace(' ', '', $task['renter']['phone'])); ?>"><?php echo e($task['renter']['phone']); ?></a></strong></div>
                <?php echo access_row($task['renter']['access_text'] ?? null, $task['renter']['phone']); ?>
                <?php if ($task['renter']['has_condition']): ?><div class="summary-row"><span>حالة صحية</span><strong class="text-red"><?php echo e($task['renter']['condition_text'] ?: 'نعم'); ?></strong></div><?php endif; ?>
                <?php echo emergency_rows($task['renter']['emergency_contacts'] ?? []); ?>
                <?php if ($task['renter']['blood_type']): ?><div class="summary-row"><span>فصيلة الدم</span><strong dir="ltr"><?php echo e($task['renter']['blood_type']); ?></strong></div><?php endif; ?>
            </div>
            <?php $tr = $task['trip']; $stage = $tr['stage'] ?? null; ?>
            <?php if ($isDelTask && in_array($stage, ['accepted', 'cart_assigned'], true)): $lv = $task['delivery']; $arr = !empty($tr['arrived_at']);
                  $pLat = $task['pickup_lat']; $pLng = $task['pickup_lng']; $dep = $lv['depot']; ?>
            <div class="ticket-body">
                <div class="summary-row"><span>المطلوب</span><strong><span class="svc-tag"><?php echo $task['service'] === 'push' ? '<i class="fa-solid fa-person-walking-luggage"></i> وصّل العربة وادفعها مع الحاج' : '<i class="fa-solid fa-wheelchair"></i> سلّم العربة للحاج فقط'; ?></span></strong></div>
                <div class="summary-row"><span>مكان الحاج</span><strong><?php echo e($task['pickup_note'] ?: 'على الخريطة'); ?></strong></div>
            </div>
            <?php echo delivery_steps_html($arr ? 'arrived' : $stage, $tr); ?>
            <div id="taskMap" class="live-map" aria-label="خريطة المهمة"></div>
            <div class="task-step <?php echo $stage === 'accepted' ? 'on' : 'done'; ?>">
                <h4><b>1</b> خذ العربة #<?php echo (int)$task['cart_id']; ?> من «<?php echo e($task['zone_name']); ?>»</h4>
                <?php if ($stage === 'accepted'): ?>
                <?php $cartLeft = scalar("SELECT GREATEST(0, " . (TRIP_CART_MAX_MIN * 60) . " - TIMESTAMPDIFF(SECOND, accepted_at, NOW())) FROM TRIP_ASSIGNMENT WHERE booking_id = ? AND stage = 'accepted'", 'i', [(int)$task['booking_id']]); $cartLeft = $cartLeft === null ? null : (int)$cartLeft; ?>
                <?php if ($cartLeft !== null): ?><div class="countdown-box <?php echo $cartLeft <= 180 ? 'urgent' : ''; ?>"><span>باقي لمسح العربة</span><strong data-countdown="<?php echo $cartLeft; ?>" data-reload="1"></strong><small>بعدها تنتقل المهمة لمتطوع ثاني</small></div><?php endif; ?>
                <p class="muted small-text">روح لنقطة التوزيع وامسح الـ QR الملصق على العربة خلال <?php echo TRIP_CART_MAX_MIN; ?> دقايق من القبول، وإلا تنسحب المهمة منك لمتطوع ثاني. (لو العربة المحجوزة مو موجودة، امسح أي عربة متاحة في نفس النقطة.)</p>
                <?php if ($dep): ?><a class="btn btn-outline btn-block" target="_blank" rel="noopener" href="https://www.google.com/maps/dir/?api=1&travelmode=walking&destination=<?php echo $dep['lat'] . ',' . $dep['lng']; ?>"><i class="fa-solid fa-diamond-turn-right"></i> الطريق لـ<?php echo e($task['zone_name']); ?></a><?php endif; ?>
                <form method="POST" class="trip-action" id="tripForm" style="margin-top:8px"><?php echo csrf_field(); ?><input type="hidden" name="action" value="trip_cart">
                    <button type="button" class="btn btn-primary btn-block btn-lg" onclick="khTripScan()"><i class="fa-solid fa-camera"></i> امسح QR العربة</button>
                    <div id="tripReader" hidden></div>
                    <div class="manual-code"><input type="text" name="code" id="tripCode" class="form-control" dir="ltr" placeholder="أو اكتب كود العربة (KC…)" aria-label="كود العربة"><button class="btn btn-outline">تأكيد</button></div>
                </form>
                <form method="POST" onsubmit="return confirm('تعتذر عن المهمة؟ بترجع لباقي المتطوعين.');"><?php echo csrf_field(); ?><input type="hidden" name="action" value="trip_release"><button class="btn btn-ghost btn-block">اعتذار عن المهمة</button></form>
                <?php endif; ?>
            </div>
            <div class="task-step <?php echo $stage === 'cart_assigned' ? 'on' : ''; ?>">
                <h4><b>2</b> وصّل العربة للحاج</h4>
                <?php if ($stage === 'cart_assigned'): ?>
                    <p class="muted small-text">المسافة للحاج: <b id="tkDist"><?php echo e(fmt_meters($lv['distance_m'])); ?></b>. لو ما لقيته اتصل عليه<?php echo !empty($task['renter']['access_text']) ? ' (انتبه لطريقة التواصل تحت)' : ''; ?>.</p>
                    <a class="btn btn-outline btn-block" id="tkRoute" target="_blank" rel="noopener" href="https://www.google.com/maps/dir/?api=1&travelmode=walking&destination=<?php echo $pLat . ',' . $pLng; ?>"><i class="fa-solid fa-diamond-turn-right"></i> الطريق لمكان الحاج</a>
                    <?php if (!$arr): ?>
                    <form method="POST" style="margin-top:8px"><?php echo csrf_field(); ?><input type="hidden" name="action" value="trip_arrive">
                        <button class="btn btn-primary btn-block btn-lg"><i class="fa-solid fa-location-dot"></i> وصلت عند الحاج</button></form>
                    <?php endif; ?>
                <?php endif; ?>
            </div>
            <div class="task-step <?php echo $arr ? 'on' : ''; ?>">
                <h4><b>3</b> سلّم العربة</h4>
                <?php if ($stage === 'cart_assigned'): ?>
                    <p class="muted small-text">خلّ الحاج يمسح QR العربة من تذكرته، والتسليم يتأكد تلقائيًا. لو ما قدر، امسح أنت «رمز الحاج» من تذكرته:</p>
                    <form method="POST" class="trip-action" id="meetForm"><?php echo csrf_field(); ?><input type="hidden" name="action" value="trip_meet">
                        <button type="button" class="btn btn-outline btn-block" onclick="khMeetScan()"><i class="fa-solid fa-camera"></i> امسح رمز الحاج</button>
                        <div id="meetReader" hidden></div>
                        <div class="manual-code"><input type="text" name="code" id="meetCode" class="form-control" dir="ltr" placeholder="أو اكتب رمز الحاج (KP…)" aria-label="رمز الحاج"><button class="btn btn-outline">تأكيد</button></div>
                    </form>
                <?php endif; ?>
            </div>
            <link rel="stylesheet" href="<?php echo asset('assets/vendor/leaflet/leaflet.css'); ?>">
            <script src="<?php echo asset('assets/vendor/leaflet/leaflet.js'); ?>"></script>
            <script src="<?php echo asset('assets/js/khmap.js'); ?>"></script>
            <script src="<?php echo asset('assets/vendor/qr/html5-qrcode.min.js'); ?>"></script>
            <script>
            (function () {
                var LV = <?php echo json_encode($lv, JSON_UNESCAPED_UNICODE | JSON_HEX_TAG | JSON_HEX_AMP | JSON_HEX_APOS | JSON_HEX_QUOT); ?>;
                var me = <?php $mp = driver_point((int)$me['user_id']); echo json_encode($mp && $mp['lat'] !== null ? ['lat' => (float)$mp['lat'], 'lng' => (float)$mp['lng']] : null); ?>;
                var map = KHMap.base(document.getElementById('taskMap'), LV.pilgrim.lat, LV.pilgrim.lng, 17);
                if (!map) { document.getElementById('taskMap').innerHTML = '<p class="muted center" style="padding:30px">ما قدرنا نحمّل الخريطة. استخدم أزرار «الطريق».</p>'; return; }
                var ic = KHMap.icons(), mP = L.marker([LV.pilgrim.lat, LV.pilgrim.lng], { icon: ic.pilgrim, title: 'الحاج' }).addTo(map).bindPopup('الحاج' + (LV.pilgrim.note ? ': ' + KHMap.esc(LV.pilgrim.note) : ''));
                var mMe = me ? L.marker([me.lat, me.lng], { icon: ic.volunteer, title: 'أنت' }).addTo(map).bindPopup('أنت') : null;
                var pts = [[LV.pilgrim.lat, LV.pilgrim.lng]];
                if (LV.depot && LV.stage === 'accepted') { L.marker([LV.depot.lat, LV.depot.lng], { icon: ic.depot(null), title: LV.depot.name }).addTo(map).bindPopup('خذ العربة #' + LV.cart_id + ' من ' + KHMap.esc(LV.depot.name)); pts.push([LV.depot.lat, LV.depot.lng]); }
                if (me) pts.push([me.lat, me.lng]);
                KHMap.fit(map, pts, 18);
                // الحاج ممكن يحدّث موقعه: نتابعه
                KHMap.poll('live.php?booking=<?php echo (int)$task['booking_id']; ?>', 10000, function (d) {
                    if (d.status !== 'pending_pickup') { location.reload(); return; }
                    var L2 = d.live; if (L2.pilgrim) { mP.setLatLng([L2.pilgrim.lat, L2.pilgrim.lng]); var r = document.getElementById('tkRoute'); if (r) r.href = KHMap.dirUrl(L2.pilgrim.lat, L2.pilgrim.lng); }
                    if (L2.volunteer && L2.volunteer.lat != null) { if (mMe) mMe.setLatLng([L2.volunteer.lat, L2.volunteer.lng]); else mMe = L.marker([L2.volunteer.lat, L2.volunteer.lng], { icon: ic.volunteer }).addTo(map); }
                    var dd = document.getElementById('tkDist'); if (dd && L2.distance_m != null) dd.textContent = KHMap.meters(L2.distance_m);
                }, LV.stage);
            })();
            function khScanInto(boxId, inputId, formId, re) {
                var box = document.getElementById(boxId); box.hidden = false;
                if (typeof Html5Qrcode === 'undefined') { alert('اكتب الكود يدويًا.'); return; }
                var q = new Html5Qrcode(boxId);
                q.start({ facingMode: 'environment' }, { fps: 10, qrbox: 230 }, function (txt) {
                    q.stop(); var m = txt.match(re); document.getElementById(inputId).value = m ? m[0] : txt; document.getElementById(formId).submit();
                }).catch(function () { box.hidden = true; alert('ما قدرنا نفتح الكاميرا، اكتب الكود يدويًا.'); });
            }
            function khTripScan() { khScanInto('tripReader', 'tripCode', 'tripForm', /KC[0-9A-Z]{4,18}/i); }
            function khMeetScan() { khScanInto('meetReader', 'meetCode', 'meetForm', /KP[0-9]+X[0-9A-Z]{0,4}/i); }
            </script>
            <?php elseif ($stage === 'accepted' || $stage === 'cart_assigned'): $isCart = $stage === 'accepted'; echo trip_steps_html($tr); ?>
            <form method="POST" class="trip-action" id="tripForm">
                <?php echo csrf_field(); ?><input type="hidden" name="action" value="<?php echo $isCart ? 'trip_cart' : 'trip_meet'; ?>">
                <p class="muted"><?php echo $isCart ? '1) النظام أسند لك العربة #' . (int)$task['cart_id'] . ' في «' . e($task['zone_name']) . '». روح لها وامسح الـ QR الملصق عليها عشان تأكد استلامها.' : '2) لما توصل للحاج، اطلب منه يفتح تذكرته وامسح «رمز الحاج».'; ?></p>
                <button type="button" class="btn btn-primary btn-block btn-lg" onclick="khTripScan()"><i class="fa-solid fa-camera"></i> <?php echo $isCart ? 'امسح QR العربة' : 'امسح رمز الحاج'; ?></button>
                <div id="tripReader" hidden></div>
                <div class="manual-code"><input type="text" name="code" id="tripCode" class="form-control" dir="ltr" placeholder="<?php echo $isCart ? 'أو اكتب كود العربة (KC…)' : 'أو اكتب رمز الحاج (KP…)'; ?>" aria-label="الكود"><button class="btn btn-outline">تأكيد</button></div>
            </form>
            <script src="<?php echo asset('assets/vendor/qr/html5-qrcode.min.js'); ?>"></script>
            <script>
            function khTripScan() {
                var box = document.getElementById('tripReader'); box.hidden = false;
                var q = new Html5Qrcode('tripReader');
                q.start({ facingMode: 'environment' }, { fps: 10, qrbox: 230 }, function (txt) {
                    q.stop(); document.getElementById('tripCode').value = txt; document.getElementById('tripForm').submit();
                }).catch(function () { box.hidden = true; alert('ما قدرنا نفتح الكاميرا، اكتب الكود يدويًا.'); });
            }
            </script>
            <?php elseif ($stage === 'met'): echo $isDelTask ? delivery_steps_html('met', $tr) : trip_steps_html($tr); ?>
            <form method="POST" id="endForm"><?php echo csrf_field(); ?><input type="hidden" name="action" value="trip_end"><input type="hidden" name="lat" id="endLat"><input type="hidden" name="lng" id="endLng">
                <p class="muted">3) لما توصّل الحاج لوجهته<?php echo $task['dropoff_label'] ? ' (' . e($task['dropoff_label']) . ')' : ''; ?>، أنهِ الرحلة.</p>
                <button type="button" class="btn btn-primary btn-block btn-lg" onclick="khEnd()"><i class="fa-solid fa-flag-checkered"></i> إنهاء الرحلة</button></form>
            <script>function khEnd(){var f=document.getElementById('endForm');if(!navigator.geolocation)return f.submit();navigator.geolocation.getCurrentPosition(function(p){endLat.value=p.coords.latitude;endLng.value=p.coords.longitude;f.submit();},function(){f.submit();},{timeout:6000});}</script>
            <?php else: ?>
            <a href="ticket.php?id=<?php echo $task['booking_id']; ?>" class="btn btn-primary btn-block"><i class="fa-solid fa-qrcode"></i> <?php echo $task['status'] === 'pending_pickup' ? 'استلام العربة (مسح QR)' : '4) رجّع العربة لأقرب منطقة (مسح QR المنطقة)'; ?></a>
            <?php endif; ?>
        </div>
    <?php endif; ?>

    <?php if ($coll): ?>
        <h3 class="section-title small"><i class="fa-solid fa-location-crosshairs"></i> مهمتك: استلام عربة سلّمها حاج</h3>
        <div class="ticket">
            <div class="ticket-head"><div><small>العربة #<?php echo $coll['cart_id']; ?></small><h2><?php echo e($coll['from_zone_name']); ?></h2></div></div>
            <div class="ticket-body">
                <div class="summary-row"><span>المطلوب</span><strong>روح لمكان الحاج، واستلم العربة منه، وامسح QR الملصق على العربة</strong></div>
                <?php if (!empty($coll['pilgrim_name'])): ?><div class="summary-row"><span>الحاج</span><strong><?php echo e($coll['pilgrim_name']); ?> · <a dir="ltr" href="tel:<?php echo e(preg_replace('/\s/', '', $coll['pilgrim_phone'])); ?>"><?php echo e($coll['pilgrim_phone']); ?></a></strong></div><?php endif; ?>
                <?php if (!empty($coll['note'])): ?><div class="summary-row"><span>ملاحظة الحاج</span><strong><?php echo e($coll['note']); ?></strong></div><?php endif; ?>
                <?php if ($coll['cart_condition'] === 'damaged'): ?><div class="summary-row"><span>حالة العربة</span><strong class="text-red">بلّغ الحاج عن عطل</strong></div><?php endif; ?>
                <?php if ($coll['lat'] !== null): ?><div class="summary-row"><span>موقع الحاج</span><strong><a target="_blank" rel="noopener" href="https://www.google.com/maps/dir/?api=1&destination=<?php echo $coll['lat'] . ',' . $coll['lng']; ?>">افتح الطريق في الخرائط</a></strong></div><?php endif; ?>
                <?php if (!empty($coll['hotel_name'])): ?><div class="summary-row"><span>فندقه (احتياط)</span><strong><?php echo e($coll['hotel_name']); ?><?php if ($coll['hotel_lat'] !== null): ?> · <a target="_blank" rel="noopener" href="https://www.google.com/maps/dir/?api=1&destination=<?php echo $coll['hotel_lat'] . ',' . $coll['hotel_lng']; ?>">الطريق</a><?php endif; ?></strong></div><?php endif; ?>
            </div>
            <?php $arrived = (bool)scalar("SELECT arrived_at IS NOT NULL FROM CART_COLLECTION WHERE collection_id = ?", 'i', [(int)$coll['collection_id']]); ?>
            <?php if (!$arrived): ?><form method="POST" style="margin-bottom:8px"><?php echo csrf_field(); ?><input type="hidden" name="action" value="collect_arrive"><input type="hidden" name="collection_id" value="<?php echo (int)$coll['collection_id']; ?>">
                <button class="btn btn-outline btn-block"><i class="fa-solid fa-location-dot"></i> وصلت لمكان الحاج</button></form><?php endif; ?>
            <a href="scan.php" class="btn btn-primary btn-block btn-lg"><i class="fa-solid fa-qrcode"></i> امسح QR العربة #<?php echo $coll['cart_id']; ?> (استلمتها)</a>
            <p class="muted small-text">الحاج ما يمشي لين تمسح QR العربة. أو اكتب الكود المطبوع تحت الـ QR على العربة:</p>
            <form method="POST" class="manual-code"><?php echo csrf_field(); ?><input type="hidden" name="action" value="collect_finish"><input type="hidden" name="collection_id" value="<?php echo $coll['collection_id']; ?>">
                <input type="text" name="code" class="form-control" placeholder="كود العربة (KC…)" required dir="ltr">
                <button class="btn btn-outline">تأكيد</button>
            </form>
            <form method="POST" style="margin-top:8px"><?php echo csrf_field(); ?><input type="hidden" name="action" value="collect_release"><input type="hidden" name="collection_id" value="<?php echo $coll['collection_id']; ?>">
                <button class="btn btn-ghost btn-block">اعتذار عن المهمة</button></form>
        </div>
    <?php endif; ?>

    <?php if ($d['collections']): ?>
        <h3 class="section-title small"><i class="fa-solid fa-location-dot"></i> عربات بانتظار الاستلام <span class="count-pill"><?php echo count($d['collections']); ?></span></h3>
        <?php foreach ($d['collections'] as $c): ?>
            <div class="form-card offer">
                <div class="offer-top"><strong><i class="fa-solid fa-location-dot"></i> <?php echo e($c['from_zone_name']); ?></strong>
                    <span class="muted">العربة #<?php echo $c['cart_id']; ?> · من <?php echo (int)$c['minutes_waiting']; ?> دقيقة</span></div>
                <p>حاج سلّم العربة هنا.<?php if ($c['distance_m'] !== null): ?> تبعد عنك تقريبًا <strong><?php echo $c['distance_m'] < 1000 ? $c['distance_m'] . ' م' : round($c['distance_m'] / 1000, 1) . ' كم'; ?></strong>.<?php endif; ?>
                    <?php if ($c['lat'] !== null): ?><a target="_blank" rel="noopener" href="https://www.google.com/maps/dir/?api=1&destination=<?php echo $c['lat'] . ',' . $c['lng']; ?>">الطريق</a><?php endif; ?></p>
                <form method="POST"><?php echo csrf_field(); ?><input type="hidden" name="action" value="collect_accept"><input type="hidden" name="collection_id" value="<?php echo $c['collection_id']; ?>">
                    <button class="btn btn-primary" <?php echo ($task || $coll) ? 'disabled title="أنهِ مهمتك الحالية أول"' : ''; ?>><i class="fa-solid fa-check"></i> أستلمها أنا</button></form>
            </div>
        <?php endforeach; ?>
    <?php endif; ?>

    <?php if (!empty($d['recent_pilgrims'])): ?>
    <details class="form-card">
        <summary><i class="fa-solid fa-box-open"></i> لقيت غرض نسيه حاج في العربة؟</summary>
        <p class="muted small-text">العربات اللي استلمتها من الحجاج آخر 24 ساعة. تواصل مع صاحب الغرض، أو سلّمه لمشرف المنطقة.</p>
        <?php foreach ($d['recent_pilgrims'] as $rp): ?>
        <div class="summary-row"><span>العربة #<?php echo (int)$rp['cart_id']; ?> · <?php echo fmt_time($rp['done_at']); ?></span><strong><?php echo e($rp['name']); ?> · <a dir="ltr" href="tel:<?php echo e(preg_replace('/\s/', '', $rp['phone'])); ?>"><?php echo e($rp['phone']); ?></a></strong></div>
        <?php endforeach; ?>
    </details>
    <?php endif; ?>
    <h3 class="section-title small">طلبات المساعدة <?php if ($d['offers']): ?><span class="count-pill"><?php echo count($d['offers']); ?></span><?php endif; ?></h3>
    <?php if (!$d['offers']): ?>
        <div class="form-card empty-state"><i class="fa-regular fa-hourglass"></i><p><?php echo $d['is_online'] ? 'ما فيه طلبات حاليًا. الصفحة تتحدث تلقائيًا.' : 'فعّل «متاح للتطوع» عشان تستقبل الطلبات.'; ?></p></div>
    <?php endif; ?>
    <?php foreach ($d['offers'] as $o): ?>
        <div class="form-card offer">
            <div class="offer-top"><strong><?php if (!empty($o['service'])): ?><span class="svc-tag"><?php echo $o['service'] === 'push' ? '<i class="fa-solid fa-person-walking-luggage"></i> توصيل + دفّاع' : '<i class="fa-solid fa-wheelchair"></i> توصيل عربة فقط'; ?></span><?php else: ?><i class="fa-solid fa-location-dot"></i> <?php echo e($o['zone_name']); ?><?php endif; ?></strong>
                <span class="muted">ينتهي خلال <b data-countdown="<?php echo $o['seconds_left']; ?>" data-reload="1"></b></span></div>
            <?php if (!empty($o['service'])): ?>
                <p><?php echo $o['service'] === 'push' ? 'حاج يحتاج عربة مع دفّاع.' : 'الحاج طلب عربة بدون متطوع: أنت بس سلّمه العربة في مكانه.'; ?></p>
                <p class="muted small-text"><i class="fa-solid fa-wheelchair"></i> العربة #<?php echo (int)$o['cart_id']; ?> من «<?php echo e($o['zone_name']); ?>» ← <i class="fa-solid fa-person"></i> <?php echo e($o['pickup_note'] ?: 'مكان الحاج على الخريطة'); ?>
                    <?php if ($o['distance_m'] !== null): ?><br>الحاج يبعد عنك <b><?php echo e(fmt_meters($o['distance_m'])); ?></b> · مشوارك كامل (للنقطة ثم للحاج) تقريبًا <b><?php echo e(fmt_meters($o['route_m'])); ?></b><?php endif; ?></p>
            <?php endif; ?>
            <p>الحاج: <?php echo e($o['renter_name']); ?><?php echo $o['has_condition'] ? ' · <span class="text-red">' . e($o['condition_text'] ?: 'حالة صحية') . '</span>' : ''; ?></p>
            <?php if (!empty($o['access_text'])): ?><p class="access-note"><i class="fa-solid fa-universal-access"></i> <?php echo e($o['access_text']); ?></p><?php endif; ?>
            <div class="btn-row">
                <form method="POST"><?php echo csrf_field(); ?><input type="hidden" name="action" value="accept"><input type="hidden" name="request_id" value="<?php echo $o['request_id']; ?>"><button class="btn btn-primary" <?php echo $task ? 'disabled title="أنهِ مهمتك الحالية أول"' : ''; ?>><i class="fa-solid fa-check"></i> قبول</button></form>
                <form method="POST"><?php echo csrf_field(); ?><input type="hidden" name="action" value="reject"><input type="hidden" name="request_id" value="<?php echo $o['request_id']; ?>"><button class="btn btn-outline">اعتذار</button></form>
            </div>
        </div>
    <?php endforeach; ?>
</div>
<?php if ($d['is_online']):
    $alerts = [];
    foreach ($d['offers'] as $o) $alerts[] = ['k' => 'r' . $o['request_id'], 't' => !empty($o['service']) ? ($o['service'] === 'push' ? 'طلب دفّاع جديد' : 'طلب توصيل عربة') : 'طلب مساعدة جديد',
        'b' => (!empty($o['service']) ? 'خذ العربة #' . $o['cart_id'] . ' من «' . $o['zone_name'] . '» للحاج عند «' . ($o['pickup_note'] ?: 'مكانه') . '»' : 'حاج يحتاج دفّاع في «' . $o['zone_name'] . '»') . ($o['has_condition'] ? ' · عنده حالة صحية' : '') . '.'];
    foreach ($d['collections'] as $c) $alerts[] = ['k' => 'c' . $c['collection_id'], 't' => 'عربة بانتظار الاستلام', 'b' => 'حاج سلّم العربة #' . $c['cart_id'] . ' عند «' . $c['from_zone_name'] . '».']; ?>
<div class="notify-bar" id="notifyBar" hidden>
    <span><i class="fa-solid fa-bell"></i> فعّل التنبيهات عشان يوصلك طلب المساعدة حتى لو الصفحة بالخلفية.</span>
    <button type="button" class="btn btn-primary btn-sm" id="notifyBtn">تفعيل التنبيهات</button>
</div>
<script>
// تنبيهات المتصفح للدفّاع: طلب جديد أو عربة في نقطة حافلات (مع صوت الجهاز)
(function () {
    var alerts = <?php echo json_encode($alerts, JSON_UNESCAPED_UNICODE | JSON_HEX_TAG | JSON_HEX_AMP | JSON_HEX_APOS | JSON_HEX_QUOT); ?>;
    var seen = [];
    try { seen = JSON.parse(localStorage.getItem('kh_seen_alerts') || '[]'); } catch (e) {}
    var fresh = alerts.filter(function (a) { return seen.indexOf(a.k) === -1; });
    if ('Notification' in window) {
        if (Notification.permission === 'granted') {
            fresh.forEach(function (a) { try { new Notification(a.t, { body: a.b, tag: a.k, icon: 'assets/images/logo.png', requireInteraction: true }); } catch (e) {} });
        } else if (Notification.permission !== 'denied') {
            var bar = document.getElementById('notifyBar'); bar.hidden = false;
            document.getElementById('notifyBtn').onclick = function () { Notification.requestPermission().then(function (p) { if (p === 'granted') bar.hidden = true; }); };
        }
    }
    if (fresh.length) {
        var t = document.title, n = 0;
        var iv = setInterval(function () { document.title = (n++ % 2) ? t : '🔔 (' + fresh.length + ') طلب جديد'; }, 1000);
        setTimeout(function () { clearInterval(iv); document.title = t; }, 15000);
    }
    try { localStorage.setItem('kh_seen_alerts', JSON.stringify(seen.concat(fresh.map(function (a) { return a.k; })).slice(-200))); } catch (e) {}
    // وقت المهمة ما نعيد تحميل الصفحة (عشان الكاميرا ما تنقفل)، والخريطة تتابع لحالها
    <?php if (!$task): ?>setTimeout(function () { location.reload(); }, 20000);<?php endif; ?>
})();
</script>
<?php endif; ?>
<?php if (!empty($d['is_online']) || $task): ?>
<script>
// موقع المتطوع الحي: نرسله كل دقيقة عشان طلبات التسليم توصل للأقرب فعليًا
(function () {
    if (!navigator.geolocation) return;
    var csrf = <?php echo json_encode($_SESSION['csrf'] ?? ''); ?>;
    function send() { navigator.geolocation.getCurrentPosition(function (p) {
        var body = new URLSearchParams({ csrf: csrf, action: 'location', lat: p.coords.latitude, lng: p.coords.longitude });
        if (navigator.sendBeacon) navigator.sendBeacon('driver_requests.php', body);
        else fetch('driver_requests.php', { method: 'POST', body: body, credentials: 'same-origin', keepalive: true }).catch(function () {});
    }, function () {}, { enableHighAccuracy: true, timeout: 10000, maximumAge: 30000 }); }
    send(); setInterval(send, <?php echo $task ? 15000 : 60000; ?>);
})();
</script>
<?php endif; ?>
<?php require_once 'includes/footer.php'; ?>
