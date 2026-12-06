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
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import androidx.swiperefreshlayout.widget.SwipeRefreshLayout;

import com.google.android.material.dialog.MaterialAlertDialogBuilder;
import com.google.android.material.snackbar.Snackbar;
import com.khotwat.hajj.R;
import com.khotwat.hajj.data.ApiException;
import com.khotwat.hajj.data.Async;
import com.khotwat.hajj.data.Booking;
import com.khotwat.hajj.data.Repository;
import com.khotwat.hajj.data.Zone;

import java.util.List;

/** تبويب "احجز": يعرض الأبواب والعربات المتاحة، والحاج يختار ويحجز */
public class BookFragment extends Fragment {
    private Repository repo;
    private ZoneAdapter adapter;
    private SwipeRefreshLayout refresh;
    private TextView empty;

    @Nullable @Override
    public View onCreateView(@NonNull LayoutInflater inflater, @Nullable ViewGroup container, @Nullable Bundle state) {
        return inflater.inflate(R.layout.fragment_list, container, false);
    }

    @Override
    public void onViewCreated(@NonNull View v, @Nullable Bundle state) {
        repo = new Repository(requireContext());
        refresh = v.findViewById(R.id.refresh);
        empty = v.findViewById(R.id.empty);
        ((TextView) v.findViewById(R.id.header)).setText(R.string.book_header);

        RecyclerView list = v.findViewById(R.id.list);
        list.setLayoutManager(new LinearLayoutManager(requireContext()));
        adapter = new ZoneAdapter(this::confirm);
        list.setAdapter(adapter);

        refresh.setOnRefreshListener(this::load);
        load();
    }

    private void load() {
        refresh.setRefreshing(true);
        Async.run(repo::zones, new Async.Callback<List<Zone>>() {
            @Override public void onSuccess(List<Zone> zones) {
                if (!isAdded()) return;
                refresh.setRefreshing(false);
                adapter.submit(zones);
                empty.setVisibility(zones.isEmpty() ? View.VISIBLE : View.GONE);
                empty.setText(R.string.no_zones);
            }

            @Override public void onError(ApiException e) {
                if (!isAdded()) return;
                refresh.setRefreshing(false);
                empty.setVisibility(View.VISIBLE);
                empty.setText(e.getMessage());
            }
        });
    }

    private void confirm(Zone z) {
        new MaterialAlertDialogBuilder(requireContext())
                .setTitle(R.string.confirm_title)
                .setMessage(getString(R.string.confirm_msg, z.name))
                .setPositiveButton(R.string.confirm_yes, (d, w) -> book(z))
                .setNegativeButton(R.string.cancel, null)
                .show();
    }

    private void book(Zone z) {
        refresh.setRefreshing(true);
        Async.run(() -> repo.createBooking(z.id), new Async.Callback<Booking>() {
            @Override public void onSuccess(Booking b) {
                if (!isAdded()) return;
                refresh.setRefreshing(false);
                // Intent صريح يفتح شاشة التذكرة ونمرر له رقم الحجز
                Intent i = new Intent(requireContext(), TicketActivity.class);
                i.putExtra(TicketActivity.EXTRA_BOOKING_ID, b.id);
                startActivity(i);
                load();
            }

            @Override public void onError(ApiException e) {
                if (!isAdded()) return;
                refresh.setRefreshing(false);
                Snackbar.make(requireView(), e.getMessage(), Snackbar.LENGTH_LONG).show();
            }
        });
    }
}
