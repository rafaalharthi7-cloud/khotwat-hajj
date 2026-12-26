<div align="center">

<img src="docs/brand/logo.svg" alt="خطوة حاج" width="120">

# خطوة حاج · Khatwa Hajj

**يا ضيف الرحمن، خطوتك علينا**
*Guest of the Most Merciful, your steps are on us*

[العربية](#العربية) · [English](#english)

</div>

---

### 🔗 روابط المشروع · Project links

| | |
|---|---|
| 🌐 **الموقع · Website** | [khotwat-haj.site.je/website](https://khotwat-haj.site.je/website/) |
| 📱 **التطبيق (نسخة الويب) · App (web)** | [khotwat-haj.atwebpages.com/app](http://khotwat-haj.atwebpages.com/app/) |
| 📲 **كود التطبيق · App source (Flutter)** | [`my_first_app/`](my_first_app/) |
| 🗄️ **قاعدة البيانات · Database (MySQL, 24 tables)** | [`database/schema.sql`](database/schema.sql) |
| 🧩 **مخطط ERD** | [`docs/khatwa_hajj_ERD.pdf`](docs/khatwa_hajj_ERD.pdf) · [`docs/ERD.md`](docs/ERD.md) |
| 🔌 **الواجهة البرمجية · REST API** | [`api/`](api/) |
| 📄 **تقرير المشروع · Report** | [`docs/khatwa_hajj_report.pdf`](docs/khatwa_hajj_report.pdf) |
| 🖼️ **بوستر المعرض · Poster** | [`docs/khatwa_hajj_poster.pdf`](docs/khatwa_hajj_poster.pdf) |

<div align="center">
<img src="docs/khatwa_hajj_ERD.png" alt="ERD" width="900">
</div>

---

## العربية

### نبذة
**خطوة حاج** منصة مجانية (موقع وتطبيق جوال) تخدم كبار السن (60 سنة فأكثر) وذوي الاحتياجات الخاصة والحالات الصحية من الحجاج والمعتمرين في المسجد الحرام.

**الفكرة باختصار: الحاج ما يروح للعربة، العربة تجيه.**
لما يحتاج عربة، يطلبها من الموقع أو التطبيق أو المساعد الصوتي ويحدد مكانه. أقرب متطوع ياخذ العربة من أقرب باب ويوصلها له لين عنده. وإذا طلب متطوعًا دفّاعًا، يكمل معه ويدفع العربة لين وجهته. ولما يخلص، يسلّم العربة في مكانه، والمتطوع القريب يجي يستلمها.

### المشكلة
- كبار السن وذوو الاحتياجات يتعبون في المشي بين الفندق والحرم وأثناء الطواف والسعي.
- ما يعرفون وين يلقون عربة متاحة، ولا مين يدفعها عنهم، والمشي لباب الحرم عشان العربة تعب بحد ذاته.
- بعد ما يخلصون لازم يرجعون العربة لمكانها، وهذا مشوار ثاني.
- الصم والمكفوفين يصعب عليهم التواصل مع اللي يساعدهم.

### كيف تشتغل الخدمة (خارج موسم الحج)
1. **الطلب:** الحاج يحدد مكانه بثلاث طرق: موقعه من الجوال (GPS)، أو نقطة على الخريطة، أو يختار من قائمة الأماكن (أبواب، ساحات، فنادق، محطات حافلات). ويختار: عربة بدون دفّاع (المتطوع يسلّمها له ويكمل بنفسه) أو عربة مع متطوع دفّاع.
2. **أقرب باب:** النظام يحسب أقرب باب فيه عربات متاحة، ويعرض المسافة ووقت الوصول المتوقع.
3. **البحث عن متطوع:** أول 5 دقايق يوصل الطلب للمتطوعين القريبين (ضمن 700 م)، وبعدها لكل متطوعي الحرم. لو ما قبل أحد خلال 15 دقيقة ينلغي الطلب ويتبلّغ الحاج.
4. **التوصيل:** المتطوع اللي يقبل يمسح QR العربة من الباب خلال 10 دقايق (وإلا ينسحب منه الطلب ويرجع للباقين)، ويمشي للحاج. الحاج يتابع المتطوع على الخريطة مباشرة مع المسافة والوقت المتبقي، والمتطوع يشوف موقع الحاج الحي.
5. **الاستلام بـ QR:** لما يوصل المتطوع، الحاج يمسح QR الملصق على العربة من تذكرته، فيتأكد إن العربة الصحيحة وصلته.
6. **التسليم في المكان:** لما يخلص يضغط «أبي أسلّم العربة هنا»، فيتحدد موقعه وينبَّه المتطوعين القريبين (ضمن 2 كم). الحجز ما يقفل لين المتطوع يأكد استلام العربة. ومهلة التسليم 4 ساعات من الاستلام.
7. **التقييم:** الحاج يقيّم الخدمة والمتطوع.

### موسم الحج (للحملات فقط)
مدير النظام يحدد تاريخ بداية ونهاية موسم الحج. خلال هذي الأيام يتوقف الحجز الفردي، والخدمة تصير لحملات الحج فقط:
- **الحملة** تسجّل برقم الحملة / الترخيص، والإدارة تعتمدها.
- **متطوع الحج** يسجّل برقم تصريحه (تصريح عمل أو تطوع، أو حاج بتصريح نسك يخدم حملته) ورقم حملته، والحملة تعتمده.
- **طلب العربات:** الحملة تطلب عددًا من العربات من نقاط الحج لأيام محددة، والفريق يعتمد الطلب ويسلّم العربات **عهدة** للحملة.
- **ربط كل عربة:** كل عربة مربوطة بحاج معيّن ومتطوع من الحملة.
- **تفقّد يومي إجباري:** الحملة تتفقّد كل عربة يوميًا، والنظام يذكّر الحملات اللي ما تفقّدت بعد الساعة 6 مساءً.
- **العطل والإرجاع:** العربة العطلانة يستبدلها الفريق، وبعد نهاية الموسم ترجع العربات وتتسجّل حالتها.

### المساعد الصوتي (تجريبي)
زر عائم بالموقع والتطبيق. الحاج يكتب أو يتكلم، مثل «احجز عربة»، والمساعد يمشي معه خطوة بخطوة: مع دفّاع أو بدون، وبعدين يحدد موقعه أو يختار أقرب باب، وبعدين يأكد الحجز. يفهم العربي والإنجليزي، ويقدر يجاوب عن حجزه الحالي.

### المتطوعون
- **ورديات اختيارية:** المتطوع يبدأ وردية (ساعة لـ 4 ساعات) ويقدر يمددها، ويحدد هدف يومي، وتنحسب ساعات تطوعه من تحديثات موقعه الفعلية.
- **ساعات التطوع** تظهر له وللإدارة.
- **تنبيهات:** الطلبات الجديدة والتنبيهات المهمة توصله في الموقع وعلى بريده، ويتنبّه قبل ما ينسحب منه طلب.
- **خصوصية الحاج:** بيانات الحاج وموقعه تظهر للمتطوع المعيّن فقط وقت المهمة، وتنخفي بعد ما تنتهي.

### لذوي الاحتياجات
- المتطوع يعرف الحالة الصحية وجهات الطوارئ وطريقة التواصل المناسبة قبل ما يوصل.
- طلب الحاج الأصم يوصل أول للمتطوع اللي يعرف لغة الإشارة.
- بطاقة تواصل بجمل جاهزة تطلع بخط كبير أو ينطقها الجوال.
- التطبيق يقرأ التذكرة بصوت للكفيف، ويكبّر الخط لضعيف النظر وكبير السن.
- زر «أحتاج مساعدة الحين» يرسل تنبيهًا عاجلًا مع الموقع.
- أدوات سهولة الوصول في الموقع.

### التحقق من الأهلية
الخدمة لكبار السن (60 سنة فأكثر) أو اللي عنده صعوبة في المشي أو حالة صحية. الحاج يضيف تاريخ ميلاده أو حالته من «حسابي» قبل الحجز.

### من يستخدمها
| الدور | ماذا يفعل |
|---|---|
| الحاج / المعتمر | يطلب العربة لمكانه، يتابع المتطوع مباشرة، يستلم بمسح QR العربة، يسلّم في مكانه، يقيّم |
| المتطوع | يستقبل الطلبات القريبة، يوصّل العربة للحاج أو يدفعها معه، يستلم العربات المسلّمة، يسجّل ورديات |
| حملة الحج | تطلب عربات لحجاجها في موسم الحج، تربط كل عربة بحاج ومتطوع، تتفقّدها يوميًا |
| متطوع الحج | يدير العربات والحجاج اللي معه داخل حملته |
| مدير النظام | كل الصلاحيات: الموظفين، الأبواب والمناطق، موسم الحج واعتماد الحملات، المتطوعين، الخريطة الحية |
| مشرف المنطقة / موظف الدعم | متابعة الرحلات والعربات والصيانة، والرد على الحجاج |

### التقنيات
- **الموقع:** PHP 8 و MySQL / MariaDB، على رابط آمن (HTTPS).
- **التطبيق:** Flutter (أندرويد و iOS).
- **الخرائط:** Leaflet و OpenStreetMap مع تتبع حي.
- التطبيق يتصل عن طريق `api/` (JSON و Bearer token)، ويستخدم نفس القواعد في `website/includes/`.
- **لغتان:** عربي وإنجليزي.

### هيكل المشروع
```
database/schema.sql        قاعدة البيانات
website/                   الموقع
  includes/core.php        قواعد النظام (مشتركة مع التطبيق)
  includes/delivery.php    توصيل العربة للحاج، البحث عن متطوع، التتبع، الورديات
  includes/handover.php    تسليم العربة في المكان
  includes/hajj.php        موسم الحج والحملات
  includes/ai.php          المساعد الصوتي
  includes/schema.php      ترقية تلقائية لأي قاعدة قديمة بدون حذف بيانات
  lang/en.php              الترجمة الإنجليزية
api/                       واجهة التطبيق
my_first_app/              تطبيق الجوال (Flutter)
docs/                      مخطط قاعدة البيانات (ERD) والتوثيق
```
مخطط قاعدة البيانات: [`docs/khatwa_hajj_ERD.pdf`](docs/khatwa_hajj_ERD.pdf) · الشرح الكامل: [`docs/ERD.md`](docs/ERD.md)

### قواعد النظام
| القاعدة | القيمة |
|---|---|
| منطقة الخدمة | الحرم وساحاته والفنادق والمحطات القريبة (1200 م حول الكعبة) |
| البحث عن متطوع | أول 5 دقايق للقريبين (700 م)، بعدها لكل المتطوعين |
| أقصى انتظار لقبول الطلب | 15 دقيقة، وبعدها ينلغي |
| مهلة المتطوع لمسح العربة بعد القبول | 10 دقايق، وإلا يرجع الطلب للباقين |
| مهلة تسليم العربة | 4 ساعات من الاستلام، وبعدها تُسجَّل «لم تُسلَّم» |
| تنبيه المتطوعين عند التسليم في المكان | في حدود 2 كم |
| العمر المؤهل | 60 سنة فأكثر، أو صعوبة في المشي / حالة صحية |

### التشغيل
**الموقع:** ارفع `index.php` والمجلدات `website` و `api` و `database` للاستضافة، واكتب بيانات الاتصال في `website/config/db.php`. أول فتح للموقع ينشئ الجداول أو يرقّيها تلقائيًا.

**التطبيق:**
```bash
cd my_first_app
flutter pub get
flutter run
```
عنوان السيرفر في `lib/config.dart`، أو وقت التشغيل:
`flutter run --dart-define=KH_API=https://your-domain.com/api/`

---

## English

### About
**Khatwa Hajj** is a free platform (website and mobile app) for elderly pilgrims (60+), people with special needs and health conditions at the Grand Mosque in Makkah.

**In short: the pilgrim does not go to the cart, the cart comes to the pilgrim.**
When they need a cart, they request it from the website, the app or the voice assistant and share where they are. The nearest volunteer takes a cart from the nearest gate and brings it to them. If they ask for a pushing volunteer, the volunteer stays and pushes the cart to their destination. When they finish, they hand the cart over where they are and a nearby volunteer collects it.

### The problem
- Elderly pilgrims and people with disabilities struggle with the walk between their hotel and the Haram, and during tawaf and sa'i.
- They do not know where to find an available cart or who could push it, and walking to a gate to get one is tiring in itself.
- After finishing, they have to take the cart back, which is another long walk.
- Deaf and blind pilgrims find it hard to communicate with the people helping them.

### How it works (outside the Hajj season)
1. **Request:** the pilgrim sets their location in one of three ways: phone GPS, a pin on the map, or a list of places (gates, courtyards, hotels, bus stops). They choose a cart without a pusher (the volunteer hands it over) or a cart with a pushing volunteer.
2. **Nearest gate:** the system finds the nearest gate with available carts and shows the distance and estimated arrival time.
3. **Finding a volunteer:** for the first 5 minutes the request goes to nearby volunteers (within 700 m), then to all volunteers. If nobody accepts within 15 minutes it is cancelled and the pilgrim is told.
4. **Delivery:** the volunteer who accepts scans the cart's QR at the gate within 10 minutes (otherwise the request goes back to the others) and walks to the pilgrim. The pilgrim follows the volunteer live on the map with distance and time left, and the volunteer sees the pilgrim's live location.
5. **QR hand-over:** when the volunteer arrives, the pilgrim scans the QR sticker on the cart from their ticket to confirm it is the right cart.
6. **Return where you are:** when done, they tap "Hand over the cart here": their location is captured and nearby volunteers (within 2 km) are alerted. The booking only closes when a volunteer confirms the pickup. Carts must be handed over within 4 hours.
7. **Rating:** the pilgrim rates the service and the volunteer.

### Hajj season (campaigns only)
The admin sets the start and end dates of the Hajj season. During those days individual booking stops and the service is for Hajj campaigns only:
- **Campaigns** register with their campaign / licence number and are approved by the team.
- **Hajj volunteers** register with their permit number (work or volunteer permit, or a pilgrim with a Nusuk permit serving their campaign) and campaign number, and the campaign approves them.
- **Requesting carts:** a campaign requests carts from Hajj points for specific days; the team approves and hands them over as **custody**.
- **Linking each cart:** every cart is linked to a named pilgrim and a campaign volunteer.
- **Mandatory daily check:** the campaign checks every cart daily, and campaigns that have not checked are reminded after 6 pm.
- **Faults and returns:** the team replaces faulty carts, and at the end of the season carts are returned and their condition recorded.

### Voice assistant (beta)
A floating button on the website and in the app. The pilgrim types or speaks, e.g. "book a cart", and the assistant walks them through it: with or without a pusher, then their location or the nearest gate, then confirmation. It understands Arabic and English and can answer about their current booking.

### Volunteers
- **Optional shifts:** a volunteer starts a shift (1 to 4 hours), can extend it, sets a daily goal, and their hours are counted from real location updates.
- **Volunteer hours** are shown to them and to the team.
- **Alerts:** new requests and important alerts reach them on the site and by email, and they are warned before a request is taken back.
- **Pilgrim privacy:** pilgrim details and location are shown only to the assigned volunteer during the task and hidden once it ends.

### Built for special needs
- The volunteer sees the health condition, emergency contacts and the right way to communicate before arriving.
- Requests from deaf pilgrims reach volunteers who know sign language first.
- A communication card shows ready phrases in large text or speaks them aloud.
- The app reads the ticket aloud for blind users and uses larger text for low-vision and elderly users.
- An "I need help now" button sends an urgent alert with location.
- Accessibility tools on the website.

### Eligibility check
The service is for people aged 60+ or with walking difficulty or a health condition. Pilgrims add their birth date or condition in "My account" before booking.

### Who uses it
| Role | What they do |
|---|---|
| Pilgrim | Requests a cart to where they are, follows the volunteer live, confirms by scanning the cart QR, hands over where they are, rates |
| Volunteer | Receives nearby requests, delivers or pushes the cart, collects handed-over carts, logs shifts |
| Hajj campaign | Requests carts for its pilgrims in the Hajj season, links each cart to a pilgrim and volunteer, checks them daily |
| Hajj volunteer | Manages the carts and pilgrims assigned to them in their campaign |
| Admin | Full access: staff, gates and zones, Hajj season and campaign approvals, volunteers, live map |
| Zone supervisor / Support | Track trips, carts and maintenance, and answer pilgrims |

### Tech stack
- **Website:** PHP 8 with MySQL / MariaDB, served over HTTPS.
- **Mobile app:** Flutter (Android and iOS).
- **Maps:** Leaflet and OpenStreetMap with live tracking.
- The app talks to `api/` (JSON with a Bearer token) and uses the same rules in `website/includes/`.
- **Two languages:** Arabic and English.

### Project structure
```
database/schema.sql        the database
website/                   the website
  includes/core.php        business rules (shared with the app)
  includes/delivery.php    cart delivery, volunteer dispatch, live tracking, shifts
  includes/handover.php    hand-over where the pilgrim is
  includes/hajj.php        Hajj season and campaigns
  includes/ai.php          voice assistant
  includes/schema.php      automatic, non-destructive upgrade of older databases
  lang/en.php              English translation
api/                       the app API
my_first_app/              the mobile app (Flutter)
docs/                      database diagram (ERD) and documentation
```
Database diagram: [`docs/khatwa_hajj_ERD.pdf`](docs/khatwa_hajj_ERD.pdf) · full description: [`docs/ERD.md`](docs/ERD.md)

### System rules
| Rule | Value |
|---|---|
| Service area | The Haram, its courtyards and nearby hotels and stops (1200 m around the Kaaba) |
| Finding a volunteer | Nearby volunteers (700 m) for the first 5 minutes, then everyone |
| Maximum wait for acceptance | 15 minutes, then cancelled |
| Time for the volunteer to scan the cart after accepting | 10 minutes, otherwise it goes back to the others |
| Time to hand the cart over | 4 hours from pickup, then it is marked "not returned" |
| Volunteers alerted on a hand-over | within 2 km |
| Eligibility | 60+, or walking difficulty / health condition |

### Running it
**Website:** upload `index.php` and the `website`, `api` and `database` folders to your host, and set the connection details in `website/config/db.php`. The first visit creates or upgrades the tables automatically.

**App:**
```bash
cd my_first_app
flutter pub get
flutter run
```
Set the server address in `lib/config.dart`, or at run time:
`flutter run --dart-define=KH_API=https://your-domain.com/api/`
