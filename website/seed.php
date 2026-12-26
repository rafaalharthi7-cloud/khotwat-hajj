<?php
// ===========================================================
// seed.php — بيانات تجريبية للتجربة المحلية فقط (localhost)
//   عربات لكل منطقة مفتوحة + 5 متطوعين معتمدين + طلب تطوع جديد
//   + مدير نظام + مشرف منطقة + موظف دعم + حاج تجريبي. كلمة المرور لكل الحسابات: Khatwa@2026
// آمن يتكرر (ما يكرر الحسابات). احذفه قبل الرفع على الاستضافة.
// ===========================================================
require_once 'includes/db_connect.php';
require_once 'includes/functions.php';

$local = PHP_SAPI === 'cli' || in_array($_SERVER['REMOTE_ADDR'] ?? '', ['127.0.0.1', '::1'], true);
if (!$local) { http_response_code(403); exit('seed.php يعمل على الجهاز المحلي فقط.'); }

const DEMO_PASS = 'Khatwa@2026';
$log = [];
function demo_user($email, $name, $type, $extra = []) {
    global $conn;
    $u = row("SELECT user_id FROM `USER` WHERE email = ?", 's', [$email]);
    if ($u) return [(int)$u['user_id'], false];
    q("INSERT INTO `USER` (full_name, email, password, phone, country_code, user_type, nationality, gender, has_condition, condition_type, blood_type)
       VALUES (?,?,?,?, '+966', ?, ?, ?, ?, ?, ?)", 'sssssssiss',
      [$name, $email, password_hash(DEMO_PASS, PASSWORD_DEFAULT), $extra['phone'] ?? '5' . random_int(10000000, 99999999), $type,
       $extra['nationality'] ?? 'السعودية', $extra['gender'] ?? 'male', $extra['has_condition'] ?? 0, $extra['condition_type'] ?? null, $extra['blood_type'] ?? null]);
    return [(int)$conn->insert_id, true];
}

foreach (zone_overview() as $z) {
    if ($z['status'] === 'available') foreach (seed_demo_carts($conn, (int)$z['zone_id']) as $n) $log[] = $z['zone_name'] . ': ' . $n;
}

[$aid, $new] = demo_user('admin@khatwa-hajj.sa', 'مديرة النظام', 'staff', ['gender' => 'female']);
if ($new) q("INSERT INTO STAFF (staff_id, staff_role, job_title) VALUES (?, 'admin', 'مدير النظام')", 'i', [$aid]);
$log[] = 'مدير النظام: admin@khatwa-hajj.sa';

$gate = row("SELECT zone_id, zone_name FROM `ZONE` WHERE zone_name = 'باب الملك عبدالعزيز'");
[$sid, $new] = demo_user('supervisor@khatwa-hajj.sa', 'مشرفة باب الملك عبدالعزيز', 'staff', ['gender' => 'female']);
if ($new) q("INSERT INTO STAFF (staff_id, staff_role, zone_id, job_title, created_by) VALUES (?, 'supervisor', ?, 'مشرف منطقة', ?)", 'iii', [$sid, (int)$gate['zone_id'], $aid]);
$log[] = 'مشرف منطقة (' . $gate['zone_name'] . '): supervisor@khatwa-hajj.sa';

[$spid, $new] = demo_user('support@khatwa-hajj.sa', 'موظفة الدعم', 'staff', ['gender' => 'female']);
if ($new) q("INSERT INTO STAFF (staff_id, staff_role, job_title, created_by) VALUES (?, 'support', 'موظف دعم', ?)", 'ii', [$spid, $aid]);
$log[] = 'موظف الدعم: support@khatwa-hajj.sa';

$zones = rows("SELECT zone_id FROM `ZONE` WHERE status = 'available' ORDER BY zone_id");
$vols = ['عبدالله الحربي', 'محمد القرشي', 'سعد الزهراني', 'خالد العتيبي', 'فيصل الشهري'];
foreach ($vols as $i => $name) {
    [$did, $new] = demo_user('volunteer' . ($i + 1) . '@khatwa-hajj.sa', $name, 'driver', ['gender' => 'male']);
    if ($new) q("INSERT INTO DRIVER (driver_id, national_id, organization_name, status, is_online, current_zone_id, approved_by, approved_at)
                 VALUES (?, ?, 'جمعية خطوة حاج التطوعية', 'approved', 1, ?, ?, NOW())", 'isii',
                [$did, '10' . random_int(10000000, 99999999), (int)$zones[$i % count($zones)]['zone_id'], $aid]);
}
$log[] = '5 متطوعين معتمدين ومتاحين: volunteer1..5@khatwa-hajj.sa';

[$pid, $new] = demo_user('volunteer.new@khatwa-hajj.sa', 'فهد المالكي', 'driver');
if ($new) q("INSERT INTO DRIVER (driver_id, national_id, status) VALUES (?, '1098765432', 'pending')", 'i', [$pid]);
$log[] = 'طلب تطوع بانتظار الاعتماد: volunteer.new@khatwa-hajj.sa';

demo_user('pilgrim@khatwa-hajj.sa', 'أحمد عبدالرحمن', 'renter', ['nationality' => 'إندونيسيا', 'has_condition' => 1, 'condition_type' => 'سكري', 'blood_type' => 'O+']);
q("UPDATE `USER` SET birth_date = '1956-03-10' WHERE email = 'pilgrim@khatwa-hajj.sa' AND birth_date IS NULL");
// حاج عمره 30 بدون حالة صحية: لتجربة رفض الحجز (الخدمة لكبار السن وذوي الاحتياجات الخاصة)
demo_user('pilgrim.young@khatwa-hajj.sa', 'سالم الشهري', 'renter', ['nationality' => 'السعودية']);
q("UPDATE `USER` SET birth_date = '1996-05-20' WHERE email = 'pilgrim.young@khatwa-hajj.sa' AND birth_date IS NULL");
$log[] = 'حاج تجريبي: pilgrim@khatwa-hajj.sa · حاج غير مؤهل (للتجربة): pilgrim.young@khatwa-hajj.sa';
$log[] = 'كلمة المرور لكل الحسابات التجريبية: ' . DEMO_PASS;

if (PHP_SAPI === 'cli') { echo implode("\n", $log), "\n"; exit; }
$page_title = 'بيانات تجريبية';
require_once 'includes/header.php';
?>
<h2 class="section-title"><i class="fa-solid fa-flask"></i> البيانات التجريبية جاهزة</h2>
<div class="form-card" style="max-width:640px;margin:0 auto;">
    <?php foreach ($log as $line) echo show_alert(e($line), 'success'); ?>
    <p class="text-red" style="margin-top:14px;"><i class="fa-solid fa-triangle-exclamation"></i> احذف seed.php قبل الرفع على الاستضافة.</p>
</div>
<?php require_once 'includes/footer.php'; ?>
