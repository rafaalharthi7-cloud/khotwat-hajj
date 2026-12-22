<?php
// =====================================================================
// ai.php — الذكاء الاصطناعي في خطوة حاج (مشترك بين الموقع والتطبيق)
//  1) التنبؤ بالطلب: نموذج تعلّم آلي يتعلّم من سجل الحجوزات (BOOKING) ويتوقع عدد الحجوزات
//     والمتطوعين لكل منطقة في الساعات القادمة → DEMAND_FORECAST، ويقترح نقل العربات قبل الذروة.
//  2) المساعد الصوتي: يفهم كلام الحاج (عربي/إنجليزي) ويحوّله لأمر: حجز، تذكرة، إلغاء، تسليم، مساعدة.
//     الكلام يتحوّل لنص في الجوال/المتصفح، والرد يرجع نص ينقرأ بصوت → ASSISTANT_LOG.
// =====================================================================

const FORECAST_HOURS   = 6;    // نتوقع 6 ساعات قدام
const FORECAST_WEEKS   = 8;    // نتعلّم من آخر 8 أسابيع
const FORECAST_DECAY   = 0.8;  // وزن الأسبوع الأقدم أقل (الأحدث أهم)
const FORECAST_MODEL   = 'ewm-prayer-v1';
const MAKKAH_LAT = 21.4225, MAKKAH_LNG = 39.8262;

// ---------------------------------------------------------------------
// أوقات الصلاة في مكة (طريقة أم القرى: الفجر 18.5°، العشاء بعد المغرب بـ 90 دقيقة)
// ترجع الساعات بالتوقيت المحلي (عشري)
// ---------------------------------------------------------------------
function prayer_times($ts = null) {
    $ts = $ts ?? time();
    $jd = gregoriantojd((int)date('n', $ts), (int)date('j', $ts), (int)date('Y', $ts)) - 0.5;
    $d = $jd - 2451545.0;
    $g = deg2rad(fmod(357.529 + 0.98560028 * $d, 360));
    $q = fmod(280.459 + 0.98564736 * $d, 360);
    $L = deg2rad(fmod($q + 1.915 * sin($g) + 0.020 * sin(2 * $g), 360));
    $e = deg2rad(23.439 - 0.00000036 * $d);
    $ra = rad2deg(atan2(cos($e) * sin($L), cos($L))) / 15;
    $decl = asin(sin($e) * sin($L));
    $eqt = $q / 15 - fmod($ra + 24, 24);
    $eqt = $eqt > 12 ? $eqt - 24 : ($eqt < -12 ? $eqt + 24 : $eqt);
    $noon = 12 + 3 - MAKKAH_LNG / 15 - $eqt;
    $lat = deg2rad(MAKKAH_LAT);
    $ha = function ($angle) use ($lat, $decl) {
        $v = (sin(deg2rad($angle)) - sin($lat) * sin($decl)) / (cos($lat) * cos($decl));
        return rad2deg(acos(max(-1, min(1, $v)))) / 15;
    };
    $asrAlt = rad2deg(atan(1 / (1 + tan(abs($lat - $decl)))));
    $maghrib = $noon + $ha(-0.833);
    return ['fajr' => $noon - $ha(-18.5), 'dhuhr' => $noon + 2 / 60, 'asr' => $noon + $ha($asrAlt),
            'maghrib' => $maghrib, 'isha' => $maghrib + (is_ramadan($ts) ? 2 : 1.5)];
}
function prayer_names() { return ['fajr' => 'الفجر', 'dhuhr' => 'الظهر', 'asr' => 'العصر', 'maghrib' => 'المغرب', 'isha' => 'العشاء']; }
// الساعة اللي تبدأ عند $ts فيها صلاة أو قبلها بساعة؟ (الطلب يرتفع قبل الصلاة)
function prayer_near($ts) {
    $h = (int)date('G', $ts) + (int)date('i', $ts) / 60;
    foreach (prayer_times($ts) as $k => $p) if ($p - $h >= -0.25 && $p - $h <= 1.25) return $k;
    return null;
}
function is_ramadan($ts = null) {
    if (!class_exists('IntlDateFormatter')) return false;
    try {
        $f = new IntlDateFormatter('en_US@calendar=islamic-umalqura', IntlDateFormatter::NONE, IntlDateFormatter::NONE, 'Asia/Riyadh', IntlDateFormatter::TRADITIONAL, 'M');
        return (int)$f->format($ts ?? time()) === 9;
    } catch (Throwable $e) { return false; }
}

