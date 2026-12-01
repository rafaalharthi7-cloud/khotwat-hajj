<?php
// =====================================================================
// api/config.php — واجهة التطبيق. نفس قاعدة البيانات ونفس منطق الموقع:
//   ../website/config/db.php      (الاتصال)
//   ../website/includes/core.php  (القواعد: الحجز، الاستلام، الإرجاع، المتطوعين، الفريق)
// المصادقة: Authorization: Bearer <token> من auth_login.php
// كل الردود: {"success": bool, "message": string, ...}
// =====================================================================
define('KH_API', true);
header('Content-Type: application/json; charset=utf-8');
header('Access-Control-Allow-Origin: *');
header('Access-Control-Allow-Headers: Content-Type, Authorization, X-Lang, X-Auth-Token, Accept');
header('Access-Control-Allow-Methods: GET, POST, OPTIONS');
if (($_SERVER['REQUEST_METHOD'] ?? '') === 'OPTIONS') { http_response_code(204); exit; }

// الموقع ممكن يكون في مجلد website/ أو مباشرة في جذر الاستضافة (htdocs)
$KH_SITE = is_dir(__DIR__ . '/../website/includes') ? __DIR__ . '/../website' : __DIR__ . '/..';
require_once $KH_SITE . '/includes/db_connect.php';
require_once $KH_SITE . '/includes/core.php';
require_once $KH_SITE . '/includes/i18n.php';

set_exception_handler(function ($ex) {
    error_log('khatwa api: ' . $ex->getMessage());
    api_out(false, 'حدث خطأ غير متوقع، حاول مرة ثانية.', [], 500);
});
ensure_schema($conn);
run_housekeeping();

function api_out($ok, $message = '', array $data = [], $code = null) {
    http_response_code($code ?? ($ok ? 200 : 400));
    // التطبيق يرسل X-Lang: en لو اختار English → نترجم الرسالة بنفس قاموس الموقع
    if (strtolower($_SERVER['HTTP_X_LANG'] ?? '') === 'en' && is_string($message) && function_exists('kh_tr')) $message = kh_tr($message);
    echo json_encode(array_merge(['success' => (bool)$ok, 'message' => $message], $data), JSON_UNESCAPED_UNICODE);
    exit;
}
function api_input() {
    static $in = null;
    if ($in === null) {
        $in = json_decode(file_get_contents('php://input') ?: '', true);
        if (!is_array($in)) $in = $_POST;
    }
    return $in;
}
function api_bearer() {
    $h = $_SERVER['HTTP_AUTHORIZATION'] ?? $_SERVER['REDIRECT_HTTP_AUTHORIZATION'] ?? '';
    if (!$h && !empty($_SERVER['HTTP_X_AUTH_TOKEN'])) $h = 'Bearer ' . $_SERVER['HTTP_X_AUTH_TOKEN']; // استضافات تشيل Authorization
    if (!$h && function_exists('getallheaders')) { foreach (getallheaders() as $k => $v) if (strcasecmp($k, 'Authorization') === 0) $h = $v; }
    return preg_match('/Bearer\s+([a-f0-9]{64})/i', $h, $m) ? strtolower($m[1]) : null;
}
// يرجّع المستخدم أو يوقف الطلب بـ 401/403
function api_auth(...$roles) {
    $u = api_user_from_token(api_bearer());
    if (!$u || ($u['role'] === 'driver' && $u['driver_account_status'] !== 'approved')
        || (is_staff_role($u['role']) && ($u['staff_status'] ?? 'approved') !== 'approved')
        || ($u['role'] === 'campaign' && ($u['campaign_status'] ?? '') !== 'approved')
        || ($u['role'] === 'hajj_volunteer' && ($u['hv_status'] ?? '') !== 'approved')) api_out(false, 'انتهت الجلسة، سجّل دخولك من جديد.', [], 401);
    if ($roles && !in_array($u['role'], $roles, true)) api_out(false, 'هذي الخدمة غير متاحة لنوع حسابك.', [], 403);
    return $u;
}
function api_require_post() {
    if ($_SERVER['REQUEST_METHOD'] !== 'POST') api_out(false, 'استخدم POST', [], 405);
}
