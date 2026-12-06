package com.khotwat.hajj.ui;

import android.content.Intent;
import android.os.Bundle;
import android.os.CountDownTimer;
import android.view.View;
import android.widget.Button;
import android.widget.TextView;

import androidx.appcompat.app.AppCompatActivity;

import com.google.android.material.dialog.MaterialAlertDialogBuilder;
import com.google.android.material.snackbar.Snackbar;
import com.khotwat.hajj.R;
import com.khotwat.hajj.data.ApiException;
import com.khotwat.hajj.data.Async;
import com.khotwat.hajj.data.Booking;
import com.khotwat.hajj.data.Repository;

/** "تذكرتي": تفاصيل حجز واحد. تنفتح بـ Intent فيه رقم الحجز */
public class TicketActivity extends AppCompatActivity {
    public static final String EXTRA_BOOKING_ID = "booking_id";

    private Repository repo;
    private int bookingId;
    private TextView zone, status, code, number, created, countdown;
    private Button cancelBtn, shareBtn;
    private CountDownTimer timer;
    private Booking current;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setContentView(R.layout.activity_ticket);
        setSupportActionBar(findViewById(R.id.toolbar));
        if (getSupportActionBar() != null) getSupportActionBar().setDisplayHomeAsUpEnabled(true);

        repo = new Repository(this);
        bookingId = getIntent().getIntExtra(EXTRA_BOOKING_ID, 0);
        zone = findViewById(R.id.ticketZone);
        status = findViewById(R.id.ticketStatus);
        code = findViewById(R.id.ticketCode);
        number = findViewById(R.id.ticketNumber);
        created = findViewById(R.id.ticketCreated);
        countdown = findViewById(R.id.ticketCountdown);
        cancelBtn = findViewById(R.id.cancelBtn);
        shareBtn = findViewById(R.id.shareBtn);

        cancelBtn.setOnClickListener(v -> confirmCancel());
        shareBtn.setOnClickListener(v -> share());

        Booking cached = repo.cachedBooking(bookingId);
        if (cached != null) show(cached);
        load();
    }

    @Override
    public boolean onSupportNavigateUp() {
        finish();
        return true;
    }

    @Override
    protected void onDestroy() {
        if (timer != null) timer.cancel();
        super.onDestroy();
    }

    private void load() {
        Async.run(() -> repo.booking(bookingId), new Async.Callback<Booking>() {
            @Override public void onSuccess(Booking b) { show(b); }

            @Override public void onError(ApiException e) {
                Snackbar.make(code, e.isNetwork() ? getString(R.string.offline_cached) : e.getMessage(),
                        Snackbar.LENGTH_LONG).show();
            }
        });
    }

    private void show(Booking b) {
        current = b;
        zone.setText(b.zoneName);
        status.setText(b.statusLabel);
        code.setText(b.pilgrimCode.isEmpty() ? "—" : b.pilgrimCode);
        number.setText(getString(R.string.booking_number, b.id));
        created.setText(getString(R.string.created_at, b.createdAt));
        cancelBtn.setVisibility(b.canCancel() ? View.VISIBLE : View.GONE);

        if (timer != null) timer.cancel();
        if ("pending_pickup".equals(b.status) && b.pickupSecondsLeft > 0) {
            countdown.setVisibility(View.VISIBLE);
            timer = new CountDownTimer(b.pickupSecondsLeft * 1000L, 1000) {
                @Override public void onTick(long ms) {
                    countdown.setText(getString(R.string.pickup_left, Booking.formatCountdown((int) (ms / 1000))));
                }

                @Override public void onFinish() { load(); }
            }.start();
        } else {
            countdown.setVisibility(View.GONE);
        }
    }

    private void confirmCancel() {
        new MaterialAlertDialogBuilder(this)
                .setMessage(R.string.cancel_confirm)
                .setPositiveButton(R.string.cancel_booking, (d, w) -> cancel())
                .setNegativeButton(R.string.back, null)
                .show();
    }

    private void cancel() {
        cancelBtn.setEnabled(false);
        Async.run(() -> repo.cancel(bookingId), new Async.Callback<String>() {
            @Override public void onSuccess(String msg) {
                cancelBtn.setEnabled(true);
                Snackbar.make(code, msg, Snackbar.LENGTH_LONG).show();
                load();
            }

            @Override public void onError(ApiException e) {
                cancelBtn.setEnabled(true);
                Snackbar.make(code, e.getMessage(), Snackbar.LENGTH_LONG).show();
            }
        });
    }

    /** Intent ضمني (implicit) لمشاركة رقم التذكرة مع أي تطبيق */
    private void share() {
        if (current == null) return;
        Intent send = new Intent(Intent.ACTION_SEND);
        send.setType("text/plain");
        send.putExtra(Intent.EXTRA_TEXT, getString(R.string.share_text, current.id, current.zoneName, current.pilgrimCode));
        startActivity(Intent.createChooser(send, getString(R.string.share)));
    }
}
