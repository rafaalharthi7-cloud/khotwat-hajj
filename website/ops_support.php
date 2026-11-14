<?php
require_once 'includes/db_connect.php';
require_once 'includes/functions.php';
$me = require_staff('support');
$temp = '';
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    csrf_check();
    $a = $_POST['action'] ?? '';
    if ($a === 'reset') {
        [$ok, $msg] = support_reset_password($me, $_POST['email'] ?? '');
        if ($ok) { $temp = $msg; } else { flash($msg, 'error'); redirect('ops_support.php'); }
    } else {
        [$ok, $msg] = support_reply($me, (int)$_POST['support_id'], $_POST['reply'] ?? '', $a === 'close');
        flash($msg, $ok ? 'success' : 'error'); redirect('ops_support.php');
    }
}
$filter = in_array($_GET['s'] ?? '', ['new', 'answered', 'closed'], true) ? $_GET['s'] : null;
$list = list_support($filter);
$page_title = 'رسائل الدعم';
require_once 'includes/header.php';
?>
<div class="ops-head"><div><h1>رسائل الدعم</h1><span class="muted">ردّك يوصل للمستخدم كتنبيه في الموقع والتطبيق</span></div>
    <div class="btn-row">
        <a class="btn btn-sm <?php echo !$filter ? 'btn-primary' : 'btn-outline'; ?>" href="ops_support.php">الكل</a>
        <a class="btn btn-sm <?php echo $filter === 'new' ? 'btn-primary' : 'btn-outline'; ?>" href="?s=new">جديدة</a>
        <a class="btn btn-sm <?php echo $filter === 'answered' ? 'btn-primary' : 'btn-outline'; ?>" href="?s=answered">تم الرد</a>
        <a class="btn btn-sm <?php echo $filter === 'closed' ? 'btn-primary' : 'btn-outline'; ?>" href="?s=closed">مغلقة</a>
    </div>
</div>

<?php if ($temp) echo show_alert(e($temp), 'success'); ?>
<form method="POST" class="form-card inline-form">
    <?php echo csrf_field(); ?><input type="hidden" name="action" value="reset">
    <strong style="align-self:center"><i class="fa-solid fa-key"></i> كلمة مرور مؤقتة لحساب:</strong>
    <input type="email" name="email" class="form-control" placeholder="بريد صاحب الحساب" required>
    <button class="btn btn-outline" onclick="return confirm('تعيين كلمة مرور مؤقتة لهذا الحساب؟');">تعيين</button>
</form>

<?php if (!$list): ?><div class="form-card empty-state slim"><p>ما فيه رسائل.</p></div><?php endif; ?>
<?php foreach ($list as $m): ?>
    <div class="form-card ops-card <?php echo $m['status'] === 'new' ? 'overdue' : ''; ?>">
        <div class="ops-card-top"><div><strong><?php echo e($m['subject'] ?: 'رسالة'); ?></strong> <span class="muted">· <?php echo e($m['name']); ?> · <?php echo fmt_time($m['created_at']); ?></span></div><?php echo status_badge($m['status']); ?></div>
        <p style="white-space:pre-wrap;margin:8px 0"><?php echo e($m['message']); ?></p>
        <div class="contact-grid"><div><span>البريد</span><strong><?php echo $m['email'] ? '<a href="mailto:' . e($m['email']) . '">' . e($m['email']) . '</a>' : '—'; ?></strong></div><div><span>حساب مسجّل</span><strong><?php echo $m['user_id'] ? 'نعم (يوصله الرد كتنبيه)' : 'لا — ردّي بالبريد'; ?></strong></div></div>
        <?php if ($m['reply']): ?><div class="alert alert-success"><i class="fa-solid fa-reply"></i><span><?php echo e($m['reply']); ?> <small class="muted">— <?php echo e($m['replier'] ?: ''); ?> <?php echo fmt_time($m['replied_at']); ?></small></span></div><?php endif; ?>
        <?php if ($m['status'] !== 'closed'): ?>
        <form method="POST" class="resolve-form">
            <?php echo csrf_field(); ?><input type="hidden" name="support_id" value="<?php echo (int)$m['support_id']; ?>">
            <textarea name="reply" class="form-control" rows="2" maxlength="2000" placeholder="اكتب الرد…"></textarea>
            <div class="btn-row"><button name="action" value="reply" class="btn btn-primary btn-sm"><i class="fa-solid fa-paper-plane"></i> إرسال الرد</button>
                <button name="action" value="close" class="btn btn-outline btn-sm">إغلاق الرسالة</button>
                <?php if ($m['subject'] === 'استعادة كلمة المرور' && $m['email']): ?>
                    <button form="r<?php echo (int)$m['support_id']; ?>" class="btn btn-outline btn-sm"><i class="fa-solid fa-key"></i> تعيين كلمة مؤقتة</button>
                <?php endif; ?></div>
        </form>
        <?php if ($m['subject'] === 'استعادة كلمة المرور' && $m['email']): ?>
            <form method="POST" id="r<?php echo (int)$m['support_id']; ?>"><?php echo csrf_field(); ?><input type="hidden" name="action" value="reset"><input type="hidden" name="email" value="<?php echo e($m['email']); ?>"></form>
        <?php endif; ?>
        <?php endif; ?>
    </div>
<?php endforeach; ?>
<?php require_once 'includes/footer.php'; ?>
