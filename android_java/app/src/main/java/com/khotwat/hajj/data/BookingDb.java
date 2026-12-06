package com.khotwat.hajj.data;

import android.content.ContentValues;
import android.content.Context;
import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import android.database.sqlite.SQLiteOpenHelper;

import java.util.ArrayList;
import java.util.List;

/** قاعدة بيانات SQLite محلية: نحفظ فيها الحجوزات عشان تبين حتى لو ما فيه إنترنت */
public class BookingDb extends SQLiteOpenHelper {
    private static final String DB_NAME = "khotwat.db";
    private static final int DB_VERSION = 1;
    private static final String T = "bookings";

    public BookingDb(Context context) { super(context, DB_NAME, null, DB_VERSION); }

    @Override
    public void onCreate(SQLiteDatabase db) {
        db.execSQL("CREATE TABLE " + T + " ("
                + "booking_id INTEGER PRIMARY KEY, zone_id INTEGER, cart_id INTEGER, zone_name TEXT, status TEXT, "
                + "status_label TEXT, created_at TEXT, pickup_deadline TEXT, due_at TEXT, ended_at TEXT, "
                + "pilgrim_code TEXT, dropoff_label TEXT)");
    }

    @Override
    public void onUpgrade(SQLiteDatabase db, int oldV, int newV) {
        db.execSQL("DROP TABLE IF EXISTS " + T);
        onCreate(db);
    }

    public void save(Booking b) {
        ContentValues v = new ContentValues();
        v.put("booking_id", b.id);
        v.put("zone_id", b.zoneId);
        v.put("cart_id", b.cartId);
        v.put("zone_name", b.zoneName);
        v.put("status", b.status);
        v.put("status_label", b.statusLabel);
        v.put("created_at", b.createdAt);
        v.put("pickup_deadline", b.pickupDeadline);
        v.put("due_at", b.dueAt);
        v.put("ended_at", b.endedAt);
        v.put("pilgrim_code", b.pilgrimCode);
        v.put("dropoff_label", b.dropoffLabel);
        getWritableDatabase().insertWithOnConflict(T, null, v, SQLiteDatabase.CONFLICT_REPLACE);
    }

    public void replaceAll(List<Booking> list) {
        SQLiteDatabase db = getWritableDatabase();
        db.beginTransaction();
        try {
            db.delete(T, null, null);
            for (Booking b : list) save(b);
            db.setTransactionSuccessful();
        } finally {
            db.endTransaction();
        }
    }

    public List<Booking> all() {
        List<Booking> list = new ArrayList<>();
        try (Cursor c = getReadableDatabase().query(T, null, null, null, null, null, "booking_id DESC")) {
            while (c.moveToNext()) list.add(read(c));
        }
        return list;
    }

    public Booking find(int id) {
        try (Cursor c = getReadableDatabase().query(T, null, "booking_id=?", new String[]{String.valueOf(id)}, null, null, null)) {
            return c.moveToFirst() ? read(c) : null;
        }
    }

    public void clear() { getWritableDatabase().delete(T, null, null); }

    private static Booking read(Cursor c) {
        Booking b = new Booking();
        b.id = c.getInt(c.getColumnIndexOrThrow("booking_id"));
        b.zoneId = c.getInt(c.getColumnIndexOrThrow("zone_id"));
        b.cartId = c.getInt(c.getColumnIndexOrThrow("cart_id"));
        b.zoneName = c.getString(c.getColumnIndexOrThrow("zone_name"));
        b.status = c.getString(c.getColumnIndexOrThrow("status"));
        b.statusLabel = c.getString(c.getColumnIndexOrThrow("status_label"));
        b.createdAt = c.getString(c.getColumnIndexOrThrow("created_at"));
        b.pickupDeadline = c.getString(c.getColumnIndexOrThrow("pickup_deadline"));
        b.dueAt = c.getString(c.getColumnIndexOrThrow("due_at"));
        b.endedAt = c.getString(c.getColumnIndexOrThrow("ended_at"));
        b.pilgrimCode = c.getString(c.getColumnIndexOrThrow("pilgrim_code"));
        b.dropoffLabel = c.getString(c.getColumnIndexOrThrow("dropoff_label"));
        return b;
    }
}
