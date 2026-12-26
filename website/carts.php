<?php
// =====================================================================
// carts.php — الخطوة 1 من الحجز: وين أنت؟
// الحاج يحدد موقعه (GPS أو يحرك الدبوس أو يختار مكان معروف) ويكتب وصف مكانه.
// العربة تجيه من أقرب نقطة توزيع مع متطوع — ما يحتاج يروح لأي مكان.
// =====================================================================
require_once 'includes/db_connect.php';
require_once 'includes/functions.php';

$me = current_user();
if ($me && $me['role'] !== 'pilgrim') redirect(home_for_role($me['role']));
$open = $me ? open_booking_for_renter($me['user_id']) : null;
$elig = $me ? booking_eligibility($me) : [true, ''];
$err = $_SESSION['booking_error'] ?? '';
unset($_SESSION['booking_error']);
$prev = $_SESSION['booking_loc'] ?? null;

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    csrf_check();
    $lat = $_POST['lat'] ?? null; $lng = $_POST['lng'] ?? null;
    $note = clean_place_note($_POST['note'] ?? '');
    if (!valid_point($lat, $lng)) $err = 'حدد موقعك على الخريطة أو اضغط «حدد موقعي».';
    elseif (!in_service_area($lat, $lng)) $err = service_area_msg();
    else {
        $_SESSION['booking_loc'] = ['lat' => (float)$lat, 'lng' => (float)$lng, 'note' => $note];
        unset($_SESSION['booking_zone']);
        redirect(is_logged_in() ? 'checkout.php' : 'login.php?portal=users');
    }
    $prev = ['lat' => (float)$lat, 'lng' => (float)$lng, 'note' => $note];
}

// أماكن معروفة يختار منها الحاج (لو الـ GPS ضعيف): الفنادق والمحطات والأبواب
$places = [];
foreach (zone_overview() as $z) {
    if ($z['lat'] === null || $z['status'] === 'closed' || !in_array($z['zone_type'], ['gate', 'hotel', 'bus'], true)) continue;
    $places[] = ['id' => (int)$z['zone_id'], 'name' => $z['zone_name'], 'type' => $z['zone_type'], 'lat' => (float)$z['lat'], 'lng' => (float)$z['lng']];
}
$depots = array_values(array_map(function ($p) { return $p + ['carts' => (int)scalar("SELECT COUNT(*) FROM CART WHERE zone_id = ? AND status = 'available'", 'i', [$p['id']])]; },
                    array_filter($places, function ($p) { return $p['type'] === 'gate'; })));
$page_title = 'احجز عربة';
require_once 'includes/header.php';
if (hajj_season()['active']) echo show_alert('في موسم الحج خدمة خطوة حاج متاحة لحملات الحج فقط (من ' . hajj_season()['start'] . ' إلى ' . hajj_season()['end'] . '). اطلب العربة من حملتك، أو سجّل حملتك من «حساب جديد ← حملة حج».', 'info');
?>
<link rel="stylesheet" href="<?php echo asset('assets/vendor/leaflet/leaflet.css'); ?>">
<div class="kz-wrap">
<?php if ($err) echo modal_alert([$err]); ?>
<?php if ($open): ?>
    <a class="open-booking-banner" href="ticket.php?id=<?php echo (int)$open['booking_id']; ?>">
        <i class="fa-solid fa-ticket"></i>
        <span><strong>عندك حجز مفتوح — العربة #<?php echo (int)$open['cart_id']; ?></strong>
        <small><?php echo e(translate_status($open['status'])); ?> · اضغط لعرض التذكرة</small></span>
        <i class="fa-solid fa-chevron-left"></i>
    </a>
<?php endif; ?>
<?php if (!$elig[0]): ?><?php echo show_alert(e($elig[1]) . ' <a href="account.php">افتح حسابي</a>', 'warning'); ?><?php endif; ?>
<div class="stepper"><div class="step on"><b>1</b>وين أنت؟</div><div class="step"><b>2</b>تأكيد الحجز</div><div class="step"><b>3</b>التذكرة</div></div>

