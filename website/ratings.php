<?php
require_once 'includes/db_connect.php';
require_once 'includes/functions.php';
$sum = rating_summary();
$list = recent_ratings(30);
$page_title = 'التقييمات';
require_once 'includes/header.php';
?>
<h2 class="section-title"><i class="fa-solid fa-star"></i> تقييمات الحجاج</h2>
<div class="form-card rating-summary">
    <strong><?php echo $sum['avg'] ?? '—'; ?></strong>
    <div><?php echo render_stars($sum['avg'] ?? 0); ?><span class="muted"><?php echo $sum['count']; ?> تقييم</span></div>
    <p class="muted">التقييم متاح للحاج بعد إرجاع العربة، من صفحة التذكرة.</p>
</div>
<div class="card-grid">
<?php if (!$list): ?><div class="form-card empty-state slim"><p>ما فيه تقييمات بعد.</p></div><?php endif; ?>
<?php foreach ($list as $r): ?>
    <div class="form-card">
        <div class="offer-top"><strong><?php echo e(explode(' ', $r['full_name'])[0]); ?></strong><?php echo render_stars($r['stars']); ?></div>
        <?php if ($r['comment']): ?><p><?php echo e($r['comment']); ?></p><?php endif; ?>
        <small class="muted"><?php echo fmt_time($r['created_at']); ?></small>
    </div>
<?php endforeach; ?>
</div>
<?php require_once 'includes/footer.php'; ?>
