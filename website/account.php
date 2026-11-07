<?php
require_once 'includes/db_connect.php';
require_once 'includes/functions.php';
$me = require_role('pilgrim', 'driver', ...STAFF_ROLES);
$error = ''; $pwError = '';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    csrf_check();
    if (($_POST['action'] ?? '') === 'password') {
        if (($_POST['new_password'] ?? '') !== ($_POST['new_password2'] ?? '')) $pwError = 'كلمتا المرور الجديدة غير متطابقتين.';
        else {
            [$ok, $msg] = change_password($me['user_id'], $_POST['current_password'] ?? '', $_POST['new_password'] ?? '');
            if ($ok) { flash($msg); redirect('account.php'); }
            $pwError = $msg;
        }
    } else {
        $data = $_POST;
        [$photo, $perr] = save_user_photo('photo');
        if ($perr) $error = $perr;
        else {
            if ($photo) $data['photo_url'] = $photo;
            [$ok, $msg, $u] = update_profile($me['user_id'], $data);
            if ($ok) { $_SESSION['photo_url'] = $u['photo_url']; flash($msg); redirect('account.php'); }
            $error = $msg;
        }
    }
}
$val = $_SERVER['REQUEST_METHOD'] === 'POST' && ($_POST['action'] ?? '') !== 'password' ? $_POST + $me : $me;
$v = function ($k) use ($val) { return e($val[$k] ?? ''); };
$page_title = 'حسابي';
require_once 'includes/header.php';
?>
<div class="kz-wrap wide-form" style="max-width:680px">
    <div class="profile-head">
        <?php echo render_avatar($me['photo_url'], 64); ?>
        <div><h2><?php echo e($me['full_name']); ?></h2>
            <span class="muted"><?php echo e(role_label($me['role'])); ?><?php echo $me['staff_zone_name'] ? ' · ' . e($me['staff_zone_name']) : ''; ?> · <?php echo e($me['email']); ?></span></div>
    </div>

    <form method="POST" enctype="multipart/form-data" class="form-card">
        <h3 class="form-title" style="font-size:1.2rem">بياناتي</h3>
        <?php if ($error) echo modal_alert([$error]); ?>
        <?php echo csrf_field(); ?><input type="hidden" name="action" value="profile">
        <div class="grid-2">
            <div class="form-group"><label>الاسم الكامل</label><input name="full_name" class="form-control" value="<?php echo $v('full_name'); ?>" required minlength="3"></div>
            <div class="form-group"><label>البريد الإلكتروني</label><input class="form-control" value="<?php echo e($me['email']); ?>" disabled><small class="muted">لتغيير البريد تواصل مع الدعم</small></div>
        </div>
        <div class="form-group"><label>رقم الجوال</label>
            <div class="phone-row">
                <select name="country_code" class="form-control"><?php foreach (country_codes() as $cc => $lbl): ?><option value="<?php echo e($cc); ?>" <?php echo ($val['country_code'] ?? '+966') === $cc ? 'selected' : ''; ?>><?php echo e($lbl); ?></option><?php endforeach; ?></select>
                <input name="phone" class="form-control" inputmode="numeric" value="<?php echo $v('phone'); ?>" required>
            </div>
        </div>
        <?php if (!is_staff_role($me['role'])): ?>
        <div class="grid-2">
            <div class="form-group"><label>الجنسية</label><select name="nationality" class="form-control"><option value="">اختر</option>
                <?php foreach (nationality_list() as $n): ?><option <?php echo ($val['nationality'] ?? '') === $n ? 'selected' : ''; ?>><?php echo e($n); ?></option><?php endforeach; ?></select></div>
            <?php if ($me['role'] === 'driver'): ?>
            <div class="form-group"><label>الجنس</label><input class="form-control" value="ذكر" disabled></div>
            <?php else: ?>
            <div class="form-group"><label>الجنس</label><select name="gender" class="form-control">
                <option value="male" <?php echo ($val['gender'] ?? '') === 'male' ? 'selected' : ''; ?>>ذكر</option><option value="female" <?php echo ($val['gender'] ?? '') === 'female' ? 'selected' : ''; ?>>أنثى</option></select></div>
            <?php endif; ?>
        </div>
        <?php endif; ?>
        <?php if ($me['role'] === 'pilgrim') echo condition_fields($val); ?>
        <?php if ($me['role'] === 'driver'): ?>
            <div class="grid-2">
                <div class="form-group"><label>رقم الهوية / الإقامة</label><input class="form-control" value="<?php echo e($me['national_id']); ?>" disabled></div>
                <div class="form-group"><label>الجهة التطوعية</label><input name="organization_name" class="form-control" value="<?php echo $v('organization_name'); ?>"></div>
            </div>
        <?php endif; ?>
        <?php if (is_staff_role($me['role'])): ?>
            <div class="form-group"><label>المسمى الوظيفي</label><input name="job_title" class="form-control" value="<?php echo $v('job_title'); ?>"></div>
        <?php else: ?>
            <div class="form-group"><label>الصورة الشخصية</label><input type="file" name="photo" accept="image/jpeg,image/png,image/webp" class="form-control"></div>
        <?php endif; ?>
        <button class="btn btn-primary btn-block"><i class="fa-solid fa-floppy-disk"></i> حفظ التعديلات</button>
    </form>

    <form method="POST" class="form-card">
        <h3 class="form-title" style="font-size:1.2rem">تغيير كلمة المرور</h3>
        <?php if ($pwError) echo modal_alert([$pwError]); ?>
        <?php echo csrf_field(); ?><input type="hidden" name="action" value="password">
        <?php echo password_field('current_password', 'كلمة المرور الحالية', 'current_password', 'autocomplete="current-password"'); ?>
        <div class="grid-2">
            <?php echo password_field('new_password', 'الجديدة (8 أحرف على الأقل)', 'new_password', 'minlength="8" autocomplete="new-password"'); ?>
            <?php echo password_field('new_password2', 'تأكيد الجديدة', 'new_password2', 'minlength="8" autocomplete="new-password"'); ?>
        </div>
        <button class="btn btn-outline btn-block"><i class="fa-solid fa-key"></i> تغيير كلمة المرور</button>
    </form>

    <a href="logout.php" class="btn btn-ghost btn-block text-red"><i class="fa-solid fa-right-from-bracket"></i> تسجيل الخروج</a>
</div>
<?php require_once 'includes/footer.php'; ?>
