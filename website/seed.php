<?php
// ===========================================================
// seed.php — تعبئة بيانات وهمية للتجربة المحلية فقط
// افتحيه مرة وحدة بالمتصفح: localhost/carts-project/website/seed.php
// يتحقق أول شي إذا فيه بيانات موجودة، وما يكرر الإدخال.
// احذفيه أو امنعي الوصول له قبل رفع الموقع فعليًا (مو للإنتاج).
// ===========================================================
require_once 'config/db.php';
require_once 'includes/functions.php';

$log = [];

// دالة تبني INSERT لجدول COLLECTIONPOINT بأي أعمدة موجودة فعليًا،
// بدون افتراض أسماء أعمدة معينة (كل مشروع ممكن تكون تسميته مختلفة شوي).
function seed_collection_point($conn, $name, $area) {
    $cols = [];
    $res = $conn->query("DESCRIBE COLLECTIONPOINT");
    while ($c = $res->fetch_assoc()) { $cols[$c['Field']] = $c['Type']; }

    $fields = []; $placeholders = []; $values = []; $types = '';
    foreach ($cols as $field => $type) {
        if (stripos($field, '_id') !== false || stripos($field, 'id') === 0) continue; // نتجاهل المفتاح الأساسي (auto increment)
        if (stripos($field, 'name') !== false || stripos($field, 'اسم') !== false) {
            $fields[] = $field; $placeholders[] = '?'; $values[] = $name; $types .= 's';
        } elseif (stripos($field, 'area') !== false || stripos($field, 'location') !== false || stripos($field, 'address') !== false) {
            $fields[] = $field; $placeholders[] = '?'; $values[] = $area; $types .= 's';
        }
    }
    if (empty($fields)) return null; // ما لقينا أعمدة نصية نعبيها، نتجاوز

    $sql = "INSERT INTO COLLECTIONPOINT (" . implode(',', $fields) . ") VALUES (" . implode(',', $placeholders) . ")";
    $stmt = $conn->prepare($sql);
    $stmt->bind_param($types, ...$values);
    $stmt->execute();
    return $conn->insert_id;
}

// 1) نقاط تجميع (لو ما فيه ولا وحدة)
$cp_ids = [];
$has_cp = $conn->query("SELECT COUNT(*) c FROM COLLECTIONPOINT")->fetch_assoc()['c'];
if ($has_cp == 0) {
    $cp1 = seed_collection_point($conn, 'باب الملك عبدالعزيز - الحرم', 'مكة المكرمة');
    $cp2 = seed_collection_point($conn, 'موقف أجياد', 'مكة المكرمة');
    if ($cp1) $cp_ids[] = $cp1;
    if ($cp2) $cp_ids[] = $cp2;
    $log[] = "تمت إضافة " . count($cp_ids) . " نقطة تجميع تجريبية.";
} else {
    $r = $conn->query("SELECT * FROM COLLECTIONPOINT LIMIT 5");
    while ($row = $r->fetch_assoc()) {
        $pk = array_key_first($row);
        $cp_ids[] = $row[$pk];
    }
    $log[] = "نقاط التجميع موجودة مسبقًا (" . count($cp_ids) . ")، ما تمت إضافة شي جديد.";
}
if (empty($cp_ids)) { $cp_ids[] = 1; } // fallback لو ما قدرنا نحدد أعمدة الجدول

// 2) عربات تجريبية (5 متاحة + 2 محجوزة + 1 صيانة) — كلها ملك الشركة مباشرة، لو الجدول فاضي
$existing_carts = $conn->query("SELECT COUNT(*) c FROM CART")->fetch_assoc()['c'];
if ($existing_carts == 0) {
    $statuses = ['available','available','available','available','available','booked','booked','maintenance'];
    $added = 0;
    foreach ($statuses as $i => $status) {
        $cp = $cp_ids[$i % count($cp_ids)];
        $light = $status === 'available' ? 'green' : ($status === 'booked' ? 'red' : 'yellow');
        $stmt = $conn->prepare(
            "INSERT INTO CART (collection_point_id, status, light_status) VALUES (?, ?, ?)"
        );
        $stmt->bind_param("iss", $cp, $status, $light);
        if ($stmt->execute()) $added++;
    }
    $log[] = "تمت إضافة {$added} عربة تجريبية (متاحة / محجوزة / صيانة)، كلها ملك خطوة حاج مباشرة.";
    ensure_zones($conn, true); // نعمل المناطق ونربط العربات الجديدة بها
    $log[] = "تم ربط العربات التجريبية بالمناطق.";
} else {
    $log[] = "فيه عربات مسجّلة مسبقًا ({$existing_carts})، ما تمت إضافة شي جديد.";
}

require_once 'includes/header.php';
?>
<h2 class="section-title"><i class="fa-solid fa-flask"></i> نتيجة تعبئة البيانات التجريبية</h2>
<div class="form-card" style="max-width:640px;margin:0 auto;">
    <?php foreach ($log as $line): ?>
        <?php echo show_alert($line, 'success'); ?>
    <?php endforeach; ?>
    <p style="margin-top:14px;"><a href="index.php" class="btn btn-primary">الرجوع للرئيسية</a></p>
    <p style="margin-top:14px;color:var(--red);font-size:.85rem;">
        <i class="fa-solid fa-triangle-exclamation"></i>
        ملف seed.php لهذه المرحلة فقط — احذفيه قبل تسليم/رفع المشروع بشكل نهائي.
    </p>
</div>
<?php require_once 'includes/footer.php'; ?>
