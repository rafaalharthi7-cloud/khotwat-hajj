package com.khotwat.hajj.data;

import android.content.Context;
import android.content.SharedPreferences;

/** يحفظ رمز الدخول (token) في SharedPreferences عشان التطبيق يتذكر المستخدم بعد ما يتسكّر */
public class Session {
    private static final String PREFS = "khotwat_session";
    private static final String KEY_TOKEN = "token";
    private static final String KEY_NAME = "name";

    private final SharedPreferences prefs;

    public Session(Context context) {
        prefs = context.getApplicationContext().getSharedPreferences(PREFS, Context.MODE_PRIVATE);
    }

    public String token() { return prefs.getString(KEY_TOKEN, null); }

    public String name() { return prefs.getString(KEY_NAME, ""); }

    public boolean isLoggedIn() { return token() != null; }

    public void save(String token, String name) {
        prefs.edit().putString(KEY_TOKEN, token).putString(KEY_NAME, name).apply();
    }

    public void clear() { prefs.edit().clear().apply(); }
}
