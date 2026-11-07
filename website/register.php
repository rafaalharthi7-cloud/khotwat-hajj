<?php
require_once 'includes/db_connect.php';
require_once 'includes/functions.php';

if ($u = current_user()) redirect(home_for_role($u['role']));
$type = $_GET['type'] ?? $_POST['type'] ?? '';
$type = in_array($type, ['pilgrim', 'driver', 'staff'], true) ? $type : '';
$first_admin = admin_count() === 0;
$error = ''; $done = '';

if ($_SERVER['REQUEST_METHOD'] === 'POST' && $type) {
    csrf_check();
    $data = $_POST;
    if (($data['password'] ?? '') !== ($data['password2'] ?? '')) {
        $error = 'كلمتا المرور غير متطابقتين.';
    } else {
        [$photo, $perr] = $type === 'staff' ? [null, null] : save_user_photo('photo');
        if ($perr) $error = $perr;
        else {
            $data['photo_url'] = $photo;
            [$ok, $msg, $user] = register_user($data, $type);
            if (!$ok) $error = $msg;
            elseif ($user) { login_session($user); flash($msg); redirect($user['role'] === 'pilgrim' ? (!empty($_SESSION['booking_zone']) ? 'checkout.php' : 'carts.php') : home_for_role($user['role'])); }
            else $done = $msg;
        }
    }
}
$v = function ($k, $d = '') { return e($_POST[$k] ?? $d); };
$types = [
    'pilgrim' => ['person-cane', 'حاج / معتمر', 'احجز عربة مجانًا، ومعها متطوع لو تحتاج'],
    'driver'  => ['hand-holding-heart', 'متطوع دفّاع', 'قدّم طلب تطوع، وبعد الاعتماد تستقبل طلبات المساعدة'],
    'staff'   => ['building-shield', 'فريق خطوة حاج', $first_admin ? 'أول حساب في الفريق يصير مدير النظام' : 'اطلب الانضمام، ويعتمدك مدير النظام'],
];
$page_title = 'حساب جديد';
require_once 'includes/header.php';
?>
<div class="auth-wrap <?php echo $type ? 'narrow wide-form' : ''; ?>">
<?php if (!$type): ?>
    <h1 class="auth-heading">حساب جديد</h1>
    <p class="auth-sub">اختر نوع الحساب</p>
    <div class="portal-grid three">
        <?php foreach ($types as $k => [$icon, $title, $desc]): ?>
            <a class="portal-card <?php echo $k === 'staff' ? 'portal-staff' : ''; ?>" href="register.php?type=<?php echo $k; ?>">
                <span class="portal-icon"><i class="fa-solid fa-<?php echo $icon; ?>"></i></span>
                <strong><?php echo e($title); ?></strong><span><?php echo e($desc); ?></span>
                <span class="portal-go">متابعة <i class="fa-solid fa-chevron-left"></i></span>
            </a>
        <?php endforeach; ?>
    </div>
    <p class="auth-foot">عندك حساب؟ <a href="login.php">سجّل دخول</a></p>
