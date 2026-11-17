# مخطط قاعدة البيانات (ERD) — خطوة حاج

قاعدة بيانات **واحدة** يستخدمها الموقع (`website/`) والتطبيق (`first_app/` عن طريق `api/`).
المصدر: [`database/schema.sql`](../database/schema.sql) — والقواعد كلها في `website/includes/core.php`.

![مخطط قاعدة البيانات](khatwa_hajj_ERD.png)

- للطباعة: [`khatwa_hajj_ERD.pdf`](khatwa_hajj_ERD.pdf) (A2 بالعرض).
- مرسوم بـ Graphviz من [`erd.dot`](erd.dot)، ونسخة [`erd.svg`](erd.svg) تتكبّر بدون ما تضيع.
- لإعادة الرسم بعد أي تعديل على الجداول:
  `cd docs && python3 erd_generate.py && dot -Tsvg:cairo erd.dot -o erd.svg && python3 erd_page.py`

```mermaid
erDiagram
    USER ||--o| DRIVER : "متطوع دفّاع"
    USER ||--o| STAFF : "موظف خطوة حاج"
    USER ||--o{ BOOKING : "يحجز (الحاج)"
    USER ||--o{ BOOKING : "يدفع العربة (المتطوع)"
    CART ||--o{ BOOKING : "تُحجز في"
    ZONE ||--o{ CART : "تحتوي"
    ZONE ||--o{ BOOKING : "منطقة الاستلام"
    ZONE ||--o{ STAFF : "منطقة المشرف"
    ZONE ||--o{ DRIVER : "منطقة المتطوع الحالية"
    BOOKING ||--o| CART_RETURN : "ينتهي بإرجاع"
    ZONE ||--o{ CART_RETURN : "أُرجعت إلى"
    BOOKING ||--o{ DRIVER_REQUEST : "طلب دفّاع"
    USER ||--o{ DRIVER_REQUEST : "يستقبل الطلب"
    USER ||--o{ NOTIFICATION : "يستقبل"
    USER ||--o{ API_TOKEN : "جلسات التطبيق"
    USER ||--o{ RATING : "يقيّم"
    BOOKING ||--o{ RATING : "تقييم الحجز"
    USER ||--o{ SUPPORT_MESSAGE : "يراسل"
    USER ||--o{ EMERGENCY_CONTACT : "جهات الطوارئ (حتى 3)"
    CART ||--o{ CART_COLLECTION : "تُستلم من مكان الحاج"
    ZONE ||--o{ CART_COLLECTION : "نقطة الحافلات (اختياري)"
    USER ||--o{ CART_COLLECTION : "المتطوع اللي يستلمها"
    BOOKING ||--o| CART_COLLECTION : "التسليم في المكان"
    ZONE ||--o{ BOOKING : "مكان التسليم (dropoff_zone_id)"
    USER ||--o| CAMPAIGN : "حساب حملة حج"
    CAMPAIGN ||--o{ HAJJ_VOLUNTEER : "متطوعوها (بتصريح)"
    CAMPAIGN ||--o{ HAJJ_REQUEST : "تطلب عربات"
    ZONE ||--o{ HAJJ_REQUEST : "نقطة الحج"
    HAJJ_REQUEST ||--o{ HAJJ_CART : "العهدة"
    CART ||--o{ HAJJ_CART : "العربة"
    HAJJ_VOLUNTEER ||--o{ HAJJ_CART : "مسؤول عنها"
    HAJJ_CART ||--o{ HAJJ_CHECK : "التفقّد اليومي"
    USER ||--o{ SUPPORT_MESSAGE : "يرد (موظف الدعم)"
    BOOKING ||--o| TRIP_ASSIGNMENT : "إسناد الرحلة"
    USER ||--o{ TRIP_ASSIGNMENT : "المتطوع / الحاج"
    CART ||--o{ TRIP_ASSIGNMENT : "العربة الممسوحة"
    ZONE ||--o{ DEMAND_FORECAST : "توقع الطلب (ذكاء اصطناعي)"
    USER ||--o{ ASSISTANT_LOG : "يكلّم المساعد الصوتي"
    ZONE ||--o{ ASSISTANT_LOG : "المنطقة المطلوبة"
    USER ||--o{ USER : "يراجع إثبات الحاج (verified_by)"

    USER {
        int user_id PK
        varchar full_name
        varchar email UK
        varchar password "password_hash"
        varchar phone
        varchar country_code
        varchar user_type "renter | driver | staff | campaign | hajjvol"
        varchar nationality
        varchar gender
        tinyint has_condition
        varchar condition_type
        varchar condition_note "شرح الحالة (إلزامي مع «أخرى»)"
        varchar blood_type
        varchar access_needs "deaf,mute,blind,low_vision,elderly,cognitive"
        tinyint first_aid "خبرة بالإسعافات الأولية (المتطوع)"
        varchar photo_url
        timestamp created_at
        varchar verify_type "disability | age"
        varchar verify_doc "ملف سري"
        varchar verify_status "none | pending | approved | rejected"
        varchar verify_note
        smallint birth_year
        int verified_by FK
        datetime verified_at
    }
    DRIVER {
        int driver_id PK,FK "USER.user_id"
        varchar national_id
        varchar organization_name
        tinyint sign_language "يعرف لغة الإشارة"
        varchar status "pending | approved | rejected | suspended (رجال فقط)"
        tinyint is_online
        int current_zone_id FK
        int approved_by FK
        datetime approved_at
    }
    STAFF {
        int staff_id PK,FK "USER.user_id"
        varchar staff_role "admin | supervisor | support"
        varchar status "pending | approved | rejected"
        int zone_id FK "مشرف العربات (اختياري)"
        varchar job_title
        int created_by FK
        timestamp created_at
    }
    ZONE {
        int zone_id PK
        varchar zone_name
        varchar zone_type "gate | district | mashair"
        double lat
        double lng
        int capacity "الطاقة القصوى"
        varchar status "available | maintenance | closed"
        varchar condition_status "good | bad"
        varchar qr_code UK "QR ثابت للاستلام والإرجاع"
        varchar notes
    }
    CART {
        int cart_id PK
        int zone_id FK
        varchar status "available | booked | maintenance | lost"
        varchar light_status "green | red | yellow"
        int donated_by FK
        varchar maintenance_note
        datetime maintenance_since
        timestamp created_at
    }
    BOOKING {
        int booking_id PK
        int cart_id FK
        int renter_id FK "الحاج"
        int driver_id FK "المتطوع (اختياري)"
        int zone_id FK "منطقة الاستلام"
        varchar status "pending_pickup | active | handover | overdue | completed | cancelled | expired | lost"
        varchar driver_status "not_requested | searching | assigned | none_available"
        timestamp created_at
        datetime pickup_deadline "الحجز + 30 دقيقة"
        datetime picked_up_at
        datetime due_at "الاستلام + 4 ساعات"
        datetime overdue_at
        datetime ended_at
        tinyint fault_flag
        varchar dropoff_type "zone | bus | hotel | other"
        int dropoff_zone_id FK
        varchar dropoff_place "اسم الفندق أو المكان"
    }
    CART_RETURN {
        int return_id PK
        int booking_id FK,UK
        int cart_id FK
        int zone_id FK "مكان الإرجاع الفعلي"
        int returned_by FK "الحاج / المتطوع / الموظف"
        varchar method "zone_qr | staff"
        varchar cart_condition "good | damaged"
        varchar issue_note
        timestamp returned_at
    }
    DRIVER_REQUEST {
        int request_id PK
        int booking_id FK
        int driver_id FK
        varchar status "offered | accepted | rejected | expired | taken"
        timestamp offered_at
        datetime responded_at
    }
    NOTIFICATION {
        int notification_id PK
        int user_id FK
        varchar type "overdue | expired | driver | driver_request | volunteer | maintenance | returned | booking"
        varchar title
        varchar body
        int booking_id FK
        tinyint is_read
        timestamp created_at
    }
    API_TOKEN {
        int token_id PK
        int user_id FK
        char token_hash UK "sha256"
        timestamp created_at
        datetime last_used_at
        datetime expires_at "30 يوم"
    }
    RATING {
        int rating_id PK
        int user_id FK
        varchar target_type "service | driver"
        int target_id
        int booking_id FK
        tinyint stars
        varchar comment
        timestamp created_at
    }
    SUPPORT_MESSAGE {
        int support_id PK
        int user_id FK
        varchar name
        varchar email
        varchar subject
        text message
        varchar status "new | answered | closed"
        text reply
        int replied_by FK "موظف الدعم"
        datetime replied_at
        timestamp created_at
    }
    CART_COLLECTION {
        int collection_id PK
        int cart_id FK
        int from_zone_id FK "نقطة الحافلات أو المنطقة (أو فاضي لو فندق)"
        int booking_id FK
        int driver_id FK "المتطوع اللي يستلمها"
        double lat "موقع الحاج لحظة التسليم"
        double lng
        varchar place_note "فندق، نقطة حافلات…"
        varchar status "waiting | assigned | done | cancelled"
        varchar cart_condition "good | damaged"
        int to_zone_id FK
        timestamp created_at
        datetime assigned_at
        datetime done_at
    }
    CAMPAIGN {
        int campaign_id PK,FK "USER.user_id"
        varchar campaign_name
        varchar license_no UK "رقم الحملة"
        int pilgrims_count
        varchar status "pending | approved | rejected | suspended"
    }
    HAJJ_VOLUNTEER {
        int volunteer_id PK,FK "USER.user_id"
        int campaign_id FK
        varchar permit_no "رقم التصريح"
        varchar permit_type "work | hajj"
        tinyint from_outside
        tinyint added_by_campaign "الحملة أضافته بنفسها"
        varchar status "pending | approved | rejected"
    }
    HAJJ_REQUEST {
        int request_id PK
        int campaign_id FK
        int zone_id FK "نقطة الحج"
        int carts_count
        date pickup_date
        date return_date
        varchar status "pending | approved | handed | returned | rejected | cancelled"
    }
    HAJJ_CART {
        int hc_id PK
        int request_id FK
        int campaign_id FK
        int cart_id FK
        varchar pilgrim_name
        varchar pilgrim_phone
        varchar camp_no "رقم المخيم"
        varchar pilgrim_nationality "الجنسية"
        varchar pilgrim_gender "الجنس"
        tinyint pilgrim_age "العمر"
        varchar pilgrim_condition "الحالة الصحية"
        varchar pilgrim_access "احتياج التواصل"
        int volunteer_id FK
        varchar status "active | returned | replaced | lost"
        date last_check_date
    }
    HAJJ_CHECK {
        int check_id PK
        int hc_id FK
        date check_date
        varchar status "good | damaged | lost"
    }
    EMERGENCY_CONTACT {
        int contact_id PK
        int user_id FK "الحاج"
        varchar contact_name
        varchar relation
        varchar country_code
        varchar contact_phone
        timestamp created_at
    }
    LOGIN_ATTEMPT {
        char k PK "بريد + IP (مشفّر)"
        int attempts "5 محاولات خطأ = إيقاف 15 دقيقة"
        datetime last_at
    }
    DEMAND_FORECAST {
        int forecast_id PK
        int zone_id FK
        datetime forecast_hour
        decimal expected_bookings
        decimal expected_volunteers
        varchar prayer
        varchar model_version
        timestamp created_at
    }
    ASSISTANT_LOG {
        int log_id PK
        int user_id FK
        varchar utterance
        varchar intent
        int zone_id FK
        timestamp created_at
    }
    TRIP_ASSIGNMENT {
        int assignment_id PK
        int booking_id FK "UK"
        int driver_id FK
        int pilgrim_id FK
        int cart_id FK
        varchar stage "accepted | cart_assigned | met | ended | closed"
        datetime accepted_at
        datetime cart_assigned_at
        datetime met_at
        datetime ended_at
        int ended_by FK
        datetime closed_at
        int return_zone_id FK
    }
```

