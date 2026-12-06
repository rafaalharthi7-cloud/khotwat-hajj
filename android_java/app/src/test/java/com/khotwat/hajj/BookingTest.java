package com.khotwat.hajj;

import static org.junit.Assert.assertEquals;
import static org.junit.Assert.assertFalse;
import static org.junit.Assert.assertTrue;

import com.khotwat.hajj.data.Booking;
import com.khotwat.hajj.data.Zone;

import org.json.JSONObject;
import org.junit.Test;

/** يتأكد إن قراءة ردود السيرفر (JSON) صحيحة */
public class BookingTest {
    @Test
    public void parsesBookingFromServer() throws Exception {
        JSONObject j = new JSONObject("{\"booking_id\":7,\"cart_id\":3,\"zone_id\":4,\"zone_name\":\"باب العمرة\","
                + "\"status\":\"pending_pickup\",\"status_label\":\"بانتظار الاستلام\",\"pickup_seconds_left\":1800,"
                + "\"pilgrim_code\":\"KP1X13DE\",\"ended_at\":null}");
        Booking b = Booking.fromJson(j);
        assertEquals(7, b.id);
        assertEquals("باب العمرة", b.zoneName);
        assertEquals("KP1X13DE", b.pilgrimCode);
        assertEquals("", b.endedAt);
        assertEquals(1800, b.pickupSecondsLeft);
        assertTrue(b.isOpen());
        assertTrue(b.canCancel());
    }

    @Test
    public void finishedBookingIsClosed() throws Exception {
        Booking b = Booking.fromJson(new JSONObject("{\"booking_id\":1,\"status\":\"returned\"}"));
        assertFalse(b.isOpen());
        assertFalse(b.canCancel());
    }

    @Test
    public void formatsCountdown() {
        assertEquals("29:05", Booking.formatCountdown(1745));
        assertEquals("00:00", Booking.formatCountdown(-3));
    }

    @Test
    public void parsesZone() throws Exception {
        Zone z = Zone.fromJson(new JSONObject("{\"zone_id\":4,\"zone_name\":\"باب الفتح\",\"carts_total\":5,"
                + "\"carts_available\":4,\"bookable\":true}"));
        assertEquals(4, z.cartsAvailable);
        assertTrue(z.bookable);
    }
}
