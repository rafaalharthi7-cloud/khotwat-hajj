<?php
// =====================================================================
// errors.php — بدل «HTTP ERROR 500» الفاضية: صفحة واضحة + تسجيل الخطأ في config/errors.log
// (مجلد config محمي من المتصفح بملف .htaccess)
// =====================================================================
if (!function_exists('kh_error_log')) {
    function kh_error_log($msg) {
        $dir = dirname(__DIR__) . '/config';
        $line = '[' . date('Y-m-d H:i:s') . '] ' . ($_SERVER['REQUEST_URI'] ?? 'cli') . ' :: ' . $msg . "\n";
        if (is_dir($dir) && is_writable($dir)) @file_put_contents($dir . '/errors.log', $line, FILE_APPEND | LOCK_EX);
        error_log('khatwa: ' . $msg);
    }

    function kh_error_page($ref) {
        if (headers_sent() === false) http_response_code(500);
        if (defined('KH_API')) {
            if (!headers_sent()) header('Content-Type: application/json; charset=utf-8');
            echo json_encode(['success' => false, 'message' => 'حدث خطأ غير متوقع (رمز ' . $ref . ')'], JSON_UNESCAPED_UNICODE);
            return;
        }
        echo '<!DOCTYPE html><html lang="ar" dir="rtl"><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">'
           . '<title>خطوة حاج</title><body style="font-family:Tahoma,sans-serif;background:#F3EDE3;color:#292A27;text-align:center;padding:60px 16px">'
           . '<h2>صار خطأ غير متوقع</h2><p>رمز الخطأ: <b dir="ltr">' . htmlspecialchars($ref) . '</b></p>'
           . '<p>افتحي صفحة <a href="health.php" style="color:#A87552">فحص الموقع</a> عشان تشوفين السبب، أو ارجعي <a href="index.php" style="color:#A87552">للرئيسية</a>.</p></body></html>';
    }

    set_exception_handler(function ($ex) {
        $ref = strtoupper(substr(md5(uniqid('', true)), 0, 6));
        kh_error_log($ref . ' ' . get_class($ex) . ': ' . $ex->getMessage() . ' @ ' . basename($ex->getFile()) . ':' . $ex->getLine());
        kh_error_page($ref);
    });
    register_shutdown_function(function () {
        $e = error_get_last();
        if ($e && in_array($e['type'], [E_ERROR, E_PARSE, E_CORE_ERROR, E_COMPILE_ERROR], true)) {
            $ref = strtoupper(substr(md5(uniqid('', true)), 0, 6));
            kh_error_log($ref . ' FATAL: ' . $e['message'] . ' @ ' . basename($e['file']) . ':' . $e['line']);
            kh_error_page($ref);
        }
    });
    ini_set('display_errors', '0');
}
