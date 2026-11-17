<?php
// ===========================================================
// admin_zones.php — لوحة إدارة المناطق والعربات (للأدمن فقط)
//   - تعديل حالة المنطقة (متاحة / صيانة / مغلقة) وحالتها (جيدة / تحتاج فحص) والطاقة القصوى
//   - إضافة منطقة جديدة
//   - نقل عربة لمنطقة (يرفض لو المنطقة وصلت للطاقة القصوى)
//   - تحويل عربة للصيانة أو إرجاعها للخدمة
// ===========================================================
require_once 'includes/db_connect.php';
require_once 'includes/functions.php';
$me = require_staff('fleet');

$msg = ''; $msg_type = 'success';
function num_or_null($v) { return ($v !== '' && is_numeric($v)) ? (float)$v : null; }

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    csrf_check();
    $action = $_POST['action'] ?? '';

    if ($action === 'zone_save') {
        $id = (int)($_POST['zone_id'] ?? 0);
        $zname = mb_substr(trim($_POST['zone_name'] ?? ''), 0, 150);
        $ztype = in_array($_POST['zone_type'] ?? '', ['gate', 'district', 'mashair', 'bus', 'hotel', 'hajj'], true) ? $_POST['zone_type'] : 'district';
        $status = in_array($_POST['status'] ?? '', ['available', 'maintenance', 'closed'], true) ? $_POST['status'] : 'available';
        $cond = (($_POST['condition_status'] ?? 'good') === 'bad') ? 'bad' : 'good';
        $cap = max(0, (int)($_POST['capacity'] ?? 0));
        $notes = mb_substr(trim($_POST['notes'] ?? ''), 0, 255);
        $lat = num_or_null($_POST['lat'] ?? ''); $lng = num_or_null($_POST['lng'] ?? '');
        $count = zone_cart_count($id);
        if ($zname === '') {
            $msg = 'اسم المنطقة لا يكون فاضي.'; $msg_type = 'error';
        } elseif ($cap < $count) {
            $msg = "الطاقة القصوى ($cap) أقل من عدد العربات الموجودة فعليًا ($count). انقلي بعض العربات أول.";
            $msg_type = 'error';
        } else {
            $st = $conn->prepare("UPDATE `ZONE` SET zone_name=?, zone_type=?, status=?, condition_status=?, capacity=?, notes=?, lat=?, lng=? WHERE zone_id=?");
            $st->bind_param('ssssisddi', $zname, $ztype, $status, $cond, $cap, $notes, $lat, $lng, $id);
            $st->execute();
            $msg = 'تم حفظ المنطقة.';
        }
    } elseif ($action === 'zone_delete') {
        $id = (int)($_POST['zone_id'] ?? 0);
        if (zone_cart_count($id) > 0) {
            $msg = 'ما تنحذف منطقة فيها عربات. انقلي العربات أول (أو اضغطي توزيع العربات).'; $msg_type = 'error';
        } else {
            $st = $conn->prepare("DELETE FROM `ZONE` WHERE zone_id = ?");
            $st->bind_param('i', $id); $st->execute();
            $msg = 'تم حذف المنطقة.';
        }
    } elseif ($action === 'cart_add') {
        list($ok, $m) = add_carts_to_zone($conn, (int)($_POST['zone_id'] ?? 0), (int)($_POST['count'] ?? 1));
        $msg = $m; $msg_type = $ok ? 'success' : 'error';
    } elseif ($action === 'distribute') {
        list($ok, $m) = distribute_carts_evenly($conn);
        $msg = $m; $msg_type = $ok ? 'success' : 'error';
    } elseif ($action === 'zone_add') {
        $name = mb_substr(trim($_POST['zone_name'] ?? ''), 0, 150);
        $cap = max(1, (int)($_POST['capacity'] ?? 20));
        if ($name === '') { $msg = 'اكتبي اسم المنطقة.'; $msg_type = 'error'; }
        else {
            $st = $conn->prepare("INSERT INTO `ZONE` (zone_name, capacity, qr_code) VALUES (?, ?, ?)");
            $qr = 'KZ' . strtoupper(bin2hex(random_bytes(4)));
            $st->bind_param('sis', $name, $cap, $qr); $st->execute();
            $msg = 'تمت إضافة المنطقة.';
        }
    } elseif ($action === 'cart_zone') {
        list($ok, $m) = move_cart_to_zone((int)($_POST['cart_id'] ?? 0), (int)($_POST['zone_id'] ?? 0));
        $msg = $m; $msg_type = $ok ? 'success' : 'error';
    } elseif ($action === 'cart_maint') {
        $cid = (int)($_POST['cart_id'] ?? 0);
        $on = ($_POST['on'] ?? '0') === '1';
        $note = mb_substr(trim($_POST['note'] ?? ''), 0, 255);
        if (set_cart_maintenance($conn, $cid, $on, $note ?: null)) {
            $msg = $on ? 'العربة الآن تحت الصيانة ولن تُحجز.' : 'رجعت العربة للخدمة.';
        } else {
            $msg = 'ما تغيّرت الحالة (العربة محجوزة حاليًا أو الحالة نفسها).'; $msg_type = 'error';
        }
    }
}

