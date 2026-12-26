<?php
kh_i18n_start();
$__u = current_user();
$__role = $__u['role'] ?? null;
$__unread = $__u ? unread_count($__u['user_id']) : 0;
$__page = basename($_SERVER['SCRIPT_NAME']);
function nav_link($href, $icon, $label, $page) {
    $active = basename(parse_url($href, PHP_URL_PATH)) === $page ? ' class="active"' : '';
    return '<a href="' . e($href) . '"' . $active . '><i class="fa-solid fa-' . $icon . '"></i> ' . e($label) . '</a>';
}
?>
<!DOCTYPE html>
<html lang="<?php echo current_lang(); ?>" dir="<?php echo current_lang() === 'en' ? 'ltr' : 'rtl'; ?>" data-needs="<?php echo e($__u['access_needs'] ?? ''); ?>">
<head>
<meta charset="UTF-8">
<script>/* على استضافة InfinityFree: أي أحد يفتح http ننقله لـ https (الـ GPS والمايك يحتاجون رابط آمن). المتصفح يعرف بروتوكوله، فما فيه حلقة تحويل */
if (location.protocol === 'http:' && /(^|\.)site\.je$/.test(location.hostname)) location.replace('https://' + location.host + location.pathname + location.search + location.hash);</script>
<meta name="viewport" content="width=device-width, initial-scale=1">
<meta name="theme-color" content="#292A27">
<meta name="description" content="<?php echo e($page_description ?? 'خطوة حاج: احجز عربة مجانية لكبار السن وذوي الإعاقة عند أبواب المسجد الحرام، مع متطوع يدفعها وتسليم في مكانك. موقع وتطبيق بقاعدة بيانات واحدة.'); ?>">
<meta property="og:title" content="<?php echo e(($page_title ?? '') ? $page_title . ' | خطوة حاج' : 'خطوة حاج'); ?>">
<meta property="og:description" content="عربات مجانية لكبار السن وذوي الإعاقة عند المسجد الحرام، مع متطوع وتسليم في مكانك.">
<meta property="og:image" content="<?php echo e(asset('assets/images/logo.png')); ?>">
<title><?php echo isset($page_title) ? e($page_title) . ' | ' : ''; ?>خطوة حاج</title>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Reem+Kufi:wght@500;700&family=IBM+Plex+Sans+Arabic:wght@400;500;600;700&display=swap" rel="stylesheet">
<link rel="stylesheet" href="<?php echo asset('assets/vendor/fontawesome/css/all.min.css'); ?>">
<link rel="icon" href="<?php echo asset('assets/images/favicon.png'); ?>">
<link rel="stylesheet" href="<?php echo asset('assets/css/style.css'); ?>">
<script>/* سهولة الوصول: حجم الخط والتباين (محفوظة في المتصفح) */
try { var a = JSON.parse(localStorage.getItem('kh_a11y') || 'null'), r = document.documentElement, needs = r.dataset.needs || '';
  // يتكيّف مع الحاج: ضعف النظر أو كبير السن أو الكفيف → خط أكبر من البداية (لين يغيّره بنفسه)
  if (!a) { a = {}; if (/low_vision|elderly|blind/.test(needs)) a.size = 'l'; if (/low_vision/.test(needs)) a.contrast = true; }
  if (a.size) r.dataset.size = a.size;
  ['contrast', 'font', 'spacing', 'links', 'still', 'cursor', 'guide', 'nopics'].forEach(function (k) { if (a[k]) r.setAttribute('data-a11y-' + k, '1'); });
  if (a.contrast) r.dataset.contrast = '1'; } catch (e) {}
</script>
</head>
<body class="role-<?php echo e($__role ?: 'guest'); ?>">
<a href="#main" class="skip-link">تخطَّ إلى المحتوى</a>

