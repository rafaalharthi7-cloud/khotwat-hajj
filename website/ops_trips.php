<?php
// سجل إسناد الرحلات: كل رحلة مع متطوع — مين المتطوع، أي عربة، أي حاج، ووقت كل مرحلة ووين رجعت العربة
require_once 'includes/db_connect.php';
require_once 'includes/functions.php';
$me = require_staff('dashboard');
$list = list_trips(100);
$labels = trip_stage_labels();
$t = function ($v) { return $v ? date('H:i', strtotime($v)) : '—'; };
$page_title = 'إسناد الرحلات';
require_once 'includes/header.php';
?>
<div class="ops-head"><div><h1>إسناد الرحلات</h1><span class="muted">كل رحلة مع متطوع: المتطوع + العربة + الحاج، ووقت كل مرحلة</span></div></div>
<div class="table-wrap"><table class="data-table stack">
    <thead><tr><th>الحجز</th><th>المتطوع</th><th>العربة</th><th>الحاج</th><th>المرحلة</th><th>قبول</th><th>استلام العربة</th><th>الوصول للحاج</th><th>إنهاء الرحلة</th><th>رجعت إلى</th></tr></thead>
    <tbody>
    <?php if (!$list): ?><tr><td colspan="10" class="muted center">ما فيه رحلات مع متطوعين حتى الآن.</td></tr><?php endif; ?>
    <?php foreach ($list as $r): $stage = in_array($r['booking_status'], ['cancelled', 'expired'], true) && $r['stage'] !== 'closed' ? 'cancelled' : $r['stage']; ?>
        <tr><td>#<?php echo (int)$r['booking_id']; ?></td><td><?php echo e($r['driver_name']); ?></td><td><?php echo $r['cart_id'] ? '#' . (int)$r['cart_id'] : '—'; ?></td>
            <td><?php echo e($r['pilgrim_name']); ?></td><td><strong><?php echo e($labels[$stage] ?? $stage); ?></strong></td>
            <td><?php echo $t($r['accepted_at']); ?></td><td><?php echo $t($r['cart_assigned_at']); ?></td><td><?php echo $t($r['met_at']); ?></td><td><?php echo $t($r['ended_at']); ?></td>
            <td><?php echo e($r['return_zone'] ?: '—'); ?></td></tr>
    <?php endforeach; ?>
    </tbody></table></div>
<?php require_once 'includes/footer.php'; ?>
