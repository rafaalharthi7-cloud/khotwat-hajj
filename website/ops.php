<?php
require_once 'includes/db_connect.php';
require_once 'includes/functions.php';
$me = require_staff('dashboard');
$canResolve = staff_can($me['role'], 'resolve'); $canMaint = staff_can($me['role'], 'maintenance');

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    csrf_check();
    $a = $_POST['action'] ?? '';
    if ($a === 'recovered' || $a === 'lost') {
        [$ok, $msg] = staff_resolve_booking($me, (int)$_POST['booking_id'], $a, (int)($_POST['zone_id'] ?? 0), $_POST['condition'] ?? 'good', $_POST['note'] ?? null);
    } elseif ($a === 'maint_on' || $a === 'maint_off') {
        [$ok, $msg] = staff_cart_maintenance($me, (int)$_POST['cart_id'], $a === 'maint_on', trim($_POST['note'] ?? '') ?: null);
    } elseif ($a === 'apply_forecast') {
        [$ok, $msg] = forecast_apply($me);
    } else { $ok = false; $msg = 'إجراء غير صحيح.'; }
    flash($msg, $ok ? 'success' : 'error');
    redirect('ops.php');
}
$d = ops_dashboard($me);
$fc = demand_forecast_board();
$zones = array_filter(zone_overview(), function ($z) { return $z['status'] !== 'closed'; });
$page_title = 'مركز العمليات';
require_once 'includes/header.php';

function contact_block(array $b) {
    $r = $b['renter']; $tel = preg_replace('/\s/', '', $r['phone']);
    return '<div class="contact-grid">'
        . '<div><span>الاسم</span><strong>' . e($r['full_name']) . '</strong></div>'
        . '<div><span>الجوال</span><strong dir="ltr"><a href="tel:' . e($tel) . '">' . e($r['phone']) . '</a></strong></div>'
        . '<div><span>البريد</span><strong><a href="mailto:' . e($r['email']) . '">' . e($r['email']) . '</a></strong></div>'
        . '<div><span>الجنسية</span><strong>' . e($r['nationality'] ?: '—') . '</strong></div>'
        . (!empty($r['access_text']) ? '<div><span>طريقة التواصل</span><strong>' . e($r['access_text']) . '</strong></div>' : '')
        . ($r['has_condition'] ? '<div><span>حالة صحية</span><strong class="text-red">' . e($r['condition_text'] ?: 'نعم') . '</strong></div>' : '')
        . implode('', array_map(function ($c) { return '<div><span>طوارئ: ' . e($c['contact_name']) . ($c['relation'] ? ' (' . e($c['relation']) . ')' : '') . '</span><strong dir="ltr"><a href="tel:' . e(preg_replace('/\s/', '', $c['phone'])) . '">' . e($c['phone']) . '</a></strong></div>'; }, $r['emergency_contacts'] ?? []))
        . ($b['driver'] ? '<div><span>المتطوع</span><strong>' . e($b['driver']['full_name']) . ' <small dir="ltr">' . e($b['driver']['phone']) . '</small></strong></div>' : '')
        . '</div>';
}
?>
<div class="ops-head">
    <div><h1>لوحة العمليات</h1><span class="muted"><?php echo e(role_label($me['role'])); ?> · <?php echo e($d['scope']); ?></span></div>
    <span class="muted">قواعد النظام: إلغاء تلقائي بعد <?php echo PICKUP_TIMEOUT_MIN; ?> دقيقة بدون استلام · «لم تُسلَّم» بعد <?php echo RETURN_DUE_HOURS; ?> ساعات</span>
</div>

