package com.khotwat.hajj.data;

import android.os.Handler;
import android.os.Looper;

import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/** يشغّل طلبات الشبكة في الخلفية ويرجّع النتيجة على الـ UI thread */
public final class Async {
    private static final ExecutorService POOL = Executors.newFixedThreadPool(3);
    private static final Handler MAIN = new Handler(Looper.getMainLooper());

    private Async() { }

    public interface Task<T> { T run() throws ApiException; }

    public interface Callback<T> {
        void onSuccess(T result);
        void onError(ApiException error);
    }

    public static <T> void run(Task<T> task, Callback<T> cb) {
        POOL.execute(() -> {
            try {
                T r = task.run();
                MAIN.post(() -> cb.onSuccess(r));
            } catch (ApiException e) {
                MAIN.post(() -> cb.onError(e));
            }
        });
    }
}
