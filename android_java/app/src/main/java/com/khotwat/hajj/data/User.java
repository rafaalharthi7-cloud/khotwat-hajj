package com.khotwat.hajj.data;

import org.json.JSONObject;

/** بيانات الحاج */
public class User {
    public int id;
    public String fullName = "", email = "", phone = "", nationality = "", gender = "", roleLabel = "";

    public static User fromJson(JSONObject j) {
        User u = new User();
        if (j == null) return u;
        u.id = j.optInt("user_id");
        u.fullName = Json.str(j, "full_name");
        u.email = Json.str(j, "email");
        u.phone = Json.str(j, "full_phone");
        u.nationality = Json.str(j, "nationality");
        u.gender = Json.str(j, "gender");
        u.roleLabel = Json.str(j, "role_label");
        return u;
    }
}
