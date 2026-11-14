<?php
// فريق خطوة حاج: موسم الحج — الحملات، طلبات العربات، التسليم والإرجاع، الاستبدال، والبحث برقم العربة
require_once 'includes/db_connect.php';
require_once 'includes/functions.php';
$me = require_staff('fleet');
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    csrf_check();
    $a = $_POST['action'] ?? '';
    if ($a === 'season')          [$ok, $msg] = set_hajj_season($me, trim($_POST['start'] ?? ''), trim($_POST['end'] ?? ''));
    elseif ($a === 'campaign')    [$ok, $msg] = admin_set_campaign_status($me, (int)$_POST['campaign_id'], $_POST['status'] ?? '');
    elseif ($a === 'approve')     [$ok, $msg] = hajj_request_decide($me, (int)$_POST['request_id'], true);
    elseif ($a === 'reject')      [$ok, $msg] = hajj_request_decide($me, (int)$_POST['request_id'], false);
    elseif ($a === 'handover')    [$ok, $msg] = hajj_handover($me, (int)$_POST['request_id']);
    elseif ($a === 'return_all')  [$ok, $msg] = hajj_return_request($me, (int)$_POST['request_id']);
    elseif ($a === 'return_one')  [$ok, $msg] = hajj_return($me, (int)$_POST['hc_id'], $_POST['condition'] ?? 'good');
    elseif ($a === 'replace')     [$ok, $msg] = hajj_replace($me, (int)$_POST['hc_id']);
    else { $ok = false; $msg = 'إجراء غير صحيح.'; }
    flash($msg, $ok ? 'success' : 'error');
    redirect('ops_hajj.php');
}
$d = ops_hajj_dashboard();
$found = isset($_GET['cart']) && $_GET['cart'] !== '' ? hajj_find_cart((int)$_GET['cart']) : null;
$isAdmin = $me['role'] === 'admin';
$cStatus = ['pending' => 'بانتظار الاعتماد', 'approved' => 'معتمدة', 'rejected' => 'مرفوضة', 'suspended' => 'موقوفة'];
$rStatus = ['pending' => 'بانتظار الاعتماد', 'approved' => 'معتمد، بانتظار الاستلام', 'handed' => 'العربات مع الحملة'];
$page_title = 'موسم الحج';
require_once 'includes/header.php';
?>
<div class="ops-head"><div>
    <h1 class="section-title"><i class="fa-solid fa-kaaba"></i> موسم الحج</h1>
    <p class="muted">في موسم الحج الخدمة لحملات الحج فقط: عربات عهدة من نقطة الحج، كل عربة مع حاج معيّن، وتفقّد يومي إجباري.</p>
</div></div>

<section class="ops-section ops-two">
    <div class="form-card">
        <h2 class="section-title small"><i class="fa-solid fa-calendar-days"></i> أيام الموسم</h2>
        <p class="muted"><?php echo $d['season']['start'] ? 'من ' . e($d['season']['start']) . ' إلى ' . e($d['season']['end']) . ($d['season']['active'] ? ' · <strong>شغّال الحين: الحجز الفردي متوقف</strong>' : '') : 'ما تحدد موسم. الحجز الفردي متاح.'; ?></p>
        <?php if ($isAdmin): ?>
        <form method="POST" class="grid-2"><?php echo csrf_field(); ?><input type="hidden" name="action" value="season">
            <input type="date" name="start" class="form-control" value="<?php echo e($d['season']['start'] ?? ''); ?>">
            <input type="date" name="end" class="form-control" value="<?php echo e($d['season']['end'] ?? ''); ?>">
            <button class="btn btn-primary">حفظ</button>
            <small class="muted">اتركهم فاضيين واحفظ عشان تلغي الموسم.</small>
        </form>
        <?php endif; ?>
    </div>
    <div class="form-card">
        <h2 class="section-title small"><i class="fa-solid fa-magnifying-glass"></i> مع مين هذي العربة؟</h2>
        <form method="GET" class="inline-form"><input type="number" name="cart" min="1" class="form-control" placeholder="رقم العربة" value="<?php echo e($_GET['cart'] ?? ''); ?>"><button class="btn btn-outline">بحث</button></form>
        <?php if (isset($_GET['cart']) && $_GET['cart'] !== ''): ?>
            <?php if ($found): ?>
                <div class="summary-row"><span>الحملة</span><strong><?php echo e($found['campaign_name']); ?> <small dir="ltr"><?php echo e($found['campaign_phone']); ?></small></strong></div>
                <div class="summary-row"><span>الحاج</span><strong><?php echo e($found['pilgrim_name'] ?: 'ما انربطت بحاج'); ?><?php echo $found['camp_no'] ? ' · مخيم ' . e($found['camp_no']) : ''; ?></strong></div>
                <?php echo hajj_pilgrim_rows($found); ?>
                <?php if ($found['pilgrim_phone']): ?><div class="summary-row"><span>جوال الحاج</span><strong dir="ltr"><?php echo e($found['pilgrim_phone']); ?></strong></div><?php endif; ?>
                <div class="summary-row"><span>المتطوع</span><strong><?php echo e($found['volunteer_name'] ?: '—'); ?> <small dir="ltr"><?php echo e($found['volunteer_phone'] ?? ''); ?></small></strong></div>
                <div class="summary-row"><span>آخر تفقّد</span><strong><?php echo e($found['last_check_date'] ?: 'ما تفقّدت'); ?></strong></div>
            <?php else: ?><p class="muted">العربة مو في عهدة أي حملة.</p><?php endif; ?>
        <?php endif; ?>
    </div>