<form method="POST" class="form-card" id="locForm">
    <?php echo csrf_field(); ?>
    <h2 class="form-title"><i class="fa-solid fa-location-dot"></i> وين نوصّل لك العربة؟</h2>
    <p class="muted">ما تحتاج تروح لأي مكان. حدد مكانك، والمتطوع يجيب لك العربة من أقرب نقطة توزيع لين عندك.</p>

    <button type="button" class="btn btn-primary btn-block btn-lg" id="gpsBtn" style="margin:12px 0"><i class="fa-solid fa-location-crosshairs"></i> حدد موقعي تلقائيًا</button>
    <div id="locMap" class="loc-map" role="application" aria-label="خريطة تحديد موقعك"></div>
    <p class="loc-tip"><i class="fa-solid fa-hand-pointer"></i> اضغط على الخريطة أو اسحب الدبوس الأزرق لمكانك بالضبط. الدائرة الذهبية = منطقة الخدمة.</p>

    <div class="form-group">
        <label for="placePick">أو اختر مكانك من القائمة</label>
        <select id="placePick" class="form-control">
            <option value="">— أنا عند… —</option>
            <?php foreach (['hotel' => 'الفنادق', 'bus' => 'محطات الحافلات', 'gate' => 'أبواب الحرم'] as $t => $title): ?>
                <optgroup label="<?php echo e($title); ?>">
                <?php foreach ($places as $p) if ($p['type'] === $t) echo '<option value="' . $p['id'] . '">' . e($p['name']) . '</option>'; ?>
                </optgroup>
            <?php endforeach; ?>
        </select>
    </div>
    <div class="form-group">
        <label for="note">وصف مكانك <small class="muted">(يساعد المتطوع يلقاك بسرعة)</small></label>
        <input type="text" name="note" id="note" class="form-control" maxlength="150" value="<?php echo e($prev['note'] ?? ''); ?>"
               placeholder="مثال: الدور الأرضي عند باب 79، جنب العمود الأخضر">
    </div>
    <input type="hidden" name="lat" id="lat" value="<?php echo e($prev['lat'] ?? ''); ?>">
    <input type="hidden" name="lng" id="lng" value="<?php echo e($prev['lng'] ?? ''); ?>">

    <div id="locStatus" class="loc-status" role="status">حدد موقعك عشان نشوف أقرب عربة ومتطوع لك.</div>
    <button class="btn btn-primary btn-block btn-lg" id="nextBtn" disabled>التالي <i class="fa-solid fa-arrow-left"></i></button>
</form>

<div class="form-card">
    <h3 class="form-title" style="font-size:1.15rem"><i class="fa-solid fa-circle-info"></i> كيف توصلك العربة؟</h3>
    <ol class="how-list">
        <li>النظام يحجز لك عربة من <strong>أقرب نقطة توزيع</strong> لمكانك.</li>
        <li>طلبك يوصل لأقرب المتطوعين أول <?php echo DISPATCH_PHASE1_MIN; ?> دقايق، وبعدها لكل متطوعي الحرم (أقصى انتظار <?php echo DELIVERY_MAX_WAIT_MIN; ?> دقيقة).</li>
        <li>تشوف المتطوع على الخريطة مع اسمه وجواله والوقت المتوقع لوصوله.</li>
        <li>لما يوصل، <strong>امسح QR الملصق على العربة</strong> من تذكرتك، وتصير العربة معك.</li>
        <li>لما تخلص، اضغط «أبي أسلّم العربة هنا» ويجيك متطوع يستلمها من مكانك.</li>
    </ol>
</div>
<div class="kz-foot muted center">خطوة حاج | العربة تجيك لين مكانك</div>
</div>

