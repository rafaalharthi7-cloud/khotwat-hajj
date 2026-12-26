<?php
// المساعد الصوتي العائم: زر تحت على اليسار (مقابل زر «راحتك»)، يفتح نافذة فوق الصفحة.
// الحجز خطوة بخطوة: «احجز عربة» ← مع دفّاع أو بدون ← موقعي أو أقرب باب ← تأكيد. (المنطق في includes/ai.php)
if (!in_array($__role ?? null, ['pilgrim', null], true) || ($__page ?? '') === 'assistant.php') return;
$__aiGuest = ($__role ?? null) === null;
?>
<button type="button" class="ai-fab" id="aiFab" aria-haspopup="dialog" aria-controls="aiPanel" aria-label="المساعد الصوتي (تجريبي)" onclick="khAI.open()">
    <i class="fa-solid fa-microphone" aria-hidden="true"></i></button>
<div class="ai-dim" id="aiDim" hidden onclick="khAI.close()"></div>
<div class="ai-panel" id="aiPanel" role="dialog" aria-modal="true" aria-labelledby="aiTitle" hidden>
    <div class="ai-head"><i class="fa-solid fa-microphone" aria-hidden="true"></i><strong id="aiTitle">المساعد الصوتي</strong><span class="ai-beta">تجريبي</span>
        <button type="button" class="ai-x" aria-label="إغلاق" onclick="khAI.close()"><i class="fa-solid fa-xmark"></i></button></div>
    <?php if ($__aiGuest): ?>
    <div class="ai-msgs"><div class="ai-m bot">أهلًا بك. سجّل دخولك كحاج وأحجز لك عربة بصوتك.</div></div>
    <div class="ai-foot"><a class="btn btn-primary btn-block" href="login.php?type=pilgrim"><i class="fa-solid fa-right-to-bracket"></i> دخول الحاج</a></div>
    <?php else: ?>
    <div class="ai-msgs" id="aiMsgs"><div class="ai-m bot" aria-live="polite">أهلًا بك، كيف أقدر أساعدك؟</div><div class="ai-choices" id="aiChoices" hidden></div></div>
    <div class="ai-foot">
        <form id="aiForm" class="ai-form"><input type="text" id="aiIn" class="form-control" placeholder="اكتب هنا… مثل: احجز عربة" autocomplete="off" aria-label="اكتب طلبك">
            <button class="ai-send" aria-label="إرسال"><i class="fa-solid fa-paper-plane"></i></button></form>
        <button type="button" class="ai-mic" id="aiMic" aria-label="اضغط وتكلّم"><i class="fa-solid fa-microphone"></i></button>
    </div>
    <p class="ai-note" id="aiNote">تجريبي وقد يخطئ، راجع الطلب قبل التأكيد</p>
    <?php endif; ?>
