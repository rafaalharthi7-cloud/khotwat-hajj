<?php
require_once 'config/db.php';
require_once 'includes/functions.php';
$zones = array_map('zone_public', zone_overview());
$page_title = 'الخريطة';
require_once 'includes/header.php';
?>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/leaflet/1.9.4/leaflet.css">
<h2 class="section-title"><i class="fa-solid fa-map-location-dot"></i> خريطة مناطق الخدمة</h2>
<div class="map-legend"><span><i class="dot ok"></i> متاحة للحجز</span><span><i class="dot off"></i> غير متاحة</span></div>
<div id="map" class="map-box"></div>
<div class="card-grid" style="margin-top:18px;">
<?php foreach ($zones as $z): ?>
    <div class="form-card zone-mini">
        <strong><?php echo e($z['zone_name']); ?></strong>
        <?php if ($z['bookable']): ?><span class="text-green"><?php echo $z['carts_available']; ?> عربة متاحة</span>
        <?php else: ?><span class="muted"><?php echo e($z['block_reason']); ?></span><?php endif; ?>
    </div>
<?php endforeach; ?>
</div>
<script src="https://cdnjs.cloudflare.com/ajax/libs/leaflet/1.9.4/leaflet.js"></script>
<script>
var Z = <?php echo json_encode($zones, JSON_UNESCAPED_UNICODE); ?>;
if (window.L) {
    var map = L.map('map').setView([21.4225, 39.8262], 14);
    L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', { maxZoom: 19, attribution: '© OpenStreetMap' }).addTo(map);
    var pts = [];
    Z.forEach(function (z) {
        if (z.lat === null) return;
        pts.push([z.lat, z.lng]);
        L.circleMarker([z.lat, z.lng], { radius: 11, weight: 2, color: '#fff', fillOpacity: .95, fillColor: z.bookable ? '#0C5143' : '#9aa39e' })
            .addTo(map).bindPopup('<b>' + z.zone_name + '</b><br>' + (z.bookable ? z.carts_available + ' عربة متاحة<br><a href="cart.php?zone=' + z.zone_id + '">احجز من هنا</a>' : z.block_reason));
    });
    if (pts.length) map.fitBounds(pts, { padding: [30, 30], maxZoom: 15 });
}
</script>
<?php require_once 'includes/footer.php'; ?>
