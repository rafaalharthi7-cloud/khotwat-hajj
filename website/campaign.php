<?php
// لوحة حملة الحج: طلب عربات، ربط كل عربة بحاج ومتطوع، التفقّد اليومي (إجباري)، اعتماد المتطوعين
require_once 'includes/db_connect.php';
require_once 'includes/functions.php';
$me = require_role('campaign');

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    csrf_check();
    $a = $_POST['action'] ?? '';
    if ($a === 'request')         [$ok, $msg] = hajj_request_create($me, $_POST);
    elseif ($a === 'cancel')      [$ok, $msg] = hajj_request_cancel($me, (int)$_POST['request_id']);
    elseif ($a === 'assign')      [$ok, $msg] = hajj_assign($me, (int)$_POST['hc_id'], $_POST);
    elseif ($a === 'check')       [$ok, $msg] = hajj_check($me, (int)$_POST['hc_id'], $_POST['status'] ?? '', $_POST['note'] ?? null);
    elseif ($a === 'check_all')   [$ok, $msg] = hajj_check_all_good($me);
    elseif ($a === 'vol_approve') [$ok, $msg] = campaign_set_volunteer($me, (int)$_POST['volunteer_id'], 'approved');
    elseif ($a === 'vol_reject')  [$ok, $msg] = campaign_set_volunteer($me, (int)$_POST['volunteer_id'], 'rejected');
    elseif ($a === 'vol_add')     [$ok, $msg] = campaign_add_volunteer($me, $_POST);
    else { $ok = false; $msg = 'إجراء غير صحيح.'; }
    flash($msg, $ok ? 'success' : 'error');
    redirect('campaign.php' . ($a === 'assign' || $a === 'check' ? '#carts' : ($a === 'vol_add' ? '#vols' : '')));
}
$d = campaign_dashboard($me);
$season = $d['season'];
$approvedVols = array_values(array_filter($d['volunteers'], function ($v) { return $v['status'] === 'approved'; }));
$reqLabel = ['pending' => 'بانتظار الاعتماد', 'approved' => 'معتمد، استلموا من النقطة', 'handed' => 'العربات معكم', 'returned' => 'تم الإرجاع', 'rejected' => 'مرفوض', 'cancelled' => 'ملغي'];
$checkLabel = ['good' => 'سليمة', 'damaged' => 'فيها عطل', 'lost' => 'مفقودة'];
$page_title = 'لوحة الحملة';
require_once 'includes/header.php';
?>
<div class="ops-head">
    <div><h1 class="section-title"><i class="fa-solid fa-people-group"></i> <?php echo e($d['campaign']['campaign_name']); ?></h1>
        <p class="muted">رقم حملتكم: <strong dir="ltr"><?php echo e($d['campaign']['license_no']); ?></strong> · أعطوه لمتطوعيكم عشان يسجّلون معكم</p></div>
</div>

<?php if ($season['start']): ?>
    <?php echo show_alert('موسم الحج: من ' . $season['start'] . ' إلى ' . $season['end'] . ($season['active'] ? ' (الموسم شغّال الحين).' : '.'), 'info'); ?>
<?php endif; ?>

<?php if ($d['carts'] && $d['unchecked_today']): ?>
    <div class="alert alert-warning"><i class="fa-solid fa-clipboard-check"></i>
        <span>التفقّد اليومي إجباري: باقي <strong><?php echo $d['unchecked_today']; ?></strong> عربة ما تفقّدتوها اليوم.</span>
        <form method="POST" style="display:inline"><?php echo csrf_field(); ?><input type="hidden" name="action" value="check_all">
            <button class="btn btn-primary btn-sm" onclick="return confirm('تأكيد: كل العربات اللي ما تفقّدتوها سليمة اليوم؟');"><i class="fa-solid fa-check-double"></i> كلها سليمة اليوم</button></form>
    </div>
<?php endif; ?>

