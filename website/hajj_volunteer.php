<?php
// متطوع الحج: العربات والحجاج اللي معه + التفقّد اليومي
require_once 'includes/db_connect.php';
require_once 'includes/functions.php';
$me = require_role('hajj_volunteer');
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    csrf_check();
    [$ok, $msg] = ($_POST['action'] ?? '') === 'check' ? hajj_check($me, (int)$_POST['hc_id'], $_POST['status'] ?? '', $_POST['note'] ?? null) : [false, 'إجراء غير صحيح.'];
    flash($msg, $ok ? 'success' : 'error');
    redirect('hajj_volunteer.php');
}
$d = hajj_volunteer_dashboard($me);
$checkLabel = ['good' => 'سليمة', 'damaged' => 'فيها عطل', 'lost' => 'مفقودة'];
$page_title = 'عرباتي';
require_once 'includes/header.php';
?>
<div class="ops-head"><div>
    <h1 class="section-title"><i class="fa-solid fa-id-card"></i> أهلًا <?php echo e(explode(' ', $me['full_name'])[0]); ?></h1>
    <p class="muted">متطوع حج مع حملة <strong><?php echo e($d['campaign']['campaign_name'] ?? ''); ?></strong> · التصريح <span dir="ltr"><?php echo e($d['permit_no']); ?></span></p>
</div></div>
<?php if ($d['campaign']): ?><p class="muted">مشرف الحملة: <?php echo e($d['campaign']['contact']); ?> · <a dir="ltr" href="tel:<?php echo e(preg_replace('/\s/', '', $d['campaign']['phone'])); ?>"><?php echo e($d['campaign']['phone']); ?></a></p><?php endif; ?>
<?php if ($d['unchecked_today']) echo show_alert('باقي ' . $d['unchecked_today'] . ' عربة ما تفقّدتها اليوم. التفقّد اليومي إجباري.', 'warning'); ?>

<h2 class="section-title small"><i class="fa-solid fa-wheelchair"></i> العربات اللي معك (<?php echo count($d['carts']); ?>)</h2>
<?php if (!$d['carts']): ?><div class="form-card empty-state"><i class="fa-solid fa-wheelchair"></i><p>ما فيه عربات معك حاليًا. الحملة تربطك بالعربة والحاج.</p></div><?php endif; ?>
<div class="hajj-grid">
<?php foreach ($d['carts'] as $c): ?>
    <div class="form-card hajj-cart <?php echo $c['needs_replacement'] ? 'issue' : ''; ?>">
        <div class="offer-top"><strong>العربة #<?php echo $c['cart_id']; ?></strong>
            <span class="pill <?php echo $c['checked_today'] ? ($c['last_check_status'] === 'good' ? 'ok' : 'bad') : 'warn'; ?>"><?php echo $c['checked_today'] ? e($checkLabel[$c['last_check_status']]) . ' اليوم' : 'ما تفقّدت اليوم'; ?></span></div>
        <div class="summary-row"><span>الحاج</span><strong><?php echo e($c['pilgrim_name'] ?: '—'); ?></strong></div>
        <?php if ($c['camp_no']): ?><div class="summary-row"><span>المخيم</span><strong><?php echo e($c['camp_no']); ?></strong></div><?php endif; ?>
        <?php if ($c['pilgrim_phone']): ?><div class="summary-row"><span>جواله</span><strong dir="ltr"><a href="tel:<?php echo e($c['pilgrim_phone']); ?>"><?php echo e($c['pilgrim_phone']); ?></a></strong></div><?php endif; ?>
        <?php echo hajj_pilgrim_rows($c); ?>
        <?php if ($c['pilgrim_note']): ?><div class="summary-row access-row"><span>ملاحظة</span><strong><?php echo e($c['pilgrim_note']); ?></strong></div><?php endif; ?>
        <div class="summary-row"><span>نقطة الإرجاع</span><strong><?php echo e($c['zone_name']); ?> · <?php echo e($c['return_date']); ?></strong></div>
        <div class="check-row">
            <?php foreach (['good' => ['check', 'سليمة'], 'damaged' => ['screwdriver-wrench', 'فيها عطل'], 'lost' => ['circle-question', 'مفقودة']] as $st => [$ic, $lb]): ?>
                <form method="POST"><?php echo csrf_field(); ?><input type="hidden" name="action" value="check"><input type="hidden" name="hc_id" value="<?php echo $c['hc_id']; ?>"><input type="hidden" name="status" value="<?php echo $st; ?>">
                    <button class="btn btn-sm <?php echo $st === 'good' ? 'btn-primary' : 'btn-outline'; ?>"><i class="fa-solid fa-<?php echo $ic; ?>"></i> <?php echo $lb; ?></button></form>
            <?php endforeach; ?>
        </div>
    </div>
<?php endforeach; ?>
</div>
<?php require_once 'includes/footer.php'; ?>