// ---------------------------------------------------------------------
// 1) نموذج التنبؤ بالطلب
//   التدريب: لكل منطقة × ساعة من اليوم × يوم من الأسبوع، متوسط موزون أُسّيًا (الأسابيع الأحدث أثقل)
//   الميزات: الساعة، اليوم، قرب الصلاة (معامل يتعلّمه من البيانات)، الموسم (رمضان)، نسبة طلب المتطوع
//   لو البيانات قليلة: يبدأ بتقدير مبدئي ويتحسّن مع كل حجز جديد
// ---------------------------------------------------------------------
function forecast_train() {
    $since = date('Y-m-d H:00:00', time() - FORECAST_WEEKS * 7 * 86400);
    $rows = rows("SELECT zone_id, created_at, driver_status FROM BOOKING WHERE zone_id IS NOT NULL AND created_at >= ?", 's', [$since]);
    $now = time();
    $m = ['zh' => [], 'zdh' => [], 'prayer' => [0, 0], 'other' => [0, 0], 'drivers' => 0, 'n' => count($rows)];
    // مقام المتوسط: مجموع أوزان الأسابيع (كل أسبوع يُحسب مرة لكل ساعة)
    $wsum = 0; for ($k = 0; $k < FORECAST_WEEKS; $k++) $wsum += pow(FORECAST_DECAY, $k);
    $m['wsum'] = $wsum;
    foreach ($rows as $r) {
        $t = strtotime($r['created_at']);
        $w = pow(FORECAST_DECAY, (int)floor(($now - $t) / (7 * 86400)));
        $z = (int)$r['zone_id']; $h = (int)date('G', $t); $dw = (int)date('w', $t);
        $m['zh'][$z][$h] = ($m['zh'][$z][$h] ?? 0) + $w / 7;   // متوسط الساعة على أيام الأسبوع
        $m['zdh'][$z][$dw][$h] = ($m['zdh'][$z][$dw][$h] ?? 0) + $w;
        $m[prayer_near($t) ? 'prayer' : 'other'][0] += $w;
        if ($r['driver_status'] !== 'not_requested') $m['drivers']++;
    }
    // معامل الصلاة المتعلَّم: معدل الطلب في ساعات الصلاة ÷ باقي الساعات (5 صلوات ≈ 7 ساعات من 24)
    $pr = $m['prayer'][0] / 7; $ot = $m['other'][0] / 17;
    $m['prayer_factor'] = ($m['n'] >= 30 && $ot > 0) ? max(1.0, min(3.0, $pr / $ot)) : 1.6;
    $m['driver_ratio'] = $m['n'] >= 10 ? $m['drivers'] / $m['n'] : 0.4;
    return $m;
}
function forecast_predict(array $m, array $zone, $ts) {
    $z = (int)$zone['zone_id']; $h = (int)date('G', $ts); $dw = (int)date('w', $ts);
    $hour = ($m['zh'][$z][$h] ?? 0) / $m['wsum'];
    $day  = ($m['zdh'][$z][$dw][$h] ?? 0) / $m['wsum'];
    $hasData = isset($m['zh'][$z]);
    // دمج: نمط اليوم نفسه + نمط الساعة العام (أثبت لو اليوم بياناته قليلة)
    $base = $hasData ? 0.5 * $day + 0.5 * $hour : (in_array($zone['zone_type'], ['gate'], true) ? 1.0 : 0.5);
    $prayer = prayer_near($ts);
    if ($prayer && !$hasData) $base *= $m['prayer_factor'];
    elseif ($prayer && $hasData && $hour < 0.2) $base = max($base, 0.2 * $m['prayer_factor']);
    if (is_ramadan($ts)) $base *= 1.5;
    return ['bookings' => round($base, 2), 'volunteers' => round($base * $m['driver_ratio'], 2), 'prayer' => $prayer];
}
// المناطق اللي نتوقع لها: أبواب الحرم والأحياء المفتوحة (حتى لو ما فيها عربات الحين — هي اللي تحتاج)
function forecast_zones() {
    return array_values(array_filter(zone_overview(), function ($z) { return in_array($z['zone_type'], ['gate', 'district'], true) && $z['status'] === 'available'; }));
}
// يحدّث التوقعات لو آخر تحديث أقدم من ساعة (أو بالطلب)
function forecast_refresh($force = false) {
    $last = scalar("SELECT MAX(created_at) FROM DEMAND_FORECAST");
    if (!$force && $last && strtotime($last) > time() - 3600) return;
    $m = forecast_train();
    $start = strtotime(date('Y-m-d H:00:00'));
    q("DELETE FROM DEMAND_FORECAST WHERE forecast_hour >= ?", 's', [date('Y-m-d H:00:00', $start)]);
    foreach (forecast_zones() as $zone) {
        for ($i = 0; $i < FORECAST_HOURS; $i++) {
            $ts = $start + $i * 3600; $p = forecast_predict($m, $zone, $ts);
            q("INSERT INTO DEMAND_FORECAST (zone_id, forecast_hour, expected_bookings, expected_volunteers, prayer, model_version) VALUES (?,?,?,?,?,?)",
              'isddss', [(int)$zone['zone_id'], date('Y-m-d H:00:00', $ts), $p['bookings'], $p['volunteers'], $p['prayer'], FORECAST_MODEL]);
        }
    }
    q("DELETE FROM DEMAND_FORECAST WHERE forecast_hour < NOW() - INTERVAL 30 DAY");
}
// دقة النموذج: نقارن توقعات آخر 7 أيام بالحجوزات الفعلية
function forecast_accuracy() {
    $r = row("SELECT COALESCE(SUM(f.expected_bookings),0) pred, COALESCE(SUM(ABS(f.expected_bookings - (SELECT COUNT(*) FROM BOOKING b WHERE b.zone_id = f.zone_id
                     AND b.created_at >= f.forecast_hour AND b.created_at < f.forecast_hour + INTERVAL 1 HOUR))),0) err,
                     COALESCE(SUM((SELECT COUNT(*) FROM BOOKING b WHERE b.zone_id = f.zone_id AND b.created_at >= f.forecast_hour AND b.created_at < f.forecast_hour + INTERVAL 1 HOUR)),0) actual,
                     COUNT(*) n
              FROM DEMAND_FORECAST f WHERE f.forecast_hour < ? AND f.forecast_hour >= NOW() - INTERVAL 7 DAY", 's', [date('Y-m-d H:00:00')]);
    if (!$r || (int)$r['n'] === 0 || (float)$r['actual'] < 5) return null; // بيانات قليلة للحكم
    return max(0, round(100 * (1 - $r['err'] / max($r['actual'], $r['pred'])), 0));
}
// لوحة التوقع: لكل منطقة العربات الحين، المتوقع بالساعات الثلاث الجاية، والفرق + توصيات النقل
function demand_forecast_board() {
    forecast_refresh();
    $m = forecast_train();
    $zones = [];
    foreach (forecast_zones() as $z) {
        $hrs = rows("SELECT forecast_hour, expected_bookings, expected_volunteers, prayer FROM DEMAND_FORECAST WHERE zone_id = ? AND forecast_hour >= ? ORDER BY forecast_hour LIMIT " . FORECAST_HOURS,
                    'is', [(int)$z['zone_id'], date('Y-m-d H:00:00')]);
        $next3 = array_sum(array_map(function ($h) { return (float)$h['expected_bookings']; }, array_slice($hrs, 0, 3)));
        $vol3  = array_sum(array_map(function ($h) { return (float)$h['expected_volunteers']; }, array_slice($hrs, 0, 3)));
        $need = min((int)$z['capacity'], max(2, (int)ceil($next3 * 1.2)));
        $zones[] = ['zone_id' => (int)$z['zone_id'], 'zone_name' => $z['zone_name'], 'available' => (int)$z['carts_available'],
                    'expected_3h' => round($next3, 1), 'volunteers_3h' => (int)ceil($vol3), 'recommended' => $need,
                    'gap' => (int)$z['carts_available'] - $need,
                    'hours' => array_map(function ($h) { return ['hour' => date('H:00', strtotime($h['forecast_hour'])), 'bookings' => (float)$h['expected_bookings'],
                                                                  'prayer' => $h['prayer'] ? prayer_names()[$h['prayer']] : null]; }, $hrs)];
    }
    usort($zones, function ($a, $b) { return $a['gap'] <=> $b['gap']; });
    $pt = prayer_times(); $nowH = (int)date('G') + (int)date('i') / 60; $next = null;
    foreach ($pt as $k => $v) if ($v > $nowH) { $next = [prayer_names()[$k], sprintf('%02d:%02d', floor($v), round(fmod($v, 1) * 60) % 60)]; break; }
    return ['zones' => $zones, 'moves' => forecast_moves($zones), 'accuracy' => forecast_accuracy(), 'trained_on' => $m['n'],
            'prayer_factor' => round($m['prayer_factor'], 2), 'next_prayer' => $next, 'ramadan' => is_ramadan(), 'model' => FORECAST_MODEL];
}
// توصيات: من المناطق اللي فيها فائض إلى اللي فيها نقص
function forecast_moves(array $zones) {
    $sur = array_values(array_filter($zones, function ($z) { return $z['gap'] > 0; }));
    $def = array_values(array_filter($zones, function ($z) { return $z['gap'] < 0; }));
    usort($sur, function ($a, $b) { return $b['gap'] <=> $a['gap']; });
    $moves = [];
    foreach ($def as $d) {
        $need = -$d['gap'];
        foreach ($sur as &$s) {
            if ($need <= 0) break;
            if ($s['gap'] <= 0) continue;
            $n = min($need, $s['gap']); $s['gap'] -= $n; $need -= $n;
            $moves[] = ['from_id' => $s['zone_id'], 'from' => $s['zone_name'], 'to_id' => $d['zone_id'], 'to' => $d['zone_name'], 'count' => $n];
        }
        unset($s);
    }
    return $moves;
}
// «طبّق التوزيع الذكي»: ينقل العربات المتاحة حسب التوصيات
function forecast_apply(array $staff) {
    if (!staff_can($staff['role'], 'fleet')) return [false, 'ما عندك صلاحية نقل العربات.', null];
    $moved = 0;
    foreach (demand_forecast_board()['moves'] as $mv) {
        foreach (rows("SELECT cart_id FROM CART WHERE zone_id = ? AND status = 'available' LIMIT " . (int)$mv['count'], 'i', [$mv['from_id']]) as $c) {
            if (move_cart_to_zone((int)$c['cart_id'], $mv['to_id'])[0]) $moved++;
        }
    }
    return [true, $moved ? "تم نقل $moved عربة حسب توقع الطلب." : 'التوزيع الحالي مناسب للطلب المتوقع.', null];
}

