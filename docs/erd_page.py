# يبني صفحة مخطط قاعدة البيانات (A2 بالعرض) من erd.svg، ويطلع khatwa_hajj_ERD.pdf و .png
#   python3 erd_generate.py && dot -Tsvg:cairo erd.dot -o erd.svg && python3 erd_page.py
import os, re, subprocess
here = os.path.dirname(os.path.abspath(__file__))
svg = open(os.path.join(here, 'erd.svg'), encoding='utf8').read()
svg = svg[svg.index('<svg'):]
svg = re.sub(r'<svg[^>]*?(viewBox="[^"]+")[^>]*>', r'<svg xmlns="http://www.w3.org/2000/svg" xmlns:xlink="http://www.w3.org/1999/xlink" \1>', svg, count=1)
page = '''<!doctype html><html lang="ar" dir="rtl"><head><meta charset="utf-8">
<style>
@page { size: A2 landscape; margin: 0; }
@font-face{font-family:Plex;src:url("file:///root/.fonts/IBMPlexSansArabic-Regular.ttf");}
@font-face{font-family:Plex;font-weight:700;src:url("file:///root/.fonts/IBMPlexSansArabic-Bold.ttf");}
html,body{margin:0;background:#FAF7F1;font-family:Plex,Tahoma,sans-serif;color:#292A27}
.page{width:594mm;height:420mm;box-sizing:border-box;padding:10mm;display:flex;flex-direction:column;gap:3mm}
.top{display:flex;align-items:center;justify-content:center;border-bottom:1.4mm solid #A87552;padding-bottom:2.5mm}
h1{margin:0;font-size:34pt;font-weight:700}
.sub{margin:0;text-align:center;color:#655D54;font-size:15pt}
.diag{flex:1;min-height:0;display:flex;align-items:center;justify-content:center}
.diag svg{max-width:100%;max-height:100%;width:auto;height:auto}
.legend{border:1px solid #D9CFC1;border-radius:5mm;background:#F3EDE3;padding:3mm 8mm;display:flex;flex-direction:column;gap:1.5mm;font-size:13pt}
.keys{display:flex;justify-content:space-around;flex-wrap:wrap;gap:4mm}
.keys span{display:flex;align-items:center;gap:2mm}
.b{color:#fff;font-weight:700;font-size:11pt;border-radius:1.5mm;padding:0.3mm 2mm;direction:ltr}
.pk{background:#A87552}.fk{background:#3F4935}.uq{background:#655D54}
.sw{width:5mm;height:5mm;border-radius:1mm;display:inline-block}
.legend p{margin:0}.legend .small{color:#655D54;font-size:12pt}
</style></head><body><div class="page">
<div class="top"><h1>مخطط الكيانات والعلاقات (ERD) — خطوة حاج</h1></div>
<p class="sub">قاعدة بيانات واحدة يستخدمها التطبيق والموقع · 24 جدول · العمرة طول السنة، وفي موسم الحج الخدمة لحملات الحج</p>
<div class="diag">SVG</div>
<div class="legend">
  <div class="keys">
    <span><b class="b pk">PK</b> مفتاح أساسي</span><span><b class="b fk">FK</b> مفتاح أجنبي</span><span><b class="b uq">UQ</b> قيمة غير مكررة</span>
    <span><i class="sw" style="background:#292A27"></i> الحسابات</span><span><i class="sw" style="background:#655D54"></i> الدفّاع وفريق العمل</span>
    <span><i class="sw" style="background:#3F4935"></i> المناطق والعربات</span><span><i class="sw" style="background:#A87552"></i> الحجز والتسليم</span>
    <span><i class="sw" style="background:#8C6A4F"></i> الإرجاع والتقييم</span><span><i class="sw" style="background:#7D7466"></i> الإشعارات والدعم</span>
    <span><i class="sw" style="background:#4A3B2F"></i> موسم الحج (الحملات)</span><span><i class="sw" style="background:#B8893C"></i> الذكاء الاصطناعي</span>
  </div>
  <p><bdi dir="ltr">1:N</bdi> = واحد لعدة سجلات | <bdi dir="ltr">1:1</bdi> = واحد لواحد | <bdi dir="ltr">1:0..1</bdi> = اختياري | حجز مفتوح واحد لكل حاج، ومهمة واحدة لكل متطوع بنفس الوقت</p>
  <p><b>التسليم في المكان:</b> الحاج يختار مكان التسليم وقت الحجز (BOOKING.dropoff_*)، ولما يضغط «أبي أسلّم العربة هنا» ينحفظ موقعه في CART_COLLECTION، ويبقى الحجز «بانتظار استلام المتطوع» لين المتطوع يأكد الاستلام.</p>
  <p><b>ذوي الاحتياجات:</b> USER.access_needs (أصم، أبكم، كفيف، ضعف نظر، كبير سن، صعوبة إدراك) تظهر للمتطوع وفريق العمليات، والمتطوع اللي يعرف لغة الإشارة (DRIVER.sign_language) يوصله طلب الحاج الأصم أول.</p>
  <p><b>التسليم في المكان:</b> مراحل للحاج: نبحث عن متطوع ← في الطريق ← وصل (CART_COLLECTION.arrived_at) ← استُلمت. بعد 5 دقايق بدون قبول يتوسّع الطلب (escalated_at)، وبعد 15 دقيقة يقدر الحاج يترك العربة عند النقطة (left_at). والمسافة من موقع المتطوع الحي (DRIVER.last_lat/last_lng).</p>
  <p><b>إسناد الرحلة:</b> لما الحاج يطلب متطوع، ينحفظ في TRIP_ASSIGNMENT مين المتطوع وأي عربة وأي حاج: المتطوع يقبل ← يمسح QR العربة ← يمسح رمز الحاج من تذكرته ← ينهي الرحلة ← يرجّع العربة لمنطقة، وكل مرحلة لها وقت وتنبيه للحاج.</p>
  <p><b>الذكاء الاصطناعي:</b> نموذج يتعلّم من سجل الحجوزات (BOOKING) وأوقات الصلاة ويتوقع الطلب لكل منطقة بالساعة (DEMAND_FORECAST) ويقترح نقل العربات قبل الذروة. والمساعد الصوتي يفهم طلب الحاج ويحجز له، ويُسجَّل فهمه في ASSISTANT_LOG.</p>
  <p><b>موسم الحج:</b> الحملة (CAMPAIGN) تطلب عربات (HAJJ_REQUEST) وتستلمها عهدة، وكل عربة مع حاج معيّن ومتطوع بتصريح (HAJJ_CART)، مع تفقّد يومي إجباري (HAJJ_CHECK).</p>
  <p class="small">الحالة الصحية وجهات الطوارئ تظهر للمتطوع المعيّن وفريق العمليات فقط · العربة التالفة تتحول للصيانة · الاستلام بمسح QR المنطقة (ZONE.qr_code) · الدفّاع رجال فقط.</p>
</div></div></body></html>'''.replace('SVG', svg)
html = os.path.join(here, 'erd_page.html')
open(html, 'w', encoding='utf8').write(page)
js = '''const { chromium } = require('playwright');
(async () => { const b = await chromium.launch(); const p = await b.newPage({ viewport: { width: 2245, height: 1587 }, deviceScaleFactor: 1.5 });
  await p.goto('file://%s'); await p.waitForTimeout(800);
  await p.pdf({ path: '%s', format: 'A2', landscape: true, printBackground: true, margin: { top: '0', bottom: '0', left: '0', right: '0' } });
  await p.screenshot({ path: '%s' }); await b.close(); })();''' % (html, os.path.join(here, 'khatwa_hajj_ERD.pdf'), os.path.join(here, 'khatwa_hajj_ERD.png'))
subprocess.run(['node', '-e', js], check=True)
os.remove(html)
print('ok')