</div>
<script>
var khAI = (function () {
    var panel = document.getElementById('aiPanel'), dim = document.getElementById('aiDim'), fab = document.getElementById('aiFab');
    var api = { open: function () { panel.hidden = dim.hidden = false; fab.classList.add('on'); var i = document.getElementById('aiIn'); if (i && matchMedia('(min-width: 700px)').matches) i.focus(); },
                close: function () { panel.hidden = dim.hidden = true; fab.classList.remove('on'); try { speechSynthesis.cancel(); } catch (e) {} fab.focus(); } };
    document.addEventListener('keydown', function (e) { if (e.key === 'Escape' && !panel.hidden) api.close(); });
    if (location.hash === '#assistant') setTimeout(api.open, 200);
    <?php if (!$__aiGuest): ?>
    var csrf = <?php echo json_encode($_SESSION['csrf'] ?? ''); ?>, lang = <?php echo json_encode(current_lang() === 'en' ? 'en-US' : 'ar-SA'); ?>;
    var msgs = document.getElementById('aiMsgs'), box = document.getElementById('aiChoices'), mic = document.getElementById('aiMic'), note = document.getElementById('aiNote');
    var pending = null, step = '', ctx = {}, busy = false;
    function bubble(t, who) { var d = document.createElement('div'); d.className = 'ai-m ' + who; d.textContent = t; if (who === 'bot') d.setAttribute('aria-live', 'polite'); msgs.insertBefore(d, box); msgs.scrollTop = msgs.scrollHeight; }
    function say(t) { try { var u = new SpeechSynthesisUtterance(t); u.lang = /[؀-ۿ]/.test(t) ? 'ar-SA' : 'en-US'; speechSynthesis.cancel(); speechSynthesis.speak(u); } catch (e) {} }
    // نحاول GPS دقيق، ولو تأخر (الآيفون داخل المباني) نحاول مرة ثانية بدقة أقل
    var geoErr = '';
    function locate(cb) {
        geoErr = '';
        if (!navigator.geolocation) { geoErr = 'unsupported'; return cb(null); }
        navigator.geolocation.getCurrentPosition(function (p) { cb(p.coords); }, function (e) {
            if (e && e.code === 1) { geoErr = 'denied'; return cb(null); }
            navigator.geolocation.getCurrentPosition(function (p) { cb(p.coords); }, function (e2) { geoErr = e2 && e2.code === 1 ? 'denied' : 'timeout'; cb(null); },
                { enableHighAccuracy: false, timeout: 15000, maximumAge: 300000 });
        }, { enableHighAccuracy: true, timeout: 8000, maximumAge: 60000 });
    }
    function choices(list) {
        box.innerHTML = ''; box.hidden = !list.length;
        list.forEach(function (c) {
            var b = document.createElement('button'); b.type = 'button'; b.className = 'ai-c' + (c.primary ? ' primary' : '') + (c.gps ? ' gps' : '');
            b.innerHTML = (c.gps ? '<i class="fa-solid fa-location-crosshairs"></i> ' : '') + (c.icon ? '<i class="fa-solid fa-' + c.icon + '"></i> ' : '');
            b.appendChild(document.createTextNode(c.label));
            b.onclick = function () { pick(c); }; box.appendChild(b);
        });
        msgs.scrollTop = msgs.scrollHeight;
    }
    function pick(c) {
        if (busy) return;
        if (c.no) { pending = null; step = ''; choices([]); bubble(c.label, 'me'); bubble('تمام، ما سويت شي.', 'bot'); return; }
        bubble(c.label, 'me'); choices([]);
        send({ confirm: JSON.stringify(c.action) }, c.gps || (c.action && c.action.use_gps));
    }
    function send(data, needLoc) {
        busy = true; mic.disabled = true;
        var go = function (pos) {
            var f = new FormData(); f.append('csrf', csrf);
            Object.keys(data).forEach(function (k) { f.append(k, data[k]); });
            if (pos) { f.append('lat', pos.latitude); f.append('lng', pos.longitude); }
            else if (needLoc && geoErr) f.append('geo_error', geoErr);
            fetch('assistant.php', { method: 'POST', body: f, credentials: 'same-origin' }).then(function (r) { return r.json(); }).then(function (r) {
                bubble(r.reply, 'bot'); say(r.reply);
                pending = r.action || null; step = r.step || ''; ctx = r.ctx || {};
                if (pending) choices([{ label: 'نعم، أكّد', action: pending, primary: true, icon: 'check' }, { label: 'لا', no: true }]);
                else choices(r.choices || []);
                if (r.ticket_url) setTimeout(function () { location.href = r.ticket_url; }, 2500);
            }).catch(function () { bubble('تعذّر الاتصال، حاول مرة ثانية.', 'bot'); })
              .then(function () { busy = false; mic.disabled = false; });
        };
        if (needLoc) { bubble('نحدد موقعك…', 'bot'); locate(go); } else go(null);
    }
    function handle(text) {
        text = (text || '').trim(); if (!text || busy) return;
        if (pending && /^(نعم|ايوه|إيوه|ايه|إيه|اي|أكد|اكد|أكّد|تمام|موافق|yes|yeah|ok|okay|confirm|sure)/i.test(text)) { bubble(text, 'me'); var a = pending; pending = null; choices([]); return send({ confirm: JSON.stringify(a) }, a.use_gps); }
        if (pending && /^(لا|لأ|الغ|ألغ|كنسل|no|cancel)/i.test(text)) return pick({ label: text, no: true });
        bubble(text, 'me'); choices([]); pending = null;
        var gps = step === 'location' && /(موقعي|مكاني|هنا|عندي|اقرب|أقرب|قريب|gps|location|here|nearest)/i.test(text);
        var d = { text: text }; if (step) { d.step = step; d.ctx = JSON.stringify(ctx); }
        send(d, gps || /(موقعي|مكاني|اقرب|أقرب)/.test(text));
    }
    document.getElementById('aiForm').onsubmit = function (e) { e.preventDefault(); var i = document.getElementById('aiIn'); handle(i.value); i.value = ''; };
    var SR = window.SpeechRecognition || window.webkitSpeechRecognition;
    var noteText = note.textContent;
    if (!SR) { mic.hidden = true; note.textContent = 'التحدث غير مدعوم في هذا المتصفح، اكتب طلبك. (تجريبي وقد يخطئ)'; }
    else {
        // آيفون (Safari) أحيانًا ما يرسل النص النهائي ولا يوقف لحاله: نجمع النص أول بأول،
        // ونوقف بعد ثانيتين سكوت (أو 10 ثواني كحد أقصى) ونرسل اللي سمعناه.
        var rec = null, heard = '', sent = true, silence = null, maxT = null;
        function stopRec() { clearTimeout(silence); clearTimeout(maxT); try { rec && rec.stop(); } catch (e) {} }
        function finish() {
            stopRec(); mic.classList.remove('on'); note.textContent = noteText;
            if (!sent && heard.trim()) { sent = true; handle(heard); } else sent = true;
        }
        mic.onclick = function () {
            if (mic.classList.contains('on')) return finish();
            try { speechSynthesis.cancel(); } catch (e) {}
            heard = ''; sent = false;
            rec = new SR(); rec.lang = lang; rec.interimResults = true; rec.continuous = false; rec.maxAlternatives = 1;
            rec.onresult = function (e) {
                var t = ''; for (var i = 0; i < e.results.length; i++) t += e.results[i][0].transcript;
                heard = t; note.textContent = '«' + t + '»';
                clearTimeout(silence);
                if (e.results[e.results.length - 1].isFinal) finish(); else silence = setTimeout(finish, 2000);
            };
            rec.onend = function () { if (mic.classList.contains('on')) finish(); };
            rec.onerror = function (e) {
                if (e.error === 'not-allowed' || e.error === 'service-not-allowed') bubble('اسمح للمتصفح باستخدام الميكروفون، أو اكتب طلبك.', 'bot');
                else if (e.error === 'no-speech') bubble('ما سمعتك، اضغط المايك وتكلّم مرة ثانية، أو اكتب طلبك.', 'bot');
                sent = sent || !heard; finish();
            };
            mic.classList.add('on'); note.textContent = 'أسمعك… تكلّم الحين (اضغط المايك مرة ثانية للإيقاف)';
            maxT = setTimeout(finish, 10000);
            try { rec.start(); } catch (e) { finish(); bubble('ما قدرنا نشغّل المايك، اكتب طلبك.', 'bot'); }
        };
    }
    <?php endif; ?>
    return api;
})();
</script>
