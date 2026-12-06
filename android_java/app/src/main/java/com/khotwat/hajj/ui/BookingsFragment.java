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

import com.google.android.material.snackbar.Snackbar;
import com.khotwat.hajj.R;
import com.khotwat.hajj.data.ApiException;
import com.khotwat.hajj.data.Async;
import com.khotwat.hajj.data.Booking;
import com.khotwat.hajj.data.Repository;

import java.util.List;

/** تبويب "حجوزاتي": يعرض الحجوزات من السيرفر، ولو ما فيه إنترنت يعرض المحفوظ في SQLite */
public class BookingsFragment extends Fragment {
    private Repository repo;
    private BookingAdapter adapter;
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
        ((TextView) v.findViewById(R.id.header)).setText(R.string.bookings_header);

        RecyclerView list = v.findViewById(R.id.list);
        list.setLayoutManager(new LinearLayoutManager(requireContext()));
        adapter = new BookingAdapter(b -> {
            Intent i = new Intent(requireContext(), TicketActivity.class);
            i.putExtra(TicketActivity.EXTRA_BOOKING_ID, b.id);
            startActivity(i);
        });
        list.setAdapter(adapter);
        refresh.setOnRefreshListener(this::load);
    }

    @Override
    public void onResume() {
        super.onResume();
        show(repo.cachedHistory()); // نعرض المحفوظ فورًا، وبعدها نحدّث من السيرفر
        load();
    }

    private void load() {
        refresh.setRefreshing(true);
        Async.run(repo::history, new Async.Callback<List<Booking>>() {
            @Override public void onSuccess(List<Booking> list) {
                if (!isAdded()) return;
                refresh.setRefreshing(false);
                show(list);
            }

            @Override public void onError(ApiException e) {
                if (!isAdded()) return;
                refresh.setRefreshing(false);
                Snackbar.make(requireView(), e.isNetwork() ? getString(R.string.offline_cached) : e.getMessage(),
                        Snackbar.LENGTH_LONG).show();
            }
        });
    }

    private void show(List<Booking> list) {
        adapter.submit(list);
        empty.setVisibility(list.isEmpty() ? View.VISIBLE : View.GONE);
        empty.setText(R.string.no_bookings);
    }
}