<header class="site-header">
    <div class="header-inner">
        <a href="<?php echo e($__role ? home_for_role($__role) : 'index.php'); ?>" class="logo">
            <img src="<?php echo asset('assets/images/logo.png'); ?>" alt="" class="logo-img"><span class="logo-text">خطوة حاج</span>
            <?php if (is_staff_role($__role)): ?><span class="logo-tag">مركز العمليات</span><?php endif; ?>
        </a>
        <button class="nav-toggle" type="button" aria-label="القائمة" onclick="document.body.classList.toggle('nav-open')"><i class="fa-solid fa-bars"></i></button>
        <div class="nav-drawer" id="navDrawer">
        <div class="drawer-head">
            <span class="logo"><img src="<?php echo asset('assets/images/logo.png'); ?>" alt="" class="logo-img"><span class="logo-text">خطوة حاج</span></span>
            <button class="drawer-close" type="button" aria-label="إغلاق" onclick="document.body.classList.remove('nav-open')"><i class="fa-solid fa-xmark"></i></button>
        </div>
        <nav class="main-nav">
            <?php if (is_staff_role($__role)): ?>
                <?php echo nav_link('ops.php', 'gauge-high', 'لوحة العمليات', $__page); ?>
                <?php echo nav_link('ops_live.php', 'map-location-dot', 'الخريطة الحية', $__page); ?>
                <?php echo nav_link('ops_trips.php', 'route', 'إسناد الرحلات', $__page); ?>
                <?php if (staff_can($__role, 'support')) echo nav_link('ops_support.php', 'headset', 'رسائل الدعم', $__page); ?>
                <?php if (staff_can($__role, 'volunteers')) echo nav_link('ops_volunteers.php', 'person-walking-luggage', 'المتطوعين', $__page); ?>
                <?php if (staff_can($__role, 'staff')) echo nav_link('ops_staff.php', 'id-badge', 'فريق العمل', $__page); ?>
                <?php if (staff_can($__role, 'fleet')) echo nav_link('admin_zones.php', 'sliders', 'المناطق والعربات', $__page); ?>
                <?php if (staff_can($__role, 'qr')) echo nav_link('ops_qr.php', 'qrcode', 'رموز QR', $__page); ?>
                <?php if (staff_can($__role, 'fleet')) echo nav_link('ops_hajj.php', 'kaaba', 'موسم الحج', $__page); ?>
            <?php elseif ($__role === 'campaign'): ?>
                <?php echo nav_link('campaign.php', 'people-group', 'لوحة الحملة', $__page); ?>
                <?php echo nav_link('contact.php', 'headset', t('nav_support'), $__page); ?>
            <?php elseif ($__role === 'hajj_volunteer'): ?>
                <?php echo nav_link('hajj_volunteer.php', 'id-card', 'عرباتي', $__page); ?>
                <?php echo nav_link('contact.php', 'headset', t('nav_support'), $__page); ?>
            <?php elseif ($__role === 'driver'): ?>
                <?php echo nav_link('driver_requests.php', 'hand-holding-heart', t('nav_driver_requests'), $__page); ?>
                <?php echo nav_link('map.php', 'map-location-dot', t('nav_map'), $__page); ?>
                <?php echo nav_link('contact.php', 'headset', t('nav_support'), $__page); ?>
            <?php else: ?>
                <?php echo nav_link('index.php', 'house', t('nav_home'), $__page); ?>
                <?php echo nav_link('carts.php', 'location-dot', t('nav_carts'), $__page); ?>
                <?php if ($__role === 'pilgrim'): ?><?php echo nav_link('profile.php', 'ticket', t('nav_cart'), $__page); ?><?php endif; ?>
                <?php echo nav_link('map.php', 'map-location-dot', t('nav_map'), $__page); ?>
                <?php echo nav_link('about.php', 'users', t('nav_about'), $__page); ?>
                <?php echo nav_link('ratings.php', 'star', t('nav_ratings'), $__page); ?>
                <?php echo nav_link('contact.php', 'headset', t('nav_support'), $__page); ?>
            <?php endif; ?>
        </nav>
        <div class="header-actions">
            <a href="?<?php echo e(http_build_query(array_merge($_GET, ['lang' => current_lang() === 'ar' ? 'en' : 'ar']))); ?>" class="btn btn-ghost btn-sm">
                <i class="fa-solid fa-globe"></i> <?php echo current_lang() === 'ar' ? 'EN' : 'ع'; ?>
            </a>
            <?php if ($__u): ?>
                <a href="notifications.php" class="bell" aria-label="التنبيهات"><i class="fa-solid fa-bell"></i><?php if ($__unread): ?><span class="bell-dot"><?php echo $__unread > 9 ? '9+' : $__unread; ?></span><?php endif; ?></a>
                <a href="account.php" class="welcome-text" title="حسابي وتعديل البيانات">
                    <?php echo render_avatar($__u['photo_url'] ?? null, 28); ?>
                    <span><?php echo e(explode(' ', $__u['full_name'])[0]); ?><small><?php echo e(role_label($__role)); ?></small></span>
                </a>
                <a href="logout.php" class="btn btn-outline btn-sm"><?php echo t('btn_logout'); ?></a>
            <?php else: ?>
                <a href="login.php" class="btn btn-outline btn-sm"><i class="fa-solid fa-right-to-bracket"></i> <?php echo t('btn_login'); ?></a>
                <a href="register.php" class="btn btn-primary btn-sm"><i class="fa-solid fa-user-plus"></i> <?php echo t('btn_register'); ?></a>
            <?php endif; ?>
        </div>
        </div>
        <div class="nav-backdrop" onclick="document.body.classList.remove('nav-open')"></div>
    </div>