## دورة حياة الحجز

```mermaid
stateDiagram-v2
    [*] --> pending_pickup: الحاج يحجز (النظام يختار العربة)
    pending_pickup --> active: مسح QR منطقة الاستلام
    pending_pickup --> cancelled: الحاج ألغى
    pending_pickup --> expired: مرّت 30 دقيقة بدون استلام (تلقائي)
    active --> completed: مسح QR أي باب حرم فيه مكان + حالة العربة
    active --> handover: «أبي أسلّم العربة هنا» (الموقع بالـ GPS)
    handover --> completed: المتطوع يأكد «استلمت العربة»
    active --> overdue: مرّت 4 ساعات بدون إرجاع (تلقائي)
    overdue --> completed: الحاج رجّعها / الفريق استلمها
    overdue --> lost: الفريق سجّلها مفقودة
    completed --> [*]
    expired --> [*]
```

- **expired**: العربة ترجع `available` تلقائيًا، ويوصل الحاج تنبيه.
- **overdue («لم تُسلَّم»)**: يظهر في مركز العمليات مع **اسم وإيميل وجوال وجنسية وحالة** آخر حاج استلم العربة، ويوصل تنبيه للمدير ولمشرف المنطقة وللحاج. الحاج ما يقدر يحجز من جديد لين يرجّعها.
- **completed**: العربة تنتقل لمنطقة الإرجاع، و`available` لو سليمة أو `maintenance` لو فيها عطل (مع تنبيه للفريق).
- منطقة الإرجاع ممتلئة أو مغلقة → يرفض ويقترح أقرب منطقة فيها مكان.
- **handover («بانتظار استلام المتطوع»)**: الحاج سلّم العربة في مكانه (فندق، نقطة حافلات…). ينحفظ موقعه في `CART_COLLECTION`، ويوصل تنبيه للمتطوعين في حدود 2 كم (أو لمتطوعه لو معه دفّاع). **الحاج ما يمشي ولا يحجز من جديد لين المتطوع يأكد الاستلام.**

