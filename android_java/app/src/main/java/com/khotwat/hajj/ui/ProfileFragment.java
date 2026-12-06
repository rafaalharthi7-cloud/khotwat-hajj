package com.khotwat.hajj.ui;

import android.content.Intent;
import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;

import androidx.annotation.NonNull;
import androidx.annotation.Nullable;
import androidx.fragment.app.Fragment;

import com.google.android.material.dialog.MaterialAlertDialogBuilder;
import com.khotwat.hajj.R;
import com.khotwat.hajj.data.ApiException;
import com.khotwat.hajj.data.Async;
import com.khotwat.hajj.data.Repository;
import com.khotwat.hajj.data.User;

/** تبويب "حسابي": بيانات الحاج وزر تسجيل الخروج */
public class ProfileFragment extends Fragment {
    private Repository repo;

    @Nullable @Override
    public View onCreateView(@NonNull LayoutInflater inflater, @Nullable ViewGroup container, @Nullable Bundle state) {
        return inflater.inflate(R.layout.fragment_profile, container, false);
    }

    @Override
    public void onViewCreated(@NonNull View v, @Nullable Bundle state) {
        repo = new Repository(requireContext());
        TextView name = v.findViewById(R.id.name), email = v.findViewById(R.id.email),
                phone = v.findViewById(R.id.phone), nationality = v.findViewById(R.id.nationality);
        name.setText(repo.session().name());

        Async.run(repo::me, new Async.Callback<User>() {
            @Override public void onSuccess(User u) {
                if (!isAdded()) return;
                name.setText(u.fullName);
                email.setText(u.email);
                phone.setText(u.phone);
                nationality.setText(u.nationality);
            }

            @Override public void onError(ApiException e) {
                if (!isAdded()) return;
                email.setText(e.getMessage());
            }
        });

        v.findViewById(R.id.logoutBtn).setOnClickListener(b -> new MaterialAlertDialogBuilder(requireContext())
                .setMessage(R.string.logout_confirm)
                .setPositiveButton(R.string.logout, (d, w) -> logout())
                .setNegativeButton(R.string.cancel, null)
                .show());
    }

    private void logout() {
        Async.run(() -> { repo.logout(); return true; }, new Async.Callback<Boolean>() {
            @Override public void onSuccess(Boolean ok) { goLogin(); }
            @Override public void onError(ApiException e) { goLogin(); }
        });
    }

    private void goLogin() {
        if (!isAdded()) return;
        Intent i = new Intent(requireContext(), LoginActivity.class);
        i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_CLEAR_TASK);
        startActivity(i);
    }
}
