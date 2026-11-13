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
// سهولة الوصول
var khA11y = (function () {
    var root = document.documentElement, panel = document.getElementById('a11yPanel');
    function load() { try { return JSON.parse(localStorage.getItem('kh_a11y') || '{}'); } catch (e) { return {}; } }
    function save(a) { try { localStorage.setItem('kh_a11y', JSON.stringify(a)); } catch (e) {} }
    function paint() {
        var a = load();
        panel.querySelectorAll('[data-size]').forEach(function (b) { b.setAttribute('aria-pressed', (a.size || '') === b.dataset.size); });
        document.getElementById('a11yContrast').checked = !!a.contrast;
    }
    function speak(text) {
        if (!('speechSynthesis' in window)) { alert('المتصفح ما يدعم القراءة بصوت.'); return; }
        speechSynthesis.cancel();
        var lang = root.lang === 'en' ? 'en-US' : 'ar-SA';
        (text.match(/[^.!؟?\n]{1,220}[.!؟?\n]?/g) || []).forEach(function (part) {
            var u = new SpeechSynthesisUtterance(part.trim()); u.lang = lang; u.rate = 0.95;
            var v = speechSynthesis.getVoices().find(function (x) { return x.lang && x.lang.indexOf(lang.slice(0, 2)) === 0; });
            if (v) u.voice = v;
            speechSynthesis.speak(u);
        });
    }
    paint();
    return {
        toggle: function (on) { panel.hidden = on === undefined ? !panel.hidden : !on; },
        size: function (s) { var a = load(); a.size = s; save(a); if (s) root.dataset.size = s; else delete root.dataset.size; paint(); },
        contrast: function (on) { var a = load(); a.contrast = on; save(a); if (on) root.dataset.contrast = '1'; else delete root.dataset.contrast; },
        read: function (el) { var t = (el || document.getElementById('main')).innerText.replace(/\s+\n/g, '\n'); speak(t); },
        speak: speak,
        stop: function () { if ('speechSynthesis' in window) speechSynthesis.cancel(); }
    };
})();
</script>
</body>
</html>