$zones = array_values(array_filter(zone_overview($conn, false), function ($z) { return ($z['zone_type'] ?? '') !== 'retired'; }));
$carts = rows("SELECT c.cart_id, c.status, c.zone_id, c.maintenance_note, cp.campaign_name
               FROM CART c LEFT JOIN HAJJ_CART h ON h.cart_id = c.cart_id AND h.status = 'active' LEFT JOIN CAMPAIGN cp ON cp.campaign_id = h.campaign_id
               ORDER BY c.zone_id IS NULL DESC, c.zone_id, c.cart_id");
$page_title = 'المناطق والعربات';
$zone_names = [];
foreach ($zones as $z) $zone_names[(int)$z['zone_id']] = $z['zone_name'];
$type_labels = ['gate' => 'باب حرم', 'district' => 'حي', 'mashair' => 'مشعر (حج)', 'bus' => 'نقطة حافلات (تسليم ذاتي)', 'hotel' => 'فندق (تسليم فقط)', 'hajj' => 'نقطة حج (للحملات)'];
$groups = ['gate' => 'أبواب الحرم', 'bus' => 'محطات تنزيل الحافلات', 'hotel' => 'الفنادق حول الحرم (تسليم فقط)', 'hajj' => 'نقاط الحج (للحملات)', 'district' => 'الأحياء', 'mashair' => 'المشاعر'];

require_once 'includes/header.php';
?>
<div class="admin-zones">
<h2 class="section-title"><i class="fa-solid fa-sliders"></i> إدارة المناطق والعربات</h2>
<?php if ($msg) echo show_alert(e($msg), $msg_type); ?>
<p class="muted">اضغط على المنطقة عشان تعدّل اسمها وموقعها على الخريطة وطاقتها.</p>

<?php foreach ($groups as $gt => $gtitle): $list = array_filter($zones, function ($z) use ($gt) { return ($z['zone_type'] ?? 'district') === $gt; }); if (!$list) continue; ?>
<h3 class="section-title small"><?php echo e($gtitle); ?> (<?php echo count($list); ?>)</h3>
<?php foreach ($list as $z): ?>
<details class="form-card zone-item">
    <summary>
        <strong><?php echo e($z['zone_name']); ?></strong>
        <span class="zone-counts"><?php echo (int)$z['carts_available']; ?> متاحة · <?php echo (int)$z['carts_total']; ?> من <?php echo (int)$z['capacity']; ?><?php echo (int)$z['carts_maintenance'] ? ' · ' . (int)$z['carts_maintenance'] . ' صيانة' : ''; ?></span>
        <?php if ($z['block_reason']): ?><span class="pill warn"><?php echo e($z['block_reason']); ?></span><?php endif; ?>
    </summary>
    <form method="POST">
        <?php echo csrf_field(); ?>
        <input type="hidden" name="action" value="zone_save">
        <input type="hidden" name="zone_id" value="<?php echo (int)$z['zone_id']; ?>">
        <div class="form-group"><label for="adm_zone_name_<?php echo (int)$z['zone_id']; ?>">اسم المنطقة</label><input id="adm_zone_name_<?php echo (int)$z['zone_id']; ?>" type="text" name="zone_name" class="form-control" value="<?php echo e($z['zone_name']); ?>" maxlength="150" required></div>
        <div class="grid-2">
            <div class="form-group"><label for="adm_zone_type_<?php echo (int)$z['zone_id']; ?>">النوع</label><select id="adm_zone_type_<?php echo (int)$z['zone_id']; ?>" name="zone_type" class="form-control">
                <?php foreach ($type_labels as $k => $l): ?><option value="<?php echo $k; ?>" <?php echo $z['zone_type'] === $k ? 'selected' : ''; ?>><?php echo e($l); ?></option><?php endforeach; ?></select></div>
            <div class="form-group"><label for="adm_status_<?php echo (int)$z['zone_id']; ?>">الحالة</label><select id="adm_status_<?php echo (int)$z['zone_id']; ?>" name="status" class="form-control">
                <?php foreach (['available' => 'متاحة', 'maintenance' => 'تحت الصيانة', 'closed' => 'مغلقة'] as $k => $l): ?><option value="<?php echo $k; ?>" <?php echo $z['status'] === $k ? 'selected' : ''; ?>><?php echo $l; ?></option><?php endforeach; ?></select></div>
            <div class="form-group"><label for="adm_condition_status_<?php echo (int)$z['zone_id']; ?>">حالة المكان</label><select id="adm_condition_status_<?php echo (int)$z['zone_id']; ?>" name="condition_status" class="form-control">
                <option value="good" <?php echo $z['condition_status'] === 'good' ? 'selected' : ''; ?>>جيدة</option>
                <option value="bad" <?php echo $z['condition_status'] === 'bad' ? 'selected' : ''; ?>>تحتاج فحص</option></select></div>
            <div class="form-group"><label for="adm_capacity_<?php echo (int)$z['zone_id']; ?>">الطاقة القصوى (عربة)</label><input id="adm_capacity_<?php echo (int)$z['zone_id']; ?>" type="number" name="capacity" min="0" class="form-control" value="<?php echo (int)$z['capacity']; ?>"></div>
            <div class="form-group"><label for="adm_lat_<?php echo (int)$z['zone_id']; ?>">خط العرض (Latitude)</label><input id="adm_lat_<?php echo (int)$z['zone_id']; ?>" type="text" name="lat" class="form-control" dir="ltr" inputmode="decimal" value="<?php echo e($z['lat']); ?>"></div>
            <div class="form-group"><label for="adm_lng_<?php echo (int)$z['zone_id']; ?>">خط الطول (Longitude)</label><input id="adm_lng_<?php echo (int)$z['zone_id']; ?>" type="text" name="lng" class="form-control" dir="ltr" inputmode="decimal" value="<?php echo e($z['lng']); ?>"></div>
        </div>
        <?php if ($z['lat'] && $z['lng']): ?><p class="small-text"><a href="https://www.google.com/maps?q=<?php echo e($z['lat']); ?>,<?php echo e($z['lng']); ?>" target="_blank" rel="noopener"><i class="fa-solid fa-map-location-dot"></i> تأكد من الموقع في خرائط Google</a></p><?php endif; ?>
        <div class="form-group"><label for="adm_notes_<?php echo (int)$z['zone_id']; ?>">ملاحظات</label><input id="adm_notes_<?php echo (int)$z['zone_id']; ?>" type="text" name="notes" class="form-control" maxlength="255" value="<?php echo e($z['notes']); ?>"></div>
        <div class="btn-row">
            <button type="submit" class="btn btn-primary"><i class="fa-solid fa-floppy-disk"></i> حفظ</button>
            <?php if ((int)$z['carts_total'] === 0): ?>
                <button type="submit" name="action" value="zone_delete" class="btn btn-ghost text-red" onclick="return confirm('حذف هذه المنطقة؟');">حذف المنطقة</button>
            <?php endif; ?>
        </div>
    </form>
</details>
<?php endforeach; endforeach; ?>

<div class="grid-2 admin-tools">
<form method="POST" class="form-card">
    <?php echo csrf_field(); ?><input type="hidden" name="action" value="cart_add">
    <h3 class="form-title small">إضافة عربات لمنطقة</h3>
    <div class="form-group"><select name="zone_id" class="form-control">
        <?php foreach ($zones as $z): ?><option value="<?php echo (int)$z['zone_id']; ?>"><?php echo e($z['zone_name']); ?></option><?php endforeach; ?></select></div>
    <div class="form-group"><label for="adm_new_count">العدد</label><input id="adm_new_count" type="number" name="count" min="1" max="50" value="5" class="form-control"></div>
    <button type="submit" class="btn btn-outline btn-block"><i class="fa-solid fa-plus"></i> إضافة</button>
</form>
<form method="POST" class="form-card">
    <?php echo csrf_field(); ?><input type="hidden" name="action" value="zone_add">
    <h3 class="form-title small">إضافة منطقة</h3>
    <div class="form-group"><input type="text" name="zone_name" class="form-control" placeholder="اسم المنطقة" required maxlength="150"></div>
    <div class="form-group"><label for="adm_new_capacity">الطاقة القصوى</label><input id="adm_new_capacity" type="number" name="capacity" min="1" value="20" class="form-control"></div>
    <button type="submit" class="btn btn-outline btn-block"><i class="fa-solid fa-plus"></i> إضافة</button>
</form>
</div>
<form method="POST" class="form-card">
    <?php echo csrf_field(); ?><input type="hidden" name="action" value="distribute">
    <h3 class="form-title small">توزيع العربات</h3>
    <p class="muted small-text">يوزع كل العربات غير المحجوزة بالتساوي على المناطق «المتاحة» فقط. أغلق أي منطقة ما تبيها قبل الضغط.</p>
    <button type="submit" class="btn btn-primary" onclick="return confirm('توزيع العربات على المناطق المتاحة؟');">توزيع العربات بالتساوي</button>
</form>

<h3 class="section-title small" id="carts">العربات (<?php echo count($carts); ?>)</h3>
<input type="search" class="form-control" id="cartFilter" placeholder="ابحث برقم العربة أو اسم المنطقة" style="margin-bottom:10px">
<div class="table-wrap"><table class="data-table stack" id="cartTable">
    <thead><tr><th>العربة</th><th>الحالة</th><th>المكان</th><th>نقل</th><th>صيانة</th></tr></thead><tbody>
    <?php foreach ($carts as $c): $place = $c['status'] === 'hajj' ? 'مع حملة «' . ($c['campaign_name'] ?: '—') . '»' : ($c['zone_id'] ? ($zone_names[(int)$c['zone_id']] ?? '—') : 'بدون منطقة'); ?>
    <tr>
        <td><strong>#<?php echo (int)$c['cart_id']; ?></strong></td>
        <td><?php echo e(translate_status($c['status'])); ?><?php if ($c['status'] === 'maintenance' && $c['maintenance_note']): ?><br><small class="muted"><?php echo e($c['maintenance_note']); ?></small><?php endif; ?></td>
        <td><?php echo e($place); ?></td>
        <td><?php if (!in_array($c['status'], ['booked', 'hajj'], true)): ?>
            <form method="POST" class="inline-form"><?php echo csrf_field(); ?><input type="hidden" name="action" value="cart_zone"><input type="hidden" name="cart_id" value="<?php echo (int)$c['cart_id']; ?>">
                <select name="zone_id" class="form-control"><option value="0">بدون منطقة</option>
                    <?php foreach ($zones as $z): ?><option value="<?php echo (int)$z['zone_id']; ?>" <?php echo (int)$c['zone_id'] === (int)$z['zone_id'] ? 'selected' : ''; ?>><?php echo e($z['zone_name']); ?></option><?php endforeach; ?></select>
                <button type="submit" class="btn btn-outline btn-sm">نقل</button></form>
        <?php else: ?><span class="muted">—</span><?php endif; ?></td>
        <td><?php if ($c['status'] === 'maintenance'): ?>
            <form method="POST"><?php echo csrf_field(); ?><input type="hidden" name="action" value="cart_maint"><input type="hidden" name="cart_id" value="<?php echo (int)$c['cart_id']; ?>"><input type="hidden" name="on" value="0"><button type="submit" class="btn btn-primary btn-sm">إرجاع للخدمة</button></form>
        <?php elseif (in_array($c['status'], ['available', 'lost'], true)): ?>
            <form method="POST" class="inline-form"><?php echo csrf_field(); ?><input type="hidden" name="action" value="cart_maint"><input type="hidden" name="cart_id" value="<?php echo (int)$c['cart_id']; ?>"><input type="hidden" name="on" value="1">
                <input type="text" name="note" class="form-control" placeholder="السبب (مثال: عجلة مكسورة)" maxlength="255">
                <button type="submit" class="btn btn-outline btn-sm">صيانة</button></form>
        <?php else: ?><span class="muted">—</span><?php endif; ?></td>
    </tr>
    <?php endforeach; ?>
    </tbody></table></div>
<script>
document.getElementById('cartFilter').addEventListener('input', function () {
    var q = this.value.trim().replace('#', '');
    document.querySelectorAll('#cartTable tbody tr').forEach(function (tr) { tr.hidden = q && tr.textContent.indexOf(q) === -1; });
});
</script>
</div>
<?php require_once 'includes/footer.php'; ?>
