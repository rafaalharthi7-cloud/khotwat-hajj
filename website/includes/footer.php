</main>

<footer class="site-footer">
    <div class="footer-inner">
        <div>
            <div class="footer-logo"><img src="<?php echo asset('assets/images/logo.png'); ?>" alt="" class="logo-img"> خطوة حاج</div>
            <p>هدفنا نساعد الحجاج والمعتمرين يحصلون على تجربة أفضل وأسهل خلال رحلتهم، بأقل وقت انتظار وأكثر راحة. الخدمة مجانية بالكامل.</p>
        </div>
        <div>
            <h4>روابط سريعة</h4>
            <a href="carts.php">احجز عربة</a>
            <a href="map.php">الخريطة</a>
            <a href="about.php">من نحن</a>
            <a href="ratings.php">التقييمات</a>
        </div>
        <div>
            <h4>الحساب</h4>
            <a href="login.php?portal=users">دخول الحجاج والمتطوعين</a>
            <a href="register.php?type=driver">انضم كمتطوع دفّاع</a>
            <a href="login.php?portal=staff">مركز العمليات</a>
        </div>
        <div>
            <h4>تواصل معنا</h4>
            <a href="contact.php">الدعم والأسئلة الشائعة</a>
            <a href="terms.php">الشروط والأحكام</a>
            <span>support@khatwa-hajj.sa</span>
            <span>الطوارئ: 911</span>
        </div>
    </div>
    <div class="footer-bottom">© <?php echo date('Y'); ?> خطوة حاج — جميع الحقوق محفوظة</div>
</footer>

<script>
document.querySelectorAll('.pw-toggle').forEach(function (b) {
    b.addEventListener('click', function () {
        var i = document.getElementById(b.dataset.target);
        i.type = i.type === 'password' ? 'text' : 'password';
        b.querySelector('i').className = 'fa-solid ' + (i.type === 'password' ? 'fa-eye' : 'fa-eye-slash');
    });
});
// عدّاد تنازلي: <span data-countdown="ثواني">
document.querySelectorAll('[data-countdown]').forEach(function (el) {
    var s = parseInt(el.dataset.countdown, 10), end = Date.now() + s * 1000;
    function tick() {
        var left = Math.max(0, Math.round((end - Date.now()) / 1000));
        var h = Math.floor(left / 3600), m = Math.floor((left % 3600) / 60), sec = left % 60;
        el.textContent = (h ? h + ':' : '') + String(m).padStart(2, '0') + ':' + String(sec).padStart(2, '0');
        if (left === 0) { if (el.dataset.reload) setTimeout(function () { location.reload(); }, 1500); return; }
        setTimeout(tick, 1000);
    }
    tick();
});
// سهولة الوصول (الزر الدائري في الزاوية)
var khA11y = (function () {
    var root = document.documentElement, panel = document.getElementById('a11yPanel'), fab = document.getElementById('a11yFab'), guide = document.getElementById('a11yGuide');
    var TOOLS = ['contrast', 'font', 'spacing', 'links', 'still', 'cursor', 'guide', 'nopics'];
    function load() { try { return JSON.parse(localStorage.getItem('kh_a11y') || '{}'); } catch (e) { return {}; } }
    function save(a) { try { localStorage.setItem('kh_a11y', JSON.stringify(a)); } catch (e) {} }
    function apply() {
        var a = load();
        if (a.size) root.dataset.size = a.size; else delete root.dataset.size;
        if (a.contrast) root.dataset.contrast = '1'; else delete root.dataset.contrast;
        TOOLS.forEach(function (k) { if (a[k]) root.setAttribute('data-a11y-' + k, '1'); else root.removeAttribute('data-a11y-' + k); });
        panel.querySelectorAll('[data-size]').forEach(function (b) { b.setAttribute('aria-pressed', (a.size || '') === b.dataset.size); });
        panel.querySelectorAll('[data-tool]').forEach(function (b) { b.setAttribute('aria-pressed', !!a[b.dataset.tool]); });
        fab.classList.toggle('on', !!(a.size || TOOLS.some(function (k) { return a[k]; })));
    }
    var reading = false;
    function speak(text) {
        if (!('speechSynthesis' in window)) { alert('المتصفح ما يدعم القراءة بصوت.'); return; }
        speechSynthesis.cancel();
        var lang = root.lang === 'en' ? 'en-US' : 'ar-SA', parts = text.match(/[^.!؟?\n]{1,220}[.!؟?\n]?/g) || [];
        parts.forEach(function (part, i) {
            var u = new SpeechSynthesisUtterance(part.trim()); u.lang = lang; u.rate = 0.95;
            var v = speechSynthesis.getVoices().find(function (x) { return x.lang && x.lang.indexOf(lang.slice(0, 2)) === 0; });
            if (v) u.voice = v;
            if (i === parts.length - 1) u.onend = function () { setReading(false); };
            speechSynthesis.speak(u);
        });
        setReading(true);
    }
    function setReading(on) {
        reading = on; var b = document.getElementById('a11yRead');
        b.setAttribute('aria-pressed', on); b.querySelector('span').textContent = on ? 'إيقاف القراءة' : 'اقرأ الصفحة بصوت';
    }
    panel.querySelectorAll('[data-tool]').forEach(function (b) {
        b.addEventListener('click', function () { var a = load(); a[b.dataset.tool] = !a[b.dataset.tool]; save(a); apply(); });
    });
    document.addEventListener('pointermove', function (e) { if (root.hasAttribute('data-a11y-guide')) guide.style.top = (e.clientY - 18) + 'px'; });
    document.addEventListener('keydown', function (e) { if (e.key === 'Escape' && !panel.hidden) { panel.hidden = true; fab.focus(); } });
    apply();
    return {
        toggle: function (on) { panel.hidden = on === undefined ? !panel.hidden : !on; fab.setAttribute('aria-expanded', !panel.hidden); },
        size: function (s) { var a = load(); a.size = s; save(a); apply(); },
        contrast: function (on) { var a = load(); a.contrast = on; save(a); apply(); },
        read: function (el) { speak((el || document.getElementById('main')).innerText.replace(/\s+\n/g, '\n')); },
        readToggle: function () { if (reading) { speechSynthesis.cancel(); setReading(false); } else this.read(); },
        speak: speak,
        stop: function () { if ('speechSynthesis' in window) speechSynthesis.cancel(); setReading(false); },
        reset: function () { save({}); this.stop(); apply(); }
    };
})();
</script>
</body>
</html>
