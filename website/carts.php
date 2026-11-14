<?php
require_once 'includes/db_connect.php';
require_once 'includes/functions.php';

$zones = array_values(array_filter(zone_overview($conn, false), function ($z) { return !in_array($z['zone_type'], ['bus', 'hajj', 'hotel'], true); })); // نقاط الحافلات والفنادق للتسليم فقط
$me = current_user();
if ($me && $me['role'] !== 'pilgrim') redirect(home_for_role($me['role']));
$open = $me ? open_booking_for_renter($me['user_id']) : null;
$err = $_SESSION['booking_error'] ?? '';
unset($_SESSION['booking_error']);

// المنطقة المحددة مسبقًا: أول منطقة قابلة للحجز
$default_zone = 0;
foreach ($zones as $z) { if ($z['bookable']) { $default_zone = (int)$z['zone_id']; break; } }

// بيانات الموقع للجافاسكربت (لاختيار أقرب منطقة متاحة تلقائيًا)
$js_zones = [];
foreach ($zones as $z) {
    $js_zones[] = ['id' => (int)$z['zone_id'], 'lat' => $z['lat'] !== null ? (float)$z['lat'] : null,
                   'lng' => $z['lng'] !== null ? (float)$z['lng'] : null, 'ok' => (bool)$z['bookable']];
}
require_once 'includes/header.php';
if (hajj_season()['active']) echo show_alert('في موسم الحج خدمة خطوة حاج متاحة لحملات الحج فقط (من ' . hajj_season()['start'] . ' إلى ' . hajj_season()['end'] . '). اطلب العربة من حملتك، أو سجّل حملتك من «حساب جديد ← حملة حج».', 'info');
?>
<style>
.kz-wrap{max-width:560px;margin:0 auto 24px;}
.kz-card{background:var(--card);border:1px solid var(--line);border-radius:22px;padding:18px;margin-bottom:16px;}
.kz-title{display:flex;align-items:center;gap:10px;font-size:1.25rem;font-weight:700;margin-bottom:16px;color:var(--text);}
.kz-title i{color:var(--primary);}
.kz-locate{display:flex;align-items:center;gap:14px;width:100%;background:var(--soft);border:0;border-radius:18px;padding:16px;cursor:pointer;font-family:inherit;text-align:start;margin-bottom:18px;}
.kz-locate i.main{font-size:1.4rem;color:var(--primary);}
.kz-locate small{display:block;color:var(--muted);font-size:.85rem;}
.kz-locate strong{display:block;font-size:1.1rem;color:var(--text);}
.kz-locate .arrow{margin-inline-start:auto;color:var(--primary);}
.kz-sub{color:var(--muted);margin-bottom:10px;font-size:1.05rem;}
.kz-opt{display:flex;align-items:center;justify-content:space-between;gap:12px;border:1.5px solid var(--line);background:var(--soft);border-radius:18px;padding:18px;margin-bottom:10px;cursor:pointer;font-size:1.15rem;font-weight:600;color:var(--text);}
.kz-opt input{display:none;}
.kz-dot{width:26px;height:26px;border-radius:50%;background:#D8CFBD;flex:none;display:flex;align-items:center;justify-content:center;color:#fff;font-size:.9rem;}
.kz-opt.sel{border-color:var(--primary);background:var(--primary-light);}
.kz-opt.sel .kz-dot{background:var(--bg);border:2px solid var(--primary);color:var(--primary);}
.kz-opt.off{opacity:.55;cursor:not-allowed;}
.kz-opt small{display:block;font-weight:400;font-size:.8rem;color:#B5483D;}
.kz-how{background:var(--soft);border-radius:18px;padding:16px;margin:18px 0;}
.kz-how h4{display:flex;align-items:center;gap:8px;margin-bottom:6px;color:var(--text);}
.kz-how h4 i{color:var(--primary);}
.kz-how p{color:var(--muted);line-height:1.8;}
.kz-go{display:block;width:100%;background:var(--primary);color:#fff;border:0;border-radius:18px;padding:18px;font-size:1.2rem;font-weight:700;font-family:inherit;cursor:pointer;}
.kz-go:disabled{opacity:.5;cursor:not-allowed;}
.kz-feat{display:flex;align-items:center;gap:12px;color:var(--muted);padding:8px 0;font-size:1.02rem;}
.kz-feat i{color:var(--primary);font-size:1.2rem;width:26px;text-align:center;}
.kz-foot{text-align:center;color:var(--muted);margin-top:6px;}
#geo_msg{color:var(--muted);font-size:.88rem;margin:-8px 0 14px;min-height:1.2em;}
</style>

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
<div class="stepper"><div class="step on"><b>1</b>بيانات الحجز</div><div class="step"><b>2</b>تأكيد الحجز</div><div class="step"><b>3</b>التذكرة</div></div>
<form method="GET" action="cart.php" id="zoneForm">
    <div class="kz-card">
        <div class="kz-title"><i class="fa-solid fa-location-dot"></i> حدد نقطة استلام العربة</div>

        <button type="button" class="kz-locate" onclick="locateMe()">
            <i class="fa-solid fa-location-crosshairs main"></i>
            <span>
                <small>موقعك الحالي</small>
                <strong>تحديد موقعي تلقائيًا</strong>
                <small>يمكنك تعديل موقعك</small>
            </span>
            <i class="fa-solid fa-chevron-left arrow"></i>
        </button>
        <div id="geo_msg" role="status"></div>

        <div class="kz-sub">أو اختر نقطة الاستلام</div>
        <?php if (empty($zones)): ?>
            <?php echo show_alert('لا توجد مناطق حاليًا.', 'info'); ?>
        <?php endif; ?>
        <?php
        // المشاعر المغلقة ما تنعرض (خدمة الحج للحملات من نقاط الحج)
        $zones = array_values(array_filter($zones, function ($z) { return !in_array($z['zone_type'] ?? '', ['mashair', 'retired'], true) || $z['status'] !== 'closed'; }));
        $group_titles = ['gate' => 'أبواب الحرم', 'district' => 'الأحياء القريبة', 'mashair' => 'المشاعر المقدسة (الحج)'];
        $last_type = null;
        usort($zones, function ($a, $b) { $o = ['gate' => 0, 'district' => 1, 'mashair' => 2];
            return [($o[$a['zone_type']] ?? 1), $a['zone_name']] <=> [($o[$b['zone_type']] ?? 1), $b['zone_name']]; });
        foreach ($zones as $z): $zid = (int)$z['zone_id'];
            $t = $z['zone_type'] ?? 'district';
            if ($t !== $last_type): $last_type = $t; ?>
                <div class="kz-sub" style="margin-top:14px;font-weight:700;"><?php echo e($group_titles[$t] ?? 'مناطق'); ?></div>
            <?php endif; ?>
            <label class="kz-opt <?php echo $z['bookable'] ? '' : 'off'; ?> <?php echo $zid === $default_zone ? 'sel' : ''; ?>" data-zone="<?php echo $zid; ?>">
                <span>
                    <?php echo e($z['zone_name']); ?>
                    <?php if (!$z['bookable']): ?><small><?php echo e($z['block_reason']); ?></small>
                    <?php else: ?><small class="text-green"><?php echo (int)$z['carts_available']; ?> عربات متاحة<?php echo (int)$z['carts_maintenance'] > 0 ? ' · ' . (int)$z['carts_maintenance'] . ' تحت الصيانة' : ''; ?></small><?php endif; ?>
                </span>
                <span class="kz-dot"><?php echo $zid === $default_zone ? '<i class="fa-solid fa-check"></i>' : ''; ?></span>
                <input type="radio" name="zone" value="<?php echo $zid; ?>"
                    <?php echo $z['bookable'] ? '' : 'disabled'; ?> <?php echo $zid === $default_zone ? 'checked' : ''; ?>>
            </label>
        <?php endforeach; ?>

        <div class="kz-how">
            <h4><i class="fa-solid fa-circle-info"></i> كيف تتم عملية الحجز؟</h4>
            <p>سيبحث النظام عن أقرب عربة متاحة في المنطقة المحددة ويحجزها لك تلقائيًا.</p>
        </div>

        <button type="submit" class="kz-go" id="goBtn" <?php echo $default_zone ? '' : 'disabled'; ?>>التالي <i class="fa-solid fa-arrow-left"></i></button>
    </div>
</form>

<div class="kz-card">
    <div class="kz-title" style="margin-bottom:8px;">مميزات الخدمة</div>
    <div class="kz-feat"><i class="fa-solid fa-circle-check"></i> حجز تلقائي دون اختيار العربة</div>
    <div class="kz-feat"><i class="fa-solid fa-map-pin"></i> اختيار أقرب منطقة لك</div>
    <div class="kz-feat"><i class="fa-solid fa-qrcode"></i> استلام وإرجاع بمسح QR المنطقة</div>
    <div class="kz-feat"><i class="fa-solid fa-hand-holding-heart"></i> متطوع دفّاع مجاني عند الحاجة</div>
</div>
<div class="kz-foot">خطوة حاج | راحتك تبدأ من هنا</div>
</div>

<script>
var ZONES = <?php echo json_encode($js_zones, JSON_HEX_TAG | JSON_HEX_AMP); ?>;

function selectZone(id) {
    document.querySelectorAll('.kz-opt').forEach(function (l) {
        var on = parseInt(l.dataset.zone, 10) === id;
        l.classList.toggle('sel', on);
        l.querySelector('.kz-dot').innerHTML = on ? '<i class="fa-solid fa-check"></i>' : '';
        l.querySelector('input').checked = on;
    });
    document.getElementById('goBtn').disabled = false;
}
document.querySelectorAll('.kz-opt').forEach(function (l) {
    l.addEventListener('click', function (ev) {
        ev.preventDefault();
        if (l.classList.contains('off')) return;
        selectZone(parseInt(l.dataset.zone, 10));
    });
});

function locateMe() {
    var msg = document.getElementById('geo_msg');
    if (!navigator.geolocation) { msg.textContent = 'متصفحك لا يدعم تحديد الموقع، اختر المنطقة يدويًا.'; return; }
    msg.textContent = 'جاري تحديد موقعك...';
    navigator.geolocation.getCurrentPosition(function (p) {
        var best = null, bd = null;
        ZONES.forEach(function (z) {
            if (!z.ok || z.lat === null || z.lng === null) return;
            var d = Math.pow(z.lat - p.coords.latitude, 2) + Math.pow(z.lng - p.coords.longitude, 2);
            if (bd === null || d < bd) { bd = d; best = z; }
        });
        if (best) { selectZone(best.id); msg.textContent = 'تم اختيار أقرب منطقة متاحة لك.'; }
        else { msg.textContent = 'ما لقينا منطقة متاحة قريبة، اختر منطقة يدويًا.'; }
    }, function () {
        msg.textContent = 'لم نتمكن من تحديد موقعك، اختر المنطقة يدويًا.';
    }, { enableHighAccuracy: true, timeout: 12000, maximumAge: 60000 });
}
</script>
<?php require_once 'includes/footer.php'; ?>
