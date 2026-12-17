<?php
require_once 'includes/db_connect.php';
require_once 'includes/functions.php';

if ($u = current_user()) redirect(home_for_role($u['role']));

// نوع الحساب: pilgrim (حاج) | driver (متطوع دفّاع) | staff (فريق خطوة حاج)
$type = $_GET['type'] ?? $_POST['type'] ?? '';
if (($_GET['portal'] ?? '') === 'staff') $type = 'staff';                       // روابط قديمة
if (($_GET['portal'] ?? '') === 'users' && !$type) $type = 'pilgrim';
$type = in_array($type, ['pilgrim', 'driver', 'staff', 'campaign', 'hajjvol'], true) ? $type : '';
$error = '';

if ($_SERVER['REQUEST_METHOD'] === 'POST' && $type) {
    csrf_check();
    [$ok, $msg, $user] = auth_login($_POST['email'] ?? '', $_POST['password'] ?? '', $type === 'staff' ? 'staff' : 'users', $type === 'staff' ? null : (in_array($type, ['driver', 'hajjvol'], true) ? ['driver', 'hajj_volunteer'] : $type));
    if ($ok) {
        login_session($user);
        $next = $_SESSION['after_login'] ?? '';
        unset($_SESSION['after_login']);
        // نرجّع المستخدم للصفحة اللي كان يبيها (مثل مسح QR) لو مسموحة لدوره
        if ($next && preg_match('#^/?[^/]#', $next) && preg_match('#(^|/)(scan|ticket|checkout|cart)\.php#', $next) && in_array($user['role'], ['pilgrim', 'driver'], true)) redirect($next);
        if ($user['role'] === 'pilgrim' && (!empty($_SESSION['booking_zone']) || !empty($_SESSION['booking_loc']))) redirect('checkout.php');
        redirect(home_for_role($user['role']));
    }
    $error = $msg;
}
$types = [
    'pilgrim' => ['person-cane', 'حاج / معتمر', 'احجز عربة واستلمها بمسح QR'],
    'driver'  => ['hand-holding-heart', 'متطوع', 'متطوعو العمرة، ومتطوعو الحج مع الحملات'],
    'campaign' => ['people-group', 'حملة حج', 'عربات حجاج حملتك في موسم الحج'],
    'staff'   => ['building-shield', 'فريق خطوة حاج', 'مدير النظام · مشرف العربات · موظف الدعم'],
];
$page_title = 'تسجيل الدخول';
require_once 'includes/header.php';
?>
<div class="auth-wrap <?php echo $type ? 'narrow' : ''; ?>">
<?php if (!$type): ?>
    <h1 class="auth-heading">تسجيل الدخول</h1>
    <p class="auth-sub">اختر نوع حسابك</p>
    <div class="portal-grid three">
        <?php foreach ($types as $k => [$icon, $title, $desc]): ?>
            <a class="portal-card <?php echo $k === 'staff' ? 'portal-staff' : ''; ?>" href="login.php?type=<?php echo $k; ?>">
                <span class="portal-icon"><i class="fa-solid fa-<?php echo $icon; ?>"></i></span>
                <strong><?php echo e($title); ?></strong><span><?php echo e($desc); ?></span>
                <span class="portal-go">دخول <i class="fa-solid fa-chevron-left"></i></span>
            </a>
        <?php endforeach; ?>
    </div>
    <p class="auth-foot">ما عندك حساب؟ <a href="register.php">سجّل حساب جديد</a></p>
<?php else: if ($type === 'hajjvol') $type = 'driver'; [$icon, $title] = $types[$type]; ?>
    <a href="login.php" class="back-link"><i class="fa-solid fa-arrow-right"></i> تغيير نوع الحساب</a>
    <div class="form-card <?php echo $type === 'staff' ? 'staff-card' : ''; ?>">
        <div class="staff-head"><i class="fa-solid fa-<?php echo $icon; ?>"></i>
            <div><h1 class="form-title">دخول <?php echo e($title); ?></h1><small class="muted"><?php echo e($types[$type][2]); ?></small></div>
        </div>
        <?php if ($error) echo modal_alert([$error]); ?>
        <form method="POST" autocomplete="on">
            <?php echo csrf_field(); ?>
            <input type="hidden" name="type" value="<?php echo $type; ?>">
            <div class="form-group">
                <label for="email"><?php echo $type === 'staff' ? 'البريد الوظيفي' : 'البريد الإلكتروني'; ?></label>
                <input type="email" id="email" name="email" class="form-control" value="<?php echo e($_POST['email'] ?? ''); ?>" required autocomplete="email">
            </div>
            <?php echo password_field('password', 'كلمة المرور', 'password', 'autocomplete="current-password"'); ?>
            <button class="btn btn-primary btn-block btn-lg"><i class="fa-solid fa-right-to-bracket"></i> دخول</button>
        </form>
        <p class="auth-foot">
            <a href="forgot.php">نسيت كلمة المرور؟</a> ·
            <?php if ($type === 'driver'): ?>تبي تتطوع معنا؟ <a href="register.php?type=driver">قدّم طلب تطوع</a>
            <?php elseif ($type === 'campaign'): ?>حملة جديدة؟ <a href="register.php?type=campaign">سجّل حملتك</a>
            <?php elseif ($type === 'hajjvol'): ?>متطوع حج جديد؟ <a href="register.php?type=hajjvol">سجّل برقم تصريحك</a>
            <?php elseif ($type === 'staff'): ?>موظف جديد؟ <a href="register.php?type=staff">اطلب الانضمام لفريق العمل</a>
            <?php else: ?>ما عندك حساب؟ <a href="register.php?type=pilgrim">سجّل كحاج</a><?php endif; ?>
        </p>
    </div>
<?php endif; ?>
</div>
<?php require_once 'includes/footer.php'; ?>