<section class="ops-section" id="carts">
    <h2 class="section-title small"><i class="fa-solid fa-wheelchair"></i> العربات اللي معكم (<?php echo count($d['carts']); ?>)</h2>
    <?php if (!$d['carts']): ?><div class="form-card empty-state"><i class="fa-solid fa-wheelchair"></i><p>ما عندكم عربات حاليًا. اطلبوا عربات من تحت، وبعد الاعتماد استلموها من النقطة.</p></div><?php endif; ?>
    <div class="hajj-grid">
    <?php foreach ($d['carts'] as $c): ?>
        <div class="form-card hajj-cart <?php echo $c['needs_replacement'] ? 'issue' : ''; ?>">
            <div class="offer-top"><strong>العربة #<?php echo $c['cart_id']; ?></strong>
                <span class="pill <?php echo $c['checked_today'] ? ($c['last_check_status'] === 'good' ? 'ok' : 'bad') : 'warn'; ?>"><?php echo $c['checked_today'] ? e($checkLabel[$c['last_check_status']]) . ' اليوم' : 'ما تفقّدت اليوم'; ?></span></div>
            <div class="summary-row"><span>الحاج</span><strong><?php echo $c['pilgrim_name'] ? e($c['pilgrim_name']) : '<span class="text-red">ما انربطت بحاج</span>'; ?></strong></div>
            <?php if ($c['camp_no']): ?><div class="summary-row"><span>المخيم</span><strong><?php echo e($c['camp_no']); ?></strong></div><?php endif; ?>
            <?php if ($c['pilgrim_phone']): ?><div class="summary-row"><span>جواله</span><strong dir="ltr"><?php echo e($c['pilgrim_phone']); ?></strong></div><?php endif; ?>
            <?php $info = array_filter([$c['pilgrim_nationality'], $c['pilgrim_gender'] ? ($c['pilgrim_gender'] === 'male' ? 'ذكر' : 'أنثى') : null, $c['pilgrim_age'] ? $c['pilgrim_age'] . ' سنة' : null]);
                  if ($info): ?><div class="summary-row"><span>بياناته</span><strong><?php echo e(implode(' · ', $info)); ?></strong></div><?php endif; ?>
            <?php if ($c['pilgrim_condition']): ?><div class="summary-row"><span>الحالة الصحية</span><strong class="text-red"><?php echo e($c['pilgrim_condition']); ?></strong></div><?php endif; ?>
            <?php if ($c['pilgrim_access_text']): ?><div class="summary-row"><span>التواصل</span><strong><?php echo e($c['pilgrim_access_text']); ?></strong></div><?php endif; ?>
            <div class="summary-row"><span>المتطوع</span><strong><?php echo e($c['volunteer_name'] ?: '—'); ?></strong></div>
            <?php if ($c['needs_replacement']): ?><p class="text-red small-text"><i class="fa-solid fa-triangle-exclamation"></i> بلّغتوا: <?php echo e($checkLabel[$c['last_check_status']]); ?>. فريق خطوة حاج بيجيب عربة بدالها.</p><?php endif; ?>
            <div class="check-row">
                <?php foreach (['good' => ['check', 'سليمة'], 'damaged' => ['screwdriver-wrench', 'فيها عطل'], 'lost' => ['circle-question', 'مفقودة']] as $st => [$ic, $lb]): ?>
                    <form method="POST"><?php echo csrf_field(); ?><input type="hidden" name="action" value="check"><input type="hidden" name="hc_id" value="<?php echo $c['hc_id']; ?>"><input type="hidden" name="status" value="<?php echo $st; ?>">
                        <button class="btn btn-sm <?php echo $st === 'good' ? 'btn-primary' : 'btn-outline'; ?>"><i class="fa-solid fa-<?php echo $ic; ?>"></i> <?php echo $lb; ?></button></form>
                <?php endforeach; ?>
            </div>
            <details><summary>ربط بحاج ومتطوع</summary>
                <form method="POST" class="assign-form"><?php echo csrf_field(); ?><input type="hidden" name="action" value="assign"><input type="hidden" name="hc_id" value="<?php echo $c['hc_id']; ?>">
                    <input name="pilgrim_name" class="form-control" placeholder="اسم الحاج *" value="<?php echo e($c['pilgrim_name']); ?>" required>
                    <div class="grid-2"><input name="pilgrim_phone" class="form-control" placeholder="جوال الحاج" dir="ltr" value="<?php echo e($c['pilgrim_phone']); ?>">
                        <input name="camp_no" class="form-control" placeholder="رقم المخيم" value="<?php echo e($c['camp_no']); ?>"></div>
                    <div class="grid-2">
                        <select name="pilgrim_nationality" class="form-control"><option value="">الجنسية</option>
                            <?php foreach (nationality_list() as $n): ?><option <?php echo $c['pilgrim_nationality'] === $n ? 'selected' : ''; ?>><?php echo e($n); ?></option><?php endforeach; ?></select>
                        <select name="pilgrim_gender" class="form-control"><option value="">الجنس</option>
                            <option value="male" <?php echo $c['pilgrim_gender'] === 'male' ? 'selected' : ''; ?>>ذكر</option><option value="female" <?php echo $c['pilgrim_gender'] === 'female' ? 'selected' : ''; ?>>أنثى</option></select>
                    </div>
                    <div class="grid-2">
                        <input type="number" name="pilgrim_age" min="1" max="120" class="form-control" placeholder="العمر (تقريبًا)" value="<?php echo e($c['pilgrim_age']); ?>">
                        <select name="pilgrim_condition" class="form-control"><option value="">الحالة الصحية: لا يوجد</option>
                            <?php foreach (condition_types() as $ct): ?><option <?php echo $c['pilgrim_condition'] === $ct ? 'selected' : ''; ?>><?php echo e($ct); ?></option><?php endforeach; ?></select>
                    </div>
                    <div class="access-pick">
                        <?php foreach (access_needs_list() as $k => $l): ?><label class="chip-check"><input type="checkbox" name="pilgrim_access[]" value="<?php echo $k; ?>" <?php echo in_array($k, $c['pilgrim_access'], true) ? 'checked' : ''; ?>> <?php echo e($l); ?></label><?php endforeach; ?>
                    </div>
                    <input name="pilgrim_note" class="form-control" placeholder="ملاحظة إضافية (اختياري)" value="<?php echo e($c['pilgrim_note']); ?>">
                    <select name="volunteer_id" class="form-control"><option value="">المتطوع (اختياري)</option>
                        <?php foreach ($approvedVols as $v): ?><option value="<?php echo $v['volunteer_id']; ?>" <?php echo $c['volunteer_id'] === $v['volunteer_id'] ? 'selected' : ''; ?>><?php echo e($v['full_name']) . ($v['first_aid'] ? ' (إسعافات أولية)' : ''); ?></option><?php endforeach; ?>
                    </select>
                    <button class="btn btn-primary btn-block">حفظ</button>
                </form>
            </details>
        </div>
    <?php endforeach; ?>
    </div>
