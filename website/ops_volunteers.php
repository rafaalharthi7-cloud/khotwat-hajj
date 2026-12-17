<?php
require_once 'includes/db_connect.php';
require_once 'includes/functions.php';
$me = require_staff('volunteers');

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    csrf_check();
    [$ok, $msg] = admin_set_volunteer_status($me, (int)$_POST['driver_id'], $_POST['status'] ?? '');
    flash($msg, $ok ? 'success' : 'error');
    redirect('ops_volunteers.php');
}
$list = list_volunteers();
$pending = array_filter($list, function ($v) { return $v['status'] === 'pending'; });
$others = array_filter($list, function ($v) { return $v['status'] !== 'pending'; });
$page_title = 'المتطوعين';
require_once 'includes/header.php';
?>
<div class="ops-head"><div><h1>المتطوعين الدفّاعين</h1><span class="muted">التطوع مجاني · <?php echo count(array_filter($list, function ($v) { return $v['status'] === 'approved'; })); ?> متطوع معتمد</span></div></div>

<h2 class="section-title small"><i class="fa-solid fa-user-clock"></i> طلبات بانتظار الاعتماد (<?php echo count($pending); ?>)</h2>
<?php if (!$pending): ?><div class="form-card empty-state slim"><p>ما فيه طلبات جديدة.</p></div><?php endif; ?>
<div class="card-grid">
<?php foreach ($pending as $v): ?>
    <div class="form-card person-card">
        <div class="person-row"><?php echo render_avatar($v['photo_url'], 56); ?><div><strong><?php echo e($v['full_name']); ?></strong><small class="muted">سجّل <?php echo fmt_time($v['created_at']); ?></small></div></div>
        <div class="contact-grid">
            <div><span>الهوية/الإقامة</span><strong dir="ltr"><?php echo e($v['national_id'] ?: '—'); ?></strong></div>
            <div><span>الجوال</span><strong dir="ltr"><?php echo e($v['full_phone']); ?></strong></div>
            <div><span>البريد</span><strong><?php echo e($v['email']); ?></strong></div>
            <div><span>الجنسية</span><strong><?php echo e($v['nationality'] ?: '—'); ?></strong></div>
            <div><span>الجهة</span><strong><?php echo e($v['organization_name'] ?: '—'); ?></strong></div>
            <div><span>مهارات</span><strong><?php echo e(implode('، ', array_filter([$v['first_aid'] ? 'إسعافات أولية' : null, $v['sign_language'] ? 'لغة الإشارة' : null])) ?: '—'); ?></strong></div>
        </div>
        <form method="POST" class="btn-row"><?php echo csrf_field(); ?><input type="hidden" name="driver_id" value="<?php echo (int)$v['user_id']; ?>">
            <button name="status" value="approved" class="btn btn-primary"><i class="fa-solid fa-check"></i> اعتماد</button>
            <button name="status" value="rejected" class="btn btn-outline text-red">رفض</button>
        </form>
    </div>
<?php endforeach; ?>
</div>

<?php $totalSec = (int)scalar("SELECT COALESCE(SUM(active_seconds),0) FROM VOLUNTEER_SHIFT"); $todaySec = (int)scalar("SELECT COALESCE(SUM(active_seconds),0) FROM VOLUNTEER_SHIFT WHERE started_at >= CURDATE()"); ?>
<div class="stats-strip">
    <div class="stat-item"><div class="stat-num"><?php echo e(fmt_hours($totalSec)); ?></div><div class="stat-label">إجمالي ساعات التطوع</div></div>
    <div class="stat-item"><div class="stat-num"><?php echo e(fmt_hours($todaySec)); ?></div><div class="stat-label">ساعات التطوع اليوم</div></div>
</div>
<h2 class="section-title small"><i class="fa-solid fa-users"></i> كل المتطوعين</h2>
<div class="table-wrap"><table class="data-table stack">
    <thead><tr><th>المتطوع</th><th>الجوال</th><th>الحالة</th><th>متاح الآن</th><th>مهام منجزة</th><th>ساعات التطوع</th><th></th></tr></thead>
    <tbody>
    <?php if (!$others): ?><tr><td colspan="7" class="muted center">لا يوجد</td></tr><?php endif; ?>
    <?php foreach ($others as $v): ?>
        <tr><td><?php echo e($v['full_name']); ?></td><td dir="ltr"><?php echo e($v['full_phone']); ?></td><td><?php echo status_badge($v['status']); ?></td>
            <td><?php echo $v['is_online'] ? '<span class="text-green">● ' . e($v['current_zone']) . '</span>' : '—'; ?></td><td><?php echo (int)$v['completed_count']; ?></td>
            <td><?php $vs = volunteer_stats((int)$v['user_id']); echo e(fmt_hours($vs['total_seconds'])); ?><?php if ($vs['today_seconds']): ?> <small class="muted">(اليوم <?php echo e(fmt_hours($vs['today_seconds'])); ?>)</small><?php endif; ?></td>
            <td><form method="POST"><?php echo csrf_field(); ?><input type="hidden" name="driver_id" value="<?php echo (int)$v['user_id']; ?>">
                <?php if ($v['status'] === 'approved'): ?><button name="status" value="suspended" class="btn btn-ghost btn-sm text-red">إيقاف</button>
                <?php else: ?><button name="status" value="approved" class="btn btn-ghost btn-sm">اعتماد</button><?php endif; ?></form></td></tr>
    <?php endforeach; ?>
    </tbody></table></div>
<?php require_once 'includes/footer.php'; ?>
