package com.khotwat.hajj.data;

import android.content.Context;

import com.khotwat.hajj.BuildConfig;

import org.json.JSONException;
import org.json.JSONObject;

import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.SocketTimeoutException;
import java.net.URL;
import java.nio.charset.StandardCharsets;

/**
 * الاتصال بواجهة السيرفر (api/) — نفس السيرفر اللي يستخدمه الموقع وتطبيق الآيفون.
 * كل الدوال هنا تشتغل في الخلفية (مو على الـ UI thread).
 */
public class ApiClient {
    private static ApiClient instance;
    /** عنوان السيرفر. الافتراضي من build.gradle، والاختبارات تقدر تغيّره لسيرفر محلي */
    public static String baseUrl = BuildConfig.API_BASE;
    private final Session session;

    private ApiClient(Context context) { session = new Session(context); }

    public static synchronized ApiClient get(Context context) {
        if (instance == null) instance = new ApiClient(context.getApplicationContext());
        return instance;
    }

    public Session session() { return session; }

    public JSONObject get(String path) throws ApiException {
        return request("GET", path, null);
    }

    public JSONObject post(String path, JSONObject body) throws ApiException {
        return request("POST", path, body);
    }

    private JSONObject request(String method, String path, JSONObject body) throws ApiException {
        HttpURLConnection con = null;
        try {
            con = (HttpURLConnection) new URL(baseUrl + path).openConnection();
            con.setRequestMethod(method);
            con.setConnectTimeout(15000);
            con.setReadTimeout(20000);
            con.setRequestProperty("Accept", "application/json");
            con.setRequestProperty("X-Lang", "ar");
            String token = session.token();
            if (token != null) {
                con.setRequestProperty("Authorization", "Bearer " + token);
                // بعض الاستضافات (مثل AwardSpace) تشيل Authorization، فنرسل الرمز كمان هنا
                con.setRequestProperty("X-Auth-Token", token);
            }
            if (body != null) {
                con.setDoOutput(true);
                con.setRequestProperty("Content-Type", "application/json; charset=utf-8");
                try (OutputStream os = con.getOutputStream()) {
                    os.write(body.toString().getBytes(StandardCharsets.UTF_8));
                }
            }
            int status = con.getResponseCode();
            InputStream in = status >= 400 ? con.getErrorStream() : con.getInputStream();
            String text = in == null ? "" : readAll(in);
            JSONObject json;
            try {
                json = new JSONObject(text);
            } catch (JSONException e) {
                throw new ApiException("رد غير متوقع من السيرفر (" + status + ").", status);
            }
            if (status == 401) session.clear();
            if (!json.optBoolean("success", false)) {
                String msg = json.optString("message", "");
                throw new ApiException(msg.isEmpty() ? "حدث خطأ" : msg, status);
            }
            return json;
        } catch (SocketTimeoutException e) {
            throw new ApiException("السيرفر ما رد، تأكد من الاتصال بالإنترنت.", 0);
        } catch (IOException e) {
            throw new ApiException("تعذّر الاتصال بالسيرفر، تأكد من الإنترنت.", 0);
        } finally {
            if (con != null) con.disconnect();
        }
    }

    private static String readAll(InputStream in) throws IOException {
        ByteArrayOutputStream out = new ByteArrayOutputStream();
        byte[] buf = new byte[8192];
        int n;
        while ((n = in.read(buf)) != -1) out.write(buf, 0, n);
        in.close();
        return out.toString("UTF-8");
    }
}
