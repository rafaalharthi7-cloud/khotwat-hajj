<?php
require_once 'includes/db_connect.php';
require_once 'includes/functions.php';
require_once 'includes/header.php';
$lang = current_lang();
?>

<h2 class="section-title"><i class="fa-solid fa-users"></i> <?php echo t('nav_about'); ?></h2>

<div class="form-card" style="max-width:760px;margin:0 auto 30px;">
<?php if ($lang === 'en'): ?>

    <h3 style="color:var(--text);margin-bottom:12px;">Who we are</h3>
    <p style="margin-bottom:18px;line-height:1.9;">
        <strong>Khatwa Hajj</strong> is a service that provides transport carts for pilgrims and Umrah
        performers in Makkah, especially the elderly and people with special needs. We own and look after
        every cart ourselves, and we offer the service completely free of charge.
    </p>

    <h3 style="color:var(--text);margin-bottom:12px;">What we do</h3>
    <ul style="line-height:2;padding-inline-start:20px;margin-bottom:18px;">
        <li>Carts are organised in zones across Makkah. Each zone has a fixed capacity and a clear status, so you always know where carts are ready.</li>
        <li>You choose a zone (or let us find the nearest one) and the system assigns you a safe, ready cart. Carts under maintenance are never offered.</li>
        <li>Every cart is inspected by our team before use, and a status lamp on the cart shows whether it is available or taken.</li>
        <li>You can optionally request a volunteer helper (Daffa'a) to push the cart, and rate them afterwards.</li>
        <li>Anyone can donate a cart; we inspect it and manage it on the donor's behalf.</li>
    </ul>

    <h3 style="color:var(--text);margin-bottom:12px;">Our goals</h3>
    <ul style="line-height:2;padding-inline-start:20px;">
        <li>Give pilgrims and Umrah performers a smoother, more dignified journey with far less waiting.</li>
        <li>Make available carts and collection points easy to find at a glance.</li>
        <li>Support the elderly and people with special needs with caring, volunteer-based help.</li>
        <li>Keep every cart safe, clean and well maintained.</li>
    </ul>

<?php else: ?>

    <h3 style="color:var(--text);margin-bottom:12px;">من نحن</h3>
    <p style="margin-bottom:18px;line-height:1.9;">
        <strong>خطوة حاج</strong> خدمة توفّر عربات للحجاج والمعتمرين في مكة المكرمة، وبالأخص كبار السن
        وذوي الاحتياجات الخاصة. كل العربات ملك خطوة حاج ونتولى متابعتها بأنفسنا، والخدمة مجانية بالكامل.
    </p>

    <h3 style="color:var(--text);margin-bottom:12px;">وش نقدّم</h3>
    <ul style="line-height:2;padding-inline-start:20px;margin-bottom:18px;">
        <li>العربات موزّعة على مناطق في مكة، ولكل منطقة طاقة استيعابية وحالة واضحة، فتعرف دائمًا وين العربات الجاهزة.</li>
        <li>تحدد مكانك داخل الحرم أو ساحاته أو فندقك المسجّل، والنظام يحجز لك عربة سليمة من أقرب نقطة، وأقرب متطوع يجيبها لين عندك وتتابعه على الخريطة. العربات اللي تحت الصيانة ما تنحجز.</li>
        <li>كل عربة تنفحص من فريقنا قبل الاستخدام، وعليها لمبة توضح إذا كانت متاحة أو محجوزة.</li>
        <li>تقدر تطلب «دفّاع» متطوع يدفع لك العربة، وتقيّمه بعد الرحلة.</li>
        <li>المتطوعين يختارون وقت مناوبتهم (من ساعة لـ 4 ساعات)، ونحسب ساعات تطوعهم تلقائيًا، دعمًا لمستهدف رؤية 2030 في العمل التطوعي.</li>
        <li>أي شخص يقدر يتبرّع بعربة، ونحن نفحصها ونديرها نيابة عنه.</li>
    </ul>

    <h3 style="color:var(--text);margin-bottom:12px;">أهدافنا</h3>
    <ul style="line-height:2;padding-inline-start:20px;">
        <li>نساعد الحجاج والمعتمرين يحصلون على رحلة أيسر وأكرم، بأقل وقت انتظار.</li>
        <li>نسهّل الوصول للعربات المتاحة ونقاط التجميع بنظرة وحدة.</li>
        <li>ندعم كبار السن وذوي الاحتياجات الخاصة بمساعدة متطوعين.</li>
        <li>نحافظ على كل عربة آمنة ونظيفة وتحت صيانة مستمرة.</li>
    </ul>

<?php endif; ?>
</div>

<?php require_once 'includes/footer.php'; ?>
