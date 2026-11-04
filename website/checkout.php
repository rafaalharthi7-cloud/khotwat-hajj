<?php
require_once 'config/db.php';
require_once 'includes/functions.php';
ensure_phase3($conn);

if (!is_logged_in()) { header("Location: login.php"); exit; }
ensure_zones($conn);
$zone_id = (int)($_SESSION['booking_zone'] ?? 0);
$qty = 1; // حجز عربة واحدة فقط؛ النظام يخصصها تلقائيًا
$zone_row = $zone_id ? row("SELECT zone_name FROM `ZONE` WHERE zone_id = ?", 'i', [$zone_id]) : null;
if (!$zone_row) { header("Location: cart.php"); exit; }

// قائمة الدفّاعين (المُسيّرين) المسجّلين، لعرضهم كخيار وقت الحجز
$drivers = [];
$dr = $conn->query(
    "SELECT u.user_id, u.full_name, u.phone, u.photo_url
     FROM USER u JOIN DRIVER d ON u.user_id = d.driver_id
     ORDER BY u.full_name"
);
if ($dr) $drivers = $dr->fetch_all(MYSQLI_ASSOC);

$done = false;
$error = '';
$assigned_driver = null;

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $renter_id = $_SESSION['user_id'];
    $success_count = 0;

    // هل طلبت الحاجة دفّاع؟ سؤال صريح نعم/لا، ولو "نعم" لازم تختار دفّاع بالذات
    $wants_driver = ($_POST['want_driver'] ?? 'no') === 'yes';
    $driver_id = null;

    if ($wants_driver) {
        if (empty($_POST['driver_id'])) {
            $error = 'اخترتِ إنك تبين دفّاع، الرجاء اختيار واحد من القائمة.';
        } else {
            $candidate = (int)$_POST['driver_id'];
            foreach ($drivers as $d) {
                if ((int)$d['user_id'] === $candidate) { $driver_id = $candidate; break; }
            }
            if (!$driver_id) $error = 'الدفّاع المختار غير موجود، حاولي مرة ثانية.';
        }
    }

    if (!$error) {
        // النظام يختار العربة: أول عربة سليمة ومتاحة في المنطقة (داخل transaction لتفادي حجزين لنفس العربة)
        for ($i = 0; $i < 1; $i++) {
            try {
                $conn->begin_transaction();
                $cid = pick_cart_in_zone($zone_id);
                if (!$cid) { $conn->rollback(); break; }
                $token = bin2hex(random_bytes(12));
                $ins = $conn->prepare(
                    "INSERT INTO BOOKING (cart_id, renter_id, driver_id, status, qr_token) VALUES (?, ?, ?, 'pending_pickup', ?)"
                );
                $ins->bind_param("iiis", $cid, $renter_id, $driver_id, $token);
                $ins->execute();
                $last_booking_id = $conn->insert_id;

                $upd = $conn->prepare("UPDATE CART SET status='booked', light_status='red' WHERE cart_id=? AND status='available'");
                $upd->bind_param("i", $cid);
                $upd->execute();
                if ($upd->affected_rows !== 1) { $conn->rollback(); break; } // العربة انحجزت قبلك: ما نكمل
                $conn->commit();
                $success_count++;
            } catch (Throwable $ex) {
                $conn->rollback();
                break;
            }
        }

        if ($success_count > 0) {
            unset($_SESSION['booking_zone'], $_SESSION['booking_qty']);
            if ($success_count === 1 && !empty($last_booking_id) && file_exists(__DIR__ . '/ticket.php')) { header('Location: ticket.php?id=' . $last_booking_id); exit; }
            $done = true;
            if ($driver_id) {
                foreach ($drivers as $d) {
                    if ((int)$d['user_id'] === $driver_id) { $assigned_driver = $d; break; }
                }
            }
        } else {
            $error = 'ما بقي عربات متاحة في هذه المنطقة، اختر منطقة ثانية.';
        }
    }
}

require_once 'includes/header.php';
?>

<h2 class="section-title"><i class="fa-solid fa-credit-card"></i> إتمام الحجز</h2>

