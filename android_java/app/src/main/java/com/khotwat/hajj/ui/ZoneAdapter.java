package com.khotwat.hajj.ui;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.TextView;

import androidx.annotation.NonNull;
import androidx.recyclerview.widget.RecyclerView;

import com.khotwat.hajj.R;
import com.khotwat.hajj.data.Zone;

import java.util.ArrayList;
import java.util.List;

/** RecyclerView adapter لقائمة المناطق (الأبواب) */
public class ZoneAdapter extends RecyclerView.Adapter<ZoneAdapter.Holder> {
    public interface OnBook { void book(Zone zone); }

    private final List<Zone> items = new ArrayList<>();
    private final OnBook onBook;

    public ZoneAdapter(OnBook onBook) { this.onBook = onBook; }

    public void submit(List<Zone> zones) {
        items.clear();
        items.addAll(zones);
        notifyDataSetChanged();
    }

    @NonNull @Override
    public Holder onCreateViewHolder(@NonNull ViewGroup parent, int viewType) {
        return new Holder(LayoutInflater.from(parent.getContext()).inflate(R.layout.item_zone, parent, false));
    }

    @Override
    public void onBindViewHolder(@NonNull Holder h, int position) {
        Zone z = items.get(position);
        h.name.setText(z.name);
        h.carts.setText(h.itemView.getContext().getString(R.string.carts_available, z.cartsAvailable, z.cartsTotal));
        h.reason.setVisibility(z.bookable ? View.GONE : View.VISIBLE);
        h.reason.setText(z.blockReason.isEmpty() ? h.itemView.getContext().getString(R.string.zone_unavailable) : z.blockReason);
        h.bookBtn.setEnabled(z.bookable);
        h.bookBtn.setOnClickListener(v -> onBook.book(z));
    }

    @Override public int getItemCount() { return items.size(); }

    static class Holder extends RecyclerView.ViewHolder {
        final TextView name, carts, reason;
        final Button bookBtn;

        Holder(View v) {
            super(v);
            name = v.findViewById(R.id.zoneName);
            carts = v.findViewById(R.id.zoneCarts);
            reason = v.findViewById(R.id.zoneReason);
            bookBtn = v.findViewById(R.id.bookBtn);
        }
    }
}
