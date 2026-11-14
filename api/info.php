<?php
// GET (بدون تسجيل): الإحصائيات، القواعد، الأسئلة الشائعة، قوائم التسجيل
require_once 'config.php';
api_out(true, '', [
    'stats' => public_stats(),
    'rules' => ['pickup_timeout_min' => PICKUP_TIMEOUT_MIN, 'return_due_hours' => RETURN_DUE_HOURS, 'driver_offer_min' => DRIVER_OFFER_MIN],
    'faq' => array_map(function ($f) { return ['q' => $f[0], 'a' => $f[1]]; }, faq_list()),
    'nationalities' => nationality_list(), 'conditions' => condition_types(), 'blood_types' => blood_types(),
    'country_codes' => array_keys(country_codes()),
    'ratings' => rating_summary(),
]);