</section>

<section class="ops-section">
    <h2 class="section-title small"><i class="fa-solid fa-location-dot"></i> نقاط الحج</h2>
    <div class="table-wrap"><table class="data-table stack"><thead><tr><th>النقطة</th><th>العربات المتاحة</th><th>السعة</th></tr></thead><tbody>
        <?php foreach ($d['points'] as $p): ?><tr><td><?php echo e($p['zone_name']); ?></td><td><?php echo (int)$p['available']; ?></td><td><?php echo (int)$p['capacity']; ?></td></tr><?php endforeach; ?>
    </tbody></table></div>
    <p class="muted small-text">تعديل الأسماء والمواقع وإضافة عربات للنقطة: من «المناطق والعربات».</p>
</section>

<?php if ($d['issues']): ?>
<section class="ops-section">
    <h2 class="section-title small text-red"><i class="fa-solid fa-triangle-exclamation"></i> عربات تحتاج استبدال (<?php echo count($d['issues']); ?>)</h2>
    <div class="hajj-grid">
    <?php foreach ($d['issues'] as $c): ?>
        <div class="form-card hajj-cart issue">
            <div class="offer-top"><strong>العربة #<?php echo $c['cart_id']; ?></strong><span class="pill bad"><?php echo $c['last_check_status'] === 'lost' ? 'مفقودة' : 'فيها عطل'; ?></span></div>
            <div class="summary-row"><span>الحملة</span><strong><?php echo e($c['campaign_name']); ?> <small dir="ltr"><?php echo e($c['campaign_phone']); ?></small></strong></div>
            <div class="summary-row"><span>الحاج</span><strong><?php echo e($c['pilgrim_name'] ?: '—'); ?><?php echo $c['camp_no'] ? ' · مخيم ' . e($c['camp_no']) : ''; ?></strong></div>
            <form method="POST"><?php echo csrf_field(); ?><input type="hidden" name="action" value="replace"><input type="hidden" name="hc_id" value="<?php echo $c['hc_id']; ?>">
                <button class="btn btn-primary btn-block"><i class="fa-solid fa-right-left"></i> سلّمهم عربة بديلة</button></form>
        </div>
    <?php endforeach; ?>
    </div>
</section>
<?php endif; ?>

