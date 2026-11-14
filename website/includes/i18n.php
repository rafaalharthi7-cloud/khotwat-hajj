<?php
// ===========================================================
// i18n.php — ترجمة الموقع للإنجليزي
// كل صفحة مكتوبة بالعربي. لما يختار الزائر EN، نمرّر الصفحة كاملة (النصوص، الأزرار،
// placeholder، رسائل التنبيه، نصوص الجافاسكربت) على قاموس lang/en.php قبل ما توصل للمتصفح.
// القيم اللي ترسلها النماذج (value) ما تتغير، فكل شي يشتغل نفس العربي.
// النصوص اللي فيها أرقام تنكتب في القاموس بـ {0} {1}… مثل: '{0} عربة متاحة الآن' => '{0} carts available now'
// ===========================================================

function kh_i18n_dict() {
    static $d = null;
    if ($d === null) {
        $f = __DIR__ . '/../lang/en.php';
        $d = file_exists($f) ? (require $f) : [];
    }
    return $d;
}
function kh_has_ar($s) { return (bool)preg_match('/[\x{0600}-\x{06FF}]/u', $s); }

// يحوّل الأرقام إلى {0} {1}… والنصوص بين «» إلى {q0} {q1}… ويرجع القالب والقيم
function kh_i18n_template($s, $quotes = true) {
    $nums = []; $qs = [];
    if ($quotes) $s = preg_replace_callback('/«([^«»]+)»/u', function ($m) use (&$qs) { $qs[] = $m[1]; return '«{q' . (count($qs) - 1) . '}»'; }, $s);
    $tpl = preg_replace_callback('/(?<![{q])[0-9٠-٩]+(?:[.,:٫][0-9٠-٩]+)*(?!})/u', function ($m) use (&$nums) { $nums[] = $m[0]; return '{' . (count($nums) - 1) . '}'; }, $s);
    return [$tpl, $nums, $qs];
}
function kh_i18n_fill($t, $nums, $qs) {
    $t = preg_replace_callback('/\{q(\d+)\}/', function ($x) use ($qs) { return kh_tr($qs[(int)$x[1]] ?? ''); }, $t);
    return preg_replace_callback('/\{(\d+)\}/', function ($x) use ($nums) { return $nums[(int)$x[1]] ?? ''; }, $t);
}

// ترجمة نص واحد (بدون HTML)
function kh_tr($s) {
    if (!kh_has_ar($s)) return $s;
    $d = kh_i18n_dict();
    if (!preg_match('/^(\s*)(.*?)(\s*)$/us', $s, $m)) return $s;
    [$all, $pre, $core, $post] = $m;
    $core = preg_replace('/\s+/u', ' ', $core);
    if (isset($d[$core])) return $pre . $d[$core] . $post;
    foreach ([true, false] as $q) {
        [$tpl, $nums, $qs] = kh_i18n_template($core, $q);
        if (($nums || $qs) && isset($d[$tpl])) return $pre . kh_i18n_fill($d[$tpl], $nums, $qs) . $post;
    }
    // أنماط فيها أسماء أشخاص (مفاتيح تبدأ بـ ~)
    foreach ($d['~'] ?? [] as $re => $rep) {
        if (preg_match($re, $core, $x)) {
            $r = $rep; foreach ($x as $i => $v) if ($i) $r = str_replace('$' . $i, kh_tr($v), $r);
            return $pre . $r . $post;
        }
    }
    // رمز في البداية مثل ● أو ·
    if (preg_match('/^([●·•—–\-©✓✔✖#]+ ?)(.+)$/u', $core, $x) && kh_has_ar($x[2])) {
        $t = kh_tr($x[2]); if ($t !== $x[2]) return $pre . $x[1] . $t . $post;
    }
    // «نص (تفاصيل)»: نترجم الجزأين
    if (preg_match('/^(.+) \(([^()]+)\)$/u', $core, $b)) {
        $a1 = kh_tr($b[1]); $a2 = kh_tr($b[2]); $a3 = kh_tr('(' . $b[2] . ')');
        if ($a3 !== '(' . $b[2] . ')' && $a1 !== $b[1]) return $pre . $a1 . ' ' . $a3 . $post;
        if ($a1 !== $b[1] || $a2 !== $b[2]) return $pre . $a1 . ' (' . $a2 . ')' . $post;
    }
    // جمل مركّبة: نترجم كل جزء لحاله
    foreach ([' · ', ' — ', ' – ', ' | ', '، ', ': ', ' - ', '؟ ', '. ', ' / '] as $sep) {
        if (mb_strpos($core, $sep) !== false) {
            $parts = explode($sep, $core);
            $out = array_map('kh_tr', $parts);
            if ($out !== $parts) {
                $sep2 = ['، ' => ', ', '؟ ' => '? '][$sep] ?? $sep;
                return $pre . implode($sep2, $out) . $post;
            }
        }
    }
    // علامة ترقيم في الآخر
    if (preg_match('/^(.*?)(\s*)([.،:؟!*—]+)$/u', $core, $p) && $p[1] !== '') {
        $t = kh_tr($p[1]);
        if ($t !== $p[1]) return $pre . $t . $p[2] . strtr($p[3], ['،' => ',', '؟' => '?']) . $post;
    }
    return $s;
}

