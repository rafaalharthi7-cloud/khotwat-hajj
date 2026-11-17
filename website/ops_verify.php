<?php
require_once 'includes/db_connect.php';
require_once 'includes/functions.php';
$me = require_staff('verify');

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    csrf_check();
    [$ok, $msg] = staff_review_verification($me, (int)$_POST['user_id'], ($_POST['decision'] ?? '') === 'approve', $_POST['note'] ?? null);
    flash($msg, $ok ? 'success' : 'error');
    redirect('ops_verify.php');
}
$pending = list_verifications('pending');
$done = array_filter(list_verifications('all'), function ($v) { return $v['verify_status'] !== 'pending'; });
$page_title = 'إثباتات الحجاج';
require_once 'includes/header.php';
?>
<div class="ops-head"><div><h1>إثباتات الحجاج</h1><span class="muted">تأكد أن الحاج من كبار السن (<?php echo VERIFY_MIN_AGE; ?> سنة فأكثر) أو من ذوي الإعاقة قبل اعتماده. الصور سرية ولا تظهر إلا للفريق.</span></div></div>

<h2 class="section-title small"><i class="fa-solid fa-hourglass-half"></i> بانتظار المراجعة (<?php echo count($pending); ?>)</h2>
<?php if (!$pending): ?><div class="form-card empty-state slim"><p>ما فيه إثباتات جديدة.</p></div><?php endif; ?>
<div class="card-grid">
<?php foreach ($pending as $v): $src = 'verify_doc.php?u=' . (int)$v['user_id']; ?>
    <div class="form-card person-card">
        <div class="person-row"><div><strong><?php echo e($v['full_name']); ?></strong><small class="muted"><?php echo e($v['type_label']); ?></small></div></div>
        <a href="<?php echo $src; ?>" target="_blank" rel="noopener" class="verify-doc">
            <?php if ($v['doc_ext'] === 'pdf'): ?><span class="btn btn-outline btn-block"><i class="fa-solid fa-file-pdf"></i> فتح ملف PDF</span>
            <?php else: ?><img src="<?php echo $src; ?>" alt="صورة الإثبات" loading="lazy" style="width:100%;max-height:260px;object-fit:contain;border-radius:10px;background:#f3f4f6"><?php endif; ?>
        </a>
        <div class="contact-grid">
            <div><span>سنة الميلاد</span><strong><?php echo $v['birth_year'] ? e($v['birth_year']) . ' (العمر ' . (int)$v['age'] . ')' : '—'; ?></strong></div>
            <div><span>الجنسية</span><strong><?php echo e($v['nationality'] ?: '—'); ?></strong></div>
            <div><span>الحالة الصحية</span><strong><?php echo e(condition_text($v) ?: '—'); ?></strong></div>
            <div><span>الجوال</span><strong dir="ltr"><?php echo e($v['full_phone']); ?></strong></div>
        </div>
        <form method="POST"><?php echo csrf_field(); ?><input type="hidden" name="user_id" value="<?php echo (int)$v['user_id']; ?>">
            <div class="form-group"><input type="text" name="note" class="form-control" maxlength="255" placeholder="سبب الرفض (لو رفضت)"></div>
            <div class="btn-row">
                <button name="decision" value="approve" class="btn btn-primary"><i class="fa-solid fa-check"></i> اعتماد</button>
                <button name="decision" value="reject" class="btn btn-outline text-red">رفض</button>
            </div>
        </form>
    </div>
<?php endforeach; ?>
</div>

<h2 class="section-title small"><i class="fa-solid fa-list-check"></i> تمت مراجعتها</h2>
<div class="table-wrap"><table class="data-table stack">
    <thead><tr><th>الحاج</th><th>النوع</th><th>الحالة</th><th>راجعها</th><th></th></tr></thead>
    <tbody>
    <?php if (!$done): ?><tr><td colspan="5" class="muted center">لا يوجد</td></tr><?php endif; ?>
    <?php foreach ($done as $v): ?>
        <tr><td><?php echo e($v['full_name']); ?></td><td><?php echo e($v['type_label']); ?></td>
            <td><?php echo $v['verify_status'] === 'approved' ? '<span class="text-green"><i class="fa-solid fa-circle-check"></i> موثّق</span>' : '<span class="text-red">مرفوض</span>' . ($v['verify_note'] ? '<br><small class="muted">' . e($v['verify_note']) . '</small>' : ''); ?></td>
            <td><?php echo e($v['verified_by_name'] ?: '—'); ?><br><small class="muted"><?php echo $v['verified_at'] ? fmt_time($v['verified_at']) : ''; ?></small></td>
            <td><a href="verify_doc.php?u=<?php echo (int)$v['user_id']; ?>" target="_blank" rel="noopener" class="btn btn-ghost btn-sm">عرض</a>
                <form method="POST" style="display:inline"><?php echo csrf_field(); ?><input type="hidden" name="user_id" value="<?php echo (int)$v['user_id']; ?>">
                <?php if ($v['verify_status'] === 'approved'): ?><input type="hidden" name="note" value="أُلغي التوثيق"><button name="decision" value="reject" class="btn btn-ghost btn-sm text-red">إلغاء التوثيق</button>
                <?php else: ?><button name="decision" value="approve" class="btn btn-ghost btn-sm">اعتماد</button><?php endif; ?></form></td></tr>
    <?php endforeach; ?>
    </tbody></table></div>
<?php require_once 'includes/footer.php'; ?>
