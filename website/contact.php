<?php
require_once 'includes/db_connect.php';
require_once 'includes/functions.php';

$sent = false; $error = '';
$page_title = 'الدعم';
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    csrf_check();
    [$sent, $msg] = send_support(is_logged_in() ? (int)$_SESSION['user_id'] : null, $_POST['name'] ?? '', $_POST['email'] ?? '', $_POST['subject'] ?? '', $_POST['message'] ?? '');
    if (!$sent) $error = $msg;
}
$faqs = faq_list();
require_once 'includes/header.php';
?>
<h2 class="section-title"><i class="fa-solid fa-headset"></i> الدعم وخدمة العملاء</h2>

<div class="support-grid">
    <div class="form-card">
        <h3 class="form-title" style="font-size:20px;">طرق التواصل</h3>
        <p style="margin-bottom:14px;"><i class="fa-solid fa-phone" style="color:var(--primary);width:22px;"></i> 920xxxxxx</p>
        <p style="margin-bottom:14px;"><i class="fa-solid fa-envelope" style="color:var(--primary);width:22px;"></i> support@khatwa-hajj.sa</p>
        <p style="margin-bottom:14px;"><i class="fa-solid fa-clock" style="color:var(--primary);width:22px;"></i> متوفرة على مدار الساعة خلال موسم الحج والعمرة</p>
        <p><i class="fa-solid fa-location-dot" style="color:var(--primary);width:22px;"></i> مكة المكرمة، المملكة العربية السعودية</p>
    </div>

    <div class="form-card">
        <?php if ($sent): ?>
            <?php echo show_alert('وصلتنا رسالتك، بنتواصل معك قريبًا.', 'success'); ?>
        <?php else: ?>
            <h3 class="form-title" style="font-size:20px;">راسلنا</h3>
            <?php if ($error) echo show_alert($error, 'error'); ?>
            <form method="POST">
                <?php echo csrf_field(); ?>
                <div class="form-group"><label for="c_name">الاسم *</label><input type="text" id="c_name" name="name" class="form-control" value="<?php echo is_logged_in() ? e(current_user()['full_name']) : ''; ?>" required></div>
                <div class="form-group"><label for="c_email">البريد الإلكتروني</label><input type="email" id="c_email" name="email" class="form-control"></div>
                <div class="form-group"><label for="c_subject">الموضوع</label>
                    <select id="c_subject" name="subject" class="form-control">
                        <option>استفسار</option><option>مشكلة في الحجز</option><option>مشكلة في عربة</option><option>شكوى أو شكر لمتطوع</option><option>اقتراح</option>
                    </select></div>
                <div class="form-group"><label for="c_msg">رسالتك *</label><textarea id="c_msg" name="message" class="form-control" rows="4" maxlength="2000" required></textarea></div>
                <button class="btn btn-primary" style="width:100%;padding:12px;"><i class="fa-solid fa-paper-plane"></i> إرسال</button>
            </form>
        <?php endif; ?>
    </div>
</div>

<h2 class="section-title" id="faq"><i class="fa-solid fa-circle-question"></i> الأسئلة الشائعة</h2>
<div class="faq" style="max-width:980px;margin:0 auto;">
<?php foreach ($faqs as [$qq, $aa]): ?>
    <details><summary><?php echo e($qq); ?></summary><p><?php echo e($aa); ?></p></details>
<?php endforeach; ?>
</div>
<?php require_once 'includes/footer.php'; ?>
