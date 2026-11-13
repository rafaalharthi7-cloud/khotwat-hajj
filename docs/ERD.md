# مخطط قاعدة البيانات (ERD) — خطوة حاج

قاعدة بيانات **واحدة** يستخدمها الموقع (`website/`) والتطبيق (`first_app/` عن طريق `api/`).
المصدر: [`database/schema.sql`](../database/schema.sql) — والقواعد كلها في `website/includes/core.php`.

![مخطط قاعدة البيانات](erd.png)

الصورة مرسومة بـ Graphviz من [`erd.dot`](erd.dot) (ونسخة [`erd.svg`](erd.svg) تتكبّر بدون ما تضيع).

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
    COLLECTIONPOINT ||--o| ZONE : "نقطة التجميع"
    BOOKING ||--o| CART_RETURN : "ينتهي بإرجاع"
    ZONE ||--o{ CART_RETURN : "أُرجعت إلى"
    BOOKING ||--o{ DRIVER_REQUEST : "طلب دفّاع"
    USER ||--o{ DRIVER_REQUEST : "يستقبل الطلب"
    USER ||--o{ NOTIFICATION : "يستقبل"
    USER ||--o{ API_TOKEN : "جلسات التطبيق"
    USER ||--o{ RATING : "يقيّم"
    BOOKING ||--o{ RATING : "تقييم الحجز"
    USER ||--o{ SUPPORT_MESSAGE : "يراسل"
    USER ||--o{ PASSWORD_RESETS : "يطلب"
    USER ||--o{ EMERGENCY_CONTACT : "جهات الطوارئ (حتى 3)"
    CART ||--o{ CART_COLLECTION : "تُستلم من نقطة حافلات"
    ZONE ||--o{ CART_COLLECTION : "نقطة الحافلات"
    USER ||--o{ CART_COLLECTION : "الدفّاع اللي يستلمها"
    USER ||--o{ SUPPORT_MESSAGE : "يرد (موظف الدعم)"

    USER {
        int user_id PK
        varchar full_name
        varchar email UK
        varchar password "password_hash"
        varchar phone
        varchar country_code
        varchar user_type "renter | driver | staff"
        varchar nationality
        varchar gender
        tinyint has_condition
        varchar condition_type
        varchar condition_note "شرح الحالة (إلزامي مع «أخرى»)"
        varchar blood_type
        varchar photo_url
        timestamp created_at
    }
    DRIVER {
        int driver_id PK,FK "USER.user_id"
        varchar national_id
        varchar organization_name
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
    COLLECTIONPOINT {
        int collection_point_id PK
        varchar name
        varchar area
        double lat
        double lng
    }
    ZONE {
        int zone_id PK
        varchar zone_name
        varchar zone_type "gate | district | mashair"
        int collection_point_id FK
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
        int collection_point_id FK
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
        varchar status "pending_pickup | active | overdue | completed | cancelled | expired | lost"
        varchar driver_status "not_requested | searching | assigned | none_available"
        timestamp created_at
        datetime pickup_deadline "الحجز + 30 دقيقة"
        datetime picked_up_at
        datetime due_at "الاستلام + 6 ساعات"
        datetime overdue_at
        datetime ended_at
        tinyint fault_flag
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
        int from_zone_id FK "نقطة الحافلات (zone_type = bus)"
        int booking_id FK
        int driver_id FK "الدفّاع"
        varchar status "waiting | assigned | done | cancelled"
        varchar cart_condition "good | damaged"
        int to_zone_id FK
        timestamp created_at
        datetime assigned_at
        datetime done_at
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
    PASSWORD_RESETS {
        int reset_id PK
        int user_id FK
        varchar token
        datetime expires_at
        tinyint used
    }
```

## دورة حياة الحجز

```mermaid
stateDiagram-v2
    [*] --> pending_pickup: الحاج يحجز (النظام يختار العربة)
    pending_pickup --> active: مسح QR منطقة الاستلام
    pending_pickup --> cancelled: الحاج ألغى
    pending_pickup --> expired: مرّت 30 دقيقة بدون استلام (تلقائي)
    active --> completed: مسح QR أي منطقة فيها مكان + حالة العربة
    active --> overdue: مرّت 6 ساعات بدون إرجاع (تلقائي)
    overdue --> completed: الحاج رجّعها / الفريق استلمها
    overdue --> lost: الفريق سجّلها مفقودة
    completed --> [*]
    expired --> [*]
```

- **expired**: العربة ترجع `available` تلقائيًا، ويوصل الحاج تنبيه.
- **overdue («لم تُسلَّم»)**: يظهر في مركز العمليات مع **اسم وإيميل وجوال وجنسية وحالة** آخر حاج استلم العربة، ويوصل تنبيه للمدير ولمشرف المنطقة وللحاج. الحاج ما يقدر يحجز من جديد لين يرجّعها.
- **completed**: العربة تنتقل لمنطقة الإرجاع، و`available` لو سليمة أو `maintenance` لو فيها عطل (مع تنبيه للفريق).
- منطقة الإرجاع ممتلئة أو مغلقة → يرفض ويقترح أقرب منطقة فيها مكان.

## الأدوار والصلاحيات

| الدور | اختيار الحساب عند الدخول/التسجيل | الصلاحيات |
|---|---|---|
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