<div class="kpi-grid">
    <div class="kpi"><span>متاحة</span><strong><?php echo $d['carts']['available']; ?></strong></div>
    <div class="kpi"><span>قيد الاستخدام</span><strong><?php echo $d['carts']['booked']; ?></strong></div>
    <div class="kpi warn"><span>صيانة</span><strong><?php echo $d['carts']['maintenance']; ?></strong></div>
    <div class="kpi danger"><span>لم تُسلَّم</span><strong><?php echo count($d['overdue']); ?></strong></div>
    <div class="kpi"><span>متطوعين متاحين</span><strong><?php echo $d['online_drivers']; ?></strong></div>
    <?php if (staff_can($me['role'], 'verify')): ?><a class="kpi link" href="ops_verify.php"><span>إثباتات للمراجعة</span><strong><?php echo $d['pending_verify']; ?></strong></a><?php endif; ?>
    <?php if (staff_can($me['role'], 'volunteers')): ?><a class="kpi link" href="ops_volunteers.php"><span>طلبات تطوع</span><strong><?php echo $d['pending_volunteers']; ?></strong></a><?php endif; ?>
    <?php if (staff_can($me['role'], 'staff') && $d['pending_staff']): ?><a class="kpi link warn" href="ops_staff.php"><span>طلبات انضمام للفريق</span><strong><?php echo $d['pending_staff']; ?></strong></a><?php endif; ?>
    <?php if (staff_can($me['role'], 'support')): ?><a class="kpi link" href="ops_support.php"><span>رسائل دعم جديدة</span><strong><?php echo $d['new_support']; ?></strong></a><?php endif; ?>
</div>


<section class="ops-section">
    <h2 class="section-title small"><i class="fa-solid fa-brain"></i> توقع الطلب <span class="badge-ai">ذكاء اصطناعي</span></h2>
    <div class="form-card">
        <div class="ai-meta">
            <?php if ($fc['next_prayer']): ?><span><i class="fa-solid fa-mosque"></i> الصلاة القادمة: <strong><?php echo e($fc['next_prayer'][0]); ?> <?php echo e($fc['next_prayer'][1]); ?></strong></span><?php endif; ?>
            <span><i class="fa-solid fa-database"></i> تعلّم من <strong><?php echo (int)$fc['trained_on']; ?></strong> حجز</span>
            <span><i class="fa-solid fa-bullseye"></i> دقة التوقع: <strong><?php echo $fc['accuracy'] === null ? 'تُحسب بعد تجمّع بيانات كافية' : $fc['accuracy'] . '%'; ?></strong></span>
            <?php if ($fc['ramadan']): ?><span class="gold"><i class="fa-solid fa-moon"></i> موسم رمضان</span><?php endif; ?>
        </div>
        <div class="table-wrap"><table class="data-table stack">
            <thead><tr><th>المنطقة</th><th>متاحة الآن</th><th>الطلب المتوقع (3 ساعات)</th><th>متطوعين مطلوبين</th><th>المطلوب</th><th>الحالة</th></tr></thead>
            <tbody>
            <?php foreach (array_slice($fc['zones'], 0, 10) as $z): ?>
                <tr><td><?php echo e($z['zone_name']); ?></td><td><?php echo $z['available']; ?></td><td><?php echo $z['expected_3h']; ?></td><td><?php echo $z['volunteers_3h']; ?></td><td><?php echo $z['recommended']; ?></td>
                    <td><?php echo $z['gap'] < 0 ? '<span class="text-red">نقص ' . (-$z['gap']) . '</span>' : ($z['gap'] > 2 ? '<span class="muted">فائض ' . $z['gap'] . '</span>' : '<span class="text-green">مناسب</span>'); ?></td></tr>
            <?php endforeach; ?>
            </tbody></table></div>
        <?php if ($fc['moves']): ?>
            <h3 style="font-size:1rem;margin:14px 0 6px">التوصيات</h3>
            <ul class="ai-moves"><?php foreach ($fc['moves'] as $m): ?><li>انقل <strong><?php echo $m['count']; ?></strong> عربة من <?php echo e($m['from']); ?> إلى <strong><?php echo e($m['to']); ?></strong></li><?php endforeach; ?></ul>
            <?php if (staff_can($me['role'], 'fleet')): ?><form method="POST"><?php echo csrf_field(); ?><button name="action" value="apply_forecast" class="btn btn-primary"><i class="fa-solid fa-wand-magic-sparkles"></i> طبّق التوزيع الذكي</button></form><?php endif; ?>
        <?php else: ?><p class="text-green" style="margin:10px 0 0"><i class="fa-solid fa-circle-check"></i> توزيع العربات مناسب للطلب المتوقع.</p><?php endif; ?>
    </div>
