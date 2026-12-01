<?php
require_once 'includes/db_connect.php';
require_once 'includes/functions.php';
$me = require_staff('staff');
$error = '';
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    csrf_check();
    if (($_POST['action'] ?? '') === 'update') {
        [$ok, $msg] = admin_update_staff($me, (int)$_POST['staff_id'], $_POST['status'] ?? '', $_POST['staff_role'] ?? '', (int)($_POST['zone_id'] ?? 0));
        flash($msg, $ok ? 'success' : 'error'); redirect('ops_staff.php');
    }
    [$ok, $msg] = admin_create_staff($me, $_POST);
    if ($ok) { flash($msg); redirect('ops_staff.php'); }
    $error = $msg;
}
$staff = list_staff();
$pending = array_filter($staff, function ($s) { return $s['status'] === 'pending'; });
$zones = zone_overview();
$roles = ['admin' => 'مدير النظام', 'supervisor' => 'مشرف العربات', 'support' => 'موظف الدعم'];
$zoneSelect = function ($cur) use ($zones) {
    $o = '<select name="zone_id" class="form-control"><option value="0">كل المناطق</option>';
    foreach ($zones as $z) $o .= '<option value="' . (int)$z['zone_id'] . '" ' . ((int)$cur === (int)$z['zone_id'] ? 'selected' : '') . '>' . e($z['zone_name']) . '</option>';
    return $o . '</select>';
};
$roleSelect = function ($cur) use ($roles) {
    $o = '<select name="staff_role" class="form-control">';
    foreach ($roles as $r => $l) $o .= '<option value="' . $r . '" ' . ($cur === $r ? 'selected' : '') . '>' . $l . '</option>';
    return $o . '</select>';
};
$page_title = 'فريق العمل';
require_once 'includes/header.php';
?>
<div class="ops-head"><div><h1>فريق عمل خطوة حاج</h1><span class="muted">مدير النظام: كل الصلاحيات · مشرف العربات: المناطق والعربات والصيانة و«لم تُسلَّم» · موظف الدعم: رسائل الدعم والتواصل مع الحجاج</span></div></div>

<?php if ($pending): ?>
<h2 class="section-title small"><i class="fa-solid fa-user-clock"></i> طلبات انضمام (<?php echo count($pending); ?>)</h2>
<div class="card-grid">
<?php foreach ($pending as $s): ?>
    <form method="POST" class="form-card person-card">
        <?php echo csrf_field(); ?><input type="hidden" name="action" value="update"><input type="hidden" name="staff_id" value="<?php echo (int)$s['user_id']; ?>">
        <strong><?php echo e($s['full_name']); ?></strong>
        <div class="contact-grid"><div><span>البريد</span><strong><?php echo e($s['email']); ?></strong></div><div><span>الجوال</span><strong dir="ltr"><?php echo e(full_phone($s)); ?></strong></div><div><span>المسمى</span><strong><?php echo e($s['job_title'] ?: '—'); ?></strong></div></div>
        <div class="grid-2"><div class="form-group"><label>الدور</label><?php echo $roleSelect($s['staff_role']); ?></div><div class="form-group"><label>المنطقة (لمشرف العربات)</label><?php echo $zoneSelect($s['zone_id']); ?></div></div>
        <div class="btn-row"><button name="status" value="approved" class="btn btn-primary"><i class="fa-solid fa-check"></i> اعتماد</button><button name="status" value="rejected" class="btn btn-outline text-red">رفض</button></div>
    </form>
<?php endforeach; ?>
</div>
<?php endif; ?>

<div class="ops-two">
    <div>
    <h2 class="section-title small"><i class="fa-solid fa-users"></i> الفريق</h2>
    <div class="table-wrap"><table class="data-table stack">
        <thead><tr><th>الموظف</th><th>الدور</th><th>المنطقة</th><th>الحالة</th><th></th></tr></thead>
        <tbody>
        <?php foreach ($staff as $s): if ($s['status'] === 'pending') continue; ?>
            <tr><td><strong><?php echo e($s['full_name']); ?></strong><br><small class="muted"><?php echo e($s['email']); ?></small></td>
                <td colspan="4">
                <form method="POST" class="inline-form" style="padding:0">
                    <?php echo csrf_field(); ?><input type="hidden" name="action" value="update"><input type="hidden" name="staff_id" value="<?php echo (int)$s['user_id']; ?>">
                    <?php echo $roleSelect($s['staff_role']); ?><?php echo $zoneSelect($s['zone_id']); ?>
                    <select name="status" class="form-control"><option value="approved" <?php echo $s['status'] === 'approved' ? 'selected' : ''; ?>>معتمد</option><option value="rejected" <?php echo $s['status'] === 'rejected' ? 'selected' : ''; ?>>موقوف</option></select>
                    <button class="btn btn-outline btn-sm">حفظ</button>
                </form></td></tr>
        <?php endforeach; ?>
        </tbody></table></div>
    </div>

    <form method="POST" class="form-card">
        <h3 class="form-title" style="font-size:1.2rem;">إضافة موظف مباشرة</h3>
        <?php if ($error) echo modal_alert([$error]); ?>
        <?php echo csrf_field(); ?>
        <div class="form-group"><label for="ops_full_name_1">الاسم الكامل</label><input type="text" id="ops_full_name_1" name="full_name" class="form-control" required value="<?php echo e($_POST['full_name'] ?? ''); ?>"></div>
        <div class="form-group"><label for="ops_email_2">البريد الوظيفي</label><input id="ops_email_2" type="email" name="email" class="form-control" required value="<?php echo e($_POST['email'] ?? ''); ?>"></div>
        <div class="form-group"><label for="ops_phone_3">الجوال</label><input type="text" id="ops_phone_3" name="phone" class="form-control" inputmode="numeric" value="<?php echo e($_POST['phone'] ?? ''); ?>"></div>
        <div class="form-group"><label for="ops_job_title_4">المسمى الوظيفي</label><input type="text" id="ops_job_title_4" name="job_title" class="form-control" value="<?php echo e($_POST['job_title'] ?? ''); ?>"></div>
        <div class="form-group"><label>الدور</label><?php echo $roleSelect($_POST['staff_role'] ?? 'support'); ?></div>
        <div class="form-group"><label>المنطقة (لمشرف العربات)</label><?php echo $zoneSelect($_POST['zone_id'] ?? 0); ?></div>
        <?php echo password_field('password', 'كلمة مرور مؤقتة (8 أحرف على الأقل)', 'password', 'minlength="8"'); ?>
        <button class="btn btn-primary btn-block">إنشاء الحساب</button>
    </form>
</div>
<?php require_once 'includes/footer.php'; ?>
