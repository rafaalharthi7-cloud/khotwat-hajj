<?php
require_once 'config/db.php';
require_once 'includes/functions.php';
$me = require_role('admin');
$error = '';
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    csrf_check();
    [$ok, $msg] = admin_create_staff($me, $_POST);
    if ($ok) { flash($msg); redirect('ops_staff.php'); }
    $error = $msg;
}
$staff = list_staff();
$zones = zone_overview();
$page_title = 'فريق العمل';
require_once 'includes/header.php';
?>
<div class="ops-head"><div><h1>فريق عمل خطوة حاج</h1><span class="muted">حسابات الموظفين يسوّيها مدير النظام. الدور والمنطقة محفوظين في الحساب ويتحددون تلقائيًا عند الدخول.</span></div></div>

<div class="ops-two">
    <div class="table-wrap"><table class="data-table">
        <thead><tr><th>الموظف</th><th>الدور</th><th>المنطقة</th><th>البريد</th></tr></thead>
        <tbody>
        <?php foreach ($staff as $s): ?>
            <tr><td><strong><?php echo e($s['full_name']); ?></strong><br><small class="muted"><?php echo e($s['job_title'] ?: ''); ?></small></td>
                <td><span class="badge-status <?php echo $s['staff_role'] === 'admin' ? 'st-active' : 'st-pending_pickup'; ?>"><?php echo e(role_label($s['staff_role'])); ?></span></td>
                <td><?php echo e($s['zone_name'] ?: 'كل المناطق'); ?></td><td><?php echo e($s['email']); ?></td></tr>
        <?php endforeach; ?>
        </tbody></table></div>

    <form method="POST" class="form-card">
        <h3 class="form-title" style="font-size:1.2rem;">إضافة موظف</h3>
        <?php if ($error) echo show_alert(e($error), 'error'); ?>
        <?php echo csrf_field(); ?>
        <div class="form-group"><label>الاسم الكامل</label><input name="full_name" class="form-control" required value="<?php echo e($_POST['full_name'] ?? ''); ?>"></div>
        <div class="form-group"><label>البريد الوظيفي</label><input type="email" name="email" class="form-control" required value="<?php echo e($_POST['email'] ?? ''); ?>"></div>
        <div class="form-group"><label>الجوال</label><input name="phone" class="form-control" inputmode="numeric" value="<?php echo e($_POST['phone'] ?? ''); ?>"></div>
        <div class="form-group"><label>المسمى الوظيفي</label><input name="job_title" class="form-control" value="<?php echo e($_POST['job_title'] ?? ''); ?>"></div>
        <div class="form-group"><label>الصلاحية</label>
            <select name="staff_role" class="form-control" onchange="zoneSel.hidden = this.value !== 'supervisor'">
                <option value="supervisor">مشرف منطقة (منطقته فقط)</option>
                <option value="admin">مدير النظام (كل الصلاحيات)</option>
            </select></div>
        <div class="form-group" id="zoneSel"><label>منطقة المشرف</label>
            <select name="zone_id" class="form-control"><?php foreach ($zones as $z): ?><option value="<?php echo (int)$z['zone_id']; ?>"><?php echo e($z['zone_name']); ?></option><?php endforeach; ?></select></div>
        <?php echo password_field('password', 'كلمة مرور مؤقتة (8 أحرف على الأقل)', 'password', 'minlength="8"'); ?>
        <button class="btn btn-primary btn-block">إنشاء الحساب</button>
    </form>
</div>
<?php require_once 'includes/footer.php'; ?>
