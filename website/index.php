<?php
require_once 'includes/db_connect.php';
require_once 'includes/functions.php';
$stats = public_stats();
$me = current_user();
if ($me && $me['role'] !== 'pilgrim') redirect(home_for_role($me['role']));
require_once 'includes/header.php';
?>

<section class="hero hero-solo">
    <div class="hero-content">
        <span class="badge"><?php echo t('hero_badge'); ?></span>
        <h1><?php echo t('hero_title'); ?></h1>
        <p><?php echo t('hero_desc'); ?></p>
        <div class="hero-actions"><a href="carts.php" class="btn btn-light btn-lg">ابدأ الحجز</a><a href="about.php" class="btn btn-line btn-lg">تفاصيل الخدمة</a></div>
    </div>
</section>

<!-- شريط إحصائيات سريعة -->
<section class="stats-strip">
    <div class="stat-item">
        <div class="stat-num"><?php echo $stats['carts_available']; ?></div>
        <div class="stat-label"><?php echo t('stat_available'); ?></div>
    </div>
    <div class="stat-item">
        <div class="stat-num"><?php echo $stats['carts_total']; ?></div>
        <div class="stat-label"><?php echo t('stat_total'); ?></div>
    </div>
    <div class="stat-item">
        <div class="stat-num"><?php echo $stats['zones']; ?></div>
        <div class="stat-label"><?php echo t('stat_points'); ?></div>
    </div>
    <div class="stat-item">
        <div class="stat-num"><?php echo $stats['volunteers']; ?></div>
        <div class="stat-label"><?php echo t('stat_users'); ?></div>
    </div>
</section>

<!-- رحلتك مع خطوة حاج -->
<h2 class="section-title"><i class="fa-solid fa-route"></i> رحلتك مع خطوة حاج</h2>
<div class="steps-grid">
    <div class="step-card">
        <div class="step-num">١</div>
        <h3>حدد مكانك</h3>
        <p>بالـ GPS أو بالدبوس على الخريطة أو من قائمة الفنادق ونقاط الحافلات، واكتب وصف بسيط لمكانك.</p>
    </div>
    <div class="step-card">
        <div class="step-num">٢</div>
        <h3>نحجز لك عربة من أقرب نقطة</h3>
        <p>النظام يحجز عربة سليمة من أقرب باب للحرم، ولو خلصت ياخذ من النقطة اللي بعدها.</p>
    </div>
    <div class="step-card">
        <div class="step-num">٣</div>
        <h3>المتطوع يجيبها لك</h3>
        <p>أقرب متطوع ياخذ العربة ويجيك، وتشوفه على الخريطة. لما يوصل امسح QR العربة وتكون لك. وتقدر تطلبه يدفّك بعد.</p>
    </div>
    <div class="step-card">
        <div class="step-num">٤</div>
        <h3>سلّمها في مكانك</h3>
        <p>خلال <?php echo RETURN_DUE_HOURS; ?> ساعات: اضغط «أبي أسلّم العربة هنا» في الفندق أو نقطة الحافلات، وأقرب متطوع يستلمها.</p>
    </div>
</div>

<!-- خدماتنا -->
<h2 class="section-title"><i class="fa-solid fa-hand-holding-heart"></i> لماذا خطوة حاج؟</h2>
<div class="services-grid">
    <div class="service-card">
        <i class="fa-solid fa-wheelchair"></i>
        <h3>عربات مجهّزة وآمنة</h3>
        <p>جميع العربات مملوكة لخطوة حاج وتُفحص قبل كل استخدام.</p>
    </div>
    <div class="service-card">
        <i class="fa-solid fa-person-walking-luggage"></i>
        <h3>متطوع مرافق مجانًا</h3>
        <p>يصل طلبك إلى أقرب متطوع معتمد ومتاح.</p>
    </div>
    <div class="service-card">
        <i class="fa-solid fa-location-crosshairs"></i>
        <h3>تسليم في مكانك</h3>
        <p>سلّم العربة عند فندقك أو نقطة الحافلات، ويستلمها أقرب متطوع.</p>
    </div>
    <div class="service-card">
        <i class="fa-solid fa-universal-access"></i>
        <h3>سهولة الوصول</h3>
        <p>تكبير الخط، والقراءة بصوت، وبطاقة تواصل لذوي الإعاقة السمعية وصعوبة النطق.</p>
    </div>
</div>
<p style="text-align:center;margin:-6px 0 18px;">تبي تتطوع معنا؟ <a href="register.php?type=driver">انضم كمتطوع دفّاع</a></p>

<div style="text-align:center;margin:10px 0 36px;">
    <a href="about.php" class="btn btn-outline"><i class="fa-solid fa-circle-info"></i> <?php echo t('nav_about'); ?></a>
</div>

<section class="form-card" style="text-align:center;margin:10px auto 36px;max-width:700px;">
    <h2>جاهز تحجز عربتك؟</h2>
    <p style="color:var(--muted);margin:12px 0 18px;">حدد مكانك، وأقرب متطوع يجيب لك العربة لين عندك.</p>
    <a href="carts.php" class="btn btn-primary btn-lg"><i class="fa-solid fa-wheelchair"></i> حجز عربة</a>
</section>

<?php require_once 'includes/footer.php'; ?>
