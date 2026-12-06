package com.khotwat.hajj;

import static org.junit.Assert.assertTrue;
import static org.robolectric.Shadows.shadowOf;

import android.app.Activity;
import android.content.Intent;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.os.Looper;
import android.view.View;
import android.widget.EditText;
import android.widget.TextView;

import androidx.recyclerview.widget.RecyclerView;

import com.google.android.material.bottomnavigation.BottomNavigationView;
import com.google.android.material.textfield.TextInputLayout;
import com.khotwat.hajj.data.ApiClient;
import com.khotwat.hajj.data.Repository;
import com.khotwat.hajj.ui.LoginActivity;
import com.khotwat.hajj.ui.MainActivity;
import com.khotwat.hajj.ui.RegisterActivity;
import com.khotwat.hajj.ui.TicketActivity;

import org.junit.Assume;
import org.junit.Test;
import org.junit.runner.RunWith;
import org.robolectric.Robolectric;
import org.robolectric.RobolectricTestRunner;
import org.robolectric.RuntimeEnvironment;
import org.robolectric.annotation.Config;
import org.robolectric.annotation.GraphicsMode;

import java.io.File;
import java.io.FileOutputStream;
import java.util.function.BooleanSupplier;

/**
 * اختبار تكامل للتطبيق كامل ضد سيرفر محلي (php -S) فيه حساب تجربة.
 * يشتغل بس لو مرّرنا -Dkh.server=http://127.0.0.1:8099/api/ ، ويحفظ صور الشاشات في app/build/screens
 */
@RunWith(RobolectricTestRunner.class)
@Config(sdk = 34, qualifiers = "ar-w400dp-h860dp-xhdpi")
@GraphicsMode(GraphicsMode.Mode.NATIVE)
public class AppFlowTest {

    @Test
    public void fullPilgrimFlow() throws Exception {
        String server = System.getProperty("kh.server");
        Assume.assumeTrue("يحتاج سيرفر محلي", server != null && !server.isEmpty());
        ApiClient.baseUrl = server;

        // 1) تسجيل الدخول
        LoginActivity login = Robolectric.buildActivity(LoginActivity.class).setup().get();
        shot(login, "01_login");
        type(login, R.id.emailBox, System.getProperty("kh.email", "javatest@example.com"));
        type(login, R.id.passwordBox, System.getProperty("kh.pass", "Test@12345"));
        login.findViewById(R.id.loginBtn).performClick();
        Repository repo = new Repository(RuntimeEnvironment.getApplication());
        Intent[] started = new Intent[1];
        waitFor(() -> (started[0] = shadowOf(login).getNextStartedActivity()) != null);
        Intent next = started[0];
        assertTrue(repo.session().isLoggedIn());
        assertTrue(next.getComponent().getClassName().endsWith("MainActivity"));

        // 2) احجز: قائمة الأبواب
        MainActivity main = Robolectric.buildActivity(MainActivity.class).setup().get();
        RecyclerView list = main.findViewById(R.id.list);
        waitFor(() -> list.getAdapter() != null && list.getAdapter().getItemCount() > 0);
        shot(main, "02_book");

        // 3) حجوزاتي
        ((BottomNavigationView) main.findViewById(R.id.bottomNav)).setSelectedItemId(R.id.tab_bookings);
        idle();
        RecyclerView bookings = main.findViewById(R.id.list);
        waitFor(() -> bookings.getAdapter() != null && bookings.getAdapter().getItemCount() > 0);
        shot(main, "03_bookings");
        int firstId = repo.cachedHistory().get(0).id;

        // 4) تذكرتي
        Intent i = new Intent(RuntimeEnvironment.getApplication(), TicketActivity.class);
        i.putExtra(TicketActivity.EXTRA_BOOKING_ID, firstId);
        TicketActivity ticket = Robolectric.buildActivity(TicketActivity.class, i).setup().get();
        TextView code = ticket.findViewById(R.id.ticketCode);
        waitFor(() -> code.getText().length() > 2);
        shot(ticket, "04_ticket");

        // 5) حسابي
        ((BottomNavigationView) main.findViewById(R.id.bottomNav)).setSelectedItemId(R.id.tab_profile);
        idle();
        waitFor(() -> {
            TextView email = main.findViewById(R.id.email);
            return email != null && email.getText().length() > 0;
        });
        shot(main, "05_profile");

        // 6) شاشة التسجيل
        shot(Robolectric.buildActivity(RegisterActivity.class).setup().get(), "06_register");
    }

    private static void type(Activity a, int boxId, String text) {
        EditText e = ((TextInputLayout) a.findViewById(boxId)).getEditText();
        e.setText(text);
    }

    private static void idle() { shadowOf(Looper.getMainLooper()).idle(); }

    private static void waitFor(BooleanSupplier cond) throws InterruptedException {
        long end = System.currentTimeMillis() + 15000;
        while (System.currentTimeMillis() < end) {
            idle();
            if (cond.getAsBoolean()) return;
            Thread.sleep(100);
        }
        throw new AssertionError("انتهى وقت الانتظار");
    }

    private static void shot(Activity a, String name) throws Exception {
        idle();
        View root = a.getWindow().getDecorView();
        int w = 800, h = 1720; // 400x860dp × xhdpi
        root.measure(View.MeasureSpec.makeMeasureSpec(w, View.MeasureSpec.EXACTLY),
                View.MeasureSpec.makeMeasureSpec(h, View.MeasureSpec.EXACTLY));
        root.layout(0, 0, w, h);
        Bitmap bmp = Bitmap.createBitmap(w, h, Bitmap.Config.ARGB_8888);
        root.draw(new Canvas(bmp));
        File dir = new File("build/screens");
        dir.mkdirs();
        try (FileOutputStream out = new FileOutputStream(new File(dir, name + ".png"))) {
            bmp.compress(Bitmap.CompressFormat.PNG, 100, out);
        }
    }
}
