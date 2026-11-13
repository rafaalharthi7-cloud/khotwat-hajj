-- =====================================================================
-- خطوة حاج — قاعدة بيانات واحدة يستخدمها الموقع (website/) والتطبيق (api/)
-- التثبيت الجديد: استورد هذا الملف من phpMyAdmin على قاعدة فاضية.
-- قاعدة موجودة من قبل: لا تحتاج تستورده؛ الموقع يرقّيها تلقائيًا
-- (website/includes/schema.php) بدون ما يحذف أي بيانات.
-- =====================================================================
SET NAMES utf8mb4;

-- المستخدمين: الحاج (renter) والمتطوع الدفّاع (driver) وموظف خطوة حاج (staff)
CREATE TABLE IF NOT EXISTS `USER` (
    user_id        INT AUTO_INCREMENT PRIMARY KEY,
    full_name      VARCHAR(100) NOT NULL,
    email          VARCHAR(150) NOT NULL,
    password       VARCHAR(255) NOT NULL,
    phone          VARCHAR(20)  NULL,
    country_code   VARCHAR(6)   NULL DEFAULT '+966',
    user_type      VARCHAR(20)  NOT NULL DEFAULT 'renter',
    nationality    VARCHAR(60)  NULL,
    gender         VARCHAR(10)  NULL,
    has_condition  TINYINT(1)   NOT NULL DEFAULT 0,
    condition_type VARCHAR(100) NULL,
    condition_note VARCHAR(255) NULL,                               -- شرح الحالة (خصوصًا «أخرى»)
    blood_type     VARCHAR(5)   NULL,
    access_needs   VARCHAR(60)  NULL,                               -- احتياجات التواصل: deaf,mute,blind,low_vision (تظهر للمتطوع والفريق)
    photo_url      VARCHAR(255) NULL,
    created_at     TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE KEY uq_user_email (email)
) CHARACTER SET utf8mb4;

-- نقاط التجميع
CREATE TABLE IF NOT EXISTS `COLLECTIONPOINT` (
    collection_point_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    area VARCHAR(150) NULL,
    lat  DOUBLE NULL,
    lng  DOUBLE NULL
) CHARACTER SET utf8mb4;

-- المناطق: كل منطقة لها طاقة قصوى وحالة و QR ثابت للاستلام والإرجاع
CREATE TABLE IF NOT EXISTS `ZONE` (
    zone_id             INT AUTO_INCREMENT PRIMARY KEY,
    zone_name           VARCHAR(150) NOT NULL,
    zone_type           VARCHAR(12)  NOT NULL DEFAULT 'district',  -- gate | district | mashair | bus (نقطة حافلات: تسليم ذاتي فقط)
    collection_point_id INT NULL,
    lat                 DOUBLE NULL,
    lng                 DOUBLE NULL,
    capacity            INT NOT NULL DEFAULT 20,
    status              VARCHAR(20) NOT NULL DEFAULT 'available',  -- available | maintenance | closed
    condition_status    VARCHAR(10) NOT NULL DEFAULT 'good',       -- good | bad
    qr_code             VARCHAR(20) NULL,
    notes               VARCHAR(255) NULL,
    created_at          TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE KEY uq_zone_qr (qr_code),
    CONSTRAINT fk_zone_cp FOREIGN KEY (collection_point_id) REFERENCES `COLLECTIONPOINT`(collection_point_id) ON DELETE SET NULL
) CHARACTER SET utf8mb4;

-- المتطوعين (الدفّاعين): حساب يسوّيه المتطوع ويعتمده الأدمن
CREATE TABLE IF NOT EXISTS `DRIVER` (
    driver_id         INT PRIMARY KEY,
    organization_name VARCHAR(150) NULL,
    national_id       VARCHAR(20)  NULL,
    status            VARCHAR(12)  NOT NULL DEFAULT 'pending',     -- pending | approved | rejected | suspended
    is_online         TINYINT(1)   NOT NULL DEFAULT 0,
    current_zone_id   INT NULL,
    approved_by       INT NULL,
    approved_at       DATETIME NULL,
    CONSTRAINT fk_driver_user FOREIGN KEY (driver_id) REFERENCES `USER`(user_id) ON DELETE CASCADE,
    CONSTRAINT fk_driver_zone FOREIGN KEY (current_zone_id) REFERENCES `ZONE`(zone_id) ON DELETE SET NULL
) CHARACTER SET utf8mb4;