## موسم الحج (للحملات فقط)

- المديرة تحدد أيام الموسم (`APP_META`)، وخلالها يتوقف الحجز الفردي.
- الحملة (`CAMPAIGN`) تسجّل برقمها وتعتمدها المديرة. متطوع الحج (`HAJJ_VOLUNTEER`) يسجّل برقم تصريحه ورقم الحملة، والحملة تعتمده.
- الحملة تطلب عربات (`HAJJ_REQUEST`) من نقطة حج (`ZONE.zone_type = hajj`) ← الفريق يعتمد ويسلّم ← كل عربة عهدة مربوطة بحاج ومتطوع (`HAJJ_CART`).
- التفقّد اليومي إجباري (`HAJJ_CHECK`)، والعطل أو الفقدان ينتقل لقائمة الاستبدال عند الفريق.

## ذوي الاحتياجات

| الاحتياج | وش يتغير |
|---|---|
| أصم / أبكم | بطاقة التواصل مفتوحة في التذكرة، المتطوع يتواصل كتابة (زر رسالة نصية)، والطلب يوصل أول للمتطوع اللي يعرف لغة الإشارة |
| كفيف | التطبيق يقرأ التذكرة بصوت لحاله كل ما تغيّرت حالتها، والمتطوع يعرّف بنفسه بصوت واضح |
| ضعف نظر | خط أكبر وألوان أوضح من البداية |
| كبير سن | خط أكبر، والمتطوع يمشي بهدوء ويعطي استراحات |
| صعوبة إدراك أو تذكّر | المتطوع ما يتركه لحاله ويتواصل مع جهة الطوارئ لو ضاع |
| الكل | زر «أحتاج مساعدة الحين» يرسل تنبيه عاجل مع الموقع، وزر «راحتك» (كبّر الخط، اقرأ لي بصوت، ما أسمع / ما أتكلم) |

