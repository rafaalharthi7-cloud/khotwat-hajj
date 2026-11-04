<?php
// إنشاء حساب المدير الأول — يعمل فقط لو ما فيه أي مدير في النظام
require_once 'config/db.php';
require_once 'includes/functions.php';
if (admin_count() > 0) redirect('login.php?portal=staff');
$error = '';
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    csrf_check();
    $d = $_POST; $d['staff_role'] = 'admin';
    [$ok, $msg] = admin_create_staff(null, $d);
    if ($ok) { flash('تم إنشاء حساب المدير. سجّل دخولك من مركز العمليات.'); redirect('login.php?portal=staff'); }
    $error = $msg;
}
$page_title = 'إعداد المدير الأول';
require_once 'includes/header.php';
?>
<div class="auth-wrap narrow">
    <div class="form-card staff-card">
        <div class="staff-head"><i class="fa-solid fa-user-shield"></i><div><h1 class="form-title">حساب مدير النظام الأول</h1><small>هذي الصفحة تتقفل تلقائيًا بعد إنشاء أول مدير</small></div></div>
        <?php if ($error) echo show_alert(e($error), 'error'); ?>
        <form method="POST">
            <?php echo csrf_field(); ?>
            <div class="form-group"><label>الاسم الكامل</label><input name="full_name" class="form-control" required></div>
            <div class="form-group"><label>البريد الوظيفي</label><input type="email" name="email" class="form-control" required></div>
            <div class="form-group"><label>الجوال</label><input name="phone" class="form-control" inputmode="numeric"></div>
            <div class="form-group"><label>المسمى الوظيفي</label><input name="job_title" class="form-control" value="مدير النظام"></div>
            <?php echo password_field('password', 'كلمة المرور (8 أحرف على الأقل)', 'password', 'minlength="8"'); ?>
            <button class="btn btn-primary btn-block btn-lg">إنشاء الحساب</button>
        </form>
    </div>
</div>
<?php require_once 'includes/footer.php'; ?>
