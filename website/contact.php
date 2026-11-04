<?php
require_once 'config/db.php';
require_once 'includes/functions.php';
ensure_phase3($conn);

$sent = false; $error = '';
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    csrf_check();
    $name = mb_substr(trim(strip_tags($_POST['name'] ?? '')), 0, 100);
    $email = mb_substr(trim($_POST['email'] ?? ''), 0, 150);
    $subject = mb_substr(trim(strip_tags($_POST['subject'] ?? '')), 0, 150);
    $message = mb_substr(trim(strip_tags($_POST['message'] ?? '')), 0, 2000);
    if ($name === '' || $message === '') {
        $error = 'الاسم والرسالة مطلوبين.';
    } elseif ($email !== '' && !filter_var($email, FILTER_VALIDATE_EMAIL)) {
        $error = 'البريد الإلكتروني غير صحيح.';
    } else {
        $uid = is_logged_in() ? (int)$_SESSION['user_id'] : null;
        q("INSERT INTO SUPPORT_MESSAGE (user_id, name, email, subject, message) VALUES (?,?,?,?,?)", 'issss', [$uid, $name, $email ?: null, $subject ?: null, $message]);
        $sent = true;
    }
}
$faqs = [
  ['كيف أحجز عربة؟', 'ادخل على المناطق، اختر المنطقة (أو اضغط «احجز لي أقرب عربة»)، ثم أكّد الحجز. النظام يختار لك عربة جاهزة وبتحصل على تذكرة فيها QR.'],
  ['كيف أستلم العربة؟', 'روح لنقطة التجميع وامسح الـ QR اللي في تذكرتك وأكّد الاستلام. لو معك دفّاع، هو كذلك يمسح الكود.'],
  ['هل الخدمة مجانية؟', 'نعم، الخدمة مجانية بالكامل ولا يوجد أي دفع.'],
  ['كم مدة الحجز؟', 'ما فيه مدة ثابتة، الحجز يبقى مفتوح لين تضغط «إنهاء الرحلة».'],
  ['وش هو الدفّاع؟', 'متطوع يدفع لك العربة لو احتجت مساعدة، وتقدر تختاره وقت الحجز وتقيّمه بعد الرحلة.'],
  ['نسيت كلمة المرور؟', 'من صفحة الدخول اضغط «نسيت كلمة المرور؟» وبيظهر لك رابط لتعيين كلمة جديدة.'],
];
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
                <div class="form-group"><label>الاسم *</label><input type="text" name="name" class="form-control" value="<?php echo is_logged_in() ? e($_SESSION['username']) : ''; ?>" required></div>
                <div class="form-group"><label>البريد الإلكتروني</label><input type="email" name="email" class="form-control"></div>
                <div class="form-group"><label>الموضوع</label>
                    <select name="subject" class="form-control">
                        <option>استفسار</option><option>مشكلة في الحجز</option><option>مشكلة في عربة</option><option>شكوى عن دفّاع</option><option>اقتراح</option>
                    </select></div>
                <div class="form-group"><label>رسالتك *</label><textarea name="message" class="form-control" rows="4" maxlength="2000" required></textarea></div>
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
