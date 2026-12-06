package com.khotwat.hajj.data;

import org.json.JSONObject;

/** مساعد صغير: يرجّع نص فاضي بدل "null" لو القيمة مو موجودة */
public final class Json {
    private Json() { }

    public static String str(JSONObject j, String key) {
        if (j == null || j.isNull(key)) return "";
        return j.optString(key, "");
    }
}
