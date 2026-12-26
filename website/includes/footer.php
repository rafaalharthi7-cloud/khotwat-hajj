</main>

<footer class="site-footer">
    <div class="footer-inner">
        <div>
            <div class="footer-logo"><img src="<?php echo asset('assets/images/logo.png'); ?>" alt="" class="logo-img"> خطوة حاج</div>
            <p>عربات مجهّزة ومتطوعون معتمدون عند أبواب المسجد الحرام، نرافق كبار السن وذوي الإعاقة في عمرتهم طوال العام، ونخدم حجاج الحملات في موسم الحج. الخدمة مجانية بالكامل.</p>
        </div>
        <div>
            <h2 class="foot-title">روابط سريعة</h2>
            <a href="carts.php">احجز عربة</a>
            <a href="map.php">الخريطة</a>
            <a href="about.php">من نحن</a>
            <a href="ratings.php">التقييمات</a>
        </div>
        <?php if (!current_user()): ?>
        <div>
            <h2 class="foot-title">الحساب</h2>
            <a href="login.php?portal=users">دخول الحجاج والمتطوعين</a>
            <a href="register.php?type=driver">انضم كمتطوع</a>
            <a href="login.php?portal=staff">مركز العمليات</a>
        </div>
        <?php endif; ?>
        <div>
            <h2 class="foot-title">تواصل معنا</h2>
            <a href="contact.php">الدعم والأسئلة الشائعة</a>
            <a href="terms.php">الشروط والأحكام</a>
            <span>support@khatwa-hajj.sa</span>
            <span>الطوارئ: 911</span>
        </div>
    </div>
    <div class="footer-bottom">© <?php echo date('Y'); ?> خطوة حاج — جميع الحقوق محفوظة</div>
</footer>

<script>
// الجداول على الجوال تنعرض كبطاقات: نكتب عنوان العمود قبل كل قيمة
document.querySelectorAll('table.stack').forEach(function (t) {
    var heads = Array.prototype.map.call(t.querySelectorAll('thead th'), function (th) { return th.textContent.trim(); });
    t.querySelectorAll('tbody tr').forEach(function (tr) {
        Array.prototype.forEach.call(tr.children, function (td, i) { if (heads[i] && !td.hasAttribute('colspan')) td.setAttribute('data-label', heads[i]); });
    });
});
// بطاقة التواصل: صورة كبيرة + الجملة + اهتزاز (لو الجوال يدعمه)
function khTalkFill(box, el) {
    var t = typeof el === 'string' ? el : el.dataset.phrase, ic = typeof el === 'string' ? '' : el.dataset.icon, c = typeof el === 'string' ? '' : el.style.getPropertyValue('--c');
    box.innerHTML = (ic ? '<span class="talk-ic" style="background:' + c + '"><i class="fa-solid fa-' + ic + '"></i></span>' : '') + '<span class="talk-txt"></span>';
    box.querySelector('.talk-txt').textContent = t; box.hidden = false;
    try { navigator.vibrate && navigator.vibrate(200); } catch (e) {}
}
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
// «راحتك»: تسهيلات لذوي الاحتياجات (خط أكبر، قراءة بصوت، بطاقة التواصل، ألوان أوضح)
var khA11y = (function () {
    var root = document.documentElement, panel = document.getElementById('a11yPanel'), fab = document.getElementById('a11yFab');
    var SIZES = ['', 'l', 'xl'], LBL = {'': 'عادي', 'l': 'كبير', 'xl': 'كبير جدًا'};
    function load() {
        try { var a = JSON.parse(localStorage.getItem('kh_a11y') || 'null'); if (a) return a; } catch (e) {}
        var n = root.dataset.needs || '', d = {}; if (/low_vision|elderly|blind/.test(n)) d.size = 'l'; if (/low_vision/.test(n)) d.contrast = true; return d;
    }
    function save(a) { try { localStorage.setItem('kh_a11y', JSON.stringify(a)); } catch (e) {} }
    function apply() {
        var a = load();
        if (a.size) root.dataset.size = a.size; else delete root.dataset.size;
        if (a.contrast) root.dataset.contrast = '1'; else delete root.dataset.contrast;
        document.getElementById('a11ySizeLbl').textContent = LBL[a.size || ''];
        document.getElementById('a11ySizeBtn').setAttribute('aria-pressed', !!a.size);
        document.getElementById('a11yContrast').checked = !!a.contrast;
        fab.classList.toggle('on', !!(a.size || a.contrast));
    }
    var reading = false;
    function setReading(on) { reading = on; var b = document.getElementById('a11yRead'); b.setAttribute('aria-pressed', on); b.querySelector('span').textContent = on ? 'أوقف القراءة' : 'اقرأ لي بصوت'; }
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
    document.addEventListener('keydown', function (e) { if (e.key === 'Escape') { panel.hidden = true; document.getElementById('talkCardBig').hidden = true; } });
    apply();
    return {
        toggle: function (on) { panel.hidden = on === undefined ? !panel.hidden : !on; fab.setAttribute('aria-expanded', !panel.hidden); },
        cycleSize: function () { var a = load(); a.size = SIZES[(SIZES.indexOf(a.size || '') + 1) % SIZES.length]; save(a); apply(); },
        size: function (s) { var a = load(); a.size = s; save(a); apply(); },
        contrast: function (on) { var a = load(); a.contrast = on; save(a); apply(); },
        read: function (el) { speak((el || document.getElementById('main')).innerText.replace(/\s+\n/g, '\n')); },
        readToggle: function () { if (reading) { speechSynthesis.cancel(); setReading(false); } else this.read(); },
        talk: function (on) { document.getElementById('talkCardBig').hidden = on === false; if (on !== false) panel.hidden = true; },
        showPhrase: function (el) { var p = document.getElementById('talkPhrase'); khTalkFill(p, el); },
        speak: speak,
        stop: function () { if ('speechSynthesis' in window) speechSynthesis.cancel(); setReading(false); },
        reset: function () { save({}); this.stop(); apply(); }
    };
})();
</script>
<?php require __DIR__ . '/assistant_widget.php'; ?>
</body>
</html>