## الأدوار والصلاحيات

| الدور | اختيار الحساب عند الدخول/التسجيل | الصلاحيات |
|---|---|---|
| حملة حج (`campaign`) | حملة حج | تطلب عربات، تربط كل عربة بحاج ومتطوع، التفقّد اليومي، تعتمد متطوعيها |
| متطوع حج (`hajjvol`) | متطوع حج | يشوف العربات والحجاج اللي معه ويتفقّدها يوميًا |
| حاج (`renter`) | حاج / معتمر | يحجز، يستلم ويرجّع بالـ QR، يطلب دفّاع، يلغي قبل الاستلام، يقيّم، يعدّل بياناته وحالته الصحية |
| متطوع (`driver`، رجال فقط) | متطوع دفّاع | يقدّم طلب تطوع ← بعد اعتماد المدير: متاح/غير متاح في منطقة، يقبل/يعتذر، يشوف جوال الحاج وحالته الصحية |
| مدير النظام (`staff` + `admin`) | فريق خطوة حاج | كل شي: «لم تُسلَّم»، الصيانة، اعتماد المتطوعين وطلبات الموظفين، فريق العمل، المناطق والعربات، رموز QR، الدعم |
| مشرف العربات (`staff` + `supervisor`) | فريق خطوة حاج | «لم تُسلَّم»، الصيانة، المناطق والعربات، رموز QR (كل المناطق أو منطقته) |
| موظف الدعم (`staff` + `support`) | فريق خطوة حاج | رسائل الدعم، الرد، كلمة مرور مؤقتة لمن نسي |