// ترجمة نص جافاسكربت داخل علامات تنصيص
function kh_tr_js($html) {
    return preg_replace_callback('/(["\'])((?:\\\\.|(?!\1)[^\\\\\n])*)\1/u', function ($m) {
        if (!kh_has_ar($m[2])) return $m[0];
        $raw = stripcslashes($m[2]);
        if (strpos($raw, '<') !== false) return $m[1] . addcslashes(kh_translate_html($raw, false), $m[1] . "\\\n") . $m[1];
        $t = kh_tr($raw);
        return $t === $raw ? $m[0] : $m[1] . addcslashes($t, $m[1] . "\\\n") . $m[1];
    }, $html);
}

// ترجمة صفحة HTML كاملة
function kh_translate_html($html, $page = true) {
    // نحمي <textarea> و<style> (محتوى المستخدم والتنسيق) ونترجم <script> لحاله
    $keep = [];
    $html = preg_replace_callback('#<(textarea|style)\b[^>]*>.*?</\1>|<script\b[^>]*>.*?</script>#is', function ($m) use (&$keep) {
        $k = "\x01" . count($keep) . "\x02";
        $keep[$k] = isset($m[1]) && $m[1] !== '' ? $m[0] : kh_tr_js($m[0]);
        return $k;
    }, $html);
    // النصوص بين الوسوم
    $html = preg_replace_callback('/>([^<>]+)</u', function ($m) {
        return '>' . (kh_has_ar($m[1]) ? kh_tr_entities($m[1]) : $m[1]) . '<';
    }, $html);
    // الخصائص اللي يشوفها المستخدم
    $html = preg_replace_callback('/\b(placeholder|title|aria-label|alt|data-confirm|data-msg|onclick|onsubmit|content)="([^"]*)"/u', function ($m) {
        if (!kh_has_ar($m[2])) return $m[0];
        if ($m[1] === 'onclick' || $m[1] === 'onsubmit') {
            return $m[1] . '="' . htmlspecialchars(kh_tr_js(html_entity_decode($m[2], ENT_QUOTES, 'UTF-8')), ENT_QUOTES, 'UTF-8') . '"';
        }
        return $m[1] . '="' . kh_tr_entities($m[2]) . '"';
    }, $html);
    // ملاحظة: <option value="سكري">سكري</option> → النص يتترجم والقيمة تبقى عربي عشان النموذج يشتغل
    return strtr($html, $keep);
}
function kh_tr_entities($s) {
    $dec = html_entity_decode($s, ENT_QUOTES, 'UTF-8');
    $t = strtr(kh_tr($dec), ['٠' => '0', '١' => '1', '٢' => '2', '٣' => '3', '٤' => '4', '٥' => '5', '٦' => '6', '٧' => '7', '٨' => '8', '٩' => '9']);
    return $t === $dec ? $s : htmlspecialchars($t, ENT_NOQUOTES, 'UTF-8');
}

// تجميع النصوص العربية من صفحة (لبناء القاموس) — يستخدمه سكربت الأدوات فقط
function kh_i18n_collect($html) {
    $out = [];
    $add = function ($s) use (&$out) {
        $s = trim(preg_replace('/\s+/u', ' ', html_entity_decode($s, ENT_QUOTES, 'UTF-8')));
        if ($s === '' || !kh_has_ar($s) || kh_tr($s) !== $s) return;
        [$tpl] = kh_i18n_template($s);
        $out[$tpl] = true;
    };
    preg_replace_callback('#<script\b[^>]*>(.*?)</script>#is', function ($m) use ($add) {
        preg_replace_callback('/(["\'])((?:\\\\.|(?!\1)[^\\\\\n])*)\1/u', function ($x) use ($add) {
            $raw = stripcslashes($x[2]);
            if (strpos($raw, '<') !== false) { foreach (kh_i18n_collect($raw) as $k) $add($k); } else $add($raw);
            return '';
        }, $m[1]);
        return '';
    }, $html);
    $h = preg_replace('#<(textarea|style|script)\b[^>]*>.*?</\1>#is', '', $html);
    preg_match_all('/>([^<>]+)</u', $h, $m); foreach ($m[1] as $s) $add($s);
    preg_match_all('/\b(?:placeholder|title|aria-label|alt|data-confirm|data-msg|content)="([^"]*)"/u', $h, $m); foreach ($m[1] as $s) $add($s);
    preg_match_all('/\b(?:onclick|onsubmit)="([^"]*)"/u', $h, $m);
    foreach ($m[1] as $s) foreach (kh_i18n_collect('<script>' . html_entity_decode($s, ENT_QUOTES, 'UTF-8') . '</script>') as $k) $add($k);
    return array_keys($out);
}

// تشغيل الترجمة على مخرجات الصفحة
function kh_i18n_start() {
    if (current_lang() !== 'en' || defined('KH_I18N_STARTED')) return;
    define('KH_I18N_STARTED', true);
    ob_start(function ($buf) { return kh_translate_html($buf); });
}
