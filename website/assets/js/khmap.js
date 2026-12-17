/* khmap.js — خرائط خطوة حاج (تحديد موقع الحاج، متابعة المتطوع، لوحة الفريق)
   تعتمد على Leaflet (assets/vendor/leaflet). لو ما تحمّلت الخريطة، الصفحة تشتغل بدونها. */
(function () {
    var KH = window.KHMap = {};
    KH.ok = function () { return !!window.L; };
    KH.esc = function (s) { var d = document.createElement('div'); d.textContent = s == null ? '' : String(s); return d.innerHTML; };
    KH.base = function (el, lat, lng, zoom) {
        if (!window.L || !el) return null;
        var map = L.map(el, { zoomControl: true, attributionControl: true });
        L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', { maxZoom: 19, attribution: '© OpenStreetMap' }).addTo(map);
        map.setView([lat, lng], zoom || 16);
        return map;
    };
    function icon(cls, html) { return L.divIcon({ className: 'kh-ico ' + cls, html: '<span>' + html + '</span>', iconSize: [38, 38], iconAnchor: [19, 19], popupAnchor: [0, -16] }); }
    KH.icons = function () {
        return {
            pilgrim: icon('pilgrim', '<i class="fa-solid fa-person"></i>'),
            depot: function (n) { return icon('depot', '<i class="fa-solid fa-wheelchair"></i>' + (n != null ? '<em>' + n + '</em>' : '')); },
            volunteer: icon('vol', '<i class="fa-solid fa-person-walking-luggage"></i>'),
            volBusy: icon('vol busy', '<i class="fa-solid fa-person-walking-luggage"></i>'),
            cartWait: icon('wait', '<i class="fa-solid fa-hand-holding"></i>')
        };
    };
    KH.dot = function (map, lat, lng) {
        return L.circleMarker([lat, lng], { radius: 7, color: '#fff', weight: 2, fillColor: '#3F4935', fillOpacity: .9 }).addTo(map);
    };
    KH.serviceArea = function (map, lat, lng, r) {
        return L.circle([lat, lng], { radius: r, color: '#C9A86A', weight: 2, dashArray: '6 6', fillColor: '#C9A86A', fillOpacity: .05, interactive: false }).addTo(map);
    };
    KH.fit = function (map, pts, maxZoom) {
        pts = pts.filter(function (p) { return p && p[0] != null; });
        if (!map || !pts.length) return;
        if (pts.length === 1) map.setView(pts[0], maxZoom || 17);
        else map.fitBounds(pts, { padding: [40, 40], maxZoom: maxZoom || 18 });
    };
    // العدد بصيغة عربية صحيحة: KH.n(3, 'عربة', 'عربتين', 'عربات') → «3 عربات»
    KH.n = function (n, one, two, few) { n = +n || 0; return n === 1 ? one + ' وحدة' : n === 2 ? two : (n >= 3 && n <= 10 ? n + ' ' + few : n + ' ' + one); };
    KH.meters = function (m) { return m == null ? '' : (m < 1000 ? m + ' م' : (Math.round(m / 100) / 10) + ' كم'); };
    KH.dirUrl = function (lat, lng) { return 'https://www.google.com/maps/dir/?api=1&travelmode=walking&destination=' + lat + ',' + lng; };
    // تحديث دوري (JSON) بدون إعادة تحميل الصفحة. لو تغيّرت المرحلة نعيد تحميل الصفحة.
    KH.poll = function (url, every, onData, stageNow) {
        var busy = false;
        function tick() {
            if (busy || document.hidden) return; busy = true;
            fetch(url, { credentials: 'same-origin', cache: 'no-store' }).then(function (r) { return r.json(); }).then(function (d) {
                busy = false;
                if (!d || !d.ok) return;
                if (stageNow != null && d.live && d.live.stage !== stageNow) { location.reload(); return; }
                onData(d);
            }).catch(function () { busy = false; });
        }
        setInterval(tick, every);
        document.addEventListener('visibilitychange', function () { if (!document.hidden) tick(); });
        return tick;
    };
})();
