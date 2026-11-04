<?php
require_once 'config/db.php';
require_once 'includes/functions.php';

if ($u = current_user()) redirect(home_for_role($u['role']));

// portal: users (الحجاج والمتطوعين) | staff (مركز العمليات)
$portal = $_GET['portal'] ?? $_POST['portal'] ?? '';
$portal = in_array($portal, ['users', 'staff'], true) ? $portal : '';
$type = ($_GET['type'] ?? $_POST['account_type'] ?? 'pilgrim') === 'driver' ? 'driver' : 'pilgrim';
$error = '';

if ($_SERVER['REQUEST_METHOD'] === 'POST' && $portal) {
    csrf_check();
    [$ok, $msg, $user] = auth_login($_POST['email'] ?? '', $_POST['password'] ?? '', $portal, $portal === 'users' ? $type : null);
    if ($ok) {
        login_session($user);
        $next = $_SESSION['after_login'] ?? '';
        unset($_SESSION['after_login']);
        // نرجّع المستخدم للصفحة اللي كان يبيها (مثل مسح QR) لو مسموحة لدوره
        if ($next && preg_match('#/(scan|ticket|checkout|cart)\.php#', $next) && $user['role'] === 'pilgrim') redirect($next);
        if ($user['role'] === 'pilgrim' && !empty($_SESSION['booking_zone'])) redirect('checkout.php');
        redirect(home_for_role($user['role']));
    }
    $error = $msg;
}
$page_title = 'تسجيل الدخول';
require_once 'includes/header.php';
?>

<?php if (!$portal): ?>
<div class="auth-wrap">
    <h1 class="auth-heading">تسجيل الدخول</h1>
    <p class="auth-sub">اختر البوابة المناسبة لك</p>
    <div class="portal-grid">
        <a class="portal-card" href="login.php?portal=users">
            <span class="portal-icon"><i class="fa-solid fa-users"></i></span>
            <strong>مستخدمو خطوة حاج</strong>
            <span>للحجاج والمعتمرين، وللمتطوعين الدفّاعين</span>
            <span class="portal-go">متابعة <i class="fa-solid fa-chevron-left"></i></span>
        </a>
        <a class="portal-card portal-staff" href="login.php?portal=staff">
            <span class="portal-icon"><i class="fa-solid fa-building-shield"></i></span>
            <strong>مركز العمليات</strong>
            <span>بوابة فريق عمل خطوة حاج — للموظفين المعتمدين فقط</span>
            <span class="portal-go">دخول الموظفين <i class="fa-solid fa-chevron-left"></i></span>
        </a>
    </div>
</div>

<?php elseif ($portal === 'users'): ?>
<div class="auth-wrap narrow">
    <a href="login.php" class="back-link"><i class="fa-solid fa-arrow-right"></i> تغيير البوابة</a>
    <div class="form-card">
        <h1 class="form-title">مستخدمو خطوة حاج</h1>
        <p class="auth-sub">وش نوع حسابك؟</p>
        <div class="segmented" role="tablist">
            <a href="login.php?portal=users&type=pilgrim" class="<?php echo $type === 'pilgrim' ? 'on' : ''; ?>"><i class="fa-solid fa-person-cane"></i> حاج / معتمر</a>
            <a href="login.php?portal=users&type=driver" class="<?php echo $type === 'driver' ? 'on' : ''; ?>"><i class="fa-solid fa-hand-holding-heart"></i> متطوع دفّاع</a>
        </div>
        <?php if ($error) echo show_alert(e($error), 'error'); ?>
        <form method="POST" autocomplete="on">
            <?php echo csrf_field(); ?>
            <input type="hidden" name="portal" value="users">
            <input type="hidden" name="account_type" value="<?php echo $type; ?>">
            <div class="form-group">
                <label for="email">البريد الإلكتروني</label>
                <input type="email" id="email" name="email" class="form-control" value="<?php echo e($_POST['email'] ?? ''); ?>" required autocomplete="email">
            </div>
            <?php echo password_field('password', 'كلمة المرور', 'password', 'autocomplete="current-password"'); ?>
            <button class="btn btn-primary btn-block btn-lg"><i class="fa-solid fa-right-to-bracket"></i> دخول</button>
        </form>
        <p class="auth-foot">
            <?php if ($type === 'driver'): ?>
                تبي تتطوع معنا؟ <a href="register.php?type=driver">قدّم طلب تطوع</a>
            <?php else: ?>
                ما عندك حساب؟ <a href="register.php?type=pilgrim">سجّل كحاج</a>
            <?php endif; ?>
        </p>
    </div>
</div>

<?php else: ?>
<div class="auth-wrap narrow">
    <a href="login.php" class="back-link"><i class="fa-solid fa-arrow-right"></i> تغيير البوابة</a>
    <div class="form-card staff-card">
        <div class="staff-head"><i class="fa-solid fa-building-shield"></i>
            <div><h1 class="form-title">مركز العمليات</h1><small>بوابة فريق عمل خطوة حاج</small></div>
        </div>
        <?php if ($error) echo show_alert(e($error), 'error'); ?>
        <form method="POST">
            <?php echo csrf_field(); ?>
            <input type="hidden" name="portal" value="staff">
            <div class="form-group">
                <label for="email">البريد الوظيفي</label>
                <input type="email" id="email" name="email" class="form-control" value="<?php echo e($_POST['email'] ?? ''); ?>" required>
            </div>
            <?php echo password_field('password', 'كلمة المرور', 'password', 'autocomplete="current-password"'); ?>
            <button class="btn btn-primary btn-block btn-lg"><i class="fa-solid fa-lock"></i> دخول آمن</button>
        </form>
        <p class="auth-foot muted">الصلاحيات (مدير النظام / مشرف منطقة) تُحدَّد تلقائيًا من حسابك.
            <?php if (admin_count() === 0): ?><br><a href="setup_admin.php">لا يوجد مدير بعد — إنشاء حساب المدير الأول</a><?php endif; ?>
        </p>
    </div>
</div>
<?php endif; ?>

<?php require_once 'includes/footer.php'; ?>