</header>

<button type="button" class="a11y-fab" id="a11yFab" aria-haspopup="dialog" aria-controls="a11yPanel" aria-label="راحتك: تسهيلات لذوي الاحتياجات" onclick="khA11y.toggle()">
    <i class="fa-solid fa-universal-access" aria-hidden="true"></i></button>
<div class="a11y-panel" id="a11yPanel" role="dialog" aria-label="راحتك" hidden>
    <div class="a11y-head"><strong>راحتك أولًا</strong>
        <button type="button" class="drawer-close" aria-label="إغلاق" onclick="khA11y.toggle(false)"><i class="fa-solid fa-xmark"></i></button></div>
    <div class="a11y-big">
        <button type="button" id="a11ySizeBtn" onclick="khA11y.cycleSize()"><i class="fa-solid fa-magnifying-glass-plus"></i><span>كبّر لي الخط</span><small id="a11ySizeLbl">عادي</small></button>
        <button type="button" id="a11yRead" onclick="khA11y.readToggle()"><i class="fa-solid fa-volume-high"></i><span>اقرأ لي بصوت</span><small>يقرأ الصفحة</small></button>
        <button type="button" onclick="khA11y.talk()"><i class="fa-solid fa-hands"></i><span>ما أسمع / ما أتكلم</span><small>بطاقة التواصل</small></button>
    </div>
    <label class="a11y-row a11y-switch"><span><i class="fa-solid fa-circle-half-stroke"></i> ألوان أوضح (تباين عالي)</span><input type="checkbox" id="a11yContrast" onchange="khA11y.contrast(this.checked)"></label>
    <button type="button" class="btn btn-ghost btn-sm" onclick="khA11y.reset()"><i class="fa-solid fa-rotate-left"></i> رجّع الإعدادات</button>
</div>
<div class="talk-big" id="talkCardBig" hidden role="dialog" aria-label="بطاقة التواصل">
    <div class="talk-wrap">
        <div class="talk-top"><strong>بطاقة التواصل</strong><button type="button" class="drawer-close" aria-label="إغلاق" onclick="khA11y.talk(false)"><i class="fa-solid fa-xmark"></i></button></div>
        <p class="muted">اضغط الجملة وورّها للمتطوع.</p>
        <?php echo talk_cards(); ?>
        <div class="talk-phrase" id="talkPhrase" hidden onclick="this.hidden=true"></div>
    </div>
</div>

<main class="site-main" id="main" tabindex="-1">
<?php echo flash(); ?>