<script src="<?php echo asset('assets/vendor/leaflet/leaflet.js'); ?>"></script>
<script src="<?php echo asset('assets/js/khmap.js'); ?>"></script>
<script>
(function () {
    var CENTER = [<?php echo MAKKAH_LAT; ?>, <?php echo MAKKAH_LNG; ?>], RADIUS = <?php echo SERVICE_RADIUS_M; ?>, DEMO = <?php echo DEMO_ANYWHERE ? 'true' : 'false'; ?>;
    var PLACES = <?php echo json_encode($places, JSON_UNESCAPED_UNICODE | JSON_HEX_TAG | JSON_HEX_AMP | JSON_HEX_APOS | JSON_HEX_QUOT); ?>;
    var DEPOTS = <?php echo json_encode($depots, JSON_UNESCAPED_UNICODE | JSON_HEX_TAG | JSON_HEX_AMP | JSON_HEX_APOS | JSON_HEX_QUOT); ?>;
    var latI = document.getElementById('lat'), lngI = document.getElementById('lng'), st = document.getElementById('locStatus'), next = document.getElementById('nextBtn');
    var map = KHMap.base(document.getElementById('locMap'), CENTER[0], CENTER[1], 16), pin = null, ic = KHMap.ok() ? KHMap.icons() : null, depotLine = null;
    if (!map) document.getElementById('locMap').innerHTML = '<p class="muted center" style="padding:30px">ما قدرنا نحمّل الخريطة. استخدم «حدد موقعي» أو اختر مكانك من القائمة.</p>';
    if (map) {
        KHMap.serviceArea(map, CENTER[0], CENTER[1], RADIUS);
        DEPOTS.forEach(function (d) { L.marker([d.lat, d.lng], { icon: ic.depot(d.carts), title: d.name, keyboard: false }).addTo(map).bindPopup('<b>' + KHMap.esc(d.name) + '</b><br>نقطة توزيع: ' + (d.carts ? KHMap.n(d.carts, 'عربة', 'عربتين', 'عربات') + ' متاحة' : 'ما فيها عربات متاحة الحين')); });
        map.on('click', function (e) { setPoint(e.latlng.lat, e.latlng.lng, true); });
    }
    function inside(lat, lng) {
        var x = (lng - CENTER[1]) * Math.PI / 180 * Math.cos((lat + CENTER[0]) / 2 * Math.PI / 180), y = (lat - CENTER[0]) * Math.PI / 180;
        return Math.sqrt(x * x + y * y) * 6371000 <= RADIUS;
    }
    var timer = null;
    function setPoint(lat, lng, fromMap) {
        lat = Math.round(lat * 1e6) / 1e6; lng = Math.round(lng * 1e6) / 1e6;
        latI.value = lat; lngI.value = lng;
        if (map) {
            if (!pin) {
                pin = L.marker([lat, lng], { icon: ic.pilgrim, draggable: true, title: 'موقعك', zIndexOffset: 1000 }).addTo(map);
                pin.on('dragend', function () { var p = pin.getLatLng(); setPoint(p.lat, p.lng, true); });
            } else pin.setLatLng([lat, lng]);
            if (!fromMap) map.setView([lat, lng], 17);
        }
        if (!inside(lat, lng)) {
            st.className = 'loc-status bad'; st.innerHTML = '<i class="fa-solid fa-circle-exclamation"></i> هذا المكان برّا منطقة الخدمة. الخدمة داخل الحرم وساحاته والفنادق والمحطات المحيطة (الدائرة الذهبية). حرّك الدبوس لمكانك.';
            next.disabled = true; if (depotLine) { map.removeLayer(depotLine); depotLine = null; } return;
        }
        st.className = 'loc-status'; st.innerHTML = '<i class="fa-solid fa-spinner fa-spin"></i> نبحث عن أقرب عربة…';
        clearTimeout(timer);
        timer = setTimeout(function () {
            fetch('live.php?preview=1&lat=' + lat + '&lng=' + lng, { cache: 'no-store' }).then(function (r) { return r.json(); }).then(function (d) {
                if (!d.ok) { st.className = 'loc-status bad'; st.textContent = d.msg || 'تعذّر التحقق من الموقع.'; next.disabled = true; return; }
                var walk = Math.max(2, Math.ceil(d.depot.distance_m / <?php echo CART_M_PER_MIN; ?>));
                st.className = 'loc-status good';
                st.innerHTML = '<i class="fa-solid fa-circle-check"></i> عربتك بتجيك من <b>' + KHMap.esc(d.depot.zone_name) + '</b>، تبعد عنك ' + KHMap.meters(d.depot.distance_m) + ' وفيها ' + KHMap.n(d.depot.carts_available, 'عربة', 'عربتين', 'عربات') + ' متاحة.' +
                    (d.fallback ? '<br><small>«' + KHMap.esc(d.fallback) + '» أقرب لك بس عرباتها محجوزة، فأخذنا من اللي بعدها.</small>' : '') +
                    '<br>' + (d.volunteers_near ? '<b>' + KHMap.n(d.volunteers_near, 'متطوع', 'متطوعَين', 'متطوعين') + '</b> متاحين قريب منك الحين.' : (d.volunteers_online ? '<b>' + KHMap.n(d.volunteers_online, 'متطوع', 'متطوعَين', 'متطوعين') + '</b> متاحين في الحرم الحين.' : 'ما فيه متطوعين متاحين الحين، بنرسل طلبك أول ما يتوفر أحد.')) +
                    ' <small>(توصلك العربة تقريبًا خلال ' + KHMap.n(walk, 'دقيقة', 'دقيقتين', 'دقايق') + ' من قبول المتطوع)</small>';
                next.disabled = false;
                if (map) { if (depotLine) map.removeLayer(depotLine); depotLine = L.polyline([[d.depot.lat, d.depot.lng], [lat, lng]], { color: '#655D54', weight: 3, dashArray: '4 8', interactive: false }).addTo(map); if (!fromMap) KHMap.fit(map, [[d.depot.lat, d.depot.lng], [lat, lng]], 17); }
            }).catch(function () { st.className = 'loc-status'; st.textContent = 'تعذّر الاتصال، تقدر تكمل.'; next.disabled = false; });
        }, 250);
    }
    document.getElementById('gpsBtn').onclick = function () {
        var b = this;
        if (!navigator.geolocation) { st.className = 'loc-status bad'; st.textContent = 'متصفحك ما يدعم تحديد الموقع. اضغط على الخريطة أو اختر مكانك من القائمة.'; return; }
        b.disabled = true; b.innerHTML = '<i class="fa-solid fa-spinner fa-spin"></i> نحدد موقعك…';
        navigator.geolocation.getCurrentPosition(function (p) {
            b.disabled = false; b.innerHTML = '<i class="fa-solid fa-location-crosshairs"></i> حدد موقعي تلقائيًا';
            var acc = p.coords.accuracy;
            if (DEMO && !inside(p.coords.latitude, p.coords.longitude)) {
                fetch('live.php?demo_map=1&lat=' + p.coords.latitude + '&lng=' + p.coords.longitude, { cache: 'no-store' }).then(function (r) { return r.json(); }).then(function (d) {
                    setPoint(d.lat, d.lng, false);
                    var n = document.getElementById('note'); if (!n.value) { n.value = 'وضع العرض'; n.dataset.auto = '1'; }
                }).catch(function () { setPoint(p.coords.latitude, p.coords.longitude, false); });
                return;
            }
            setPoint(p.coords.latitude, p.coords.longitude, false);
            if (acc > 60) st.insertAdjacentHTML('beforeend', '<br><small><i class="fa-solid fa-triangle-exclamation"></i> دقة الموقع ' + Math.round(p.coords.accuracy) + ' م. تأكد من الدبوس واكتب وصف مكانك.</small>');
        }, function () {
            b.disabled = false; b.innerHTML = '<i class="fa-solid fa-location-crosshairs"></i> حدد موقعي تلقائيًا';
            st.className = 'loc-status bad'; st.textContent = 'ما قدرنا نحدد موقعك. اسمح للمتصفح بالموقع، أو اضغط على الخريطة، أو اختر مكانك من القائمة.';
        }, { enableHighAccuracy: true, timeout: 12000, maximumAge: 30000 });
    };
    document.getElementById('placePick').onchange = function () {
        var id = parseInt(this.value, 10), p = PLACES.filter(function (x) { return x.id === id; })[0];
        if (!p) return;
        var n = document.getElementById('note'); if (!n.value || n.dataset.auto) { n.value = 'عند ' + p.name; n.dataset.auto = '1'; }
        setPoint(p.lat, p.lng, false);
    };
    document.getElementById('note').addEventListener('input', function () { delete this.dataset.auto; });
    document.getElementById('locForm').addEventListener('submit', function (e) { if (!latI.value) { e.preventDefault(); st.className = 'loc-status bad'; st.textContent = 'حدد موقعك أول.'; } });
    if (latI.value && lngI.value) setPoint(parseFloat(latI.value), parseFloat(lngI.value), false);
})();
</script>
<?php require_once 'includes/footer.php'; ?>
