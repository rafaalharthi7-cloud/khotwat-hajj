<?php
require_once 'config/db.php';
require_once 'includes/functions.php';
require_once 'includes/header.php';

// أول 4 مناطق متاحة للحجز لعرضها بالصفحة الرئيسية
ensure_zones($conn);
$home_zones = array_slice(zone_overview($conn, true), 0, 4);

// إحصائيات سريعة لعرضها بالصفحة الرئيسية (زي قسم "منجزات" بالمواقع الرسمية)
function count_rows($conn, $sql) {
    $r = $conn->query($sql);
    return $r ? (int)$r->fetch_row()[0] : 0;
}
$stat_total_carts     = count_rows($conn, "SELECT COUNT(*) FROM CART");
$stat_available_carts = count_rows($conn, "SELECT COUNT(*) FROM CART WHERE status='available'");
$stat_collection_pts  = count_rows($conn, "SELECT COUNT(*) FROM COLLECTIONPOINT");
$stat_users           = count_rows($conn, "SELECT COUNT(*) FROM USER");
?>

<section class="hero">
    <div class="hero-content">
        <span class="badge"><?php echo t('hero_badge'); ?></span>
        <h1><?php echo t('hero_title'); ?></h1>
        <p><?php echo t('hero_desc'); ?></p>
        <a href="carts.php" class="btn btn-primary btn-lg"><i class="fa-solid fa-magnifying-glass"></i> <?php echo t('hero_cta'); ?></a>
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
        <div class="stat-num"><?php echo $stat_available_carts; ?></div>
        <div class="stat-label"><?php echo t('stat_available'); ?></div>
    </div>
    <div class="stat-item">
        <div class="stat-num"><?php echo $stat_total_carts; ?></div>
        <div class="stat-label"><?php echo t('stat_total'); ?></div>
    </div>
    <div class="stat-item">
        <div class="stat-num"><?php echo $stat_collection_pts; ?></div>
        <div class="stat-label"><?php echo t('stat_points'); ?></div>
    </div>
    <div class="stat-item">
        <div class="stat-num"><?php echo $stat_users; ?></div>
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
        <h3>استلمها من نقطة التجميع</h3>
        <p>وصل لأقرب نقطة تجميع واستلم عربتك، ومع خيار "دفّاع" لو تحتاجين مساعدة.</p>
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
        <p>ممكن تطلب من يدفع لك العربة إذا احتجتِ مساعدة إضافية.</p>
    </div>
    <div class="service-card">
        <i class="fa-solid fa-location-dot"></i>
        <h3>مناطق ونقاط تجميع منظمة</h3>
        <p>سلّم واستلم العربة من نقاط محددة وقريبة منك.</p>
    </div>
    <div class="service-card">
        <i class="fa-solid fa-hand-holding-heart"></i>
        <h3>تبرّع بعربة</h3>
        <p>تقدر تتبرع بعربة تنقل، وخطوة حاج تفحصها وتديرها بدل عنك بالكامل.</p>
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
