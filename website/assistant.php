<?php
// المساعد الصوتي (ذكاء اصطناعي): المتصفح يحوّل الكلام لنص (Web Speech API)، والسيرفر يفهم الطلب وينفّذه
require_once 'includes/db_connect.php';
require_once 'includes/functions.php';
$me = require_role('pilgrim');
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    header('Content-Type: application/json; charset=utf-8');
    if (!hash_equals($_SESSION['csrf'] ?? '', $_POST['csrf'] ?? '')) { echo json_encode(['reply' => 'أعد تحميل الصفحة.']); exit; }
    $in = ['text' => $_POST['text'] ?? '', 'lang' => current_lang(), 'lat' => $_POST['lat'] ?? null, 'lng' => $_POST['lng'] ?? null,
           'confirm' => !empty($_POST['confirm']) ? json_decode($_POST['confirm'], true) : null,
           'geo_error' => $_POST['geo_error'] ?? '', 'step' => $_POST['step'] ?? '', 'ctx' => !empty($_POST['ctx']) ? json_decode($_POST['ctx'], true) : null];
    [$reply, $data] = assistant_handle(load_user($me['user_id']), $in);
    if (!empty($data['booking']['booking_id'])) $data['ticket_url'] = 'ticket.php?id=' . (int)$data['booking']['booking_id'];
    unset($data['booking']);
    echo json_encode(array_merge(['reply' => $reply], $data), JSON_UNESCAPED_UNICODE);
    exit;
}
redirect('profile.php#assistant');   // المساعد صار نافذة عائمة في كل صفحات الحاج
$en = current_lang() === 'en';
$page_title = 'المساعد الصوتي';
require_once 'includes/header.php';
?>
<div class="kz-wrap assistant" style="max-width:620px">
    <h1 class="section-title"><i class="fa-solid fa-microphone"></i> المساعد الصوتي <span class="beta-badge">تجريبي</span></h1>
    <p class="muted">اضغط الميكروفون وتكلّم بالعربي أو الإنجليزي. المساعد في مرحلة تجريبية وقد يخطئ في الفهم، فراجع الطلب قبل التأكيد.</p>
    <div class="form-card center">
        <button type="button" id="micBtn" class="mic-btn" aria-label="ابدأ التحدث"><i class="fa-solid fa-microphone"></i></button>
        <p id="micState" class="muted">اضغط وتكلّم</p>
        <div id="chat" class="chat" aria-live="polite"></div>
        <div id="confirmRow" class="btn-row" hidden>
            <button type="button" class="btn btn-primary" id="yesBtn"><i class="fa-solid fa-check"></i> تأكيد</button>
            <button type="button" class="btn btn-outline" id="noBtn">إلغاء</button>
        </div>
        <form id="typeForm" style="margin-top:12px;display:flex;gap:8px">
            <input type="text" id="typeIn" class="form-control" style="flex:1" placeholder="أو اكتب طلبك…" autocomplete="off">
            <button class="btn btn-outline"><i class="fa-solid fa-paper-plane"></i></button>
        </form>
    </div>
    <div class="chips">
        <?php foreach (['احجز عربة من أقرب باب مع متطوع', 'فندقي في العزيزية، وين أنزل من الباص؟', 'وين حجزي؟', 'أبي أسلّم العربة'] as $ex): ?>
            <button type="button" class="chip" data-say="<?php echo e($ex); ?>"><?php echo e($ex); ?></button>
        <?php endforeach; ?>
    </div>
