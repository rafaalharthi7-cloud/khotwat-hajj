package com.khotwat.hajj.ui;

import com.google.android.material.textfield.TextInputLayout;

final class Ui {
    private Ui() { }

    static String text(TextInputLayout box) {
        return box.getEditText() == null ? "" : box.getEditText().getText().toString().trim();
    }
}
