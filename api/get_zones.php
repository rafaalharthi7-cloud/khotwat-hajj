<?php
// GET (بدون تسجيل): المناطق مع العربات. اختياري ?lat=..&lng=.. لترتيب الأقرب أولًا
require_once 'config.php';
$lat = isset($_GET['lat']) ? (float)$_GET['lat'] : null;
$lng = isset($_GET['lng']) ? (float)$_GET['lng'] : null;
$zones = array_map('zone_public', zone_overview());
foreach ($zones as &$z) {
    $z['distance'] = ($lat !== null && $z['lat'] !== null) ? pow($z['lat'] - $lat, 2) + pow($z['lng'] - $lng, 2) : null;
}
unset($z);
if ($lat !== null) usort($zones, function ($a, $b) {
    if ($a['distance'] === null) return 1;
    if ($b['distance'] === null) return -1;
    return $a['distance'] <=> $b['distance'];
});
api_out(true, '', ['zones' => $zones]);
