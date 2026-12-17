<?php
// =====================================================================
// ops_live.php — الخريطة الحية لفريق العمليات (المدير ومشرفي المناطق)
// طلبات التوصيل (مكان الحاج بالضبط) + العربات اللي تنتظر الاستلام + المتطوعين المتاحين + نقاط التوزيع
// =====================================================================
require_once 'includes/db_connect.php';
require_once 'includes/functions.php';
$me = require_staff('dashboard');
$data = ops_live_data($me);
$page_title = 'الخريطة الحية';
require_once 'includes/header.php';
?>
<link rel="stylesheet" href="<?php echo asset('assets/vendor/leaflet/leaflet.css'); ?>">
<h2 class="section-title"><i class="fa-solid fa-map-location-dot"></i> الخريطة الحية</h2>
<p class="muted">مكان كل حاج ينتظر عربة، والعربات اللي ينتظر أصحابها متطوع يستلمها، والمتطوعين المتاحين. تتحدث كل 15 ثانية.</p>
<div class="map-legend live">
    <span><i class="c" style="background:#2F6FB5"></i> حاج ينتظر العربة</span>
    <span><i class="c" style="background:var(--gold)"></i> عربة بانتظار الاستلام</span>
    <span><i class="c" style="background:var(--olive)"></i> متطوع متاح</span>
    <span><i class="c" style="background:#B9AC9A"></i> متطوع في مهمة</span>
    <span><i class="c" style="background:var(--primary)"></i> نقطة توزيع (عدد العربات)</span>
</div>
<div id="opsMap" class="map-box"></div>

<div class="stats-strip" style="margin-top:14px">
    <div class="stat-item"><div class="stat-num" id="nDel"><?php echo count($data['deliveries']); ?></div><div class="stat-label">طلب توصيل مفتوح</div></div>
    <div class="stat-item"><div class="stat-num" id="nCol"><?php echo count($data['collections']); ?></div><div class="stat-label">عربة بانتظار الاستلام</div></div>
    <div class="stat-item"><div class="stat-num" id="nVol"><?php echo count(array_filter($data['volunteers'], function ($v) { return !$v['busy']; })); ?></div><div class="stat-label">متطوعين متاحين</div></div>
    <div class="stat-item"><div class="stat-num" id="nCarts"><?php echo array_sum(array_column($data['depots'], 'carts')); ?></div><div class="stat-label">عربات متاحة في النقاط</div></div>
</div>

<div class="ops-live-list" id="opsList"></div>

