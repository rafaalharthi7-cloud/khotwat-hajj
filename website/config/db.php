<?php
// =====================================================================
// الاتصال بقاعدة البيانات — نفس الملف يستخدمه الموقع والتطبيق (api/config.php)
// عدّل القيم من config/db.local.php (غير مرفوع على GitHub) أو من متغيرات البيئة.
// =====================================================================
$DB = [
    'host' => getenv('KH_DB_HOST') ?: 'localhost',
    'user' => getenv('KH_DB_USER') ?: 'root',
    'pass' => getenv('KH_DB_PASS') !== false ? getenv('KH_DB_PASS') : '',
    'name' => getenv('KH_DB_NAME') ?: 'khotwat_hajj',
    'port' => (int)(getenv('KH_DB_PORT') ?: 3306),
];
if (file_exists(__DIR__ . '/db.local.php')) {
    $DB = array_merge($DB, require __DIR__ . '/db.local.php');
}

mysqli_report(MYSQLI_REPORT_ERROR | MYSQLI_REPORT_STRICT);
try {
    $conn = new mysqli($DB['host'], $DB['user'], $DB['pass'], $DB['name'], $DB['port']);
    $conn->set_charset('utf8mb4');
    $conn->query("SET time_zone = '+03:00'"); // توقيت مكة
} catch (Throwable $ex) {
    error_log('khatwa db: ' . $ex->getMessage());
    http_response_code(503);
    if (defined('KH_API')) {
        header('Content-Type: application/json; charset=utf-8');
        echo json_encode(['success' => false, 'message' => 'تعذّر الاتصال بقاعدة البيانات'], JSON_UNESCAPED_UNICODE);
    } else {
        echo '<!DOCTYPE html><meta charset="utf-8"><p style="font-family:sans-serif;text-align:center;margin-top:60px">تعذّر الاتصال بقاعدة البيانات. تأكد من إعدادات config/db.php</p>';
    }
    exit;
}
unset($DB);
