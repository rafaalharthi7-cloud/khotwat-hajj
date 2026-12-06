package com.khotwat.hajj.ui;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;

import androidx.annotation.NonNull;
import androidx.core.content.ContextCompat;
import androidx.recyclerview.widget.RecyclerView;

import com.khotwat.hajj.R;
import com.khotwat.hajj.data.Booking;

import java.util.ArrayList;
import java.util.List;

/** RecyclerView adapter لقائمة حجوزاتي */
public class BookingAdapter extends RecyclerView.Adapter<BookingAdapter.Holder> {
    public interface OnOpen { void open(Booking b); }

    private final List<Booking> items = new ArrayList<>();
    private final OnOpen onOpen;

    public BookingAdapter(OnOpen onOpen) { this.onOpen = onOpen; }

    public void submit(List<Booking> list) {
        items.clear();
        items.addAll(list);
        notifyDataSetChanged();
    }

    @NonNull @Override
    public Holder onCreateViewHolder(@NonNull ViewGroup parent, int viewType) {
        return new Holder(LayoutInflater.from(parent.getContext()).inflate(R.layout.item_booking, parent, false));
    }

    @Override
    public void onBindViewHolder(@NonNull Holder h, int position) {
        Booking b = items.get(position);
        h.zone.setText(b.zoneName);
        h.date.setText(b.createdAt);
        h.number.setText(h.itemView.getContext().getString(R.string.booking_number, b.id));
        h.status.setText(b.statusLabel);
        h.status.setBackgroundResource(b.isOpen() ? R.drawable.chip_open : R.drawable.chip_closed);
        h.status.setTextColor(ContextCompat.getColor(h.itemView.getContext(), b.isOpen() ? R.color.white : R.color.text));
        h.itemView.setOnClickListener(v -> onOpen.open(b));
    }

    @Override public int getItemCount() { return items.size(); }

    static class Holder extends RecyclerView.ViewHolder {
        final TextView zone, date, number, status;

        Holder(View v) {
            super(v);
            zone = v.findViewById(R.id.bookingZone);
            date = v.findViewById(R.id.bookingDate);
            number = v.findViewById(R.id.bookingNumber);
            status = v.findViewById(R.id.bookingStatus);
        }
    }
}
