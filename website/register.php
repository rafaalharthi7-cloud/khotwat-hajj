<?php
require_once 'includes/db_connect.php';
require_once 'includes/functions.php';

if ($u = current_user()) redirect(home_for_role($u['role']));
$type = $_GET['type'] ?? $_POST['type'] ?? '';
$type = in_array($type, ['pilgrim', 'driver', 'staff', 'campaign', 'hajjvol'], true) ? $type : '';
$first_admin = admin_count() === 0;
$error = ''; $done = '';

if ($_SERVER['REQUEST_METHOD'] === 'POST' && $type) {
    csrf_check();
    $data = $_POST;
    // متطوع واحد: يختار «عمرة طوال السنة» أو «حج مع حملة»
    if (in_array($type, ['driver', 'hajjvol'], true)) $type = ($data['vol_kind'] ?? ($type === 'hajjvol' ? 'hajj' : 'umrah')) === 'hajj' ? 'hajjvol' : 'driver';
    if (($data['password'] ?? '') !== ($data['password2'] ?? '')) {
        $error = 'كلمتا المرور غير متطابقتين.';
    } else {
        [$photo, $perr] = in_array($type, ['staff', 'campaign', 'hajjvol'], true) ? [null, null] : save_user_photo('photo');
        if ($perr) $error = $perr;
        else {
            $data['photo_url'] = $photo;
            [$ok, $msg, $user] = register_user($data, $type);
            if (!$ok) $error = $msg;
            elseif ($user) {
                login_session($user);
                if ($user['role'] === 'pilgrim') {
                    [$vok, $vmsg] = submit_verification($user['user_id'], $data['verify_type'] ?? '', $data['birth_year'] ?? '', $_FILES['verify_doc'] ?? null);
                    if (!$vok) { flash('تم إنشاء الحساب، بس الإثبات ما انرفع: ' . $vmsg, 'error'); redirect('account.php#verify'); }
                }
                flash($msg); redirect($user['role'] === 'pilgrim' ? (!empty($_SESSION['booking_zone']) ? 'checkout.php' : 'carts.php') : home_for_role($user['role'])); }
            else $done = $msg;
        }
    }
}
$v = function ($k, $d = '') { return e($_POST[$k] ?? $d); };
$types = [
    'pilgrim' => ['person-cane', 'حاج / معتمر', 'احجز عربة مجانًا، ومعها متطوع لو تحتاج'],
    'driver'  => ['hand-holding-heart', 'متطوع', 'للعمرة طوال السنة، أو مع حملة في موسم الحج'],
    'campaign' => ['people-group', 'حملة حج', 'سجّل حملتك، واطلب عربات لحجاجك في موسم الحج'],
    'staff'   => ['building-shield', 'فريق خطوة حاج', $first_admin ? 'أول حساب في الفريق يصير مدير النظام' : 'اطلب الانضمام، ويعتمدك مدير النظام'],
];
$page_title = 'حساب جديد';
require_once 'includes/header.php';
?>
<div class="auth-wrap <?php echo $type ? 'narrow wide-form' : ''; ?>">
<?php if (!$type): ?>
    <h1 class="auth-heading">حساب جديد</h1>
    <p class="auth-sub">اختر نوع الحساب</p>
    <div class="portal-grid three">
        <?php foreach ($types as $k => [$icon, $title, $desc]): ?>
            <a class="portal-card <?php echo $k === 'staff' ? 'portal-staff' : ''; ?>" href="register.php?type=<?php echo $k; ?>">
                <span class="portal-icon"><i class="fa-solid fa-<?php echo $icon; ?>"></i></span>
                <strong><?php echo e($title); ?></strong><span><?php echo e($desc); ?></span>
                <span class="portal-go">متابعة <i class="fa-solid fa-chevron-left"></i></span>
            </a>
        <?php endforeach; ?>
    </div>
    <p class="auth-foot">عندك حساب؟ <a href="login.php">سجّل دخول</a></p>