</section>

<section class="ops-section ops-two">
    <div class="form-card">
        <h2 class="section-title small"><i class="fa-solid fa-cart-plus"></i> طلب عربات</h2>
        <form method="POST"><?php echo csrf_field(); ?><input type="hidden" name="action" value="request">
            <div class="form-group"><label>نقطة الاستلام والإرجاع</label>
                <select name="zone_id" class="form-control" required>
                    <?php foreach ($d['points'] as $p): ?><option value="<?php echo $p['zone_id']; ?>"><?php echo e($p['zone_name']); ?> (متاح <?php echo $p['available']; ?>)</option><?php endforeach; ?>
                </select></div>
            <div class="grid-2">
                <div class="form-group"><label>عدد العربات</label><input type="number" name="carts_count" min="1" max="<?php echo HAJJ_MAX_CARTS; ?>" class="form-control" required></div>
                <div class="form-group"><label>ملاحظة (اختياري)</label><input name="note" class="form-control" maxlength="255"></div>
            </div>
            <div class="grid-2">
                <div class="form-group"><label>تاريخ الاستلام</label><input type="date" name="pickup_date" class="form-control" value="<?php echo e($season['start'] ?: date('Y-m-d')); ?>" required></div>
                <div class="form-group"><label>تاريخ الإرجاع</label><input type="date" name="return_date" class="form-control" value="<?php echo e($season['end'] ?: date('Y-m-d', strtotime('+5 days'))); ?>" required></div>
            </div>
            <button class="btn btn-primary btn-block"><i class="fa-solid fa-paper-plane"></i> إرسال الطلب</button>
        </form>
    </div>
    <div class="form-card">
        <h2 class="section-title small"><i class="fa-solid fa-list"></i> طلباتكم</h2>
        <?php if (!$d['requests']): ?><p class="muted">ما فيه طلبات بعد.</p><?php endif; ?>
        <?php foreach ($d['requests'] as $r): ?>
            <div class="summary-row"><span>#<?php echo $r['request_id']; ?> · <?php echo $r['carts_count']; ?> عربة · <?php echo e($r['zone_name']); ?><br><small class="muted"><?php echo e($r['pickup_date']); ?> ← <?php echo e($r['return_date']); ?></small></span>
                <strong><?php echo e($reqLabel[$r['status']] ?? $r['status']); ?>
                <?php if (in_array($r['status'], ['pending', 'approved'], true)): ?>
                    <form method="POST" style="display:inline"><?php echo csrf_field(); ?><input type="hidden" name="action" value="cancel"><input type="hidden" name="request_id" value="<?php echo $r['request_id']; ?>"><button class="btn btn-ghost btn-sm text-red">إلغاء</button></form>
                <?php endif; ?></strong></div>
        <?php endforeach; ?>
    </div>
