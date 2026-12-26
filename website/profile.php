<?php
require_once 'includes/db_connect.php';
require_once 'includes/functions.php';
$me = require_role('pilgrim');
$open = open_booking_for_renter($me['user_id']);
$history = bookings_for_renter($me['user_id']);
$page_title = 'حجوزاتي';
require_once 'includes/header.php';
?>
<div class="kz-wrap">
    <div class="profile-head">
        <?php echo render_avatar($me['photo_url'], 64); ?>
        <div>
            <h2><?php echo e($me['full_name']); ?></h2>
            <span class="muted"><?php echo e($me['email']); ?> · <span dir="ltr"><?php echo e(full_phone($me)); ?></span></span>
        </div>
    </div>

    <?php if ($open): ?>
        <a class="open-booking-banner" href="ticket.php?id=<?php echo (int)$open['booking_id']; ?>">
            <i class="fa-solid fa-ticket"></i>
            <span><strong>حجزك الحالي — العربة #<?php echo (int)$open['cart_id']; ?> (<?php echo e($open['zone_name']); ?>)</strong>
            <small><?php echo e(translate_status($open['status'])); ?> · اضغط لعرض التذكرة</small></span>
            <i class="fa-solid fa-chevron-left"></i>
        </a>
        <div class="action-row<?php echo $open['status'] === 'pending_pickup' ? ' two' : ''; ?>" style="margin:-6px 0 16px">
            <a class="btn btn-primary" href="ticket.php?id=<?php echo (int)$open['booking_id']; ?>#scan"><i class="fa-solid fa-qrcode"></i> <?php echo $open['status'] === 'pending_pickup' ? 'استلام العربة' : 'تسليم العربة'; ?></a>
            <?php if ($open['status'] === 'pending_pickup'): ?><a class="btn btn-outline text-red" href="ticket.php?id=<?php echo (int)$open['booking_id']; ?>#cancel"><i class="fa-solid fa-xmark"></i> إلغاء الحجز</a><?php endif; ?>
        </div>
    <?php else: ?>
        <a href="carts.php" class="btn btn-primary btn-block btn-lg"><i class="fa-solid fa-wheelchair"></i> احجز عربة</a>
    <?php endif; ?>

    <h3 class="section-title small">سجل الحجوزات</h3>
    <?php if (!$history): ?>
        <div class="form-card empty-state"><i class="fa-regular fa-folder-open"></i><p>ما عندك حجوزات سابقة.</p></div>
    <?php endif; ?>
    <?php foreach ($history as $b): ?>
        <a class="list-item" href="ticket.php?id=<?php echo (int)$b['booking_id']; ?>">
            <span class="li-icon"><i class="fa-solid fa-wheelchair"></i></span>
            <span class="li-main"><strong>العربة #<?php echo (int)$b['cart_id']; ?> — <?php echo e($b['zone_name']); ?></strong>
                <small><?php echo fmt_time($b['created_at']); ?><?php echo $b['driver_name'] ? ' · مع ' . e($b['driver_name']) : ''; ?></small></span>
            <?php echo status_badge($b['status']); ?>
        </a>
    <?php endforeach; ?>

    <div class="form-card info-grid">
        <div><span>الجنسية</span><strong><?php echo e($me['nationality'] ?: '—'); ?></strong></div>
        <?php if ($me['role'] === 'pilgrim'): ?><div><span>العمر</span><strong><?php echo user_age($me['birth_date'] ?? null) !== null ? user_age($me['birth_date']) . ' سنة' : '<a href="account.php">أضف تاريخ ميلادك</a>'; ?></strong></div><?php endif; ?>
        <div><span>فصيلة الدم</span><strong dir="ltr"><?php echo e($me['blood_type'] ?: '—'); ?></strong></div>
        <div><span>حالة صحية</span><strong><?php echo $me['has_condition'] ? e(condition_text($me) ?: 'نعم') : 'لا'; ?></strong></div>
    </div>
</div>
<?php require_once 'includes/footer.php'; ?>
