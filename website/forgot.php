<?php
require_once 'includes/db_connect.php';
require_once 'includes/functions.php';
$done = '';
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    csrf_check();
    [, $done] = request_password_reset($_POST['email'] ?? '');
}
$page_title = 'نسيت كلمة المرور';
require_once 'includes/header.php';
?>
<div class="auth-wrap narrow">
    <a href="login.php" class="back-link"><i class="fa-solid fa-arrow-right"></i> الرجوع للدخول</a>
    <div class="form-card">
        <h1 class="form-title">نسيت كلمة المرور</h1>
        <?php if ($done): ?>
            <?php echo show_alert(e($done), 'success'); ?>
        <?php else: ?>
            <p class="muted">اكتب بريدك المسجّل، وفريق الدعم بيتواصل معك بكلمة مرور مؤقتة تغيّرها بعدين من «حسابي».</p>
            <form method="POST"><?php echo csrf_field(); ?>
                <div class="form-group"><label for="f_email">البريد الإلكتروني</label><input type="email" id="f_email" name="email" class="form-control" required></div>
                <button class="btn btn-primary btn-block btn-lg">إرسال الطلب</button>
            </form>
        <?php endif; ?>
    </div>
</div>
<?php require_once 'includes/footer.php'; ?>
