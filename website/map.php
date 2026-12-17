<?php
require_once 'includes/db_connect.php';
require_once 'includes/functions.php';
$zones = array_map('zone_public', zone_overview());
$zones = array_values(array_filter($zones, function ($z) { return $z['zone_type'] !== 'hajj' && $z['zone_type'] !== 'retired' && !($z['zone_type'] === 'mashair' && $z['status'] === 'closed'); }));
$haram = array_values(array_filter($zones, function ($z) { return !in_array($z['zone_type'], ['mashair', 'bus', 'hotel'], true); }));
$hotels = array_values(array_filter($zones, function ($z) { return $z['zone_type'] === 'hotel'; }));
$bus = array_values(array_filter($zones, function ($z) { return $z['zone_type'] === 'bus'; }));
$mashair = array_values(array_filter($zones, function ($z) { return $z['zone_type'] === 'mashair'; }));
$page_title = 'الخريطة';
require_once 'includes/header.php';
?>
<link rel="stylesheet" href="<?php echo asset('assets/vendor/leaflet/leaflet.css'); ?>">
<h2 class="section-title"><i class="fa-solid fa-map-location-dot"></i> نقاط استلام وتسليم العربات</h2>
<div class="map-tabs">
    <button type="button" class="on" data-group="haram"><i class="fa-solid fa-kaaba"></i> أبواب الحرم (<?php echo count($haram); ?>)</button>
    <?php if ($bus): ?><button type="button" data-group="bus"><i class="fa-solid fa-bus"></i> نقاط الحافلات (<?php echo count($bus); ?>)</button><?php endif; ?>
    <?php if ($hotels): ?><button type="button" data-group="hotel"><i class="fa-solid fa-hotel"></i> الفنادق (<?php echo count($hotels); ?>)</button><?php endif; ?>
    <?php if ($mashair): ?><button type="button" data-group="mashair"><i class="fa-solid fa-mountain-sun"></i> المشاعر (<?php echo count($mashair); ?>)</button><?php endif; ?>
    <button type="button" id="locBtn"><i class="fa-solid fa-location-crosshairs"></i> موقعي</button>
</div>
<div class="map-legend"><span><i class="dot ok"></i> فيها عربات متاحة</span><span><i class="dot off"></i> غير متاحة حاليًا</span></div>
<div id="map" class="map-box"></div>

<div class="point-list">
<?php foreach ($zones as $z): ?>
    <div class="point <?php echo $z['bookable'] ? '' : 'off'; ?>" data-id="<?php echo $z['zone_id']; ?>" data-group="<?php echo in_array($z['zone_type'], ['mashair', 'bus', 'hotel'], true) ? $z['zone_type'] : 'haram'; ?>">
        <span class="pin"><?php echo $z['zone_type'] === 'bus' ? '<i class="fa-solid fa-bus"></i>' : ($z['zone_type'] === 'hotel' ? '<i class="fa-solid fa-hotel"></i>' : ($z['bookable'] ? $z['carts_available'] : '—')); ?></span>
        <span><strong><?php echo e($z['zone_name']); ?></strong>
            <small><?php echo $z['zone_type'] === 'hotel' ? 'سلّم العربة عند الفندق، والمتطوع يستلمها منك' : ($z['zone_type'] === 'bus' ? 'اترك العربة هنا واركب الحافلة (تسليم ذاتي)' : ($z['bookable'] ? 'العربات المتاحة الآن: ' . $z['carts_available'] : e($z['block_reason']))); ?></small></span>
        <?php if ($z['lat'] !== null): ?><a class="go muted" target="_blank" rel="noopener" href="https://www.google.com/maps/dir/?api=1&destination=<?php echo $z['lat'] . ',' . $z['lng']; ?>"><i class="fa-solid fa-diamond-turn-right"></i> الطريق</a><?php endif; ?>
        <?php if ($z['bookable']): ?><a class="go" href="cart.php?zone=<?php echo $z['zone_id']; ?>">احجز <i class="fa-solid fa-chevron-left"></i></a><?php endif; ?>
    </div>
