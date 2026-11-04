# مخطط قاعدة البيانات (ERD) — خطوة حاج

المخطط مبني على الجداول الموجودة فعليًا في كود الموقع (`website/includes/functions.php`)،
ومعه الإضافات المقترحة لدعم **ثلاث أنواع دخول** (الحاج، الدفّاع، فريق خطوة حاج) و**إرجاع العربة**.

- الجداول/الأعمدة المعلّمة بـ `(مقترح)` غير موجودة حاليًا وتحتاج موافقة قبل التنفيذ.
- الموقع (PHP) والتطبيق (Flutter عن طريق `api/`) يستخدمون **نفس قاعدة البيانات**.

```mermaid
erDiagram
    USER ||--o| DRIVER : "يكون دفّاع"
    USER ||--o| STAFF : "يكون موظف (مقترح)"
    USER ||--o{ BOOKING : "يحجز (الحاج)"
    DRIVER ||--o{ BOOKING : "يدفع العربة"
    CART ||--o{ BOOKING : "تُحجز في"
    ZONE ||--o{ CART : "تحتوي"
    COLLECTIONPOINT ||--o| ZONE : "مرتبطة بـ"
    COLLECTIONPOINT ||--o{ CART : "نقطة العربة"
    USER ||--o{ CART : "يتبرع (donated_by)"
    BOOKING ||--o| CART_RETURN : "تنتهي بإرجاع (مقترح)"
    ZONE ||--o{ CART_RETURN : "أُرجعت إلى"
    USER ||--o{ CART_RETURN : "أرجعها (مسح QR المنطقة)"
    USER ||--o{ RATING : "يقيّم"
    BOOKING ||--o{ RATING : "تقييم الحجز"
    USER ||--o{ SUPPORT_MESSAGE : "يرسل"
    USER ||--o{ PASSWORD_RESETS : "يطلب"
    USER ||--o{ NOTIFICATION : "يستقبل (مقترح)"
    BOOKING ||--o{ DRIVER_REQUEST : "طلب دفّاع (مقترح)"
    DRIVER ||--o{ DRIVER_REQUEST : "يقبل / يرفض"

    USER {
        int user_id PK
        varchar full_name
        varchar email UK
        varchar password "مشفّرة"
        varchar phone
        varchar country_code
        varchar user_type "pilgrim | driver | staff"
        varchar nationality
        varchar gender
        tinyint has_condition
        varchar condition_type
        varchar blood_type
        varchar photo_url
        timestamp created_at
    }
    DRIVER {
        int driver_id PK "FK -> USER.user_id"
        varchar organization_name
        varchar national_id "(مقترح)"
        tinyint is_online "(مقترح) متاح الآن"
        int current_zone_id FK "(مقترح)"
    }
    STAFF {
        int staff_id PK "FK -> USER.user_id (مقترح)"
        varchar staff_role "admin | supervisor"
        int zone_id FK "منطقة المشرف"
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
        varchar return_qr "(مقترح) QR ثابت في نقطة الإرجاع"
        varchar notes
    }
    CART {
        int cart_id PK
        int zone_id FK
        int collection_point_id FK
        varchar status "available | booked | maintenance"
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
        int driver_id FK "اختياري"
        varchar status "pending_pickup | active | returning | completed | cancelled | overdue"
        varchar qr_token
        datetime pilgrim_confirmed_at
        datetime driver_confirmed_at
        datetime ended_at
        datetime expected_end_at "(مقترح) للتنبيه بالتأخير"
        tinyint fault_flag
        timestamp created_at
    }
    CART_RETURN {
        int return_id PK "(مقترح)"
        int booking_id FK
        int zone_id FK "مكان الإرجاع الفعلي"
        int returned_by FK "الحاج أو الدفّاع اللي مسح QR"
        varchar method "zone_qr"
        varchar cart_condition "good | damaged"
        varchar issue_note
        varchar photo_url
        datetime returned_at
    }
    RATING {
        int rating_id PK
        int user_id FK
        varchar target_type "cart | driver | service"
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
    DRIVER_REQUEST {
        int request_id PK "(مقترح)"
        int booking_id FK
        int driver_id FK "الدفّاع اللي وصله الطلب"
        varchar status "offered | accepted | rejected | expired"
        datetime offered_at
        datetime responded_at
    }
    NOTIFICATION {
        int notification_id PK "(مقترح)"
        int user_id FK
        varchar type "booking | driver_request | return_reminder"
        varchar body
        tinyint is_read
        timestamp created_at
    }
```

## دورة حياة الحجز المقترحة

```mermaid
stateDiagram-v2
    [*] --> pending_pickup: الحاج يحجز (النظام يختار العربة)
    pending_pickup --> active: مسح QR عند الاستلام
    pending_pickup --> cancelled: إلغاء / انتهاء مهلة الاستلام
    active --> returning: الحاج يضغط "إنهاء الاستخدام"
    returning --> completed: مسح QR الثابت في نقطة الإرجاع
    active --> overdue: تجاوز الوقت المتوقع
    overdue --> completed: مشرف المنطقة يستلم العربة
    completed --> [*]
```

عند `completed`: العربة ترجع `available` لو سليمة، أو `maintenance` لو الحاج/الموظف أبلغ عن عطل،
وتُسجَّل في المنطقة اللي أُرجعت لها فعليًا (مع فحص الطاقة القصوى عبر `move_cart_to_zone`).

## قرارات معتمدة
- **الإرجاع:** مسح QR الثابت في نقطة المنطقة فقط (`ZONE.return_qr`).
- **الموظفين:** دورين — `admin` (كل النظام) و `supervisor` (منطقته فقط: العربات المتأخرة والصيانة).
- **الدفّاع:** النظام يرسل الطلب لأقرب دفّاعين متاحين في المنطقة (`DRIVER_REQUEST`)، وأول واحد يقبل يتعيّن في `BOOKING.driver_id`.
- **التطبيق:** شاشات Flutter أصلية تتصل بـ `api/` على نفس قاعدة البيانات.
