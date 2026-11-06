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

    // نقرأ الهوست واليوزر والباس واسم القاعدة من ملف db.php كنص (حتى لو فيه غلطة إملائية تمنع تشغيله)
    function kh_legacy_db_parse($file) {
        $t = (string)@file_get_contents($file);
        $t = preg_replace('#/\*.*?\*/#s', '', $t);
        $t = preg_replace('#^\s*(//|\#).*$#m', '', $t);
        $str = '(?:"((?:[^"\\\\]|\\\\.)*)"|\'((?:[^\'\\\\]|\\\\.)*)\')';
        $vals = [];
        // متغيرات أو define بأسماء شائعة
        $keys = ['host' => 'db_?host|host_?name|host|server_?name|server|db_?server|dbhost',
                 'user' => 'db_?user(?:_?name)?|user_?name|user|dbuser',
                 'pass' => 'db_?pass(?:word)?|pass(?:word)?|pwd|dbpass',
                 'name' => 'db_?name|database|dbname|db'];
        foreach ($keys as $k => $re) {
            if (preg_match('/\$(?:' . $re . ')\s*=\s*' . $str . '/i', $t, $m) ||
                preg_match('/define\s*\(\s*[\'"](?:' . $re . ')[\'"]\s*,\s*' . $str . '/i', $t, $m)) {
                $vals[$k] = stripcslashes(($m[1] ?? '') !== '' ? $m[1] : ($m[2] ?? ''));
            }
        }
        // new mysqli('host','user','pass','name') أو mysqli_connect(...) بقيم مكتوبة
        if (count($vals) < 4 && preg_match('/(?:new\s+mysqli|mysqli_connect)\s*\(\s*' . $str . '\s*,\s*' . $str . '\s*,\s*' . $str . '\s*,\s*' . $str . '/i', $t, $m)) {
            $g = function ($a, $b) { return stripcslashes($a !== '' ? $a : $b); };
            $vals += ['host' => $g($m[1], $m[2]), 'user' => $g($m[3], $m[4]), 'pass' => $g($m[5], $m[6]), 'name' => $g($m[7], $m[8])];
        }
        if (empty($vals['host']) || empty($vals['user']) || empty($vals['name'])) return null;
        return ['host' => $vals['host'], 'user' => $vals['user'], 'pass' => $vals['pass'] ?? '', 'name' => $vals['name'], 'port' => 3306];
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