<?php if ($done): ?>
    <div class="form-card" style="max-width:480px;margin:0 auto;text-align:center;">
        <div style="font-size:50px;color:var(--green);margin-bottom:14px;"><i class="fa-solid fa-circle-check"></i></div>
        <h3 style="margin-bottom:10px;">تم تأكيد حجزك بنجاح!</h3>
        <p style="color:var(--muted);margin-bottom:12px;">لكل عربة تذكرة فيها QR تلقاها في حجوزاتي.</p>
        <?php if ($assigned_driver): ?>
            <p style="color:var(--muted);margin-bottom:12px;">تم تعيين دفّاع لمساعدتك، بيعرف إنه مطلوب منه يوصلك بمجرد ما يدخل حسابه:</p>
            <div style="display:flex;align-items:center;gap:12px;justify-content:center;margin-bottom:20px;">
                <?php echo render_avatar($assigned_driver['photo_url'], 56); ?>
                <div style="text-align:right;">
                    <div style="font-weight:bold;"><?php echo htmlspecialchars($assigned_driver['full_name']); ?></div>
                    <div style="color:var(--muted);font-size:.9rem;"><?php echo htmlspecialchars($assigned_driver['phone'] ?: 'غير مسجّل'); ?></div>
                </div>
            </div>
        <?php else: ?>
            <p style="color:var(--muted);margin-bottom:20px;">راح يوصلك تنبيه المالك بعد الاستخدام.</p>
        <?php endif; ?>
        <a href="profile.php" class="btn btn-primary">حجوزاتي وتذاكري</a>
    </div>
<?php else: ?>
    <?php if ($error): ?><?php echo show_alert($error, 'error'); ?><?php endif; ?>
    <div class="form-card" style="max-width:560px;margin:0 auto;">
        <p style="margin-bottom:20px;color:var(--muted);text-align:center;">حجز عربة واحدة من منطقة <strong><?php echo e($zone_row['zone_name']); ?></strong> — النظام يختار لك العربة.</p>
        <form method="POST">
            <div class="form-group">
                <label style="margin-bottom:10px;">هل تحتاجين شخص يدفع لك العربة (دفّاع)؟</label>
                <div style="display:flex;gap:16px;">
                    <label style="display:flex;align-items:center;gap:6px;cursor:pointer;font-weight:normal;">
                        <input type="radio" name="want_driver" value="no" checked
                            onchange="document.getElementById('driver_pick_wrap').style.display='none';">
                        لا، بدفعها بنفسي
                    </label>
                    <label style="display:flex;align-items:center;gap:6px;cursor:pointer;font-weight:normal;">
                        <input type="radio" name="want_driver" value="yes"
                            onchange="document.getElementById('driver_pick_wrap').style.display='block';">
                        نعم، أبي دفّاع يساعدني
                    </label>
                </div>
            </div>

            <div id="driver_pick_wrap" class="form-group" style="display:none;">
                <label>اختاري الدفّاع</label>
                <?php if (empty($drivers)): ?>
                    <?php echo show_alert('ما فيه دفّاعين مسجّلين حاليًا بالموقع.', 'info'); ?>
                <?php else: ?>
                    <div style="display:flex;flex-direction:column;gap:10px;">
                        <?php foreach ($drivers as $d): ?>
                            <label style="display:flex;align-items:center;gap:12px;padding:10px 14px;
                                border:1.5px solid #e5ded0;border-radius:8px;cursor:pointer;font-weight:normal;">
                                <input type="radio" name="driver_id" value="<?php echo $d['user_id']; ?>">
                                <?php echo render_avatar($d['photo_url'], 40); ?>
                                <span>
                                    <span style="display:block;font-weight:bold;"><?php echo htmlspecialchars($d['full_name']); ?></span>
                                    <span style="display:block;color:var(--muted);font-size:.85rem;">
                                        <?php echo htmlspecialchars($d['phone'] ?: 'بدون رقم'); ?>
                                    </span>
                                </span>
                            </label>
                        <?php endforeach; ?>
                    </div>
                <?php endif; ?>
            </div>

            <button type="submit" class="btn btn-primary btn-lg" style="width:100%;margin-top:16px;">
                <i class="fa-solid fa-check"></i> تأكيد الحجز
            </button>
        </form>
    </div>
<?php endif; ?>

<?php require_once 'includes/footer.php'; ?>
