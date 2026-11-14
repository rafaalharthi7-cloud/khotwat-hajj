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
        $ztype = in_array($_POST['zone_type'] ?? '', ['gate', 'district', 'mashair', 'bus', 'hajj'], true) ? $_POST['zone_type'] : 'district';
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

$zones = zone_overview($conn, false);
$carts = rows("SELECT cart_id, status, zone_id, maintenance_note FROM CART ORDER BY zone_id IS NULL DESC, zone_id, cart_id");
$page_title = 'المناطق والعربات';
$zone_names = [];
foreach ($zones as $z) $zone_names[(int)$z['zone_id']] = $z['zone_name'];

require_once 'includes/header.php';
?>
<h2 class="section-title"><i class="fa-solid fa-sliders"></i> إدارة المناطق والعربات</h2>
<?php if ($msg) echo show_alert(e($msg), $msg_type); ?>

<h3 class="section-title" style="font-size:1.2rem;">المناطق</h3>
<?php foreach ($zones as $z): ?>
<form method="POST" class="form-card" style="max-width:760px;margin:0 auto 14px;">
    <?php echo csrf_field(); ?>
    <input type="hidden" name="action" value="zone_save">
    <input type="hidden" name="zone_id" value="<?php echo (int)$z['zone_id']; ?>">
    <label style="display:block;margin-bottom:8px;">اسم المنطقة
        <input type="text" name="zone_name" value="<?php echo e($z['zone_name']); ?>" maxlength="150" required style="width:100%;font-weight:bold;">
    </label>
    <div style="color:var(--muted);font-size:.85rem;margin-bottom:10px;">
        العربات: <?php echo (int)$z['carts_total']; ?> من <?php echo (int)$z['capacity']; ?>
        — متاحة <?php echo (int)$z['carts_available']; ?>
        — محجوزة <?php echo (int)$z['carts_booked']; ?>
        — صيانة <?php echo (int)$z['carts_maintenance']; ?>
        <?php if ($z['block_reason']): ?> — <strong style="color:var(--red);">الحجز متوقف: <?php echo e($z['block_reason']); ?></strong><?php endif; ?>
    </div>
    <div style="display:flex;gap:10px;flex-wrap:wrap;">
        <label>النوع
            <select name="zone_type">
                <option value="gate" <?php echo $z['zone_type'] === 'gate' ? 'selected' : ''; ?>>باب حرم</option>
                <option value="district" <?php echo $z['zone_type'] === 'district' ? 'selected' : ''; ?>>حي</option>
                <option value="mashair" <?php echo $z['zone_type'] === 'mashair' ? 'selected' : ''; ?>>مشعر (حج)</option>
                <option value="bus" <?php echo $z['zone_type'] === 'bus' ? 'selected' : ''; ?>>نقطة حافلات (تسليم ذاتي)</option>
                <option value="hajj" <?php echo $z['zone_type'] === 'hajj' ? 'selected' : ''; ?>>نقطة حج (للحملات)</option>
            </select>
        </label>
        <label>الحالة
            <select name="status">
                <option value="available" <?php echo $z['status'] === 'available' ? 'selected' : ''; ?>>متاحة</option>
                <option value="maintenance" <?php echo $z['status'] === 'maintenance' ? 'selected' : ''; ?>>تحت الصيانة</option>
                <option value="closed" <?php echo $z['status'] === 'closed' ? 'selected' : ''; ?>>مغلقة</option>
            </select>
        </label>
        <label>حالة المنطقة
            <select name="condition_status">
                <option value="good" <?php echo $z['condition_status'] === 'good' ? 'selected' : ''; ?>>جيدة</option>
                <option value="bad" <?php echo $z['condition_status'] === 'bad' ? 'selected' : ''; ?>>تحتاج فحص</option>
            </select>
        </label>
        <label>الطاقة القصوى
            <input type="number" name="capacity" min="0" value="<?php echo (int)$z['capacity']; ?>" style="width:90px;">
        </label>
    </div>
    <div style="display:flex;gap:10px;flex-wrap:wrap;margin-top:10px;">
        <label>خط العرض <input type="text" name="lat" value="<?php echo e($z['lat']); ?>" style="width:130px;"></label>
        <label>خط الطول <input type="text" name="lng" value="<?php echo e($z['lng']); ?>" style="width:130px;"></label>
    </div>
    <label style="display:block;margin-top:10px;">ملاحظات
        <input type="text" name="notes" maxlength="255" value="<?php echo e($z['notes']); ?>" style="width:100%;">
    </label>
    <button type="submit" class="btn btn-primary" style="margin-top:12px;">حفظ</button>
    <?php if ((int)$z['carts_total'] === 0): ?>
        <button type="submit" name="action" value="zone_delete" class="btn btn-outline" style="margin-top:12px;"
                onclick="return confirm('حذف هذه المنطقة؟');">حذف المنطقة</button>
    <?php endif; ?>
