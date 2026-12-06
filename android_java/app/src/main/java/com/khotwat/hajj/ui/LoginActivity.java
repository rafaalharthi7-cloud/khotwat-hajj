package com.khotwat.hajj.ui;

import android.content.Intent;
import android.os.Bundle;
import android.view.View;
import android.widget.Button;
import android.widget.ProgressBar;

import androidx.appcompat.app.AppCompatActivity;

import com.google.android.material.snackbar.Snackbar;
import com.google.android.material.textfield.TextInputLayout;
import com.khotwat.hajj.R;
import com.khotwat.hajj.data.ApiException;
import com.khotwat.hajj.data.Async;
import com.khotwat.hajj.data.Repository;
import com.khotwat.hajj.data.User;
import com.khotwat.hajj.data.Validator;

public class LoginActivity extends AppCompatActivity {
    private TextInputLayout emailBox, passwordBox;
    private Button loginBtn;
    private ProgressBar progress;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setContentView(R.layout.activity_login);
        emailBox = findViewById(R.id.emailBox);
        passwordBox = findViewById(R.id.passwordBox);
        loginBtn = findViewById(R.id.loginBtn);
        progress = findViewById(R.id.progress);

        loginBtn.setOnClickListener(v -> login());
        findViewById(R.id.registerLink).setOnClickListener(v ->
                startActivity(new Intent(this, RegisterActivity.class)));
    }

    private void login() {
        String email = Ui.text(emailBox), pass = Ui.text(passwordBox);
        emailBox.setError(Validator.email(email));
        passwordBox.setError(Validator.password(pass));
        if (emailBox.getError() != null || passwordBox.getError() != null) return;

        setLoading(true);
        Repository repo = new Repository(this);
        Async.run(() -> repo.login(email, pass), new Async.Callback<User>() {
            @Override public void onSuccess(User u) {
                Intent i = new Intent(LoginActivity.this, MainActivity.class);
                i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_CLEAR_TASK);
                startActivity(i);
            }

            @Override public void onError(ApiException e) {
                setLoading(false);
                Snackbar.make(loginBtn, e.getMessage(), Snackbar.LENGTH_LONG).show();
            }
        });
    }

    private void setLoading(boolean on) {
        loginBtn.setEnabled(!on);
        progress.setVisibility(on ? View.VISIBLE : View.GONE);
    }
}
