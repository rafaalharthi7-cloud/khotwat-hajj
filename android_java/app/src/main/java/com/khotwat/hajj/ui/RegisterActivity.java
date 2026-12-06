package com.khotwat.hajj.ui;

import android.content.Intent;
import android.os.Bundle;
import android.view.View;
import android.widget.ArrayAdapter;
import android.widget.AutoCompleteTextView;
import android.widget.Button;
import android.widget.ProgressBar;
import android.widget.RadioGroup;

import androidx.appcompat.app.AppCompatActivity;

import com.google.android.material.snackbar.Snackbar;
import com.google.android.material.textfield.TextInputLayout;
import com.khotwat.hajj.R;
import com.khotwat.hajj.data.ApiException;
import com.khotwat.hajj.data.Async;
import com.khotwat.hajj.data.Repository;
import com.khotwat.hajj.data.User;
import com.khotwat.hajj.data.Validator;

/** إنشاء حساب حاج جديد */
public class RegisterActivity extends AppCompatActivity {
    private TextInputLayout nameBox, emailBox, phoneBox, passwordBox, nationalityBox;
    private AutoCompleteTextView nationality;
    private RadioGroup gender;
    private Button registerBtn;
    private ProgressBar progress;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setContentView(R.layout.activity_register);
        setSupportActionBar(findViewById(R.id.toolbar));
        if (getSupportActionBar() != null) getSupportActionBar().setDisplayHomeAsUpEnabled(true);

        nameBox = findViewById(R.id.nameBox);
        emailBox = findViewById(R.id.emailBox);
        phoneBox = findViewById(R.id.phoneBox);
        passwordBox = findViewById(R.id.passwordBox);
        nationalityBox = findViewById(R.id.nationalityBox);
        nationality = findViewById(R.id.nationality);
        gender = findViewById(R.id.gender);
        registerBtn = findViewById(R.id.registerBtn);
        progress = findViewById(R.id.progress);

        nationality.setAdapter(new ArrayAdapter<>(this, android.R.layout.simple_list_item_1,
                getResources().getStringArray(R.array.nationalities)));
        registerBtn.setOnClickListener(v -> register());
    }

    @Override
    public boolean onSupportNavigateUp() {
        finish();
        return true;
    }

    private void register() {
        String name = Ui.text(nameBox), email = Ui.text(emailBox), phone = Ui.text(phoneBox),
                pass = Ui.text(passwordBox), nat = nationality.getText().toString();
        nameBox.setError(Validator.name(name));
        emailBox.setError(Validator.email(email));
        phoneBox.setError(Validator.phone(phone));
        passwordBox.setError(Validator.password(pass));
        nationalityBox.setError(nat.isEmpty() ? getString(R.string.err_nationality) : null);
        if (nameBox.getError() != null || emailBox.getError() != null || phoneBox.getError() != null
                || passwordBox.getError() != null || nationalityBox.getError() != null) return;
        String g = gender.getCheckedRadioButtonId() == R.id.female ? "female" : "male";

        registerBtn.setEnabled(false);
        progress.setVisibility(View.VISIBLE);
        Repository repo = new Repository(this);
        Async.run(() -> repo.register(name, email, phone, pass, nat, g), new Async.Callback<User>() {
            @Override public void onSuccess(User u) {
                Intent i = new Intent(RegisterActivity.this, MainActivity.class);
                i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_CLEAR_TASK);
                startActivity(i);
            }

            @Override public void onError(ApiException e) {
                registerBtn.setEnabled(true);
                progress.setVisibility(View.GONE);
                Snackbar.make(registerBtn, e.getMessage(), Snackbar.LENGTH_LONG).show();
            }
        });
    }
}
