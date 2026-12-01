<?php
// =====================================================================
// install.php — إعداد الاتصال بقاعدة البيانات (مرة وحدة)
// يشتغل فقط إذا ما فيه اتصال صالح. بعد الحفظ يتقفل تلقائيًا.
// =====================================================================
require_once __DIR__ . '/includes/errors.php';
require_once __DIR__ . '/includes/db_connect_helpers.php';

$settings = kh_db_settings();
$working = false;
if ($settings) { try { kh_db_open($settings)->close(); $working = true; } catch (Throwable $ex) {} }
// ملف config/db.php القديم: نقرأ بياناته كنص. لو الاتصال يشتغل، ما نحتاج إعداد
$legacy = kh_legacy_db_file() ? kh_legacy_db_parse(kh_legacy_db_file()) : null;
if (!$working && !$settings && $legacy) { try { kh_db_open($legacy)->close(); $working = true; } catch (Throwable $ex) {} }

$msg = ''; $ok = false; $manual = '';
if (!$working && $_SERVER['REQUEST_METHOD'] === 'POST') {
    $c = ['host' => trim($_POST['host'] ?? ''), 'user' => trim($_POST['user'] ?? ''),
          'pass' => (string)($_POST['pass'] ?? ''), 'name' => trim($_POST['name'] ?? ''), 'port' => 3306];
    try {
        kh_db_open($c)->close();
        $php = "<?php\n// بيانات قاعدة البيانات — لا ترفعي هذا الملف على GitHub\nreturn " . var_export($c, true) . ";\n";
        if (@file_put_contents(kh_config_dir() . '/db.local.php', $php) !== false) { $ok = true; }
        else { $manual = $php; }
    } catch (Throwable $ex) {
        $msg = 'ما قدرنا نتصل: ' . $ex->getMessage();
    }
}
?><!DOCTYPE html><html lang="ar" dir="rtl"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>إعداد خطوة حاج</title>
<style>body{font-family:Tahoma,sans-serif;background:#F3EDE3;color:#292A27;margin:0;padding:30px 16px}.box{max-width:460px;margin:0 auto;background:#FAF7F1;border:1px solid #D9CFC1;border-radius:20px;padding:24px}
h1{font-size:1.4rem;margin:0 0 6px}p{color:#655D54;line-height:1.8}label{display:block;font-weight:bold;margin:14px 0 6px}input{width:100%;box-sizing:border-box;padding:12px;border:1.5px solid #D9CFC1;border-radius:12px;font:inherit;direction:ltr}
button{margin-top:18px;width:100%;padding:14px;border:0;border-radius:14px;background:#655D54;color:#fff;font:inherit;font-weight:bold;cursor:pointer}.err{background:#F5E3DE;color:#9A3A30;padding:12px;border-radius:12px}.ok{background:#E4E6DA;color:#3F4935;padding:12px;border-radius:12px}
small{color:#655D54}pre{direction:ltr;text-align:left;background:#fff;border:1px solid #D9CFC1;padding:12px;border-radius:12px;white-space:pre-wrap}a{color:#A87552}</style></head><body><div class="box">
<?php if ($working): ?>
    <h1>الموقع متصل بقاعدة البيانات ✓</h1><p>الإعداد تم من قبل. <a href="index.php">افتحي الموقع</a> أو <a href="health.php">فحص الموقع</a>.</p>
<?php elseif ($ok): ?>
    <div class="ok">تم حفظ بيانات الاتصال بنجاح ✓</div>
    <p>الخطوة الجاية: <a href="register.php?type=staff">سوّي حساب مدير النظام</a> (أول حساب في فريق العمل يصير مدير تلقائيًا).</p>
<?php elseif ($manual): ?>
    <div class="err">الاتصال نجح بس ما قدرنا نحفظ الملف تلقائيًا.</div>
    <p>سوّي ملف اسمه <b dir="ltr">website/config/db.local.php</b> من مدير الملفات وانسخي فيه هذا:</p><pre><?php echo htmlspecialchars($manual); ?></pre>
<?php else: ?>
    <h1>إعداد قاعدة البيانات</h1>
    <p>اكتبي بيانات قاعدة البيانات من لوحة InfinityFree ← <b>MySQL Databases</b>. تنكتب مرة وحدة بس.</p>
    <?php if ($msg) echo '<div class="err">' . htmlspecialchars($msg) . '</div>'; ?>
    <form method="POST">
        <label for="ins_host_1">MySQL Hostname</label><input type="text" id="ins_host_1" name="host" placeholder="sql123.infinityfree.com" required value="<?php echo htmlspecialchars($_POST['host'] ?? ($legacy['host'] ?? '')); ?>">
        <label for="ins_user_2">MySQL Username</label><input type="text" id="ins_user_2" name="user" placeholder="if0_12345678" required value="<?php echo htmlspecialchars($_POST['user'] ?? ($legacy['user'] ?? '')); ?>">
        <label for="ins_pass_3">MySQL Password</label><input id="ins_pass_3" name="pass" type="password" required>
        <small>كلمة المرور تلقينها في لوحة InfinityFree ← Account Details ← Show password</small>
        <label for="ins_name_4">MySQL Database Name</label><input type="text" id="ins_name_4" name="name" placeholder="if0_12345678_khatwa" required value="<?php echo htmlspecialchars($_POST['name'] ?? ($legacy['name'] ?? '')); ?>">
        <button>اختبار وحفظ</button>
    </form>
<?php endif; ?>
</div></body></html>
