<?php
// المساعد الصوتي (ذكاء اصطناعي): التطبيق يحوّل الكلام لنص ويرسله هنا، والرد نص ينقرأ بصوت
// POST {text, lang: ar|en, lat, lng}            → {reply, intent, action?(يحتاج تأكيد), open?: ticket|verify}
// POST {confirm: action, lang, lat, lng}         → ينفّذ الإجراء (حجز / إلغاء / تسليم)
require_once 'config.php';
api_require_post();
$u = api_auth();
$in = api_input();
if (empty($in['lang'])) $in['lang'] = strtolower($_SERVER['HTTP_X_LANG'] ?? 'ar') === 'en' ? 'en' : 'ar';
[$reply, $data] = assistant_handle($u, $in);
api_out(true, '', array_merge(['reply' => $reply], $data));