</form>
<?php endforeach; ?>

<form method="POST" class="form-card" style="max-width:760px;margin:0 auto 14px;">
    <?php echo csrf_field(); ?>
    <input type="hidden" name="action" value="cart_add">
    <div style="font-weight:bold;margin-bottom:8px;">إضافة عربات لمنطقة</div>
    <div style="display:flex;gap:10px;flex-wrap:wrap;">
        <select name="zone_id">
            <?php foreach ($zones as $z): ?><option value="<?php echo (int)$z['zone_id']; ?>"><?php echo e($z['zone_name']); ?></option><?php endforeach; ?>
        </select>
        <input type="number" name="count" min="1" max="50" value="5" style="width:90px;">
        <button type="submit" class="btn btn-outline">إضافة</button>
    </div>
</form>

<form method="POST" class="form-card" style="max-width:760px;margin:0 auto 14px;">
    <?php echo csrf_field(); ?>
    <input type="hidden" name="action" value="distribute">
    <div style="font-weight:bold;margin-bottom:6px;">توزيع العربات</div>
    <p style="color:var(--muted);font-size:.88rem;margin-bottom:10px;">يوزع كل العربات غير المحجوزة بالتساوي على المناطق «المتاحة» فقط. أغلقي أي منطقة ما تبينها قبل الضغط.</p>
    <button type="submit" class="btn btn-primary" onclick="return confirm('توزيع العربات على المناطق المتاحة؟');">توزيع العربات بالتساوي</button>
</form>

<form method="POST" class="form-card" style="max-width:760px;margin:0 auto 26px;">
    <?php echo csrf_field(); ?>
    <input type="hidden" name="action" value="zone_add">
    <div style="font-weight:bold;margin-bottom:8px;">إضافة منطقة</div>
    <div style="display:flex;gap:10px;flex-wrap:wrap;">
        <input type="text" name="zone_name" placeholder="اسم المنطقة" required maxlength="150">
        <input type="number" name="capacity" min="1" value="20" style="width:90px;">
        <button type="submit" class="btn btn-outline">إضافة</button>
    </div>
</form>

<h3 class="section-title" style="font-size:1.2rem;">العربات</h3>
<?php foreach ($carts as $c): ?>
<div class="form-card" style="max-width:760px;margin:0 auto 10px;">
    <div style="font-weight:bold;margin-bottom:6px;">
        عربة رقم <?php echo (int)$c['cart_id']; ?>
        — <?php echo e(translate_status($c['status'])); ?>
        — <?php echo $c['zone_id'] ? e($zone_names[(int)$c['zone_id']] ?? '—') : 'بدون منطقة'; ?>
    </div>
    <?php if ($c['status'] === 'maintenance' && $c['maintenance_note']): ?>
        <div style="color:var(--muted);font-size:.85rem;margin-bottom:6px;">السبب: <?php echo e($c['maintenance_note']); ?></div>
    <?php endif; ?>

    <form method="POST" style="display:flex;gap:8px;flex-wrap:wrap;margin-bottom:8px;">
        <?php echo csrf_field(); ?>
        <input type="hidden" name="action" value="cart_zone">
        <input type="hidden" name="cart_id" value="<?php echo (int)$c['cart_id']; ?>">
        <select name="zone_id">
            <option value="0">بدون منطقة</option>
            <?php foreach ($zones as $z): ?>
                <option value="<?php echo (int)$z['zone_id']; ?>" <?php echo (int)$c['zone_id'] === (int)$z['zone_id'] ? 'selected' : ''; ?>><?php echo e($z['zone_name']); ?></option>
            <?php endforeach; ?>
        </select>
        <button type="submit" class="btn btn-outline">نقل</button>
    </form>

    <?php if ($c['status'] !== 'booked'): ?>
    <form method="POST" style="display:flex;gap:8px;flex-wrap:wrap;">
        <?php echo csrf_field(); ?>
        <input type="hidden" name="action" value="cart_maint">
        <input type="hidden" name="cart_id" value="<?php echo (int)$c['cart_id']; ?>">
        <?php if ($c['status'] === 'maintenance'): ?>
            <input type="hidden" name="on" value="0">
            <button type="submit" class="btn btn-primary">إرجاع للخدمة</button>
        <?php else: ?>
            <input type="hidden" name="on" value="1">
            <input type="text" name="note" placeholder="سبب الصيانة (مثال: عجلة مكسورة)" maxlength="255">
            <button type="submit" class="btn btn-outline">تحويل للصيانة</button>
        <?php endif; ?>
    </form>
    <?php endif; ?>
</div>
<?php endforeach; ?>

<?php require_once 'includes/footer.php'; ?>
