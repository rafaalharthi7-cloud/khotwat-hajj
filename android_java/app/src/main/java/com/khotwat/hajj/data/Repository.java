package com.khotwat.hajj.data;

import android.content.Context;

import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

import java.util.ArrayList;
import java.util.List;

/** طبقة البيانات: تجمع بين السيرفر (ApiClient) والتخزين المحلي (BookingDb) */
public class Repository {
    private final ApiClient api;
    private final BookingDb db;

    public Repository(Context context) {
        api = ApiClient.get(context);
        db = new BookingDb(context);
    }

    public Session session() { return api.session(); }

    // ---------- الحساب ----------
    public User login(String email, String password) throws ApiException {
        JSONObject body = new JSONObject();
        try {
            body.put("email", email.trim());
            body.put("password", password);
            body.put("type", "pilgrim");
        } catch (JSONException ignored) { }
        JSONObject r = api.post("auth_login.php", body);
        User u = User.fromJson(r.optJSONObject("user"));
        api.session().save(r.optString("token"), u.fullName);
        return u;
    }

    public User register(String name, String email, String phone, String password, String nationality, String gender) throws ApiException {
        JSONObject body = new JSONObject();
        try {
            body.put("type", "pilgrim");
            body.put("full_name", name.trim());
            body.put("email", email.trim());
            body.put("phone", phone.trim());
            body.put("country_code", "+966");
            body.put("password", password);
            body.put("nationality", nationality);
            body.put("gender", gender);
            body.put("has_condition", false);
        } catch (JSONException ignored) { }
        JSONObject r = api.post("auth_register.php", body);
        User u = User.fromJson(r.optJSONObject("user"));
        api.session().save(r.optString("token"), u.fullName);
        return u;
    }

    public User me() throws ApiException {
        return User.fromJson(api.get("me.php").optJSONObject("user"));
    }

    public void logout() {
        try { api.post("auth_logout.php", new JSONObject()); } catch (ApiException ignored) { }
        api.session().clear();
        db.clear();
    }

    // ---------- المناطق والحجز ----------
    public List<Zone> zones() throws ApiException {
        JSONArray arr = api.get("get_zones.php").optJSONArray("zones");
        List<Zone> list = new ArrayList<>();
        if (arr != null) for (int i = 0; i < arr.length(); i++) list.add(Zone.fromJson(arr.optJSONObject(i)));
        return list;
    }

    public Booking createBooking(int zoneId) throws ApiException {
        JSONObject body = new JSONObject();
        try {
            body.put("zone_id", zoneId);
            body.put("want_driver", false);
            body.put("accept_terms", true);
        } catch (JSONException ignored) { }
        Booking b = Booking.fromJson(api.post("create_booking.php", body).optJSONObject("booking"));
        db.save(b);
        return b;
    }

    public Booking booking(int id) throws ApiException {
        JSONObject b = api.get("booking.php?id=" + id).optJSONObject("booking");
        if (b == null) throw new ApiException("الحجز غير موجود.", 404);
        Booking booking = Booking.fromJson(b);
        db.save(booking);
        return booking;
    }

    public String cancel(int id) throws ApiException {
        JSONObject body = new JSONObject();
        try {
            body.put("booking_id", id);
            body.put("action", "cancel");
        } catch (JSONException ignored) { }
        return api.post("booking.php", body).optString("message", "تم إلغاء الحجز.");
    }

    /** حجوزاتي من السيرفر، وتنحفظ في SQLite عشان تبين حتى بدون إنترنت */
    public List<Booking> history() throws ApiException {
        JSONArray arr = api.get("bookings.php").optJSONArray("bookings");
        List<Booking> list = new ArrayList<>();
        if (arr != null) for (int i = 0; i < arr.length(); i++) list.add(Booking.fromJson(arr.optJSONObject(i)));
        db.replaceAll(list);
        return list;
    }

    public List<Booking> cachedHistory() { return db.all(); }

    public Booking cachedBooking(int id) { return db.find(id); }
}
