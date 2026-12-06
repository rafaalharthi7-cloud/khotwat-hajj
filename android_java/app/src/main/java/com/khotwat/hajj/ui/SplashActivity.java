package com.khotwat.hajj.ui;

import android.content.Intent;
import android.os.Bundle;

import androidx.appcompat.app.AppCompatActivity;

import com.khotwat.hajj.R;
import com.khotwat.hajj.data.ApiException;
import com.khotwat.hajj.data.Async;
import com.khotwat.hajj.data.Repository;
import com.khotwat.hajj.data.User;

/** أول شاشة: لو المستخدم مسجّل دخول من قبل يروح للرئيسية مباشرة، وإلا لشاشة الدخول */
public class SplashActivity extends AppCompatActivity {

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setContentView(R.layout.activity_splash);
        Repository repo = new Repository(this);
        if (!repo.session().isLoggedIn()) { open(LoginActivity.class); return; }

        Async.run(repo::me, new Async.Callback<User>() {
            @Override public void onSuccess(User u) { open(MainActivity.class); }

            @Override public void onError(ApiException e) {
                // بدون إنترنت أو السيرفر واقف: نخليه داخل ونعرض البيانات المحفوظة (ما نطلّعه من حسابه)
                open(e.isUnauthorized() ? LoginActivity.class : MainActivity.class);
            }
        });
    }

    private void open(Class<?> screen) {
        startActivity(new Intent(this, screen));
        finish();
    }
}
