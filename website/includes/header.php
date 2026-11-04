<!DOCTYPE html>
<html lang="<?php echo current_lang(); ?>" dir="<?php echo current_lang() === 'en' ? 'ltr' : 'rtl'; ?>">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>خطوة حاج | حجز أقرب عربة نقل متاحة في مكة</title>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Reem+Kufi:wght@400..700&family=IBM+Plex+Sans+Arabic:wght@400;500;600;700&display=swap" rel="stylesheet">
<link rel="stylesheet" href="assets/css/style.css">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
</head>
<body>

<header class="site-header">
    <div class="header-inner">
        <a href="index.php" class="logo"><img src="assets/images/logo.png" alt="خطوة حاج" class="logo-img"> خطوة حاج</a>
        <nav class="main-nav">
            <a href="index.php"><i class="fa-solid fa-house"></i> <?php echo t('nav_home'); ?></a>
            <a href="carts.php"><i class="fa-solid fa-location-dot"></i> <?php echo t('nav_carts'); ?></a>
            <?php if (is_logged_in()): ?>
                <a href="profile.php"><i class="fa-solid fa-clipboard-list"></i> <?php echo t('nav_cart'); ?></a>
            <?php endif; ?>
            <a href="map.php"><i class="fa-solid fa-map-location-dot"></i> <?php echo t('nav_map'); ?></a>
            <a href="about.php"><i class="fa-solid fa-users"></i> <?php echo t('nav_about'); ?></a>
            <a href="ratings.php"><i class="fa-solid fa-star"></i> <?php echo t('nav_ratings'); ?></a>
            <a href="contact.php"><i class="fa-solid fa-headset"></i> <?php echo t('nav_support'); ?></a>
            <?php if (is_logged_in() && is_admin()): ?>
                <a href="admin_zones.php"><i class="fa-solid fa-sliders"></i> إدارة المناطق</a>
            <?php endif; ?>
            <?php if (is_logged_in() && ($_SESSION['role'] ?? '') === 'driver'): ?>
                <a href="driver_requests.php"><i class="fa-solid fa-bell"></i> <?php echo t('nav_driver_requests'); ?></a>
            <?php endif; ?>
        </nav>
        <div class="header-actions">
            <a href="?<?php echo e(http_build_query(array_merge($_GET, ['lang' => current_lang() === 'ar' ? 'en' : 'ar']))); ?>" class="btn btn-outline" style="padding:6px 12px;font-size:.8rem;">
                <i class="fa-solid fa-globe"></i> <?php echo current_lang() === 'ar' ? 'English' : 'العربي'; ?>
            </a>
            <?php if (is_logged_in()): ?>
                <a href="profile.php" class="welcome-text">
                    <?php echo render_avatar($_SESSION['photo_url'] ?? null, 28); ?>
                    <?php echo htmlspecialchars($_SESSION['username']); ?>
                </a>
                <a href="logout.php" class="btn btn-outline"><?php echo t('btn_logout'); ?></a>
            <?php else: ?>
                <a href="login.php" class="btn btn-outline"><i class="fa-solid fa-right-to-bracket"></i> <?php echo t('btn_login'); ?></a>
                <a href="register.php" class="btn btn-primary"><i class="fa-solid fa-user-plus"></i> <?php echo t('btn_register'); ?></a>
            <?php endif; ?>
        </div>
    </div>
</header>

<main class="site-main">
