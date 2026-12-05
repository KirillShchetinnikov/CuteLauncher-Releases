package com.leanbitlab.ltvL;

import android.os.Looper;
import java.time.Duration;
import java.util.ArrayList;
import java.util.List;
import org.junit.Test;
import org.junit.runner.RunWith;
import org.robolectric.RobolectricTestRunner;
import org.robolectric.annotation.Config;
import static org.junit.Assert.*;
import static org.robolectric.Shadows.shadowOf;

@RunWith(RobolectricTestRunner.class)
@Config(sdk = 34)
public class HiddenHomeReleaseTest {
    private boolean enabled;
    private int finishes;
    private final List<Integer> requests = new ArrayList<>();
    private final HiddenHomeRelease release = new HiddenHomeRelease(
            () -> enabled, requests::add, () -> finishes++);

    private void waitMs(long ms) { shadowOf(Looper.getMainLooper()).idleFor(Duration.ofMillis(ms)); }

    @Test public void onlyFinishesAfterGraceAndIdleReply() {
        release.stop();
        waitMs(6000);
        assertTrue(requests.isEmpty());
        enabled = true;
        release.stop();
        waitMs(5999);
        assertTrue(requests.isEmpty());
        waitMs(1);
        int token = requests.get(0);
        release.reply(token, true);
        waitMs(6000);
        assertEquals(List.of(token, token), requests);
        assertEquals(0, finishes);
        release.reply(token, false);
        release.reply(token, false);
        assertEquals(1, finishes);
    }

    @Test public void returningDisablingAndOldRepliesCannotFinishHome() {
        enabled = true;
        release.stop();
        waitMs(5999);
        release.cancel();
        waitMs(6000);
        assertTrue(requests.isEmpty());
        release.stop();
        waitMs(6000);
        int old = requests.get(0);
        release.cancel();
        release.stop();
        release.reply(old, false);
        waitMs(6000);
        enabled = false;
        release.reply(requests.get(1), false);
        assertEquals(0, finishes);
    }
}
