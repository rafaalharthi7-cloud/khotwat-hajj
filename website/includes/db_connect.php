<?php
// =====================================================================
// db_connect.php — الاتصال بقاعدة البيانات (الموقع والتطبيق)
// ترتيب البحث عن بيانات الاتصال:
//   1) config/db.local.php  (يُنشأ من صفحة install.php أو يدويًا)
//   2) متغيرات البيئة KH_DB_* (للتجربة على الجهاز)
//   3) config/db.php القديم (لو موجود من نسخة سابقة: يبقى بنفس الهوست واليوزر والباس)
//   4) لا شيء → صفحة الإعداد install.php
// =====================================================================
require_once __DIR__ . '/errors.php';

require_once __DIR__ . '/db_connect_helpers.php';

if (!isset($conn) || !($conn instanceof mysqli)) {
    $__c = kh_db_settings();
    if ($__c) {
        try { $conn = kh_db_open($__c); }
        catch (Throwable $ex) { kh_error_log('db connect: ' . $ex->getMessage()); kh_db_fail('تعذّر الاتصال بقاعدة البيانات. تأكدي من الهوست واليوزر والباس.'); }
    } elseif (kh_legacy_db_file() && ($__c = kh_legacy_db_parse(kh_legacy_db_file()))) {
        // ملف الاتصال القديم: نقرأ بياناته كنص (يشتغل حتى لو فيه غلطة إملائية)
        try { $conn = kh_db_open($__c); }
        catch (Throwable $ex) { kh_error_log('legacy db.php connect: ' . $ex->getMessage()); kh_db_fail('تعذّر الاتصال بقاعدة البيانات. تأكدي من الهوست واليوزر والباس في config/db.php أو افتحي install.php.'); }
    } elseif (kh_legacy_db_file()) {
        // ملف الاتصال القديم (يعرّف $conn بنفسه)
        try { require_once kh_legacy_db_file(); }
        catch (Throwable $ex) { kh_error_log('legacy db.php: ' . $ex->getMessage()); kh_db_fail('تعذّر الاتصال بقاعدة البيانات.'); }
        if (!isset($conn) || !($conn instanceof mysqli)) kh_db_fail('ملف config/db.php القديم ما عرّف الاتصال $conn.');
    } else {
        if (defined('KH_API')) kh_db_fail('الموقع لسّا ما تم إعداده.');
        header('Location: ' . (defined('KH_SITE_URL') ? KH_SITE_URL : '') . 'install.php');
        exit;
    }
    unset($__c);
}