</section>
<style>.badge-ai{font-size:.7rem;background:var(--gold,#b8893c);color:#fff;border-radius:999px;padding:2px 10px;vertical-align:middle}.ai-meta{display:flex;flex-wrap:wrap;gap:8px 18px;margin-bottom:10px;color:var(--muted,#6b6b6b)}.ai-moves{margin:0 0 10px;padding-inline-start:18px;line-height:1.9}</style>

<section class="ops-section">
    <h2 class="section-title small danger"><i class="fa-solid fa-triangle-exclamation"></i> عربات لم تُسلَّم (<?php echo count($d['overdue']); ?>)</h2>
    <?php if (!$d['overdue']): ?><div class="form-card empty-state slim"><i class="fa-solid fa-circle-check text-green"></i><p>كل العربات مُسلَّمة في وقتها.</p></div><?php endif; ?>
    <?php foreach ($d['overdue'] as $b): ?>
        <div class="form-card ops-card overdue" id="b<?php echo $b['booking_id']; ?>">
            <div class="ops-card-top">
                <div><strong>العربة #<?php echo $b['cart_id']; ?></strong> <span class="muted">· حجز #<?php echo $b['booking_id']; ?> · استُلمت من <?php echo e($b['zone_name']); ?></span></div>
                <span class="badge-status st-overdue">متأخرة <?php echo fmt_duration($b['overdue_minutes'] * 60); ?></span>
            </div>
            <div class="muted small-text">آخر من استلم العربة — وقت الاستلام: <?php echo fmt_time($b['picked_up_at']); ?> · كان المفروض ترجع: <?php echo fmt_time($b['due_at']); ?></div>
            <?php echo contact_block($b); ?>
            <?php if ($canResolve): ?><details class="resolve">
                <summary>تم العثور على العربة / إغلاق الحالة</summary>
                <form method="POST" class="resolve-form">
                    <?php echo csrf_field(); ?><input type="hidden" name="booking_id" value="<?php echo $b['booking_id']; ?>">
                    <?php if (!($me['role'] === 'supervisor' && $me['staff_zone_id'])): ?>
                    <select name="zone_id" class="form-control"><?php foreach ($zones as $z): ?><option value="<?php echo (int)$z['zone_id']; ?>" <?php echo (int)$z['zone_id'] === (int)$b['zone_id'] ? 'selected' : ''; ?>>رجعت إلى: <?php echo e($z['zone_name']); ?></option><?php endforeach; ?></select>
                    <?php endif; ?>
                    <select name="condition" class="form-control"><option value="good">العربة سليمة</option><option value="damaged">فيها عطل → صيانة</option></select>
                    <input type="text" name="note" class="form-control" placeholder="ملاحظة (اختياري)" maxlength="255">
                    <div class="btn-row">
                        <button name="action" value="recovered" class="btn btn-primary"><i class="fa-solid fa-check"></i> تم استلام العربة</button>
                        <button name="action" value="lost" class="btn btn-outline text-red" onclick="return confirm('تسجيل العربة كمفقودة؟');">مفقودة</button>
                    </div>
                </form>
            </details><?php else: ?><p class="muted small-text"><i class="fa-solid fa-phone"></i> تواصلي مع الحاج بالرقم أو البريد فوق. إغلاق الحالة يكون من مشرف العربات أو المدير.</p><?php endif; ?>
        </div>
    <?php endforeach; ?>
</section>

<section class="ops-section">
    <h2 class="section-title small"><i class="fa-solid fa-person-walking"></i> قيد الاستخدام (<?php echo count($d['active']); ?>)</h2>
    <div class="table-wrap"><table class="data-table stack">
        <thead><tr><th>العربة</th><th>الحاج</th><th>الجوال</th><th>المنطقة</th><th>الاستلام</th><th>المتبقي</th></tr></thead>
        <tbody>
        <?php if (!$d['active']): ?><tr><td colspan="6" class="muted center">لا يوجد</td></tr><?php endif; ?>
        <?php foreach ($d['active'] as $b): ?>
            <tr id="b<?php echo $b['booking_id']; ?>"><td>#<?php echo $b['cart_id']; ?></td><td><?php echo e($b['renter']['full_name']); ?></td>
                <td dir="ltr"><a href="tel:<?php echo e(preg_replace('/\s/', '', $b['renter']['phone'])); ?>"><?php echo e($b['renter']['phone']); ?></a></td>
                <td><?php echo e($b['zone_name']); ?></td><td><?php echo fmt_time($b['picked_up_at']); ?></td><td><?php echo fmt_duration($b['due_seconds_left']); ?></td></tr>
        <?php endforeach; ?>
        </tbody></table></div>
</section>

<section class="ops-section">
    <h2 class="section-title small"><i class="fa-solid fa-hourglass-half"></i> بانتظار الاستلام (<?php echo count($d['pending']); ?>)</h2>
    <div class="table-wrap"><table class="data-table stack">
        <thead><tr><th>العربة</th><th>الحاج</th><th>المنطقة</th><th>الدفّاع</th><th>تنلغي خلال</th></tr></thead>
        <tbody>
        <?php if (!$d['pending']): ?><tr><td colspan="5" class="muted center">لا يوجد</td></tr><?php endif; ?>
        <?php foreach ($d['pending'] as $b): ?>
            <tr><td>#<?php echo $b['cart_id']; ?></td><td><?php echo e($b['renter']['full_name']); ?></td><td><?php echo e($b['zone_name']); ?></td>
                <td><?php echo e($b['driver'] ? $b['driver']['full_name'] : $b['driver_status_label']); ?></td><td><?php echo fmt_duration($b['pickup_seconds_left']); ?></td></tr>
        <?php endforeach; ?>
        </tbody></table></div>
</section>

<section class="ops-section">
    <?php if (!empty($d['collections'])): ?>
    <h2 class="section-title small"><i class="fa-solid fa-location-crosshairs"></i> عربات سلّمها الحجاج بانتظار الاستلام (<?php echo count($d['collections']); ?>)</h2>
    <div class="table-wrap"><table class="data-table stack">
        <thead><tr><th>العربة</th><th>المكان</th><th>الحالة</th><th>من</th></tr></thead><tbody>
        <?php foreach ($d['collections'] as $c): ?>
            <tr><td>#<?php echo $c['cart_id']; ?><?php echo $c['cart_condition'] === 'damaged' ? ' <span class="text-red">(عطل)</span>' : ''; ?></td><td><?php echo e($c['from_zone_name']); ?><?php if ($c['lat'] !== null): ?> · <a target="_blank" rel="noopener" href="https://www.google.com/maps/search/?api=1&query=<?php echo $c['lat'] . ',' . $c['lng']; ?>">الخريطة</a><?php endif; ?></td>
                <td><?php echo $c['status'] === 'assigned' ? 'مع الدفّاع ' . e($c['driver_name']) : 'بانتظار دفّاع'; ?></td><td><?php echo (int)$c['minutes_waiting']; ?> دقيقة</td></tr>
        <?php endforeach; ?>
        </tbody></table></div>
    <?php endif; ?>

    <h2 class="section-title small"><i class="fa-solid fa-screwdriver-wrench"></i> الصيانة (<?php echo count($d['maintenance']); ?>)</h2>
    <?php if ($canMaint): ?><form method="POST" class="form-card inline-form">
        <?php echo csrf_field(); ?><input type="hidden" name="action" value="maint_on">
        <input name="cart_id" type="number" min="1" class="form-control" placeholder="رقم العربة" required>
        <input type="text" name="note" class="form-control" placeholder="سبب الصيانة" maxlength="255" required>
        <button class="btn btn-outline">تحويل للصيانة</button>
    </form><?php endif; ?>
    <?php foreach ($d['maintenance'] as $c): ?>
        <div class="list-item">
            <span class="li-icon type-maintenance"><i class="fa-solid fa-wrench"></i></span>
            <span class="li-main"><strong>العربة #<?php echo (int)$c['cart_id']; ?> — <?php echo e($c['zone_name'] ?: 'بدون منطقة'); ?></strong><small><?php echo e($c['maintenance_note']); ?> · منذ <?php echo fmt_time($c['maintenance_since']); ?></small></span>
            <?php if ($canMaint): ?><form method="POST"><?php echo csrf_field(); ?><input type="hidden" name="action" value="maint_off"><input type="hidden" name="cart_id" value="<?php echo (int)$c['cart_id']; ?>"><button class="btn btn-primary btn-sm">رجعت للخدمة</button></form><?php endif; ?>
        </div>
    <?php endforeach; ?>
</section>
<script>setTimeout(function () { if (!document.querySelector('details[open]') && document.activeElement.tagName !== 'INPUT') location.reload(); }, 60000);</script>
<?php require_once 'includes/footer.php'; ?>