// ---------------------------------------------------------------------
// 2) المساعد الصوتي (معالجة اللغة الطبيعية)
//   الكلام → نص (في الجوال) → هنا: تطبيع النص، استخراج النية والمنطقة وطلب المتطوع → رد + إجراء
//   الإجراءات اللي تغيّر شي (حجز، إلغاء، تسليم) تحتاج تأكيد: الرد يرجع action، والتطبيق يرسله مع confirm
// ---------------------------------------------------------------------
function ai_norm($s) {
    $s = mb_strtolower(trim((string)$s));
    $s = preg_replace('/[\x{064B}-\x{0652}\x{0640}]/u', '', $s);            // التشكيل والتطويل
    $s = strtr($s, ['أ' => 'ا', 'إ' => 'ا', 'آ' => 'ا', 'ة' => 'ه', 'ى' => 'ي', 'ؤ' => 'و', 'ئ' => 'ي']);
    $s = preg_replace('/[^\p{L}\p{N}\s]/u', ' ', $s);
    return trim(preg_replace('/\s+/u', ' ', $s));
}
function ai_has($text, array $words) {
    foreach ($words as $w) if (preg_match('/(^|\s)(و|ف|ب|ل|ال)?' . preg_quote(ai_norm($w), '/') . '/u', $text)) return true;
    return false;
}
// أسماء الأبواب بالإنجليزي → عربي (الحاج يقدر يتكلم إنجليزي)
function ai_en_alias($s) {
    return strtr(mb_strtolower($s), ['king abdulaziz' => 'عبدالعزيز', 'king abdul aziz' => 'عبدالعزيز', 'abdulaziz' => 'عبدالعزيز', 'king fahd' => 'فهد', 'fahd' => 'فهد',
        'king abdullah' => 'عبدالله', 'abdullah' => 'عبدالله', 'umrah' => 'عمره', 'omra' => 'عمره', 'al fath' => 'فتح', 'fath' => 'فتح', 'fatah' => 'فتح',
        'salam' => 'سلام', 'safa' => 'صفا', 'marwa' => 'مروه', 'ajyad' => 'اجياد', 'misfalah' => 'مسفله', 'shubaika' => 'شبيكه', 'jarwal' => 'جرول']);
}
function ai_tokens($s) {
    $stop = ['باب', 'بوابه', 'منطقه', 'من', 'الي', 'عند', 'في', 'عربه', 'gate', 'door', 'the', 'at', 'from', 'to'];
    $out = [];
    foreach (explode(' ', ai_norm($s)) as $t) {
        $t = preg_replace('/^(ال|وال|بال|لل)/u', '', $t);
        if (mb_strlen($t) >= 2 && !in_array($t, $stop, true)) $out[] = $t;
    }
    return $out;
}
// يطابق اسم المنطقة من الكلام (حتى لو ناقص أو بدون «باب»)
function ai_match_zone($text, $lat = null, $lng = null) {
    $zones = array_values(array_filter(zone_overview(null, true), function ($z) { return in_array($z['zone_type'], ['gate', 'district'], true); }));
    if (!$zones) return null;
    $t = ai_tokens(ai_en_alias($text)); $best = null; $bestScore = 0; $tie = false;
    foreach ($zones as $z) {
        $zt = ai_tokens($z['zone_name']); if (!$zt) continue;
        $hit = 0;
        foreach ($zt as $w) foreach ($t as $u) if ($u === $w || (mb_strlen($w) >= 4 && (mb_strpos($u, $w) !== false || mb_strpos($w, $u) !== false) && mb_strlen($u) >= 3)) { $hit++; break; }
        $score = $hit / count($zt);
        if ($hit && $score > $bestScore) { $bestScore = $score; $best = $z; $tie = false; }
        elseif ($hit && $score === $bestScore) $tie = true;   // «الملك» بس: أكثر من باب → نسأله
    }
    if ($best && $bestScore >= 0.5 && empty($tie)) return $best;
    // «أقرب باب»: بالموقع
    if (ai_has(ai_norm($text), ['اقرب', 'قريب', 'nearest', 'closest', 'near']) && $lat !== null && $lng !== null) {
        usort($zones, function ($a, $b) use ($lat, $lng) {
            return meters_between($lat, $lng, (float)$a['lat'], (float)$a['lng']) <=> meters_between($lat, $lng, (float)$b['lat'], (float)$b['lng']);
        });
        return $zones[0];
    }
    return null;
}