-- فريق خطوة حاج: مدير النظام، مشرف العربات (منطقة أو كل المناطق)، موظف الدعم. الدور محفوظ في الحساب.
CREATE TABLE IF NOT EXISTS `STAFF` (
    staff_id   INT PRIMARY KEY,
    staff_role VARCHAR(12) NOT NULL DEFAULT 'supervisor',          -- admin | supervisor | support
    status     VARCHAR(12) NOT NULL DEFAULT 'approved',            -- pending | approved | rejected
    zone_id    INT NULL,
    job_title  VARCHAR(100) NULL,
    created_by INT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_staff_user FOREIGN KEY (staff_id) REFERENCES `USER`(user_id) ON DELETE CASCADE,
    CONSTRAINT fk_staff_zone FOREIGN KEY (zone_id) REFERENCES `ZONE`(zone_id) ON DELETE SET NULL
) CHARACTER SET utf8mb4;

-- العربات
CREATE TABLE IF NOT EXISTS `CART` (
    cart_id             INT AUTO_INCREMENT PRIMARY KEY,
    zone_id             INT NULL,
    collection_point_id INT NULL,
    status              VARCHAR(20) NOT NULL DEFAULT 'available',  -- available | booked | maintenance | lost
    light_status        VARCHAR(10) NOT NULL DEFAULT 'green',      -- green | red | yellow
    donated_by          INT NULL,
    maintenance_note    VARCHAR(255) NULL,
    maintenance_since   DATETIME NULL,
    created_at          TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_cart_zone FOREIGN KEY (zone_id) REFERENCES `ZONE`(zone_id) ON DELETE SET NULL
) CHARACTER SET utf8mb4;

-- الحجوزات
--   pending_pickup : محجوزة وتنتظر الاستلام (تنلغي تلقائيًا بعد 30 دقيقة → expired)
--   active         : مستلمة (لازم تتسلّم خلال 4 ساعات وإلا → overdue «لم تُسلَّم»)
--   overdue        : لم تُسلَّم — تظهر للفريق مع بيانات آخر حاج استلمها
--   completed | cancelled | expired | lost
CREATE TABLE IF NOT EXISTS `BOOKING` (
    booking_id    INT AUTO_INCREMENT PRIMARY KEY,
    cart_id       INT NOT NULL,
    renter_id     INT NOT NULL,
    driver_id     INT NULL,
    zone_id       INT NULL,                                        -- منطقة الاستلام
    status        VARCHAR(20) NOT NULL DEFAULT 'pending_pickup',
    driver_status VARCHAR(16) NOT NULL DEFAULT 'not_requested',    -- not_requested | searching | assigned | none_available
    qr_token      VARCHAR(40) NULL,
    created_at    TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    pickup_deadline DATETIME NULL,
    picked_up_at  DATETIME NULL,
    due_at        DATETIME NULL,
    overdue_at    DATETIME NULL,
    ended_at      DATETIME NULL,
    fault_flag    TINYINT(1) NOT NULL DEFAULT 0,
    dropoff_type  VARCHAR(10) NULL,                                -- مكان التسليم اللي يختاره الحاج وقت الحجز: zone | bus | hotel | other
    dropoff_zone_id INT NULL,                                      -- لو اختار منطقة أو نقطة حافلات
    dropoff_place VARCHAR(150) NULL,                               -- اسم الفندق أو وصف المكان
    INDEX idx_booking_status (status),
    INDEX idx_booking_renter (renter_id),
    CONSTRAINT fk_booking_cart   FOREIGN KEY (cart_id)   REFERENCES `CART`(cart_id),
    CONSTRAINT fk_booking_renter FOREIGN KEY (renter_id) REFERENCES `USER`(user_id),
    CONSTRAINT fk_booking_driver FOREIGN KEY (driver_id) REFERENCES `USER`(user_id) ON DELETE SET NULL,
    CONSTRAINT fk_booking_zone   FOREIGN KEY (zone_id)   REFERENCES `ZONE`(zone_id) ON DELETE SET NULL
) CHARACTER SET utf8mb4;