<?php else: [$icon, $title, $desc] = $types[$type]; ?>
    <a href="register.php" class="back-link"><i class="fa-solid fa-arrow-right"></i> تغيير نوع الحساب</a>
    <div class="form-card <?php echo $type === 'staff' ? 'staff-card' : ''; ?>">
        <div class="staff-head"><i class="fa-solid fa-<?php echo $icon; ?>"></i>
            <div><h1 class="form-title"><?php echo $type === 'driver' ? 'طلب تطوع' : ($type === 'staff' ? ($first_admin ? 'حساب مدير النظام' : 'الانضمام لفريق العمل') : 'حساب حاج'); ?></h1><small class="muted"><?php echo e($desc); ?></small></div>
        </div>

        <?php if ($done): ?>
            <div class="empty-state">
                <i class="fa-solid fa-hourglass-half"></i>
                <h3>تم استلام طلبك</h3>
                <p><?php echo e($done); ?></p>
                <a href="login.php?type=<?php echo $type; ?>" class="btn btn-outline">صفحة الدخول</a>
            </div>
        <?php else: ?>
        <?php if ($type === 'driver') echo show_alert('التطوع مجاني بالكامل. بعد إرسال الطلب يراجعه فريق خطوة حاج ويعتمده، وبعدها تدخل وتستقبل طلبات المساعدة.', 'info'); ?>
        <?php if ($type === 'staff' && $first_admin) echo show_alert('ما فيه مدير للنظام حتى الآن، فهذا الحساب بيكون «مدير النظام» مباشرة.', 'info'); ?>
        <?php if ($error) echo modal_alert([$error]); ?>
        <form method="POST" enctype="multipart/form-data">
            <?php echo csrf_field(); ?>
            <input type="hidden" name="type" value="<?php echo $type; ?>">
            <div class="grid-2">
                <div class="form-group"><label>الاسم الكامل *</label><input name="full_name" class="form-control" value="<?php echo $v('full_name'); ?>" required minlength="3"></div>
                <div class="form-group"><label><?php echo $type === 'staff' ? 'البريد الوظيفي *' : 'البريد الإلكتروني *'; ?></label><input type="email" name="email" class="form-control" value="<?php echo $v('email'); ?>" required></div>
            </div>
            <div class="form-group"><label>رقم الجوال *</label>
                <div class="phone-row">
                    <select name="country_code" class="form-control">
                        <?php foreach (country_codes() as $cc => $lbl): ?><option value="<?php echo e($cc); ?>" <?php echo ($_POST['country_code'] ?? '+966') === $cc ? 'selected' : ''; ?>><?php echo e($lbl); ?></option><?php endforeach; ?>
                    </select>
                    <input name="phone" class="form-control" inputmode="numeric" value="<?php echo $v('phone'); ?>" required placeholder="5XXXXXXXX">
                </div>
            </div>

            <?php if ($type === 'staff'): ?>
                <div class="grid-2">
                    <div class="form-group"><label>المسمى الوظيفي</label><input name="job_title" class="form-control" value="<?php echo $v('job_title'); ?>"></div>
                    <?php if (!$first_admin): ?>
                    <div class="form-group"><label>الدور المطلوب</label>
                        <select name="staff_role" class="form-control">
                            <?php foreach (['support' => 'موظف الدعم', 'supervisor' => 'مشرف العربات', 'admin' => 'مدير النظام'] as $r => $l): ?>
                                <option value="<?php echo $r; ?>" <?php echo ($_POST['staff_role'] ?? '') === $r ? 'selected' : ''; ?>><?php echo $l; ?></option>
                            <?php endforeach; ?>
                        </select></div>
                    <?php endif; ?>
                </div>
            <?php else: ?>
                <div class="grid-2">
                    <div class="form-group"><label>الجنسية <?php echo $type === 'pilgrim' ? '*' : ''; ?></label>
                        <select name="nationality" class="form-control" <?php echo $type === 'pilgrim' ? 'required' : ''; ?>>
                            <option value="">اختر</option>
                            <?php foreach (nationality_list() as $n): ?><option <?php echo ($_POST['nationality'] ?? '') === $n ? 'selected' : ''; ?>><?php echo e($n); ?></option><?php endforeach; ?>
                        </select></div>
                    <?php if ($type === 'driver'): ?>
                    <div class="form-group"><label>الجنس</label><input class="form-control" value="ذكر" disabled><input type="hidden" name="gender" value="male"></div>
                    <?php else: ?>
                    <div class="form-group"><label>الجنس</label>
                        <select name="gender" class="form-control">
                            <option value="male" <?php echo ($_POST['gender'] ?? '') === 'male' ? 'selected' : ''; ?>>ذكر</option>
                            <option value="female" <?php echo ($_POST['gender'] ?? '') === 'female' ? 'selected' : ''; ?>>أنثى</option>
                        </select></div>
                    <?php endif; ?>
                </div>
                <?php if ($type === 'pilgrim'): ?>
                    <?php echo condition_fields($_POST); ?>
                <?php else: ?>
                    <div class="grid-2">
                        <div class="form-group"><label>رقم الهوية / الإقامة * (10 أرقام)</label><input name="national_id" class="form-control" inputmode="numeric" maxlength="10" pattern="[0-9]{10}" value="<?php echo $v('national_id'); ?>" required></div>
                        <div class="form-group"><label>الجهة التطوعية (اختياري)</label><input name="organization_name" class="form-control" value="<?php echo $v('organization_name'); ?>"></div>
                    </div>
                    <div class="form-group"><label>صورتك الشخصية (اختياري، تظهر للحاج عشان يعرفك)</label><input type="file" name="photo" accept="image/jpeg,image/png,image/webp" class="form-control"></div>
                <?php endif; ?>
            <?php endif; ?>

            <div class="grid-2">
                <?php echo password_field('password', 'كلمة المرور * (8 أحرف على الأقل)', 'password', 'minlength="8" autocomplete="new-password"'); ?>
                <?php echo password_field('password2', 'تأكيد كلمة المرور *', 'password2', 'minlength="8" autocomplete="new-password"'); ?>
            </div>
            <button class="btn btn-primary btn-block btn-lg"><i class="fa-solid fa-user-plus"></i>
                <?php echo $type === 'driver' ? 'إرسال طلب التطوع' : ($type === 'staff' ? ($first_admin ? 'إنشاء حساب المدير' : 'إرسال طلب الانضمام') : 'إنشاء الحساب'); ?></button>
        </form>
        <p class="auth-foot">عندك حساب؟ <a href="login.php?type=<?php echo $type; ?>">سجّل دخول</a></p>
        <?php endif; ?>
    </div>
<?php endif; ?>
</div>
<?php require_once 'includes/footer.php'; ?>
