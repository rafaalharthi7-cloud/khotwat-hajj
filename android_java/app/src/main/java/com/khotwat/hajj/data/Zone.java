package com.khotwat.hajj.data;

import org.json.JSONObject;

/** منطقة (باب من أبواب الحرم) فيها عربات للحجز */
public class Zone {
    public int id, capacity, cartsTotal, cartsAvailable;
    public String name = "", type = "", status = "", blockReason = "";
    public boolean bookable;

    public static Zone fromJson(JSONObject j) {
        Zone z = new Zone();
        if (j == null) return z;
        z.id = j.optInt("zone_id");
        z.name = Json.str(j, "zone_name");
        z.type = Json.str(j, "zone_type");
        z.status = Json.str(j, "status");
        z.capacity = j.optInt("capacity");
        z.cartsTotal = j.optInt("carts_total");
        z.cartsAvailable = j.optInt("carts_available");
        z.bookable = j.optBoolean("bookable", false);
        z.blockReason = Json.str(j, "block_reason");
        return z;
    }
}