<section class="ops-section">
    <h2 class="section-title small"><i class="fa-solid fa-truck-ramp-box"></i> طلبات العربات</h2>
    <div class="table-wrap"><table class="data-table stack"><thead><tr><th>#</th><th>الحملة</th><th>العدد</th><th>النقطة</th><th>التاريخ</th><th>الحالة</th><th></th></tr></thead><tbody>
    <?php foreach ($d['requests'] as $r): ?>
        <tr><td><?php echo $r['request_id']; ?></td><td><?php echo e($r['campaign_name']); ?></td>
            <td><?php echo $r['status'] === 'handed' ? $r['active_carts'] . ' معهم' : $r['carts_count']; ?></td>
            <td><?php echo e($r['zone_name']); ?> <small class="muted">(متاح <?php echo $r['point_available']; ?>)</small></td>
            <td><?php echo e($r['pickup_date']); ?> ← <?php echo e($r['return_date']); ?></td>
            <td><?php echo e($rStatus[$r['status']] ?? $r['status']); ?></td>
            <td class="actions">
            <?php if ($r['status'] === 'pending'): ?>
                <form method="POST" style="display:inline"><?php echo csrf_field(); ?><input type="hidden" name="action" value="approve"><input type="hidden" name="request_id" value="<?php echo $r['request_id']; ?>"><button class="btn btn-primary btn-sm">اعتماد</button></form>
                <form method="POST" style="display:inline"><?php echo csrf_field(); ?><input type="hidden" name="action" value="reject"><input type="hidden" name="request_id" value="<?php echo $r['request_id']; ?>"><button class="btn btn-ghost btn-sm text-red">رفض</button></form>
            <?php elseif ($r['status'] === 'approved'): ?>
                <form method="POST" style="display:inline"><?php echo csrf_field(); ?><input type="hidden" name="action" value="handover"><input type="hidden" name="request_id" value="<?php echo $r['request_id']; ?>"><button class="btn btn-primary btn-sm"><i class="fa-solid fa-handshake"></i> تسليم العربات</button></form>
            <?php else: ?>
                <form method="POST" style="display:inline" onsubmit="return confirm('استلام كل عربات هذا الطلب في النقطة؟');"><?php echo csrf_field(); ?><input type="hidden" name="action" value="return_all"><input type="hidden" name="request_id" value="<?php echo $r['request_id']; ?>"><button class="btn btn-outline btn-sm">استلام كل العربات</button></form>
            <?php endif; ?></td></tr>
    <?php endforeach; ?>
    <?php if (!$d['requests']): ?><tr><td colspan="7" class="muted">ما فيه طلبات مفتوحة.</td></tr><?php endif; ?>
    </tbody></table></div>
</section>

<section class="ops-section">
    <h2 class="section-title small"><i class="fa-solid fa-people-group"></i> الحملات (العربات مع الحملات الحين: <?php echo $d['active_carts']; ?>)</h2>
    <div class="table-wrap"><table class="data-table stack"><thead><tr><th>الحملة</th><th>رقم الحملة</th><th>المشرف</th><th>العربات</th><th>ما تفقّدت اليوم</th><th>المتطوعين</th><th>الحالة</th></tr></thead><tbody>
    <?php foreach ($d['campaigns'] as $c): ?>
        <tr><td><?php echo e($c['campaign_name']); ?></td><td dir="ltr"><?php echo e($c['license_no']); ?></td><td><?php echo e($c['full_name']); ?> <small dir="ltr"><?php echo e($c['phone']); ?></small></td>
            <td><?php echo $c['carts']; ?></td><td class="<?php echo $c['unchecked'] ? 'text-red' : ''; ?>"><?php echo $c['unchecked']; ?></td><td><?php echo $c['volunteers']; ?></td>
            <td><?php echo e($cStatus[$c['status']] ?? $c['status']); ?>
            <?php if ($isAdmin): foreach ($c['status'] === 'approved' ? ['suspended' => 'إيقاف'] : ['approved' => 'اعتماد', 'rejected' => 'رفض'] as $st => $lb): if ($st === $c['status']) continue; ?>
                <form method="POST" style="display:inline"><?php echo csrf_field(); ?><input type="hidden" name="action" value="campaign"><input type="hidden" name="campaign_id" value="<?php echo $c['campaign_id']; ?>"><input type="hidden" name="status" value="<?php echo $st; ?>"><button class="btn btn-sm <?php echo $st === 'approved' ? 'btn-primary' : 'btn-ghost text-red'; ?>"><?php echo $lb; ?></button></form>
            <?php endforeach; endif; ?></td></tr>
    <?php endforeach; ?>
    <?php if (!$d['campaigns']): ?><tr><td colspan="7" class="muted">ما سجّلت أي حملة بعد. الحملات تسجّل من «حساب جديد ← حملة حج».</td></tr><?php endif; ?>
    </tbody></table></div>
</section>
<?php require_once 'includes/footer.php'; ?>
