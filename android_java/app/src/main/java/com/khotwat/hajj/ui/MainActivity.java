package com.khotwat.hajj.ui;

import android.os.Bundle;

import androidx.appcompat.app.AppCompatActivity;
import androidx.fragment.app.Fragment;

import com.google.android.material.bottomnavigation.BottomNavigationView;
import com.khotwat.hajj.R;

/** الشاشة الرئيسية: شريط سفلي يبدّل بين ثلاث Fragments (احجز، حجوزاتي، حسابي) */
public class MainActivity extends AppCompatActivity {
    private BottomNavigationView nav;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setContentView(R.layout.activity_main);
        setSupportActionBar(findViewById(R.id.toolbar));
        nav = findViewById(R.id.bottomNav);
        nav.setOnItemSelectedListener(item -> {
            show(item.getItemId());
            return true;
        });
        if (savedInstanceState == null) nav.setSelectedItemId(R.id.tab_book);
    }

    /** يستخدمها BookFragment بعد الحجز عشان ينقل المستخدم لحجوزاتي */
    public void openBookingsTab() { nav.setSelectedItemId(R.id.tab_bookings); }

    private void show(int id) {
        Fragment f;
        int title;
        if (id == R.id.tab_bookings) { f = new BookingsFragment(); title = R.string.tab_bookings; }
        else if (id == R.id.tab_profile) { f = new ProfileFragment(); title = R.string.tab_profile; }
        else { f = new BookFragment(); title = R.string.tab_book; }
        setTitle(title);
        getSupportFragmentManager().beginTransaction().replace(R.id.container, f).commit();
    }
}
