<?php
require_once 'config/db.php';
require_once 'includes/functions.php';
$stats = public_stats();
$me = current_user();
if ($me && $me['role'] !== 'pilgrim') redirect(home_for_role($me['role']));
require_once 'includes/header.php';
?>

<section class="hero">
    <div class="hero-content">
        <span class="badge"><?php echo t('hero_badge'); ?></span>
        <h1><?php echo t('hero_title'); ?></h1>
        <p><?php echo t('hero_desc'); ?></p>
        <div class="hero-actions"><a href="carts.php" class="btn btn-light btn-lg">ابدأ الحجز</a><a href="about.php" class="btn btn-line btn-lg">تفاصيل الخدمة</a></div>
    </div>
    <div class="hero-visual">
        <div class="hero-diamond">
            <div class="hero-diamond-inner">
                <img src="assets/images/logo.png" alt="خطوة حاج" class="logo-img hero-logo">
            </div>
        </div>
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
        <h3>اختر منطقتك</h3>
        <p>اسمح بتحديد موقعك واختر المنطقة القريبة منك.</p>
    </div>
    <div class="step-card">
        <div class="step-num">٢</div>
        <h3>النظام يختار لك العربة</h3>
        <p>بعد اختيار المنطقة، يخصص لك النظام عربة متاحة وسليمة تلقائيًا دون اختيارها بنفسك.</p>
    </div>
    <div class="step-card">
        <div class="step-num">٣</div>
        <h3>امسح QR واستلمها</h3>
        <p>خلال 30 دقيقة امسح QR المنطقة واستلم عربتك، ومع خيار متطوع «دفّاع» لو تحتاج مساعدة.</p>
    </div>
    <div class="step-card">
        <div class="step-num">٤</div>
        <h3>رجّعها لأي منطقة</h3>
        <p>خلال 6 ساعات رجّع العربة لأي منطقة وامسح الكود، وحدد إذا فيها عطل.</p>
    </div>
</div>

<!-- خدماتنا -->
<h2 class="section-title"><i class="fa-solid fa-hand-holding-heart"></i> ليش خطوة حاج؟</h2>
<div class="services-grid">
    <div class="service-card">
        <i class="fa-solid fa-wheelchair"></i>
        <h3>عربات لذوي الاحتياجات</h3>
        <p>كل العربات ملك خطوة حاج، تفحصها الشركة قبل ما تنزل للاستخدام، وبعضها متبرَّع بها من أفراد أو جهات خيرية.</p>
    </div>
    <div class="service-card">
        <i class="fa-solid fa-person-walking-luggage"></i>
        <h3>دفّاع اختياري</h3>
        <p>متطوعين معتمدين من خطوة حاج يدفعون لك العربة مجانًا. النظام يرسل طلبك لأقرب متطوع متاح.</p>
    </div>
    <div class="service-card">
        <i class="fa-solid fa-location-dot"></i>
        <h3>مناطق ونقاط تجميع منظمة</h3>
        <p>سلّم واستلم العربة من نقاط محددة وقريبة منك.</p>
    </div>
    <div class="service-card">
        <i class="fa-solid fa-hand-holding-heart"></i>
        <h3>تطوّع معنا</h3>
        <p>انضم كمتطوع دفّاع، وبعد اعتماد حسابك تستقبل طلبات المساعدة في منطقتك. <a href="register.php?type=driver">سجّل الآن</a></p>
    </div>
</div>

<div style="text-align:center;margin:10px 0 36px;">
    <a href="about.php" class="btn btn-outline"><i class="fa-solid fa-circle-info"></i> <?php echo t('nav_about'); ?></a>
</div>

<section class="form-card" style="text-align:center;margin:10px auto 36px;max-width:700px;">
    <h2>جاهز تحجز عربتك؟</h2>
    <p style="color:var(--muted);margin:12px 0 18px;">حدد موقعك، اختر المنطقة القريبة منك، ودع النظام يخصص لك عربة متاحة تلقائيًا.</p>
    <a href="carts.php" class="btn btn-primary btn-lg"><i class="fa-solid fa-wheelchair"></i> حجز عربة</a>
</section>

<?php require_once 'includes/footer.php'; ?>