<?php else: $vol_kind = $type === 'hajjvol' || ($_POST['vol_kind'] ?? '') === 'hajj' ? 'hajj' : 'umrah'; if ($type === 'hajjvol') $type = 'driver'; [$icon, $title, $desc] = $types[$type]; ?>
    <a href="register.php" class="back-link"><i class="fa-solid fa-arrow-right"></i> تغيير نوع الحساب</a>
    <div class="form-card <?php echo $type === 'staff' ? 'staff-card' : ''; ?>">
        <div class="staff-head"><i class="fa-solid fa-<?php echo $icon; ?>"></i>
            <div><h1 class="form-title"><?php echo ['driver' => 'طلب تطوع', 'campaign' => 'تسجيل حملة حج'][$type] ?? ($type === 'staff' ? ($first_admin ? 'حساب مدير النظام' : 'الانضمام لفريق العمل') : 'حساب حاج'); ?></h1><small class="muted"><?php echo e($desc); ?></small></div>
        </div>

        <?php if ($done): ?>
            <div class="empty-state">
                <i class="fa-solid fa-hourglass-half"></i>
                <h3>تم استلام طلبك</h3>
                <p><?php echo e($done); ?></p>
                <a href="login.php?type=<?php echo $type; ?>" class="btn btn-outline">صفحة الدخول</a>
            </div>
        <?php else: ?>
        <?php if ($type === 'driver') echo show_alert('التطوع مجاني بالكامل. اختر وين تبي تتطوع: في العمرة يعتمدك فريق خطوة حاج، وفي الحج تعتمدك حملتك.', 'info'); ?>
        <?php if ($type === 'campaign') echo show_alert('في موسم الحج خدمة خطوة حاج للحملات فقط: تستلمون العربات عهدة من نقطة الحج، وتربطون كل عربة بحاج، وتتفقّدونها يوميًا. بعد التسجيل تعتمد إدارة خطوة حاج حملتكم.', 'info'); ?>
        <?php if ($type === 'staff' && $first_admin) echo show_alert('ما فيه مدير للنظام حتى الآن، فهذا الحساب بيكون «مدير النظام» مباشرة.', 'info'); ?>
        <?php if ($error) echo modal_alert([$error]); ?>
        <form method="POST" enctype="multipart/form-data">
            <?php echo csrf_field(); ?>
            <input type="hidden" name="type" value="<?php echo $type; ?>">
            <?php if ($type === 'driver'): ?>
            <div class="form-group"><label>وين تبي تتطوع؟ *</label>
                <div class="grid-2 vol-kind">
                    <label class="choice"><span><strong><i class="fa-solid fa-kaaba"></i> العمرة طوال السنة</strong><small>تدفع العربات عند المسجد الحرام، ويعتمدك فريق خطوة حاج</small></span><input type="radio" name="vol_kind" value="umrah" <?php echo $vol_kind === 'umrah' ? 'checked' : ''; ?> onchange="khVolKind()"></label>
                    <label class="choice"><span><strong><i class="fa-solid fa-campground"></i> الحج مع حملة</strong><small>برقم تصريحك ورقم الحملة، والحملة تعتمدك</small></span><input type="radio" name="vol_kind" value="hajj" <?php echo $vol_kind === 'hajj' ? 'checked' : ''; ?> onchange="khVolKind()"></label>
                </div></div>
            <?php endif; ?>
            <div class="grid-2">
                <div class="form-group"><label><?php echo $type === 'campaign' ? 'اسم مشرف الحملة *' : 'الاسم الكامل *'; ?></label><input type="text" name="full_name" class="form-control" value="<?php echo $v('full_name'); ?>" required minlength="3"></div>
                <div class="form-group"><label><?php echo $type === 'staff' ? 'البريد الوظيفي *' : 'البريد الإلكتروني *'; ?></label><input type="email" name="email" class="form-control" value="<?php echo $v('email'); ?>" required></div>
            </div>
            <div class="form-group"><label>رقم الجوال *</label>
                <div class="phone-row">
                    <select name="country_code" class="form-control">
                        <?php foreach (country_codes() as $cc => $lbl): ?><option value="<?php echo e($cc); ?>" <?php echo ($_POST['country_code'] ?? '+966') === $cc ? 'selected' : ''; ?>><?php echo e($lbl); ?></option><?php endforeach; ?>
                    </select>
                    <input type="text" name="phone" class="form-control" inputmode="numeric" value="<?php echo $v('phone'); ?>" required placeholder="5XXXXXXXX">
                </div>
            </div>

            <?php if ($type === 'campaign'): ?>
                <div class="grid-2">
                    <div class="form-group"><label for="reg_campaign_name_1">اسم الحملة *</label><input type="text" id="reg_campaign_name_1" name="campaign_name" class="form-control" value="<?php echo $v('campaign_name'); ?>" required minlength="3"></div>
                    <div class="form-group"><label for="reg_license_no_2">رقم الحملة / الترخيص *</label><input type="text" id="reg_license_no_2" name="license_no" class="form-control" value="<?php echo $v('license_no'); ?>" required dir="ltr"></div>
                </div>
                <div class="form-group"><label for="reg_pilgrims_count_3">عدد حجاج الحملة (تقريبًا)</label><input id="reg_pilgrims_count_3" type="number" min="0" name="pilgrims_count" class="form-control" value="<?php echo $v('pilgrims_count'); ?>"></div>
            <?php endif; ?>
            <?php if ($type === 'driver'): ?>
            <div data-vk="hajj">
                <?php echo show_alert('للتطوع في المشاعر لازم يكون معك تصريح (تصريح عمل/تطوع من منصة «تصريح»، أو تصريح حج من نسك).', 'info'); ?>
                <div class="grid-2">
                    <div class="form-group"><label for="reg_permit_no_4">رقم التصريح *</label><input type="text" id="reg_permit_no_4" name="permit_no" class="form-control" value="<?php echo $v('permit_no'); ?>" required dir="ltr"></div>
                    <div class="form-group"><label for="reg_license_no_5">رقم الحملة اللي تخدم معها *</label><input type="text" id="reg_license_no_5" name="license_no" class="form-control" value="<?php echo $v('license_no'); ?>" required dir="ltr"></div>
                </div>
                <div class="form-group"><label>نوع التصريح</label>
                    <?php foreach (permit_types() as $k => $l): ?>
                        <label class="choice choice-sm"><span><strong><?php echo e($l); ?></strong></span><input type="radio" name="permit_type" value="<?php echo $k; ?>" <?php echo ($_POST['permit_type'] ?? 'work') === $k ? 'checked' : ''; ?>></label>
                    <?php endforeach; ?></div>
                <label class="terms-check"><input type="checkbox" name="from_outside" value="1" <?php echo !empty($_POST['from_outside']) ? 'checked' : ''; ?>><span>أنا من خارج الحملة (متطوع معهم بس)</span></label>
            </div>
            <?php endif; ?>
            <?php if ($type === 'staff'): ?>
                <div class="grid-2">
                    <div class="form-group"><label for="reg_job_title_6">المسمى الوظيفي</label><input type="text" id="reg_job_title_6" name="job_title" class="form-control" value="<?php echo $v('job_title'); ?>"></div>
                    <?php if (!$first_admin): ?>
                    <div class="form-group"><label>الدور المطلوب</label>
                        <select name="staff_role" class="form-control">
                            <?php foreach (['support' => 'موظف الدعم', 'supervisor' => 'مشرف العربات', 'admin' => 'مدير النظام'] as $r => $l): ?>
                                <option value="<?php echo $r; ?>" <?php echo ($_POST['staff_role'] ?? '') === $r ? 'selected' : ''; ?>><?php echo $l; ?></option>
                            <?php endforeach; ?>
                        </select></div>
                    <?php endif; ?>
                </div>
            <?php elseif ($type !== 'campaign'): ?>
                <div <?php echo $type === 'driver' ? 'data-vk="umrah"' : ''; ?>>
                <div class="grid-2">
                    <div class="form-group"><label>الجنسية <?php echo $type === 'pilgrim' ? '*' : ''; ?></label>
                        <select name="nationality" class="form-control" <?php echo $type === 'pilgrim' ? 'required' : ''; ?>>
                            <option value="">اختر</option>
                            <?php foreach (nationality_list() as $n): ?><option <?php echo ($_POST['nationality'] ?? '') === $n ? 'selected' : ''; ?>><?php echo e($n); ?></option><?php endforeach; ?>
                        </select></div>
                    <?php if ($type === 'driver'): ?>
                    <div class="form-group"><label for="reg_f_7">الجنس</label><input type="text" id="reg_f_7" class="form-control" value="ذكر" disabled><input type="hidden" name="gender" value="male"></div>
                    <?php else: ?>
                    <div class="form-group"><label>الجنس</label>
                        <select name="gender" class="form-control">
                            <option value="male" <?php echo ($_POST['gender'] ?? '') === 'male' ? 'selected' : ''; ?>>ذكر</option>
                            <option value="female" <?php echo ($_POST['gender'] ?? '') === 'female' ? 'selected' : ''; ?>>أنثى</option>
                        </select></div>
                    <?php endif; ?>
                </div>
                <?php if ($type === 'pilgrim'): ?>
                    <?php echo condition_fields($_POST); ?>
                    <h3 class="form-title" style="font-size:1.1rem;margin-top:14px"><i class="fa-solid fa-id-card"></i> إثبات الاستحقاق</h3>
                    <p class="muted" style="margin-top:0">العربات لكبار السن (<?php echo VERIFY_MIN_AGE; ?> سنة فأكثر) وذوي الإعاقة. الصورة سرية ولا يشوفها إلا فريق خطوة حاج.</p>
                    <?php echo verify_fields($_POST); ?>
                <?php else: ?>
                    <div class="grid-2">
                        <div class="form-group"><label for="reg_national_id_8">رقم الهوية / الإقامة * (10 أرقام)</label><input type="text" id="reg_national_id_8" name="national_id" class="form-control" inputmode="numeric" maxlength="10" pattern="[0-9]{10}" value="<?php echo $v('national_id'); ?>" required></div>
                        <div class="form-group"><label for="reg_organization_name_9">الجهة التطوعية (اختياري)</label><input type="text" id="reg_organization_name_9" name="organization_name" class="form-control" value="<?php echo $v('organization_name'); ?>"></div>
                    </div>
                    <label class="terms-check"><input type="checkbox" name="sign_language" value="1" <?php echo !empty($_POST['sign_language']) ? 'checked' : ''; ?>><span><i class="fa-solid fa-hands"></i> أعرف لغة الإشارة (توصلك طلبات الحجاج ذوي الإعاقة السمعية أول)</span></label>
                    <div class="form-group"><label for="reg_photo_10">صورتك الشخصية (اختياري، تظهر للحاج عشان يعرفك)</label><input id="reg_photo_10" type="file" name="photo" accept="image/jpeg,image/png,image/webp" class="form-control"></div>
                <?php endif; ?>
                </div>
            <?php endif; ?>
            <?php if ($type === 'driver'): ?>
                <label class="terms-check"><input type="checkbox" name="first_aid" value="1" <?php echo !empty($_POST['first_aid']) ? 'checked' : ''; ?>><span><i class="fa-solid fa-kit-medical"></i> عندي خبرة بالإسعافات الأولية (توصلك طلبات الحجاج اللي عندهم حالة صحية أول)</span></label>
                <script>
                function khVolKind() {
                    var k = (document.querySelector('input[name=vol_kind]:checked') || {}).value || 'umrah';
                    document.querySelectorAll('[data-vk]').forEach(function (box) {
                        var on = box.dataset.vk === k; box.hidden = !on;
                        box.querySelectorAll('input,select,textarea').forEach(function (i) { i.disabled = !on; });
                    });
                }
                khVolKind();
                </script>
            <?php endif; ?>

            <div class="grid-2">
                <?php echo password_field('password', 'كلمة المرور * (8 أحرف على الأقل)', 'password', 'minlength="8" autocomplete="new-password"'); ?>
                <?php echo password_field('password2', 'تأكيد كلمة المرور *', 'password2', 'minlength="8" autocomplete="new-password"'); ?>
            </div>
            <button class="btn btn-primary btn-block btn-lg"><i class="fa-solid fa-user-plus"></i>
                <?php echo $type === 'driver' ? 'إرسال طلب التطوع' : ($type === 'campaign' ? 'إرسال طلب التسجيل' : ($type === 'staff' ? ($first_admin ? 'إنشاء حساب المدير' : 'إرسال طلب الانضمام') : 'إنشاء الحساب')); ?></button>
        </form>
        <p class="auth-foot">عندك حساب؟ <a href="login.php?type=<?php echo $type; ?>">سجّل دخول</a></p>
        <?php endif; ?>
    </div>
<?php endif; ?>
</div>
<?php require_once 'includes/footer.php'; ?>
