<?php
require_once 'config/db.php';
require_once 'includes/functions.php';
$zones = array_map('zone_public', zone_overview());
$page_title = 'الخريطة';
require_once 'includes/header.php';
?>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/leaflet/1.9.4/leaflet.css">
<h2 class="section-title"><i class="fa-solid fa-map-location-dot"></i> مواقع العربات في الحرم</h2>
<div class="map-legend"><span><i class="dot ok"></i> متاحة للحجز</span><span><i class="dot off"></i> غير متاحة</span></div>
<div id="map" class="map-box"></div>
<h3 class="section-title small"><i class="fa-solid fa-wheelchair"></i> نقاط استلام وإرجاع العربات</h3>
<div class="point-list">
<?php foreach ($zones as $z): ?>
    <a class="point <?php echo $z['bookable'] ? '' : 'off'; ?>" href="<?php echo $z['bookable'] ? 'cart.php?zone=' . $z['zone_id'] : '#'; ?>">
        <span class="pin"><i class="fa-solid fa-wheelchair"></i></span>
        <span><strong><?php echo e($z['zone_name']); ?></strong>
            <small><?php echo $z['bookable'] ? $z['carts_available'] . ' عربة متاحة الآن' : e($z['block_reason']); ?></small></span>
        <?php if ($z['bookable']): ?><span class="go">احجز <i class="fa-solid fa-chevron-left"></i></span><?php endif; ?>
    </a>
<?php endforeach; ?>
</div>
<script src="https://cdnjs.cloudflare.com/ajax/libs/leaflet/1.9.4/leaflet.js"></script>
<script>
var Z = <?php echo json_encode($zones, JSON_UNESCAPED_UNICODE); ?>;
if (window.L) {
    var map = L.map('map').setView([21.4225, 39.8262], 14);
    L.tileLayer('https://{s}.basemaps.cartocdn.com/dark_all/{z}/{x}/{y}{r}.png', { maxZoom: 19, attribution: '© OpenStreetMap © CARTO' }).addTo(map);
    var pts = [];
    Z.forEach(function (z) {
        if (z.lat === null) return;
        pts.push([z.lat, z.lng]);
        L.circleMarker([z.lat, z.lng], { radius: 11, weight: 2, color: '#1F2733', fillOpacity: .95, fillColor: z.bookable ? '#C9A86A' : '#6B7384' })
            .addTo(map).bindPopup('<b>' + z.zone_name + '</b><br>' + (z.bookable ? z.carts_available + ' عربة متاحة<br><a href="cart.php?zone=' + z.zone_id + '">احجز من هنا</a>' : z.block_reason));
    });
    if (pts.length) map.fitBounds(pts, { padding: [30, 30], maxZoom: 15 });
}
</script>
<?php require_once 'includes/footer.php'; ?>