</div>
<style>
.assistant .mic-btn{width:96px;height:96px;border-radius:50%;border:0;background:var(--primary);color:#fff;font-size:2.2rem;cursor:pointer;box-shadow:0 8px 24px rgba(0,0,0,.15);transition:transform .15s}
.assistant .mic-btn.on{background:#b3412f;animation:khPulse 1.2s infinite}
@keyframes khPulse{0%{box-shadow:0 0 0 0 rgba(179,65,47,.5)}100%{box-shadow:0 0 0 22px rgba(179,65,47,0)}}
.assistant .chat{display:flex;flex-direction:column;gap:8px;margin-top:14px;text-align:start}
.assistant .bubble{padding:10px 14px;border-radius:14px;max-width:85%;line-height:1.6}
.assistant .bubble.me{align-self:flex-end;background:var(--soft,#efe8dc)}
.assistant .bubble.ai{align-self:flex-start;background:var(--primary);color:#fff}
.beta-badge{font-size:.75rem;background:var(--gold,#a87552);color:#fff;border-radius:999px;padding:2px 10px;vertical-align:middle;font-family:inherit}
.assistant .chips{display:flex;flex-wrap:wrap;gap:8px;justify-content:center;margin-top:12px}
.assistant .chip{border:1px solid var(--line,#d9cfc1);background:var(--card,#faf7f1);border-radius:999px;padding:8px 14px;cursor:pointer;font:inherit}
</style>
<script>
(function () {
    var csrf = <?php echo json_encode($_SESSION['csrf'] ?? ''); ?>, lang = <?php echo json_encode($en ? 'en-US' : 'ar-SA'); ?>;
    var chat = document.getElementById('chat'), btn = document.getElementById('micBtn'), st = document.getElementById('micState');
    var row = document.getElementById('confirmRow'), pending = null, pos = null;
    if (navigator.geolocation) navigator.geolocation.getCurrentPosition(function (p) { pos = p.coords; }, function () {}, {timeout: 8000});
    function bubble(t, who) { var d = document.createElement('div'); d.className = 'bubble ' + who; d.textContent = t; chat.appendChild(d); d.scrollIntoView({block: 'nearest'}); }
    function say(t) {
        try { var u = new SpeechSynthesisUtterance(t); u.lang = /[؀-ۿ]/.test(t) ? 'ar-SA' : 'en-US'; speechSynthesis.cancel(); speechSynthesis.speak(u); } catch (e) {}
    }
    function send(data) {
        var f = new FormData(); f.append('csrf', csrf);
        Object.keys(data).forEach(function (k) { f.append(k, data[k]); });
        if (pos) { f.append('lat', pos.latitude); f.append('lng', pos.longitude); }
        return fetch('assistant.php', {method: 'POST', body: f, credentials: 'same-origin'}).then(function (r) { return r.json(); }).then(function (r) {
            bubble(r.reply, 'ai'); say(r.reply);
            pending = r.action || null; row.hidden = !pending;
            if (r.ticket_url) setTimeout(function () { location.href = r.ticket_url; }, 2500);
        }).catch(function () { bubble('تعذّر الاتصال، حاول مرة ثانية.', 'ai'); });
    }
    function handle(text) {
        text = (text || '').trim(); if (!text) return;
        bubble(text, 'me');
        if (pending && /^(نعم|ايوه|ايه|اي|اكد|أكد|تمام|موافق|yes|yeah|ok|okay|confirm|sure)\b/i.test(text)) return confirm();
        if (pending && /^(لا|لأ|الغ|كنسل|no|cancel)\b/i.test(text)) { pending = null; row.hidden = true; bubble('تمام، ما سويت شي.', 'ai'); return; }
        send({text: text});
    }
    function confirm() { var a = pending; pending = null; row.hidden = true; send({confirm: JSON.stringify(a)}); }
    document.getElementById('yesBtn').onclick = confirm;
    document.getElementById('noBtn').onclick = function () { pending = null; row.hidden = true; };
    document.getElementById('typeForm').onsubmit = function (e) { e.preventDefault(); var i = document.getElementById('typeIn'); handle(i.value); i.value = ''; };
    document.querySelectorAll('[data-say]').forEach(function (c) { c.onclick = function () { handle(c.dataset.say); }; });
    var SR = window.SpeechRecognition || window.webkitSpeechRecognition;
    if (!SR) { st.textContent = 'المتصفح ما يدعم التحدث، اكتب طلبك تحت.'; btn.disabled = true; return; }
    var rec = new SR(); rec.lang = lang; rec.interimResults = false; rec.maxAlternatives = 1;
    rec.onstart = function () { btn.classList.add('on'); st.textContent = 'أسمعك…'; };
    rec.onend = function () { btn.classList.remove('on'); st.textContent = 'اضغط وتكلّم'; };
    rec.onerror = function (e) { st.textContent = e.error === 'not-allowed' ? 'اسمح للمتصفح باستخدام الميكروفون.' : 'ما سمعتك، جرّب مرة ثانية.'; };
    rec.onresult = function (e) { handle(e.results[0][0].transcript); };
    btn.onclick = function () { try { speechSynthesis.cancel(); rec.start(); } catch (e) {} };
})();
</script>
<?php require_once 'includes/footer.php'; ?>