<script src="<?php echo asset('assets/vendor/leaflet/leaflet.js'); ?>"></script>
<script src="<?php echo asset('assets/js/khmap.js'); ?>"></script>
<script>
(function () {
    var D = <?php echo json_encode($data, JSON_UNESCAPED_UNICODE | JSON_HEX_TAG | JSON_HEX_AMP | JSON_HEX_APOS | JSON_HEX_QUOT); ?>;
    var map = KHMap.base(document.getElementById('opsMap'), D.center.lat, D.center.lng, 16), ic = map ? KHMap.icons() : null, layer = null, fitted = false;
    if (map) KHMap.serviceArea(map, D.center.lat, D.center.lng, D.radius_m);
    var esc = KHMap.esc;
    function render(D) {
        document.getElementById('nDel').textContent = D.deliveries.length;
        document.getElementById('nCol').textContent = D.collections.length;
        document.getElementById('nVol').textContent = D.volunteers.filter(function (v) { return !v.busy; }).length;
        document.getElementById('nCarts').textContent = D.depots.reduce(function (a, d) { return a + d.carts; }, 0);
        var pts = [];
        if (map) {
            if (layer) map.removeLayer(layer);
            layer = L.layerGroup().addTo(map);
            D.depots.forEach(function (d) { L.marker([d.lat, d.lng], { icon: ic.depot(d.carts), title: d.name, zIndexOffset: 500 }).addTo(layer).bindPopup('<b>' + esc(d.name) + '</b><br>' + (d.carts ? KHMap.n(d.carts, 'عربة', 'عربتين', 'عربات') + ' متاحة' : 'ما فيها عربات')); });
            D.volunteers.forEach(function (v) { L.marker([v.lat, v.lng], { icon: v.busy ? ic.volBusy : ic.volunteer, title: v.name }).addTo(layer).bindPopup(esc(v.name) + (v.busy ? ' (في مهمة)' : ' (متاح)')); });
            D.deliveries.forEach(function (x) {
                if (!x.pilgrim) return; pts.push([x.pilgrim.lat, x.pilgrim.lng]);
                L.marker([x.pilgrim.lat, x.pilgrim.lng], { icon: ic.pilgrim, zIndexOffset: 900 }).addTo(layer).bindPopup('<b>' + esc(x.pilgrim_name) + '</b><br>' + esc(x.stage_label) + '<br>' + esc(x.pilgrim.note || '') + '<br><a target="_blank" rel="noopener" href="' + KHMap.dirUrl(x.pilgrim.lat, x.pilgrim.lng) + '">الطريق</a>');
                if (x.volunteer && x.volunteer.lat != null) L.polyline([[x.volunteer.lat, x.volunteer.lng], [x.pilgrim.lat, x.pilgrim.lng]], { color: '#3F4935', weight: 3, dashArray: '2 8' }).addTo(layer);
            });
            D.collections.forEach(function (c) {
                if (c.lat == null) return; pts.push([c.lat, c.lng]);
                L.marker([c.lat, c.lng], { icon: ic.cartWait, zIndexOffset: 850 }).addTo(layer).bindPopup('<b>العربة #' + c.cart_id + '</b><br>' + esc(c.from_zone_name) + '<br>' + (c.status === 'assigned' ? 'المتطوع ' + esc(c.driver_name || '') + ' في الطريق' : 'تنتظر متطوع من ' + c.minutes_waiting + ' دقيقة') + '<br><a target="_blank" rel="noopener" href="' + KHMap.dirUrl(c.lat, c.lng) + '">الطريق</a>');
            });
            if (!fitted && pts.length) { KHMap.fit(map, pts.concat(D.depots.map(function (d) { return [d.lat, d.lng]; })), 17); fitted = true; }
        }
        var h = '';
        if (!D.deliveries.length && !D.collections.length) h = '<div class="form-card empty-state"><i class="fa-regular fa-circle-check"></i><p>ما فيه طلبات مفتوحة الحين.</p></div>';
        D.deliveries.forEach(function (x) {
            h += '<div class="form-card offer"><div class="offer-top"><strong><i class="fa-solid fa-person"></i> ' + esc(x.pilgrim_name) + '</strong><span class="pill ' + (x.stage === 'searching' && x.waited_min >= <?php echo DISPATCH_PHASE1_MIN; ?> ? 'bad' : 'warn') + '">' + esc(x.stage_label) + ' · ' + x.waited_min + ' د</span></div>' +
                 '<p class="muted small-text">' + esc(x.pilgrim && x.pilgrim.note || 'مكانه على الخريطة') + ' · العربة #' + x.cart_id + ' من ' + esc(x.depot ? x.depot.name : '') + (x.service === 'push' ? ' · مع دفّاع' : ' · توصيل فقط') + '</p>' +
                 (x.access_text ? '<p class="access-note small-text">' + esc(x.access_text) + '</p>' : '') +
                 (x.volunteer ? '<p class="small-text">المتطوع: <b>' + esc(x.volunteer.name) + '</b> · <a dir="ltr" href="tel:' + esc(x.volunteer.phone.replace(/\s/g, '')) + '">' + esc(x.volunteer.phone) + '</a>' + (x.eta_min != null ? ' · يوصل خلال ~' + x.eta_min + ' د' : '') + '</p>' : '') +
                 '<div class="btn-row"><a class="btn btn-outline btn-sm" dir="ltr" href="tel:' + esc(x.phone.replace(/\s/g, '')) + '"><i class="fa-solid fa-phone"></i> ' + esc(x.phone) + '</a>' +
                 (x.pilgrim ? '<a class="btn btn-ghost btn-sm" target="_blank" rel="noopener" href="' + KHMap.dirUrl(x.pilgrim.lat, x.pilgrim.lng) + '"><i class="fa-solid fa-diamond-turn-right"></i> الطريق للحاج</a>' : '') + '</div></div>';
        });
        D.collections.forEach(function (c) {
            h += '<div class="form-card offer"><div class="offer-top"><strong><i class="fa-solid fa-hand-holding"></i> العربة #' + c.cart_id + ' · ' + esc(c.from_zone_name) + '</strong><span class="pill ' + (c.status === 'waiting' && c.minutes_waiting >= 5 ? 'bad' : 'warn') + '">' + (c.status === 'assigned' ? 'متطوع في الطريق' : 'تنتظر متطوع') + ' · ' + c.minutes_waiting + ' د</span></div>' +
                 (c.lat != null ? '<a class="btn btn-ghost btn-sm" target="_blank" rel="noopener" href="' + KHMap.dirUrl(c.lat, c.lng) + '"><i class="fa-solid fa-diamond-turn-right"></i> الطريق لمكان العربة</a>' : '') + '</div>';
        });
        document.getElementById('opsList').innerHTML = h;
    }
    render(D);
    KHMap.poll('live.php?ops=1', 15000, function (d) { render(d); });
})();
</script>
<?php require_once 'includes/footer.php'; ?>