أول حساب يسجّل في «فريق خطوة حاج» يصير مدير النظام. بعده كل طلب انضمام ينتظر اعتماد المدير.

## الشاشات ↔ الجداول ↔ الـ API (عشان التطبيق يطابق الموقع)

| الشاشة | صفحة الموقع | شاشة التطبيق | الـ API | الجداول |
|---|---|---|---|---|
| الدخول (3 أنواع) | `login.php?type=` | `login_screen.dart` | `auth_login.php` | USER, DRIVER, STAFF, LOGIN_ATTEMPT, API_TOKEN |
| التسجيل (3 أنواع) | `register.php?type=` | `signup_screen.dart` | `auth_register.php` | USER, DRIVER, STAFF, NOTIFICATION |
| نسيت كلمة المرور | `forgot.php` | حوار في `login_screen.dart` | `forgot.php` | SUPPORT_MESSAGE |
| اختيار المنطقة | `carts.php` | `zones_screen.dart` | `get_zones.php` | ZONE, CART |
| تأكيد الحجز | `checkout.php` | `checkout_screen.dart` | `create_booking.php` | BOOKING, CART, DRIVER_REQUEST |
| التذكرة (استلام/تسليم/إلغاء) | `ticket.php` | `ticket_screen.dart` | `booking.php` | BOOKING, CART_RETURN, RATING |
| مسح QR المنطقة | `scan.php` | `scan_screen.dart` | `booking.php` | ZONE, BOOKING, CART_RETURN |
| حجوزاتي | `profile.php` | `history_screen.dart` | `bookings.php` | BOOKING |
| لوحة المتطوع | `driver_requests.php` | `driver_home.dart` | `driver.php` | DRIVER, DRIVER_REQUEST, BOOKING |
| جهات اتصال الطوارئ | `account.php#emergency` | `emergency_contacts_screen.dart` | `me.php` | EMERGENCY_CONTACT |
| حسابي وتعديل البيانات | `account.php` | `account_screen.dart`, `edit_profile_screen.dart` | `me.php` | USER, DRIVER, STAFF |
| التنبيهات | `notifications.php` | `notifications_screen.dart` | `notifications.php` | NOTIFICATION |
| الدعم | `contact.php` | `support_screen.dart` | `support.php` | SUPPORT_MESSAGE |
| مركز العمليات | `ops.php` | `ops_home.dart` | `ops.php` | BOOKING, CART, ZONE |
| رسائل الدعم | `ops_support.php` | `ops_support.dart` | `ops.php?view=support` | SUPPORT_MESSAGE |
| المتطوعين | `ops_volunteers.php` | `ops_volunteers.dart` | `ops.php?view=volunteers` | DRIVER |
| فريق العمل | `ops_staff.php` | `ops_staff.dart` | `ops.php?view=staff` | STAFF |
| المناطق والعربات | `admin_zones.php` | (الموقع فقط) | — | ZONE, CART |
| رموز QR | `ops_qr.php` | (الموقع فقط) | — | ZONE |
| لوحة الحملة | `campaign.php` | `hajj/campaign_home.dart` | `hajj.php` | CAMPAIGN, HAJJ_REQUEST, HAJJ_CART, HAJJ_CHECK, HAJJ_VOLUNTEER |
| متطوع الحج | `hajj_volunteer.php` | `hajj/hajj_volunteer_home.dart` | `hajj.php` | HAJJ_CART, HAJJ_CHECK |
| موسم الحج (الفريق) | `ops_hajj.php` | `hajj/ops_hajj_screen.dart` | `hajj.php` | كل جداول الحج |
| سهولة الوصول | زر «راحتك» | `accessibility_screen.dart`, `talk_card_screen.dart` | `me.php` | USER.access_needs |
