<?php
// دوال الاتصال بقاعدة البيانات (تستخدمها db_connect.php و install.php و health.php)
if (!function_exists('kh_db_settings')) {
    function kh_config_dir() { return dirname(__DIR__) . '/config'; }

    function kh_db_settings() {
        $local = kh_config_dir() . '/db.local.php';
        if (is_file($local)) {
            $c = require $local;
            if (is_array($c)) return $c + ['port' => 3306];
        }
        if (getenv('KH_DB_HOST')) {
            return ['host' => getenv('KH_DB_HOST'), 'user' => getenv('KH_DB_USER') ?: 'root',
                    'pass' => getenv('KH_DB_PASS') !== false ? getenv('KH_DB_PASS') : '',
                    'name' => getenv('KH_DB_NAME') ?: 'khotwat_hajj', 'port' => (int)(getenv('KH_DB_PORT') ?: 3306)];
        }
        return null;
    }

    // ملف config/db.php قديم من صنع المستخدم (فيه بياناته)؟ نتجاهل نسختنا القديمة المولّدة
    function kh_legacy_db_file() {
        $f = kh_config_dir() . '/db.php';
        return (is_file($f) && strpos((string)@file_get_contents($f), 'KH_DB_HOST') === false) ? $f : null;
    }

    function kh_db_open(array $c) {
        mysqli_report(MYSQLI_REPORT_ERROR | MYSQLI_REPORT_STRICT);
        $conn = new mysqli($c['host'], $c['user'], $c['pass'], $c['name'], (int)($c['port'] ?? 3306));
        $conn->set_charset('utf8mb4');
        try { $conn->query("SET time_zone = '+03:00'"); } catch (Throwable $ex) { /* بعض الاستضافات تمنعها */ }
        return $conn;
    }

    function kh_db_fail($msg) {
        http_response_code(503);
        if (defined('KH_API')) {
            header('Content-Type: application/json; charset=utf-8');
            echo json_encode(['success' => false, 'message' => $msg], JSON_UNESCAPED_UNICODE);
            exit;
        }
        $install = (defined('KH_SITE_URL') ? KH_SITE_URL : '') . 'install.php';
        echo '<!DOCTYPE html><html lang="ar" dir="rtl"><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">'
           . '<title>خطوة حاج</title><body style="font-family:Tahoma,sans-serif;background:#F3EDE3;color:#292A27;text-align:center;padding:60px 16px">'
           . '<h2>' . htmlspecialchars($msg) . '</h2><p><a href="' . htmlspecialchars($install) . '" style="color:#A87552">إعداد الاتصال بقاعدة البيانات</a></p></body></html>';
        exit;
    }
}

