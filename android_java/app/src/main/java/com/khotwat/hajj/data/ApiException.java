package com.khotwat.hajj.data;

/** خطأ من السيرفر أو من الاتصال، رسالته جاهزة تنعرض للمستخدم */
public class ApiException extends Exception {
    public final int status;

    public ApiException(String message, int status) {
        super(message);
        this.status = status;
    }

    /** الجلسة انتهت ولازم يسجل دخول من جديد */
    public boolean isUnauthorized() { return status == 401; }

    /** ما وصلنا للسيرفر أصلاً (ما فيه إنترنت) */
    public boolean isNetwork() { return status == 0; }
}