// ---------------------------------------------------------------------
// إرشاد الباص: الحاج فندقه بعيد ويجي بحافلات مكة → أي محطة ينزل فيها، وأقرب باب لها،
// ونحجز له عربة مع متطوع ويسلّمها في المحطة لما يرجع. (مواقع المحطات تقريبية، تُعدّل من «المناطق والعربات»)
// ---------------------------------------------------------------------
function ai_bus_districts() {
    // كلمة من كلام الحاج → جزء من اسم المحطة
    return ['عزيزيه' => 'باب علي', 'العزيزيه' => 'باب علي', 'عوالي' => 'باب علي', 'طائف' => 'باب علي', 'غزه' => 'باب علي', 'aziziyah' => 'باب علي', 'awali' => 'باب علي',
            'اجياد' => 'أجياد', 'مصافي' => 'أجياد', 'برج الساعه' => 'أجياد', 'ajyad' => 'أجياد',
            'جرول' => 'جبل الكعبة', 'زاهر' => 'جبل الكعبة', 'طريق المدينه' => 'جبل الكعبة', 'جبل الكعبه' => 'جبل الكعبة', 'jarwal' => 'جبل الكعبة', 'zahir' => 'جبل الكعبة',
            'شبيكه' => 'الشبيكة', 'قطار' => 'الشبيكة', 'shubaika' => 'الشبيكة', 'train' => 'الشبيكة',
            'ريع بخش' => 'ريع بخش', 'وادي ابراهيم' => 'ريع بخش'];
}
function ai_bus_district($t) {
    foreach (ai_bus_districts() as $k => $v) if (mb_strpos($t, ai_norm($k)) !== false) return $v;
    return null;
}
function ai_bus_stations() { return array_values(array_filter(zone_overview(), function ($z) { return $z['zone_type'] === 'bus' && $z['status'] === 'available'; })); }
// محطة من جهة موقع الحاج (اتجاهه من الكعبة): شرق → باب علي، جنوب → أجياد، شمال/طريق المدينة → جبل الكعبة، غرب → الشبيكة/ريع بخش
function ai_station_by_direction($lat, $lng) {
    if (meters_between(MAKKAH_LAT, MAKKAH_LNG, $lat, $lng) < 1200) return null; // قريب من الحرم: ما يحتاج باص
    $b = fmod(rad2deg(atan2(($lng - MAKKAH_LNG) * cos(deg2rad(MAKKAH_LAT)), $lat - MAKKAH_LAT)) + 360, 360);
    $key = ($b >= 45 && $b < 135) ? 'باب علي' : (($b >= 135 && $b < 225) ? 'أجياد' : (($b >= 225 && $b < 290) ? 'الشبيكة' : (($b >= 290 && $b < 330) ? 'ريع بخش' : 'جبل الكعبة')));
    return $key;
}
function ai_find_station($key) {
    foreach (ai_bus_stations() as $z) if (mb_strpos($z['zone_name'], $key) !== false) return $z;
    return null;
}
function ai_hotel_match($raw) {
    $t = ai_tokens($raw); if (!$t) return null;
    foreach (zone_overview() as $z) {
        if ($z['zone_type'] !== 'hotel') continue;
        $zt = array_diff(ai_tokens($z['zone_name']), ['فندق', 'مكه', 'ابراج', 'البيت', 'برج', 'جبل']);
        foreach ($zt as $w) if (mb_strlen($w) >= 4 && in_array($w, $t, true)) return $z;
    }
    return null;
}
function ai_nearest_gate(array $st) {
    $best = null; $bd = INF;
    foreach (zone_overview(null, true) as $z) {
        if ($z['zone_type'] !== 'gate' || (int)$z['carts_available'] < 1 || $z['lat'] === null) continue;
        $d = meters_between((float)$st['lat'], (float)$st['lng'], (float)$z['lat'], (float)$z['lng']);
        if ($d < $bd) { $bd = $d; $best = $z; }
    }
    return $best ? [$best, (int)round($bd / 10) * 10] : [null, 0];
}
function ai_intent($t) {
    if (ai_has($t, ['الغ', 'الغاء', 'كنسل', 'cancel'])) return 'cancel';
    if (ai_has($t, ['سلم', 'اسلم', 'تسليم', 'خلصت', 'رجع العربه', 'hand over', 'handover', 'return', 'done'])) return 'handover';
    if (ai_has($t, ['باص', 'باصات', 'حافله', 'حافلات', 'محطه', 'انزل', 'نازل', 'انزل وين', 'خارج الحرم', 'فندقي بعيد', 'فندقي', 'سكني', 'bus', 'station', 'shuttle', 'get off', 'my hotel']) || ai_bus_district($t)) return 'bus';
    if (ai_has($t, ['طوارئ', 'اسعاف', 'تعبان', 'دايخ', 'ساعدوني', 'emergency', 'ambulance', 'sos', 'urgent'])) return 'emergency';
    if (ai_has($t, ['تذكره', 'تذكرتي', 'حجزي', 'وين عربتي', 'حاله', 'المتطوع وين', 'ticket', 'status', 'my booking', 'where is'])) return 'status';
    if (ai_has($t, ['احجز', 'حجز', 'ابي عربه', 'ابغي عربه', 'ابغا عربه', 'اريد عربه', 'عايز عربه', 'كرسي', 'book', 'wheelchair', 'need a cart', 'want a cart', 'reserve'])) return 'book';
    if (ai_has($t, ['وش تقدر', 'ساعدني', 'مساعده', 'كيف', 'help', 'what can'])) return 'help';
    if (ai_has($t, ['السلام', 'مرحبا', 'هلا', 'hello', 'hi', 'salam'])) return 'greet';
    return 'unknown';
}
// ---------------------------------------------------------------------
// الحجز خطوة بخطوة: «احجز عربة» ← مع دفّاع أو بدون ← موقعي (GPS) أو أقرب باب ← تأكيد
// الرد يرجّع step + ctx + choices (أزرار)، والحاج يضغط زر أو يجاوب بصوته.
// ---------------------------------------------------------------------
function ai_word($t, array $words) {
    foreach ($words as $w) if (preg_match('/(^|\s)' . preg_quote(ai_norm($w), '/') . '(\s|$)/u', $t)) return true;
    return false;
}
// جواب سؤال الدفّاع: true مع متطوع يدفع، false بدون، null ما فهمنا
function ai_driver_answer($t, $strict = false) {
    if (ai_has($t, ['بدون', 'لحالي', 'بنفسي', 'وحدي', 'ما ابي', 'ما احتاج', 'مو لازم', 'توصيل بس', 'يوصلها بس', 'without', 'myself', 'alone', 'just deliver', 'only deliver'])
        || (!$strict && ai_word($t, ['لا', 'لا شكرا', 'no', 'nope']))) return false;
    if (ai_has($t, ['دفاع', 'يدفع', 'يدفعني', 'متطوع', 'push', 'volunteer', 'helper', 'someone'])
        || (!$strict && (ai_has($t, ['مع']) || ai_word($t, ['نعم', 'ايوه', 'ايه', 'اي', 'اكيد', 'yes', 'yeah', 'with'])))) return true;
    return null;
}
function ai_wants_gps($t) {
    return ai_has($t, ['موقعي', 'مكاني', 'لوكيشن', 'هنا', 'عندي', 'اقرب', 'قريب', 'gps', 'my location', 'here', 'nearest', 'closest', 'location']);
}
// أزرار الأبواب: المتاحة فيها عربات، والأقرب أول لو نعرف موقعه
function ai_gate_choices($want, $lat = null, $lng = null, $en = false) {
    $g = array_values(array_filter(zone_overview(null, true), function ($z) { return $z['zone_type'] === 'gate' && (int)$z['carts_available'] > 0 && $z['block_reason'] === '' && $z['lat'] !== null; }));
    if ($lat !== null && $lng !== null) usort($g, function ($a, $b) use ($lat, $lng) { return meters_between($lat, $lng, (float)$a['lat'], (float)$a['lng']) <=> meters_between($lat, $lng, (float)$b['lat'], (float)$b['lng']); });
    $out = [];
    foreach (array_slice($g, 0, 6) as $z) $out[] = ['label' => $en && function_exists('kh_tr') ? kh_tr($z['zone_name']) : $z['zone_name'], 'action' => ['type' => 'book_gate', 'zone_id' => (int)$z['zone_id'], 'want_driver' => (bool)$want]];
    return $out;
}
function ai_driver_phrase($want, $en) {
    return $want ? ($en ? ' with a volunteer to push it' : '، ومتطوع يدفعها معك') : ($en ? ', delivered by a volunteer' : '، ويوصلها لك متطوع وتكمل بنفسك');
}
function ai_ask_driver($en, array $ctx = []) {
    $say = $en ? 'Sure. Do you want a volunteer to push the cart with you, or just deliver it and you continue on your own?'
               : 'أبشر. تبي متطوع يدفع العربة معك طول الطريق، ولا يوصلها لك بس وتكمل بنفسك؟';
    return [$say, ['step' => 'driver', 'ctx' => $ctx, 'choices' => [
        ['label' => $en ? 'With a volunteer pushing' : 'مع متطوع يدفعني', 'action' => ['type' => 'book_driver', 'want_driver' => true] + $ctx],
        ['label' => $en ? 'Without, I will push it' : 'بدون، أدفعها بنفسي', 'action' => ['type' => 'book_driver', 'want_driver' => false] + $ctx],
    ]]];
}
function ai_ask_location($want, $en, $lat = null, $lng = null, $pre = '') {
    $say = $pre . ($en ? 'Where are you now? Share your location and the cart comes right to you, or pick the gate nearest to you.'
                       : 'وين أنت الحين؟ شارك موقعك وتجيك العربة لين عندك، أو اختر أقرب باب لك.');
    $choices = array_merge([['label' => $en ? 'Use my location' : 'استخدم موقعي', 'gps' => true, 'action' => ['type' => 'book_gps', 'want_driver' => (bool)$want]]],
                           ai_gate_choices($want, $lat, $lng, $en));
    return [$say, ['step' => 'location', 'ctx' => ['want_driver' => (bool)$want], 'choices' => $choices]];
}
function ai_book_gps($want, $lat, $lng, $en, $geoErr = '') {
    $demoNote = '';
    if (($lat === null || $lng === null) && DEMO_ANYWHERE) {
        // وضع العرض: الجهاز ما عطانا موقعه (إذن مقفول أو إشارة ضعيفة داخل القاعة) → نقطة العرض في الساحات، ونقولها بوضوح
        $lat = DEMO_LAT; $lng = DEMO_LNG;
        $demoNote = $en ? '(Demo mode: we could not read your device location, so we used a point in the Haram courtyards.) '
                        : '(وضع العرض: ما قدرنا نقرأ موقع جهازك' . ($geoErr === 'denied' ? '، لأن الموقع مو مسموح للمتصفح' : '') . '، فاستخدمنا نقطة في ساحات الحرم.) ';
    }
    if ($lat === null || $lng === null)
        return ai_ask_location($want, $en, null, null, $en ? 'I could not get your location (allow location in your browser). ' : 'ما وصلني موقعك (اسمح بالموقع من المتصفح). ');
    [$lat, $lng] = demo_map_point($lat, $lng);
    if (!in_service_area($lat, $lng)) return ai_ask_location($want, $en, null, null, $en ? 'You are outside the service area (the Haram, its courtyards and nearby hotels). ' : 'موقعك برّا منطقة الخدمة (الحرم وساحاته والفنادق القريبة). ');
    $p = delivery_preview($lat, $lng);
    if (empty($p['depot'])) return [$p['msg'] ?? ($en ? 'No carts are available right now.' : 'ما فيه عربات متاحة الحين.'), ['step' => 'location', 'ctx' => ['want_driver' => (bool)$want], 'choices' => ai_gate_choices($want, $lat, $lng, $en)]];
    $d = $p['depot'];
    $say = $demoNote . ($en ? ($demoNote ? '' : 'Found you. ') . 'The cart will come from ' . (function_exists('kh_tr') ? kh_tr($d['zone_name']) : $d['zone_name']) . ' (' . fmt_meters($d['distance_m']) . ' away)' . ai_driver_phrase($want, true) . '. Shall I confirm the booking?'
               : ($demoNote ? '' : 'لقيت موقعك. ') . 'العربة بتجيك من ' . $d['zone_name'] . ' (تبعد ' . fmt_meters($d['distance_m']) . ')' . ai_driver_phrase($want, false) . '. أأكد الحجز؟');
    return [$say, ['action' => ['type' => 'book', 'use_gps' => true, 'demo_point' => $demoNote !== '', 'zone_id' => (int)$d['zone_id'], 'want_driver' => (bool)$want, 'label' => $d['zone_name']]]];
}
function ai_book_gate($zone_id, $want, $en) {
    $z = null;
    foreach (zone_overview(null, true) as $x) if ((int)$x['zone_id'] === (int)$zone_id) $z = $x;
    if (!$z || $z['block_reason'] !== '' || (int)$z['carts_available'] < 1) return ai_ask_location($want, $en, null, null, $en ? 'That gate has no carts right now. ' : 'هذا الباب ما فيه عربات متاحة الحين. ');
    $name = $en && function_exists('kh_tr') ? kh_tr($z['zone_name']) : $z['zone_name'];
    $say = $en ? 'Shall I book a cart at ' . $name . ai_driver_phrase($want, true) . '?'
               : 'أحجز لك عربة عند ' . $z['zone_name'] . ai_driver_phrase($want, false) . '؟';
    return [$say, ['action' => ['type' => 'book', 'zone_id' => (int)$z['zone_id'], 'want_driver' => (bool)$want, 'label' => $z['zone_name']]]];
}
function ai_log($user_id, $text, $intent, $zone_id = null) {
    try { q("INSERT INTO ASSISTANT_LOG (user_id, utterance, intent, zone_id) VALUES (?,?,?,?)", 'issi', [(int)$user_id, mb_substr($text, 0, 255), $intent, $zone_id]); } catch (Throwable $e) {}
}
// $in: text, lang (ar|en), lat, lng, confirm (action مرجّع من رد سابق)
// يرجّع [reply, data] — data: intent, action (يحتاج تأكيد), done, booking, open
function assistant_handle(array $u, array $in) {
    $en = ($in['lang'] ?? 'ar') === 'en'
        || (!empty($in['text']) && !preg_match('/[\x{0600}-\x{06FF}]/u', $in['text']) && preg_match('/[a-z]/i', $in['text'])); // تكلّم إنجليزي → نرد إنجليزي
    $T = function ($ar, $enText) use ($en) { return $en ? $enText : $ar; };
    $ZN = function ($name) use ($en) { return $en && function_exists('kh_tr') ? kh_tr($name) : $name; };
    $lat = isset($in['lat']) && $in['lat'] !== '' ? (float)$in['lat'] : null;
    $lng = isset($in['lng']) && $in['lng'] !== '' ? (float)$in['lng'] : null;

    // تنفيذ إجراء بعد التأكيد
    if (!empty($in['confirm']) && is_array($in['confirm'])) {
        $a = $in['confirm'];
        $want = !empty($a['want_driver']);
        if (in_array($a['type'] ?? '', ['book_driver', 'book_gps', 'book_gate'], true) && $u['role'] !== 'pilgrim') return [$T('الحجز متاح لحسابات الحجاج فقط.', 'Booking is for pilgrim accounts only.'), ['intent' => 'book']];
        if (($a['type'] ?? '') === 'book_driver') {
            if (!empty($a['zone_id'])) return array_replace_recursive(ai_book_gate((int)$a['zone_id'], $want, $en), [1 => ['intent' => 'book']]);
            if (!empty($a['gps'])) return array_replace_recursive(ai_book_gps($want, $lat, $lng, $en, (string)($in['geo_error'] ?? '')), [1 => ['intent' => 'book']]);
            return array_replace_recursive(ai_ask_location($want, $en, $lat, $lng), [1 => ['intent' => 'book']]);
        }
        if (($a['type'] ?? '') === 'book_gps') return array_replace_recursive(ai_book_gps($want, $lat, $lng, $en, (string)($in['geo_error'] ?? '')), [1 => ['intent' => 'book']]);
        if (($a['type'] ?? '') === 'book_gate') return array_replace_recursive(ai_book_gate((int)($a['zone_id'] ?? 0), $want, $en), [1 => ['intent' => 'book']]);
        if (($a['type'] ?? '') === 'book') {
            $drop = ($a['dropoff_type'] ?? '') === 'bus' && !empty($a['dropoff_zone_id'])
                ? ['dropoff_type' => 'bus', 'dropoff_zone_id' => (int)$a['dropoff_zone_id']]
                : ['dropoff_type' => 'zone', 'dropoff_zone_id' => (int)($a['zone_id'] ?? 0)];
            $gps = null;
            if (!empty($a['use_gps'])) {   // اختار «موقعي»: العربة تروح لمكانه. اختار باب: تنتظره عند الباب
                if (($lat === null || $lng === null) && !empty($a['demo_point']) && DEMO_ANYWHERE) { $lat = DEMO_LAT; $lng = DEMO_LNG; }
                if ($lat !== null && $lng !== null) [$lat, $lng] = demo_map_point($lat, $lng);
                if ($lat === null || $lng === null || !in_service_area($lat, $lng)) return [$T('ما قدرنا نحدد موقعك، اختر أقرب باب لك.', 'We could not get your location, please pick the nearest gate.'), ['intent' => 'book'] + ai_ask_location($want, $en)[1]];
                $gps = ['lat' => $lat, 'lng' => $lng, 'note' => $T('موقعي الحالي (من المساعد)', 'My location (assistant)')];
            }
            [$ok, $msg, $b] = create_booking($u['user_id'], (int)($a['zone_id'] ?? 0), !empty($a['want_driver']), $drop, $gps);
            ai_log($u['user_id'], '[confirm book]', 'book_confirmed', (int)($a['zone_id'] ?? 0));
            $say = $ok ? $T('تم الحجز. حجزنا لك العربة #' . $b['cart_id'] . ' من ' . $b['zone_name'] . '، ونبحث الحين عن أقرب متطوع يجيبها ' . ($gps ? 'لين عندك' : 'لك') . '. تابع وصوله من تذكرتك، ولما يوصل امسح QR العربة.' . (($a['dropoff_type'] ?? '') === 'bus' ? ' ولما ترجع سلّم العربة في المحطة.' : ''),
                             'Booked. Cart #' . $b['cart_id'] . ' from ' . $ZN($b['zone_name']) . ' is reserved and we are finding the nearest volunteer to bring it to you. Follow them from your ticket and scan the cart QR when they arrive.')
                       : ($en && function_exists('kh_tr') ? kh_tr($msg) : $msg);
            return [$say, ['intent' => 'book', 'done' => $ok, 'booking' => $b, 'open' => $ok ? 'ticket' : null]];
        }
        if (($a['type'] ?? '') === 'cancel') {
            [$ok, $msg] = cancel_booking($u['user_id'], (int)($a['booking_id'] ?? 0));
            return [$ok ? $T('تم إلغاء الحجز.', 'Your booking was cancelled.') : $msg, ['intent' => 'cancel', 'done' => $ok]];
        }
        if (($a['type'] ?? '') === 'handover') {
            [$ok, $msg] = handover_here($u['user_id'], (int)($a['booking_id'] ?? 0), $lat, $lng);
            return [$ok ? $T('أرسلنا موقعك للمتطوعين القريبين، انتظر لين يستلم أحدهم العربة.', 'We sent your location to nearby volunteers. Please wait for one to collect the cart.') : $msg, ['intent' => 'handover', 'done' => $ok, 'open' => 'ticket']];
        }
        return [$T('ما فهمت الطلب.', 'Sorry, I did not understand.'), ['intent' => 'unknown']];
    }

    $raw = (string)($in['text'] ?? ''); $t = ai_norm($raw);
    if ($t === '') return [$T('ما سمعت شي، جرّب مرة ثانية.', 'I did not hear anything, please try again.'), ['intent' => 'empty']];
    $intent = ai_intent($t);
    // جواب على سؤال سابق (مع دفّاع؟ / وين أنت؟)
    $step = (string)($in['step'] ?? ''); $ctx = is_array($in['ctx'] ?? null) ? $in['ctx'] : [];
    if ($u['role'] === 'pilgrim' && $step === 'driver' && in_array($intent, ['book', 'unknown', 'greet', 'help'], true)) {
        $d = ai_driver_answer($t);
        if ($d !== null) {
            ai_log($u['user_id'], $raw, 'book_driver');
            return array_replace_recursive((!empty($ctx['zone_id']) ? ai_book_gate((int)$ctx['zone_id'], $d, $en) : (!empty($ctx['gps']) ? ai_book_gps($d, $lat, $lng, $en, (string)($in['geo_error'] ?? '')) : ai_ask_location($d, $en, $lat, $lng))), [1 => ['intent' => 'book']]);
        }
        return array_replace_recursive(ai_ask_driver($en, $ctx), [0 => $T('ما فهمت عليك. ', 'Sorry, I did not get that. ') . ai_ask_driver($en, $ctx)[0], 1 => ['intent' => 'book']]);
    }
    if ($u['role'] === 'pilgrim' && $step === 'location' && in_array($intent, ['book', 'unknown', 'greet', 'help'], true)) {
        $want = !empty($ctx['want_driver']);
        ai_log($u['user_id'], $raw, 'book_location');
        if (ai_wants_gps($t)) return array_replace_recursive(ai_book_gps($want, $lat, $lng, $en, (string)($in['geo_error'] ?? '')), [1 => ['intent' => 'book']]);
        $z = ai_match_zone($raw);
        if ($z && $z['zone_type'] === 'gate') return array_replace_recursive(ai_book_gate((int)$z['zone_id'], $want, $en), [1 => ['intent' => 'book']]);
        return array_replace_recursive(ai_ask_location($want, $en, $lat, $lng, $T('ما عرفت المكان. ', 'I did not catch the place. ')), [1 => ['intent' => 'book']]);
    }
    $open = $u['role'] === 'pilgrim' ? open_booking_for_renter($u['user_id']) : null;
    $zone = null;

    switch ($intent) {
        case 'book':
            if ($u['role'] !== 'pilgrim') { $r = [$T('الحجز متاح لحسابات الحجاج فقط.', 'Booking is for pilgrim accounts only.'), []]; break; }
            if ($open) { $r = [$T('عندك حجز مفتوح رقم ' . $open['booking_id'] . ' من ' . $open['zone_name'] . '.', 'You already have an open booking #' . $open['booking_id'] . ' at ' . $ZN($open['zone_name']) . '.'), ['open' => 'ticket']]; break; }
            // لو قال كل شي في جملة وحدة («احجز من باب الفتح مع متطوع») نختصر الخطوات، وإلا نسأله خطوة خطوة
            $driver = ai_driver_answer($t, true);
            $gpsAsk = ai_wants_gps($t);
            $zone = $gpsAsk ? null : ai_match_zone($raw);
            if ($zone && $zone['zone_type'] !== 'gate') $zone = null;
            $ctx = $zone ? ['zone_id' => (int)$zone['zone_id']] : ($gpsAsk ? ['gps' => true] : []);
            if ($driver === null) { $r = ai_ask_driver($en, $ctx); break; }
            if ($zone) { $r = ai_book_gate((int)$zone['zone_id'], $driver, $en); break; }
            if ($gpsAsk) { $r = ai_book_gps($driver, $lat, $lng, $en, (string)($in['geo_error'] ?? '')); break; }
            $r = ai_ask_location($driver, $en, $lat, $lng);
            break;
        case 'status':
            if (!$open) { $r = [$T('ما عندك حجز مفتوح. تقدر تقول: «احجز عربة من أقرب باب».', 'You have no open booking. You can say: "book a cart at the nearest gate".'), []]; break; }
            $b = booking_public($open);
            $r = [$T('حجزك رقم ' . $b['booking_id'] . ' من ' . $b['zone_name'] . '. الحالة: ' . $b['status_label'] . ($b['driver'] ? '. المتطوع: ' . $b['driver']['full_name'] : '') . '.',
                     'Booking #' . $b['booking_id'] . ' at ' . $ZN($b['zone_name']) . '. Status: ' . (function_exists('kh_tr') ? kh_tr($b['status_label']) : $b['status_label']) . ($b['driver'] ? '. Volunteer: ' . $b['driver']['full_name'] : '') . '.'), ['open' => 'ticket']];
            break;
        case 'cancel':
            if (!$open || $open['status'] !== 'pending_pickup') { $r = [$T('ما فيه حجز تقدر تلغيه الحين.', 'There is no booking you can cancel now.'), []]; break; }
            $r = [$T('ألغي حجزك رقم ' . $open['booking_id'] . '؟', 'Cancel booking #' . $open['booking_id'] . '?'), ['action' => ['type' => 'cancel', 'booking_id' => (int)$open['booking_id']]]];
            break;
        case 'handover':
            if (!$open || $open['status'] !== 'active') { $r = [$T('ما عندك عربة مستلمة الحين.', 'You do not have a cart in use right now.'), []]; break; }
            $r = [$T('أرسل موقعك للمتطوعين عشان يستلمون العربة منك هنا؟', 'Send your location to volunteers so they collect the cart from you here?'),
                  ['action' => ['type' => 'handover', 'booking_id' => (int)$open['booking_id']], 'need_location' => true]];
            break;
        case 'bus':
            $hotel = ai_hotel_match($raw);
            if ($hotel) { $r = [$T('فندقك «' . $hotel['zone_name'] . '» قريب من الحرم، توصله مشي وما تحتاج باص. وتقدر تسلّم العربة عند فندقك لما تخلص.', 'Your hotel "' . $ZN($hotel['zone_name']) . '" is close to the Haram, within walking distance, so no bus is needed. You can hand the cart over at your hotel.'), []]; break; }
            $key = ai_bus_district($t) ?? ($lat !== null && $lng !== null ? ai_station_by_direction($lat, $lng) : null);
            if (!$key && $lat !== null && meters_between(MAKKAH_LAT, MAKKAH_LNG, $lat, $lng) < 1200) { $r = [$T('أنت قريب من الحرم، ما تحتاج باص. قل: «احجز من أقرب باب».', 'You are close to the Haram, no bus needed. Say: "book at the nearest gate".'), []]; break; }
            $st = $key ? ai_find_station($key) : null;
            if (!$st) { $r = [$T('وين فندقك؟ قل اسم الحي، مثل: «فندقي في العزيزية» أو «في جرول»، أو فعّل الموقع وأنت في الفندق وأقول لك أي محطة تنزل فيها.', 'Where is your hotel? Say the district, e.g. "my hotel is in Aziziyah" or "in Jarwal", or turn on location while at the hotel and I will tell you which station to get off at.'), ['need' => 'district']]; break; }
            [$gate, $dist] = ai_nearest_gate($st);
            $stName = preg_replace('/\s*\(.*\)$/u', '', $st['zone_name']);
            $tip = $T(' تأكد من اسم المحطة مع سائق الباص أو الفندق.', ' Please confirm the station name with the bus driver or your hotel.');
            if (!$gate) { $r = [$T('انزل في «' . $stName . '». ما فيه عربات متاحة بالأبواب القريبة الحين، جرّب بعد شوي.' . $tip, 'Get off at "' . $ZN($stName) . '". No carts are available at the nearby gates right now, please try again shortly.' . $tip), []]; break; }
            if ($u['role'] !== 'pilgrim' || $open) {
                $r = [$T('انزل في «' . $stName . '»، وأقرب باب لها ' . $gate['zone_name'] . ' (حوالي ' . $dist . ' متر).' . $tip, 'Get off at "' . $ZN($stName) . '". The nearest gate is ' . $ZN($gate['zone_name']) . ' (about ' . $dist . ' m).' . $tip), []]; break;
            }
            $r = [$T('انزل في «' . $stName . '»، وأقرب باب لها ' . $gate['zone_name'] . ' (حوالي ' . $dist . ' متر). أحجز لك عربة من ' . $gate['zone_name'] . ' مع متطوع يدفعها، وتسلّمها في المحطة لما ترجع للباص؟' . $tip,
                     'Get off at "' . $ZN($stName) . '". The nearest gate is ' . $ZN($gate['zone_name']) . ' (about ' . $dist . ' m). Shall I book a cart there with a volunteer, and you hand it over at the station when you return to the bus?' . $tip),
                  ['action' => ['type' => 'book', 'zone_id' => (int)$gate['zone_id'], 'want_driver' => true, 'dropoff_type' => 'bus', 'dropoff_zone_id' => (int)$st['zone_id'], 'label' => $gate['zone_name']], 'station' => $stName]];
            $zone = $gate;
            break;
        case 'emergency':
            $r = [$T('لو حالتك طارئة اتصل على 911 الحين. وفي تذكرتك زر «أحتاج مساعدة عاجلة» يرسل موقعك للفريق.', 'If this is an emergency call 911 now. Your ticket also has an "urgent help" button that sends your location to the team.'), ['call' => '911', 'open' => $open ? 'ticket' : null]];
            break;
        case 'greet':
        case 'help':
            $r = [$T('أهلًا بك. أقدر أحجز لك عربة، أقرأ لك حالة حجزك، ألغيه، أرسل موقعك عشان تسلّم العربة، أو أقول لك أي محطة باص تنزل فيها لو فندقك بعيد. قل مثلًا: «احجز عربة من باب الملك فهد مع متطوع».',
                     'Welcome. I can book a cart, read your booking status, cancel it, or send your location to hand the cart over. Try: "book a cart at King Fahd Gate with a volunteer".'), []];
            break;
        default:
            $r = [$T('ما فهمت عليك. جرّب: «احجز عربة»، «وين حجزي؟»، أو «أبي أسلّم العربة».', 'Sorry, I did not get that. Try: "book a cart", "where is my booking?", or "I want to hand over the cart".'), []];
    }
    ai_log($u['user_id'], $raw, $intent, $zone ? (int)$zone['zone_id'] : null);
    return [$r[0], array_merge(['intent' => $intent], $r[1])];
}