-- إرجاع العربة (مسح QR المنطقة، أو استلام من الفريق للعربات المتأخرة)
CREATE TABLE IF NOT EXISTS `CART_RETURN` (
    return_id      INT AUTO_INCREMENT PRIMARY KEY,
    booking_id     INT NOT NULL,
    cart_id        INT NOT NULL,
    zone_id        INT NULL,
    returned_by    INT NULL,
    method         VARCHAR(10) NOT NULL DEFAULT 'zone_qr',          -- zone_qr | staff | handover (تسليم في المكان بالموقع الجغرافي)
    cart_condition VARCHAR(10) NOT NULL DEFAULT 'good',             -- good | damaged
    issue_note     VARCHAR(255) NULL,
    returned_at    TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE KEY uq_return_booking (booking_id),
    CONSTRAINT fk_return_booking FOREIGN KEY (booking_id) REFERENCES `BOOKING`(booking_id) ON DELETE CASCADE,
    CONSTRAINT fk_return_zone FOREIGN KEY (zone_id) REFERENCES `ZONE`(zone_id) ON DELETE SET NULL
) CHARACTER SET utf8mb4;

-- طلبات الدفّاع: تنرسل لأقرب المتطوعين المتاحين، وأول واحد يقبل يتعيّن
CREATE TABLE IF NOT EXISTS `DRIVER_REQUEST` (
    request_id   INT AUTO_INCREMENT PRIMARY KEY,
    booking_id   INT NOT NULL,
    driver_id    INT NOT NULL,
    status       VARCHAR(10) NOT NULL DEFAULT 'offered',            -- offered | accepted | rejected | expired | taken
    offered_at   TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    responded_at DATETIME NULL,
    INDEX idx_dr_driver (driver_id, status),
    CONSTRAINT fk_dr_booking FOREIGN KEY (booking_id) REFERENCES `BOOKING`(booking_id) ON DELETE CASCADE,
    CONSTRAINT fk_dr_driver  FOREIGN KEY (driver_id)  REFERENCES `USER`(user_id) ON DELETE CASCADE
) CHARACTER SET utf8mb4;

-- التنبيهات (تظهر في الموقع والتطبيق)
CREATE TABLE IF NOT EXISTS `NOTIFICATION` (
    notification_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id    INT NOT NULL,
    type       VARCHAR(20) NOT NULL,
    title      VARCHAR(150) NOT NULL,
    body       VARCHAR(500) NULL,
    booking_id INT NULL,
    is_read    TINYINT(1) NOT NULL DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_notif_user (user_id, is_read),
    CONSTRAINT fk_notif_user FOREIGN KEY (user_id) REFERENCES `USER`(user_id) ON DELETE CASCADE
) CHARACTER SET utf8mb4;

-- جلسات التطبيق (Bearer token مخزّن كـ hash)
CREATE TABLE IF NOT EXISTS `API_TOKEN` (
    token_id     INT AUTO_INCREMENT PRIMARY KEY,
    user_id      INT NOT NULL,
    token_hash   CHAR(64) NOT NULL,
    created_at   TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_used_at DATETIME NULL,
    expires_at   DATETIME NOT NULL,
    UNIQUE KEY uq_token (token_hash),
    CONSTRAINT fk_token_user FOREIGN KEY (user_id) REFERENCES `USER`(user_id) ON DELETE CASCADE
) CHARACTER SET utf8mb4;

CREATE TABLE IF NOT EXISTS `RATING` (
    rating_id   INT AUTO_INCREMENT PRIMARY KEY,
    user_id     INT NOT NULL,
    target_type VARCHAR(10) NOT NULL,                               -- service | driver
    target_id   INT NULL,
    booking_id  INT NULL,
    stars       TINYINT NOT NULL,
    comment     VARCHAR(500) NULL,
    created_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX (target_type, target_id),
    INDEX (user_id)
) CHARACTER SET utf8mb4;

