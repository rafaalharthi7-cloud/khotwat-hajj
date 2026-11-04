# مخطط قاعدة البيانات (ERD) — خطوة حاج

قاعدة بيانات **واحدة** يستخدمها الموقع (`website/`) والتطبيق (`first_app/` عن طريق `api/`).
المصدر: [`database/schema.sql`](../database/schema.sql) — والقواعد كلها في `website/includes/core.php`.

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
        varchar blood_type
        varchar photo_url
        timestamp created_at
    }
    DRIVER {
        int driver_id PK,FK "USER.user_id"
        varchar national_id
        varchar organization_name
        varchar status "pending | approved | rejected | suspended"
        tinyint is_online
        int current_zone_id FK
        int approved_by FK
        datetime approved_at
    }
    STAFF {
        int staff_id PK,FK "USER.user_id"
        varchar staff_role "admin | supervisor"
        int zone_id FK "للمشرف فقط"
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
        varchar status
        timestamp created_at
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

| الدور | البوابة | الصلاحيات |
|---|---|---|
| حاج (`renter`) | مستخدمو خطوة حاج → حاج | يحجز، يستلم ويرجّع بالـ QR، يطلب دفّاع، يلغي قبل الاستلام، يقيّم |
| متطوع (`driver`) | مستخدمو خطوة حاج → متطوع | بعد اعتماد المدير: متاح/غير متاح، يقبل/يعتذر عن الطلبات، يستلم ويرجّع العربة مع الحاج |
| مدير النظام (`staff` + `admin`) | مركز العمليات | كل المناطق: «لم تُسلَّم»، الصيانة، اعتماد المتطوعين، إنشاء الموظفين، المناطق والعربات، رموز QR |
| مشرف منطقة (`staff` + `supervisor`) | مركز العمليات | منطقته فقط: «لم تُسلَّم»، الصيانة، QR منطقته |
