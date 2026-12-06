package com.khotwat.hajj.data;

import java.util.regex.Pattern;

/** التحقق من المدخلات قبل الإرسال للسيرفر. يرجّع null لو كل شي صح، أو رسالة الخطأ */
public final class Validator {
    private static final Pattern EMAIL = Pattern.compile("^[^@\\s]+@[^@\\s]+\\.[^@\\s]+$");

    private Validator() { }

    public static String email(String s) {
        if (s == null || s.trim().isEmpty()) return "اكتب البريد الإلكتروني.";
        return EMAIL.matcher(s.trim()).matches() ? null : "البريد الإلكتروني غير صحيح.";
    }

    public static String password(String s) {
        if (s == null || s.isEmpty()) return "اكتب كلمة المرور.";
        return s.length() >= 8 ? null : "كلمة المرور لازم تكون 8 أحرف على الأقل.";
    }

    public static String name(String s) {
        return s != null && s.trim().length() >= 3 ? null : "اكتب الاسم الكامل.";
    }

    public static String phone(String s) {
        String digits = s == null ? "" : s.replaceAll("[^0-9]", "");
        return digits.length() >= 7 && digits.length() <= 15 ? null : "رقم الجوال غير صحيح.";
    }
}