<?php endforeach; ?>
</div>
<script src="<?php echo asset('assets/vendor/leaflet/leaflet.js'); ?>"></script>
<script>
var Z = <?php echo json_encode($zones, JSON_UNESCAPED_UNICODE | JSON_HEX_TAG | JSON_HEX_AMP | JSON_HEX_APOS | JSON_HEX_QUOT); ?>;
function esc(s) { var d = document.createElement('div'); d.textContent = s; return d.innerHTML; }
if (!window.L) {
    document.getElementById('map').innerHTML = '<p class="muted" style="padding:20px;text-align:center">ما قدرنا نحمّل الخريطة. القائمة تحت فيها كل النقاط.</p>';
} else {
    var map = L.map('map', { zoomControl: true });
    L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', { maxZoom: 19, attribution: '© OpenStreetMap' }).addTo(map);
    var markers = {}, groups = { haram: [], mashair: [], bus: [], hotel: [] };
    Z.forEach(function (z) {
        if (z.lat === null) return;
        var g = ['mashair', 'bus', 'hotel'].indexOf(z.zone_type) > -1 ? z.zone_type : 'haram';
        groups[g].push([z.lat, z.lng]);
        var icon = L.divIcon({ className: 'kh-pin ' + (z.zone_type === 'bus' || z.zone_type === 'hotel' ? z.zone_type : (z.bookable ? 'ok' : 'off')),
            html: '<span><i style="transform:rotate(45deg);font-style:normal">' + (z.zone_type === 'bus' ? '<i class="fa-solid fa-bus"></i>' : (z.zone_type === 'hotel' ? '<i class="fa-solid fa-hotel"></i>' : (z.bookable ? z.carts_available : '–'))) + '</i></span><b>' + esc(z.zone_name) + '</b>', iconSize: null, iconAnchor: [18, 40] });
        markers[z.zone_id] = L.marker([z.lat, z.lng], { icon: icon, title: z.zone_name, alt: z.zone_name, keyboard: true }).addTo(map);
        markers[z.zone_id].getElement && markers[z.zone_id].getElement() && markers[z.zone_id].getElement().setAttribute('aria-label', z.zone_name);
        markers[z.zone_id].bindPopup(
            '<b>' + esc(z.zone_name) + '</b><br>' + (z.zone_type === 'hotel' ? 'سلّم العربة هنا لما تخلص' : (z.bookable ? 'العربات المتاحة: ' + z.carts_available + '<br><a href="cart.php?zone=' + z.zone_id + '">احجز من هنا</a>' : esc(z.block_reason))) +
            '<br><a target="_blank" rel="noopener" href="https://www.google.com/maps/dir/?api=1&destination=' + z.lat + ',' + z.lng + '">افتح الطريق في الخرائط</a>');
    });
    function show(g) {
        document.querySelectorAll('.map-tabs [data-group]').forEach(function (b) { b.classList.toggle('on', b.dataset.group === g); });
        document.querySelectorAll('.point').forEach(function (p) { p.hidden = p.dataset.group !== g; });
        if (groups[g].length) map.fitBounds(groups[g], { padding: [50, 50], maxZoom: g === 'mashair' ? 13 : 17 });
    }
    document.querySelectorAll('.map-tabs [data-group]').forEach(function (b) { b.onclick = function () { show(b.dataset.group); }; });
    document.querySelectorAll('.point').forEach(function (p) {
        p.addEventListener('click', function (ev) { if (ev.target.closest('a')) return; var m = markers[p.dataset.id]; if (m) { map.setView(m.getLatLng(), 18); m.openPopup(); window.scrollTo({ top: 0, behavior: 'smooth' }); } });
    });
    document.getElementById('locBtn').onclick = function () {
        if (!navigator.geolocation) return alert('المتصفح ما يدعم تحديد الموقع.');
        navigator.geolocation.getCurrentPosition(function (pos) {
            var me = [pos.coords.latitude, pos.coords.longitude];
            L.circleMarker(me, { radius: 9, color: '#fff', weight: 3, fillColor: '#2F6FB5', fillOpacity: 1 }).addTo(map).bindPopup('موقعك').openPopup();
            map.setView(me, 16);
        }, function () { alert('ما قدرنا نحدد موقعك.'); });
    };
    // إخفاء الأسماء المتداخلة (تظهر كاملة لما تقرّب الخريطة أو تضغط على النقطة)
    function declutter() {
        var pins = [].slice.call(document.querySelectorAll('#map .kh-pin'));
        var pinRects = pins.map(function (p) { return p.querySelector('span').getBoundingClientRect(); });
        var shown = [];
        function hit(r, o, m) { return r.left < o.right + m && r.right > o.left - m && r.top < o.bottom + m && r.bottom > o.top - m; }
        pins.forEach(function (p, i) {
            var b = p.querySelector('b'); b.style.visibility = '';
            var r = b.getBoundingClientRect();
            var bad = shown.some(function (o) { return hit(r, o, 3); }) || pinRects.some(function (o, j) { return j !== i && hit(r, o, 0); });
            if (bad) b.style.visibility = 'hidden'; else shown.push(r);
        });
    }
    map.on('zoomend moveend', declutter);
    show('haram');
    setTimeout(declutter, 50);
}
</script>
<?php require_once 'includes/footer.php'; ?>
