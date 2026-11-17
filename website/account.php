<?php
require_once 'includes/db_connect.php';
require_once 'includes/functions.php';
$me = require_role('pilgrim', 'driver', 'campaign', 'hajj_volunteer', ...STAFF_ROLES);
$error = ''; $pwError = ''; $emError = ''; $vError = '';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    csrf_check();
    $act = $_POST['action'] ?? '';
    if ($act === 'verify' && $me['role'] === 'pilgrim') {
        [$ok, $msg] = submit_verification($me['user_id'], $_POST['verify_type'] ?? '', $_POST['birth_year'] ?? '', $_FILES['verify_doc'] ?? null);
        if ($ok) { flash($msg); redirect('account.php#verify'); }
        $vError = $msg;
    } elseif (($act === 'emergency_add' || $act === 'emergency_delete') && $me['role'] === 'pilgrim') {
        [$ok, $msg] = $act === 'emergency_add' ? add_emergency_contact($me['user_id'], $_POST) : delete_emergency_contact($me['user_id'], (int)($_POST['contact_id'] ?? 0));
        if ($ok) { flash($msg); redirect('account.php#emergency'); }
        $emError = $msg;
    } elseif (($_POST['action'] ?? '') === 'password') {
        if (($_POST['new_password'] ?? '') !== ($_POST['new_password2'] ?? '')) $pwError = 'كلمتا المرور الجديدة غير متطابقتين.';
        else {
            [$ok, $msg] = change_password($me['user_id'], $_POST['current_password'] ?? '', $_POST['new_password'] ?? '');
            if ($ok) { flash($msg); redirect('account.php'); }
            $pwError = $msg;
        }
    } else {
        $data = $_POST;
        [$photo, $perr] = save_user_photo('photo');
        if ($perr) $error = $perr;
        else {
            if ($photo) $data['photo_url'] = $photo;
            [$ok, $msg, $u] = update_profile($me['user_id'], $data);
            if ($ok) { $_SESSION['photo_url'] = $u['photo_url']; flash($msg); redirect('account.php'); }
            $error = $msg;
        }
    }
}
$val = $_SERVER['REQUEST_METHOD'] === 'POST' && in_array($_POST['action'] ?? '', ['profile'], true) ? $_POST + $me : $me;
$contacts = $me['role'] === 'pilgrim' ? emergency_contacts($me['user_id']) : [];
$v = function ($k) use ($val) { return e($val[$k] ?? ''); };
$page_title = 'حسابي';
require_once 'includes/header.php';
?>
<div class="kz-wrap wide-form" style="max-width:680px">
    <div class="profile-head">
        <?php echo render_avatar($me['photo_url'], 64); ?>
        <div><h2><?php echo e($me['full_name']); ?></h2>
            <span class="muted"><?php echo e(role_label($me['role'])); ?><?php echo $me['staff_zone_name'] ? ' · ' . e($me['staff_zone_name']) : ''; ?> · <?php echo e($me['email']); ?></span></div>
    </div>

    <form method="POST" enctype="multipart/form-data" class="form-card">
        <h3 class="form-title" style="font-size:1.2rem">بياناتي</h3>
        <?php if ($error) echo modal_alert([$error]); ?>
        <?php echo csrf_field(); ?><input type="hidden" name="action" value="profile">
        <div class="grid-2">
            <div class="form-group"><label for="acc_full_name_1">الاسم الكامل</label><input type="text" id="acc_full_name_1" name="full_name" class="form-control" value="<?php echo $v('full_name'); ?>" required minlength="3"></div>
            <div class="form-group"><label for="acc_f_2">البريد الإلكتروني</label><input type="text" id="acc_f_2" class="form-control" value="<?php echo e($me['email']); ?>" disabled><small class="muted">لتغيير البريد تواصل مع الدعم</small></div>
        </div>
        <div class="form-group"><label>رقم الجوال</label>
            <div class="phone-row">
                <select name="country_code" class="form-control"><?php foreach (country_codes() as $cc => $lbl): ?><option value="<?php echo e($cc); ?>" <?php echo ($val['country_code'] ?? '+966') === $cc ? 'selected' : ''; ?>><?php echo e($lbl); ?></option><?php endforeach; ?></select>
                <input type="text" name="phone" class="form-control" inputmode="numeric" value="<?php echo $v('phone'); ?>" required>
            </div>
        </div>
        <?php if (in_array($me['role'], ['pilgrim', 'driver', 'hajj_volunteer'], true)): ?>
        <div class="grid-2">
            <div class="form-group"><label for="acc_nationality_3">الجنسية</label><select id="acc_nationality_3" name="nationality" class="form-control"><option value="">اختر</option>
                <?php foreach (nationality_list() as $n): ?><option <?php echo ($val['nationality'] ?? '') === $n ? 'selected' : ''; ?>><?php echo e($n); ?></option><?php endforeach; ?></select></div>
            <?php if (in_array($me['role'], ['driver', 'hajj_volunteer'], true)): ?>
            <div class="form-group"><label for="acc_f_4">الجنس</label><input type="text" id="acc_f_4" class="form-control" value="ذكر" disabled></div>
            <?php else: ?>
            <div class="form-group"><label for="acc_gender_5">الجنس</label><select id="acc_gender_5" name="gender" class="form-control">
                <option value="male" <?php echo ($val['gender'] ?? '') === 'male' ? 'selected' : ''; ?>>ذكر</option><option value="female" <?php echo ($val['gender'] ?? '') === 'female' ? 'selected' : ''; ?>>أنثى</option></select></div>
            <?php endif; ?>
        </div>
        <?php endif; ?>
        <?php if ($me['role'] === 'pilgrim') echo condition_fields($val); ?>
        <?php if ($me['role'] === 'driver'): ?>
            <div class="grid-2">
                <div class="form-group"><label for="acc_f_6">رقم الهوية / الإقامة</label><input type="text" id="acc_f_6" class="form-control" value="<?php echo e($me['national_id']); ?>" disabled></div>
                <div class="form-group"><label for="acc_organization_name_7">الجهة التطوعية</label><input type="text" id="acc_organization_name_7" name="organization_name" class="form-control" value="<?php echo $v('organization_name'); ?>"></div>
            </div>
            <input type="hidden" name="sign_language" value="0">
            <label class="terms-check"><input type="checkbox" name="sign_language" value="1" <?php echo !empty($val['sign_language']) ? 'checked' : ''; ?>><span><i class="fa-solid fa-hands"></i> أعرف لغة الإشارة (توصلني طلبات الحجاج ذوي الإعاقة السمعية أول)</span></label>
        <?php endif; ?>
        <?php if (in_array($me['role'], ['driver', 'hajj_volunteer'], true)): ?>
            <input type="hidden" name="first_aid" value="0">
            <label class="terms-check"><input type="checkbox" name="first_aid" value="1" <?php echo !empty($val['first_aid']) ? 'checked' : ''; ?>><span><i class="fa-solid fa-kit-medical"></i> عندي خبرة بالإسعافات الأولية</span></label>
        <?php endif; ?>
        <?php if (is_staff_role($me['role'])): ?>
            <div class="form-group"><label for="acc_job_title_8">المسمى الوظيفي</label><input type="text" id="acc_job_title_8" name="job_title" class="form-control" value="<?php echo $v('job_title'); ?>"></div>
        <?php else: ?>
            <div class="form-group"><label for="acc_photo_9">الصورة الشخصية</label><input id="acc_photo_9" type="file" name="photo" accept="image/jpeg,image/png,image/webp" class="form-control"></div>
        <?php endif; ?>
        <button class="btn btn-primary btn-block"><i class="fa-solid fa-floppy-disk"></i> حفظ التعديلات</button>
    </form>

    <?php if ($me['role'] === 'pilgrim'): $vs = $me['verify_status'] ?? 'none'; ?>
    <div class="form-card" id="verify">
        <h3 class="form-title" style="font-size:1.2rem"><i class="fa-solid fa-id-card"></i> إثبات الاستحقاق
            <?php if ($vs === 'approved'): ?><span class="text-green" style="font-size:.9rem"><i class="fa-solid fa-circle-check"></i> موثّق</span>
            <?php elseif ($vs === 'pending'): ?><span class="muted" style="font-size:.9rem"><i class="fa-solid fa-hourglass-half"></i> قيد المراجعة</span><?php endif; ?></h3>
        <p class="muted" style="margin-top:0">العربات مخصصة لكبار السن (<?php echo VERIFY_MIN_AGE; ?> سنة فأكثر) وذوي الإعاقة. ارفع صورة بطاقة الإعاقة أو تقرير طبي، أو صورة الهوية/الجواز لكبار السن. الصورة سرية، ولا يشوفها إلا فريق خطوة حاج.</p>
        <?php if ($vs === 'rejected') echo show_alert('تم رفض الإثبات' . ($me['verify_note'] ? ': ' . $me['verify_note'] : '') . '. ارفع صورة أوضح.', 'error'); ?>
        <?php if ($vError) echo modal_alert([$vError]); ?>
        <?php if ($vs !== 'none'): ?><p><a href="verify_doc.php" target="_blank" rel="noopener" class="btn btn-ghost btn-sm"><i class="fa-solid fa-eye"></i> عرض الإثبات المرفوع</a></p><?php endif; ?>
        <?php if ($vs !== 'approved'): ?>
        <form method="POST" enctype="multipart/form-data">
            <?php echo csrf_field(); ?><input type="hidden" name="action" value="verify">
            <?php echo verify_fields($_POST); ?>
            <button class="btn btn-primary btn-block"><i class="fa-solid fa-upload"></i> <?php echo $vs === 'none' ? 'رفع الإثبات' : 'رفع إثبات جديد'; ?></button>
        </form>
        <?php endif; ?>
    </div>
    <?php endif; ?>

    <?php if ($me['role'] === 'pilgrim'): ?>
    <div class="form-card" id="emergency">
        <h3 class="form-title" style="font-size:1.2rem"><i class="fa-solid fa-phone-volume"></i> جهات اتصال الطوارئ</h3>
        <p class="muted" style="margin-top:0">شخص نتواصل معه لو احتجت مساعدة (حتى <?php echo EMERGENCY_MAX; ?>). يظهر للدفّاع اللي يساعدك ولفريق العمليات فقط.</p>
        <?php if ($emError) echo modal_alert([$emError]); ?>
        <?php foreach ($contacts as $c): ?>
            <div class="summary-row">
                <span><strong><?php echo e($c['contact_name']); ?></strong><?php echo $c['relation'] ? ' · ' . e($c['relation']) : ''; ?><br><small dir="ltr"><?php echo e($c['phone']); ?></small></span>
                <form method="POST" style="margin:0"><?php echo csrf_field(); ?><input type="hidden" name="action" value="emergency_delete"><input type="hidden" name="contact_id" value="<?php echo $c['contact_id']; ?>">
                    <button class="btn btn-ghost btn-sm text-red" aria-label="حذف"><i class="fa-solid fa-trash"></i> حذف</button></form>
            </div>
        <?php endforeach; ?>
        <?php if (count($contacts) < EMERGENCY_MAX): ?>
        <form method="POST" style="margin-top:12px">
            <?php echo csrf_field(); ?><input type="hidden" name="action" value="emergency_add">
            <div class="grid-2">
                <div class="form-group"><label for="acc_contact_name_10">الاسم</label><input type="text" id="acc_contact_name_10" name="contact_name" class="form-control" required minlength="2" maxlength="100"></div>
                <div class="form-group"><label for="acc_relation_11">صلة القرابة (اختياري)</label><input type="text" id="acc_relation_11" name="relation" class="form-control" maxlength="40" placeholder="مثال: ابن، زوجة، مرافق"></div>
            </div>
            <div class="form-group"><label>رقم الجوال</label>
                <div class="phone-row">
                    <select name="country_code" class="form-control"><?php foreach (country_codes() as $cc => $lbl): ?><option value="<?php echo e($cc); ?>" <?php echo $cc === '+966' ? 'selected' : ''; ?>><?php echo e($lbl); ?></option><?php endforeach; ?></select>
                    <input type="text" name="contact_phone" class="form-control" inputmode="numeric" required>
                </div>
            </div>
            <button class="btn btn-outline btn-block"><i class="fa-solid fa-plus"></i> إضافة جهة اتصال</button>
        </form>
        <?php endif; ?>
    </div>
    <?php endif; ?>

    <form method="POST" class="form-card">
        <h3 class="form-title" style="font-size:1.2rem">تغيير كلمة المرور</h3>
        <?php if ($pwError) echo modal_alert([$pwError]); ?>
        <?php echo csrf_field(); ?><input type="hidden" name="action" value="password">
        <?php echo password_field('current_password', 'كلمة المرور الحالية', 'current_password', 'autocomplete="current-password"'); ?>
        <div class="grid-2">
            <?php echo password_field('new_password', 'الجديدة (8 أحرف على الأقل)', 'new_password', 'minlength="8" autocomplete="new-password"'); ?>
            <?php echo password_field('new_password2', 'تأكيد الجديدة', 'new_password2', 'minlength="8" autocomplete="new-password"'); ?>
        </div>
        <button class="btn btn-outline btn-block"><i class="fa-solid fa-key"></i> تغيير كلمة المرور</button>
    </form>

    <a href="logout.php" class="btn btn-ghost btn-block text-red"><i class="fa-solid fa-right-from-bracket"></i> تسجيل الخروج</a>
</div>
<?php require_once 'includes/footer.php'; ?>
