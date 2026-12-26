<?php
require_once 'includes/db_connect.php';
require_once 'includes/functions.php';
$me = require_role('pilgrim', 'driver', 'campaign', 'hajj_volunteer', ...STAFF_ROLES);
$list = list_notifications($me['user_id'], 50);
mark_notifications_read($me['user_id']);
$icons = ['overdue' => 'triangle-exclamation', 'expired' => 'clock', 'driver' => 'hand-holding-heart', 'trip' => 'route', 'driver_request' => 'bell',
          'volunteer' => 'user-check', 'staff' => 'id-badge', 'support' => 'headset', 'maintenance' => 'screwdriver-wrench', 'returned' => 'rotate-left', 'booking' => 'ticket',
          'hajj' => 'kaaba', 'hajj_volunteer' => 'id-card', 'campaign' => 'people-group', 'collection' => 'location-dot', 'sos' => 'kit-medical', 'delivery' => 'wheelchair', 'fleet' => 'warehouse'];
$page_title = 'التنبيهات';
require_once 'includes/header.php';
?>
<div class="kz-wrap">
    <h2 class="section-title"><i class="fa-solid fa-bell"></i> التنبيهات</h2>
    <?php if (!$list): ?><div class="form-card empty-state"><i class="fa-regular fa-bell-slash"></i><p>ما فيه تنبيهات.</p></div><?php endif; ?>
    <?php foreach ($list as $n):
        $href = $n['booking_id'] ? (is_staff_role($me['role']) ? 'ops.php#b' . (int)$n['booking_id'] : ($me['role'] === 'driver' ? 'driver_requests.php' : 'ticket.php?id=' . (int)$n['booking_id']))
              : ($n['type'] === 'volunteer' && $me['role'] === 'admin' ? 'ops_volunteers.php' : ($n['type'] === 'staff' && $me['role'] === 'admin' ? 'ops_staff.php' : ($n['type'] === 'support' && staff_can($me['role'], 'support') ? 'ops_support.php' : '#'))); ?>
        <a class="list-item <?php echo $n['is_read'] ? '' : 'unread'; ?>" href="<?php echo e($href); ?>">
            <span class="li-icon type-<?php echo e($n['type']); ?>"><i class="fa-solid fa-<?php echo $icons[$n['type']] ?? 'bell'; ?>"></i></span>
            <span class="li-main"><strong><?php echo e($n['title']); ?></strong><small><?php echo e($n['body']); ?></small><small class="muted"><?php echo fmt_time($n['created_at']); ?></small></span>
        </a>
    <?php endforeach; ?>
</div>
<?php require_once 'includes/footer.php'; ?>
