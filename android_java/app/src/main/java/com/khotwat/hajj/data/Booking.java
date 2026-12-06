package com.khotwat.hajj.data;

import org.json.JSONObject;

/** حجز عربة */
public class Booking {
    public int id, cartId, zoneId;
    public String zoneName = "", status = "", statusLabel = "", createdAt = "", pickupDeadline = "",
            dueAt = "", endedAt = "", pilgrimCode = "", dropoffLabel = "";
    public int pickupSecondsLeft = -1;

    public static Booking fromJson(JSONObject j) {
        Booking b = new Booking();
        if (j == null) return b;
        b.id = j.optInt("booking_id");
        b.cartId = j.optInt("cart_id");
        b.zoneId = j.optInt("zone_id");
        b.zoneName = Json.str(j, "zone_name");
        b.status = Json.str(j, "status");
        b.statusLabel = Json.str(j, "status_label");
        b.createdAt = Json.str(j, "created_at");
        b.pickupDeadline = Json.str(j, "pickup_deadline");
        b.dueAt = Json.str(j, "due_at");
        b.endedAt = Json.str(j, "ended_at");
        b.pilgrimCode = Json.str(j, "pilgrim_code");
        b.dropoffLabel = Json.str(j, "dropoff_label");
        b.pickupSecondsLeft = j.isNull("pickup_seconds_left") ? -1 : j.optInt("pickup_seconds_left", -1);
        return b;
    }

    /** الحجز لسا شغّال (ما انتهى ولا انلغى) */
    public boolean isOpen() {
        return "pending_pickup".equals(status) || "active".equals(status) || "overdue".equals(status);
    }

    public boolean canCancel() { return "pending_pickup".equals(status); }

    /** يحوّل الثواني لنص مثل 29:05 */
    public static String formatCountdown(int seconds) {
        if (seconds < 0) seconds = 0;
        return String.format(java.util.Locale.US, "%02d:%02d", seconds / 60, seconds % 60);
    }
}
