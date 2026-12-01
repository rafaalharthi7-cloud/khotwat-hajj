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
| 🌐 **الموقع · Website** | [khotwat-haj.atwebpages.com/website](http://khotwat-haj.atwebpages.com/website/) |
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
**خطوة حاج** منصة مجانية (موقع وتطبيق جوال) لحجز عربات كبار السن وذوي الاحتياجات الخاصة من الحجاج والمعتمرين في مكة المكرمة.
يحجز الحاج أقرب عربة متاحة عند أبواب المسجد الحرام، ويقدر يطلب متطوعًا «دفّاعًا» يرافقه ويدفع العربة عنه.
ولما يخلص، ما يحتاج يرجع للحرم: يحدد موقعه ويسلّم العربة مكانه (والفندق خيار احتياطي)، والمتطوع القريب يجي ويأكد الاستلام بمسح رمز QR اللي على العربة.

### المشكلة
- كبار السن وذوو الاحتياجات يتعبون في المشي بين الفندق والحرم وأثناء الطواف والسعي.
- ما يعرفون وين يلقون عربة متاحة، ولا مين يدفعها عنهم.
- بعد ما يخلصون لازم يرجعون العربة لمكانها، وهذا مشوار ثاني.
- الصم والمكفوفين يصعب عليهم التواصل مع اللي يساعدهم.

### الحل وما يميّزنا
| الميزة | الشرح |
|---|---|
| **سلّم وانتظر المتطوع** | يختار الحاج مكان التسليم وقت الحجز. لما يوصل يضغط «أبي أسلّم العربة هنا»، فيتحدد موقعه وينبَّه أقرب المتطوعين (في حدود ٢ كم). الحجز ما يقفل لين المتطوع يأكد «استلمت العربة». |
| **متطوع يعرف الحاج قبل ما يوصله** | الحالة الصحية، وجهات اتصال الطوارئ، وطريقة التواصل المناسبة تظهر للمتطوع المعيّن فقط. |
| **لذوي الاحتياجات** | المتطوع اللي يعرف لغة الإشارة يوصله طلب الحاج الأصم أول. بطاقة تواصل بجمل جاهزة تطلع كبيرة أو ينطقها الجوال. التطبيق يقرأ التذكرة بصوت للكفيف، ويكبّر الخط لضعيف النظر وكبير السن من البداية. زر «أحتاج مساعدة الحين» يرسل تنبيهًا عاجلًا مع الموقع. |
| **موسم الحج للحملات** | في أيام الحج الخدمة لحملات الحج فقط: الحملة تستلم العربات عهدة، وكل عربة مربوطة بحاج معيّن ومتطوع بتصريح، مع تفقّد يومي إجباري واستبدال للعربة العطلانة. |
| **مجانية بالكامل** | العربات ملك خطوة حاج، والمتطوعون معتمدون من الإدارة. |

### من يستخدمها
| الدور | ماذا يفعل |
|---|---|
| الحاج / المعتمر | يحجز، يستلم بمسح QR المنطقة، يطلب دفّاعًا، يسلّم في مكانه، يقيّم |
| المتطوع الدفّاع | يستقبل طلبات المساعدة القريبة، يرافق الحاج، يستلم العربات المسلّمة |
| حملة الحج | تطلب عربات لحجاجها وتربط كل عربة بحاج، وتتفقّدها يوميًا |
| متطوع الحج | يدير العربات والحجاج اللي معه داخل حملته |
| فريق خطوة حاج | مدير النظام، مشرف المنطقة، موظف الدعم: متابعة كل عربة، الصيانة، الاعتمادات، الدعم |

### التقنيات
- **الموقع:** PHP 8 و MySQL / MariaDB.
- **التطبيق:** Flutter (أندرويد و iOS).
- **قاعدة بيانات واحدة** للموقع والتطبيق، والتطبيق يتصل عن طريق `api/` (JSON و Bearer token)، ويستخدم نفس القواعد في `website/includes/core.php`.
- **لغتان:** عربي وإنجليزي.

### هيكل المشروع
```
database/schema.sql        قاعدة البيانات (24 جدول)
website/                   الموقع
  includes/core.php        قواعد النظام (مشتركة مع التطبيق)
  includes/hajj.php        موسم الحج والحملات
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
| مهلة استلام العربة بعد الحجز | 30 دقيقة، وبعدها ينلغي الحجز تلقائيًا |
| مهلة تسليم العربة | 4 ساعات من الاستلام، وبعدها تُسجَّل «لم تُسلَّم» |
| مهلة رد المتطوع على الطلب | 5 دقائق، ثم ينتقل لغيره |
| تنبيه المتطوعين عند التسليم في المكان | في حدود 2 كم |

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
**Khatwa Hajj** is a free platform (website and mobile app) for booking carts for elderly pilgrims and people with special needs in Makkah.
Pilgrims book the nearest available cart at the gates of the Grand Mosque and can ask for a volunteer to walk with them and push the cart.
When they finish, they do not need to go back: they share their location and hand the cart over right there (their hotel is a backup option), and the nearest volunteer comes and confirms the pickup by scanning the QR sticker on the cart.

### The problem
- Elderly pilgrims and people with disabilities struggle with the walk between their hotel and the Haram, and during tawaf and sa'i.
- They do not know where to find an available cart, or who could push it.
- After finishing, they have to take the cart back, which is another long walk.
- Deaf and blind pilgrims find it hard to communicate with the people helping them.

### Our solution and what makes it different
| Feature | Details |
|---|---|
| **Hand over and wait for the volunteer** | The pilgrim picks the hand-over place when booking. On arrival they tap "Hand over the cart here": their location is captured and the nearest volunteers (within 2 km) are alerted. The booking only closes when a volunteer confirms "I collected the cart". |
| **Volunteers know the pilgrim before they arrive** | Health condition, emergency contacts and the right way to communicate are shown only to the assigned volunteer. |
| **Built for special needs** | Requests from deaf pilgrims reach volunteers who know sign language first. A communication card shows ready phrases in large text or speaks them aloud. The app reads the ticket aloud for blind users and starts with larger text for low-vision and elderly users. An "I need help now" button sends an urgent alert with location. |
| **Hajj season for campaigns** | During Hajj the service is for Hajj campaigns only: carts are handed over as custody, each linked to a named pilgrim and a permitted volunteer, with a mandatory daily check and replacement of faulty carts. |
| **Completely free** | Carts belong to Khatwa Hajj and volunteers are approved by the team. |

### Who uses it
| Role | What they do |
|---|---|
| Pilgrim | Books, picks up by scanning the zone QR, asks for a volunteer, hands over where they are, rates the service |
| Volunteer | Receives nearby help requests, accompanies pilgrims, collects handed-over carts |
| Hajj campaign | Requests carts for its pilgrims, links each cart to a pilgrim, checks them daily |
| Hajj volunteer | Manages the carts and pilgrims assigned to them in their campaign |
| Khatwa Hajj team | Admin, zone supervisor, support: tracks every cart, maintenance, approvals and support |

### Tech stack
- **Website:** PHP 8 with MySQL / MariaDB.
- **Mobile app:** Flutter (Android and iOS).
- **One database** for the website and the app; the app talks to `api/` (JSON with a Bearer token) and uses the same rules in `website/includes/core.php`.
- **Two languages:** Arabic and English.

### Project structure
```
database/schema.sql        the database (24 tables)
website/                   the website
  includes/core.php        business rules (shared with the app)
  includes/hajj.php        Hajj season and campaigns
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
| Time to pick up a booked cart | 30 minutes, then the booking is cancelled automatically |
| Time to hand the cart over | 4 hours from pickup, then it is marked "not returned" |
| Time for a volunteer to answer a request | 5 minutes, then it moves to the next volunteer |
| Volunteers alerted on a hand-over | within 2 km |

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
