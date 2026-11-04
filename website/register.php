<?php
require_once 'config/db.php';
require_once 'includes/functions.php';

if ($u = current_user()) redirect(home_for_role($u['role']));
$type = ($_GET['type'] ?? $_POST['type'] ?? 'pilgrim') === 'driver' ? 'driver' : 'pilgrim';
$error = ''; $done = '';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    csrf_check();
    $data = $_POST;
    if (($data['password'] ?? '') !== ($data['password2'] ?? '')) {
        $error = 'كلمتا المرور غير متطابقتين.';
    } else {
        [$photo, $perr] = save_user_photo('photo');
        if ($perr) $error = $perr;
        else {
            $data['photo_url'] = $photo;
            [$ok, $msg, $user] = register_user($data, $type);
            if (!$ok) $error = $msg;
            elseif ($user) { login_session($user); flash($msg); redirect(!empty($_SESSION['booking_zone']) ? 'checkout.php' : 'carts.php'); }
            else $done = $msg;
        }
    }
}
$v = function ($k, $d = '') { return e($_POST[$k] ?? $d); };
$page_title = $type === 'driver' ? 'التسجيل كمتطوع' : 'تسجيل حاج';
require_once 'includes/header.php';
?>
<div class="auth-wrap narrow wide-form">
    <div class="form-card">
        <h1 class="form-title"><?php echo $type === 'driver' ? 'انضم كمتطوع دفّاع' : 'إنشاء حساب حاج'; ?></h1>
        <div class="segmented">
            <a href="register.php?type=pilgrim" class="<?php echo $type === 'pilgrim' ? 'on' : ''; ?>"><i class="fa-solid fa-person-cane"></i> حاج / معتمر</a>
            <a href="register.php?type=driver" class="<?php echo $type === 'driver' ? 'on' : ''; ?>"><i class="fa-solid fa-hand-holding-heart"></i> متطوع دفّاع</a>
        </div>

        <?php if ($done): ?>
            <div class="empty-state">
                <i class="fa-solid fa-hourglass-half"></i>
                <h3>تم استلام طلبك</h3>
                <p><?php echo e($done); ?></p>
                <a href="login.php?portal=users&type=driver" class="btn btn-outline">صفحة الدخول</a>
            </div>
        <?php else: ?>
        <?php if ($type === 'driver'): ?>
            <?php echo show_alert('التطوع مجاني بالكامل. بعد التسجيل يراجع فريق خطوة حاج طلبك ويعتمده، وبعدها تقدر تدخل وتستقبل طلبات المساعدة.', 'info'); ?>
        <?php endif; ?>
        <?php if ($error) echo show_alert(e($error), 'error'); ?>
        <form method="POST" enctype="multipart/form-data">
            <?php echo csrf_field(); ?>
            <input type="hidden" name="type" value="<?php echo $type; ?>">
            <div class="grid-2">
                <div class="form-group"><label>الاسم الكامل *</label><input name="full_name" class="form-control" value="<?php echo $v('full_name'); ?>" required minlength="3"></div>
                <div class="form-group"><label>البريد الإلكتروني *</label><input type="email" name="email" class="form-control" value="<?php echo $v('email'); ?>" required></div>
            </div>
            <div class="form-group"><label>رقم الجوال *</label>
                <div class="phone-row">
                    <select name="country_code" class="form-control">
                        <?php foreach (country_codes() as $cc => $lbl): ?><option value="<?php echo e($cc); ?>" <?php echo ($_POST['country_code'] ?? '+966') === $cc ? 'selected' : ''; ?>><?php echo e($lbl); ?></option><?php endforeach; ?>
                    </select>
                    <input name="phone" class="form-control" inputmode="numeric" value="<?php echo $v('phone'); ?>" required placeholder="5XXXXXXXX">
                </div>
            </div>
            <div class="grid-2">
                <div class="form-group"><label>الجنسية <?php echo $type === 'pilgrim' ? '*' : ''; ?></label>
                    <select name="nationality" class="form-control" <?php echo $type === 'pilgrim' ? 'required' : ''; ?>>
                        <option value="">اختر</option>
                        <?php foreach (nationality_list() as $n): ?><option <?php echo ($_POST['nationality'] ?? '') === $n ? 'selected' : ''; ?>><?php echo e($n); ?></option><?php endforeach; ?>
                    </select></div>
                <div class="form-group"><label>الجنس</label>
                    <select name="gender" class="form-control">
                        <option value="male" <?php echo ($_POST['gender'] ?? '') === 'male' ? 'selected' : ''; ?>>ذكر</option>
                        <option value="female" <?php echo ($_POST['gender'] ?? '') === 'female' ? 'selected' : ''; ?>>أنثى</option>
                    </select></div>
            </div>

            <?php if ($type === 'pilgrim'): ?>
                <div class="form-group">
                    <label>هل عندك حالة صحية نحتاج نعرفها؟</label>
                    <div class="radio-row">
                        <label><input type="radio" name="has_condition" value="0" <?php echo empty($_POST['has_condition']) ? 'checked' : ''; ?> onchange="cond.hidden=true"> لا</label>
                        <label><input type="radio" name="has_condition" value="1" <?php echo !empty($_POST['has_condition']) ? 'checked' : ''; ?> onchange="cond.hidden=false"> نعم</label>
                    </div>
                </div>
                <div id="cond" class="grid-2" <?php echo empty($_POST['has_condition']) ? 'hidden' : ''; ?>>
                    <div class="form-group"><label>نوع الحالة</label>
                        <select name="condition_type" class="form-control"><option value="">اختر</option>
                            <?php foreach (condition_types() as $c): ?><option <?php echo ($_POST['condition_type'] ?? '') === $c ? 'selected' : ''; ?>><?php echo e($c); ?></option><?php endforeach; ?>
                        </select></div>
                    <div class="form-group"><label>فصيلة الدم</label>
                        <select name="blood_type" class="form-control"><option value="">غير معروفة</option>
                            <?php foreach (blood_types() as $b): ?><option <?php echo ($_POST['blood_type'] ?? '') === $b ? 'selected' : ''; ?>><?php echo e($b); ?></option><?php endforeach; ?>
                        </select></div>
                </div>
            <?php else: ?>
                <div class="grid-2">
                    <div class="form-group"><label>رقم الهوية / الإقامة *</label><input name="national_id" class="form-control" inputmode="numeric" maxlength="10" value="<?php echo $v('national_id'); ?>" required></div>
                    <div class="form-group"><label>الجهة التطوعية (اختياري)</label><input name="organization_name" class="form-control" value="<?php echo $v('organization_name'); ?>"></div>
                </div>
                <div class="form-group"><label>صورتك الشخصية (تظهر للحاج عشان يعرفك)</label><input type="file" name="photo" accept="image/*" class="form-control"></div>
            <?php endif; ?>

            <div class="grid-2">
                <?php echo password_field('password', 'كلمة المرور * (8 أحرف على الأقل)', 'password', 'minlength="8" autocomplete="new-password"'); ?>
                <?php echo password_field('password2', 'تأكيد كلمة المرور *', 'password2', 'minlength="8" autocomplete="new-password"'); ?>
            </div>
            <button class="btn btn-primary btn-block btn-lg"><i class="fa-solid fa-user-plus"></i> <?php echo $type === 'driver' ? 'إرسال طلب التطوع' : 'إنشاء الحساب'; ?></button>
        </form>
        <p class="auth-foot">عندك حساب؟ <a href="login.php?portal=users&type=<?php echo $type; ?>">سجّل دخول</a></p>
        <?php endif; ?>
    </div>
</div>
<?php require_once 'includes/footer.php'; ?>