CREATE TABLE IF NOT EXISTS `SUPPORT_MESSAGE` (
    support_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id    INT NULL,
    name       VARCHAR(100) NOT NULL,
    email      VARCHAR(150) NULL,
    subject    VARCHAR(150) NULL,
    message    TEXT NOT NULL,
    status     VARCHAR(12) NOT NULL DEFAULT 'new',                -- new | answered | closed
    reply      TEXT NULL,
    replied_by INT NULL,
    replied_at DATETIME NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) CHARACTER SET utf8mb4;

-- حماية تسجيل الدخول من التخمين
CREATE TABLE IF NOT EXISTS `LOGIN_ATTEMPT` (
    k        CHAR(40) PRIMARY KEY,
    attempts INT NOT NULL DEFAULT 0,
    last_at  DATETIME NOT NULL
) CHARACTER SET utf8mb4;

-- استلام عربة تركها الحاج في نقطة حافلات (تسليم ذاتي) — يستلمها دفّاع ويرجّعها لمنطقة
CREATE TABLE IF NOT EXISTS `CART_COLLECTION` (
    collection_id  INT AUTO_INCREMENT PRIMARY KEY,
    cart_id        INT NOT NULL,
    from_zone_id   INT NULL,                                        -- المنطقة/نقطة الحافلات لو التسليم فيها (وإلا NULL)
    lat            DOUBLE NULL,                                     -- موقع العربة لحظة التسليم (GPS من جوال الحاج)
    lng            DOUBLE NULL,
    place_note     VARCHAR(150) NULL,                               -- وصف المكان: فندق، نقطة حافلات…
    booking_id     INT NULL,                                        -- الحجز اللي انتهى بالتسليم الذاتي
    driver_id      INT NULL,                                        -- الدفّاع اللي قبل المهمة
    status         VARCHAR(10) NOT NULL DEFAULT 'waiting',          -- waiting | assigned | done | cancelled
    cart_condition VARCHAR(10) NOT NULL DEFAULT 'good',             -- good | damaged (من الحاج وقت التسليم)
    to_zone_id     INT NULL,                                        -- المنطقة اللي رجعت لها
    created_at     TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    assigned_at    DATETIME NULL,
    done_at        DATETIME NULL,
    CONSTRAINT fk_coll_cart FOREIGN KEY (cart_id) REFERENCES `CART`(cart_id),
    CONSTRAINT fk_coll_zone FOREIGN KEY (from_zone_id) REFERENCES `ZONE`(zone_id),
    CONSTRAINT fk_coll_driver FOREIGN KEY (driver_id) REFERENCES `USER`(user_id) ON DELETE SET NULL
) CHARACTER SET utf8mb4;

-- جهات اتصال الطوارئ للحاج (حتى 3): تظهر للدفّاع المعيّن ولفريق العمليات فقط
CREATE TABLE IF NOT EXISTS `EMERGENCY_CONTACT` (
    contact_id    INT AUTO_INCREMENT PRIMARY KEY,
    user_id       INT NOT NULL,
    contact_name  VARCHAR(100) NOT NULL,
    relation      VARCHAR(40)  NULL,                                -- مثال: ابن، زوجة، مرافق
    country_code  VARCHAR(6)   NOT NULL DEFAULT '+966',
    contact_phone VARCHAR(20)  NOT NULL,
    created_at    TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_emergency_user FOREIGN KEY (user_id) REFERENCES `USER`(user_id) ON DELETE CASCADE
) CHARACTER SET utf8mb4;

CREATE TABLE IF NOT EXISTS `PASSWORD_RESETS` (
    reset_id   INT AUTO_INCREMENT PRIMARY KEY,
    user_id    INT NOT NULL,
    token      VARCHAR(64) NOT NULL,
    expires_at DATETIME NOT NULL,
    used       TINYINT(1) NOT NULL DEFAULT 0,
    INDEX (token)
) CHARACTER SET utf8mb4;