</section>

<section class="ops-section" id="vols">
    <h2 class="section-title small"><i class="fa-solid fa-id-card"></i> متطوعو الحملة (<?php echo count($approvedVols); ?>)</h2>
    <p class="muted">أضيفوا متطوعيكم بأنفسكم من هنا، أو يسجّل المتطوع من «حساب جديد ← متطوع ← الحج مع حملة» برقم تصريحه ورقم حملتكم <strong dir="ltr"><?php echo e($d['campaign']['license_no']); ?></strong>، وأنتم تعتمدونه.</p>
    <details class="form-card"><summary><strong><i class="fa-solid fa-user-plus"></i> إضافة متطوع من الحملة</strong></summary>
        <form method="POST" class="assign-form"><?php echo csrf_field(); ?><input type="hidden" name="action" value="vol_add">
            <div class="grid-2"><input name="full_name" class="form-control" placeholder="اسم المتطوع *" required minlength="3">
                <input name="permit_no" class="form-control" placeholder="رقم التصريح *" dir="ltr" required></div>
            <div class="grid-2"><input type="email" name="email" class="form-control" placeholder="البريد (للدخول) *" dir="ltr" required>
                <div class="phone-row"><select name="country_code" class="form-control"><?php foreach (country_codes() as $cc => $lbl): ?><option value="<?php echo e($cc); ?>"><?php echo e($lbl); ?></option><?php endforeach; ?></select>
                <input name="phone" class="form-control" placeholder="الجوال *" inputmode="numeric" dir="ltr" required></div></div>
            <div class="grid-2"><select name="permit_type" class="form-control"><?php foreach (permit_types() as $k => $l): ?><option value="<?php echo $k; ?>"><?php echo e($l); ?></option><?php endforeach; ?></select>
                <input name="password" class="form-control" placeholder="كلمة مرور له (8 أحرف) *" minlength="8" required></div>
            <label class="terms-check"><input type="checkbox" name="first_aid" value="1"><span><i class="fa-solid fa-kit-medical"></i> عنده خبرة بالإسعافات الأولية</span></label>
            <button class="btn btn-primary btn-block"><i class="fa-solid fa-user-plus"></i> إضافة المتطوع (معتمد مباشرة)</button>
        </form>
    </details>
    <div class="table-wrap"><table class="data-table stack">
        <thead><tr><th>الاسم</th><th>الجوال</th><th>التصريح</th><th>إسعافات أولية</th><th>العربات</th><th>الحالة</th></tr></thead><tbody>
        <?php foreach ($d['volunteers'] as $v): ?>
            <tr><td><?php echo e($v['full_name']); ?><?php echo $v['from_outside'] ? ' <small class="muted">(من خارج الحملة)</small>' : ''; ?><?php echo $v['added_by_campaign'] ? ' <small class="muted">(أضفتوه أنتم · ' . e($v['email']) . ')</small>' : ''; ?></td><td dir="ltr"><?php echo e($v['phone']); ?></td>
                <td dir="ltr"><?php echo e($v['permit_no']); ?> <small class="muted" dir="rtl"><?php echo e($v['permit_label']); ?></small></td><td><?php echo $v['first_aid'] ? '<i class="fa-solid fa-kit-medical text-green"></i> نعم' : '—'; ?></td><td><?php echo $v['carts']; ?></td>
                <td><?php if ($v['status'] === 'pending'): ?>
                    <form method="POST" style="display:inline"><?php echo csrf_field(); ?><input type="hidden" name="action" value="vol_approve"><input type="hidden" name="volunteer_id" value="<?php echo $v['volunteer_id']; ?>"><button class="btn btn-primary btn-sm">اعتماد</button></form>
                    <form method="POST" style="display:inline"><?php echo csrf_field(); ?><input type="hidden" name="action" value="vol_reject"><input type="hidden" name="volunteer_id" value="<?php echo $v['volunteer_id']; ?>"><button class="btn btn-ghost btn-sm text-red">رفض</button></form>
                <?php else: echo $v['status'] === 'approved' ? 'معتمد' : 'مرفوض'; endif; ?></td></tr>
        <?php endforeach; ?>
        <?php if (!$d['volunteers']): ?><tr><td colspan="6" class="muted">ما فيه متطوعين بعد.</td></tr><?php endif; ?>
        </tbody></table></div>
</section>
<?php require_once 'includes/footer.php'; ?>
