package com.leanbitlab.ltvL;

import static org.junit.Assert.assertFalse;
import static org.junit.Assert.assertTrue;

import android.view.KeyEvent;
import org.junit.Test;
import org.junit.runner.RunWith;
import org.robolectric.RobolectricTestRunner;
import org.robolectric.annotation.Config;

@RunWith(RobolectricTestRunner.class)
@Config(sdk = {28, 36})
public class RemoteKeyRepeatGuardTest {
    private static final long DOWN = 80000;
    private static final int RIGHT = KeyEvent.KEYCODE_DPAD_RIGHT;
    private final RemoteKeyRepeatGuard guard = new RemoteKeyRepeatGuard();

    @Test
    public void shortPressWithDelayedReleaseStillProducesOneDown() {
        var down = key(DOWN, 0, KeyEvent.ACTION_DOWN, RIGHT, 0, 7, 106, 769);
        assertFalse(guard.isRepeatAfterRelease(down));

        // The filter saw the release first, but the Activity got both repeats before UP.
        var up = key(DOWN, 149, KeyEvent.ACTION_UP, RIGHT, 0, 7, 106, 769);
        guard.observeRelease(up);
        assertTrue(guard.isRepeatAfterRelease(
            key(DOWN, 500, KeyEvent.ACTION_DOWN, RIGHT, 1, 7, 106, 769)));
        assertTrue(guard.isRepeatAfterRelease(
            key(DOWN, 551, KeyEvent.ACTION_DOWN, RIGHT, 2, 7, 106, 769)));
        assertFalse(guard.isRepeatAfterRelease(up));
        assertFalse(guard.isRepeatAfterRelease(
            key(DOWN + 700, 0, KeyEvent.ACTION_DOWN, RIGHT, 0, 7, 106, 769)));
    }

    @Test
    public void genuineHoldsRepeatBeforeTheirRecordedRelease() {
        var repeat = key(DOWN, 500, KeyEvent.ACTION_DOWN, RIGHT, 1, 7, 106, 769);
        assertFalse(guard.isRepeatAfterRelease(repeat));

        guard.observeRelease(key(DOWN, 760, KeyEvent.ACTION_UP, RIGHT, 0, 7, 106, 769));
        assertFalse(guard.isRepeatAfterRelease(repeat));
        assertFalse(guard.isRepeatAfterRelease(
            key(DOWN, 753, KeyEvent.ACTION_DOWN, RIGHT, 6, 7, 106, 769)));
        assertTrue(guard.isRepeatAfterRelease(
            key(DOWN, 804, KeyEvent.ACTION_DOWN, RIGHT, 7, 7, 106, 769)));
    }

    @Test
    public void aReleaseOnlyAppliesToItsOwnButtonAndPress() {
        guard.observeRelease(key(DOWN, 149, KeyEvent.ACTION_UP, RIGHT, 0, 7, 106, 769));
        guard.observeRelease(key(DOWN + 200, 300, KeyEvent.ACTION_UP, RIGHT, 0, 7, 106, 769));
        assertTrue(guard.isRepeatAfterRelease(
            key(DOWN, 500, KeyEvent.ACTION_DOWN, RIGHT, 1, 7, 106, 769)));
        assertFalse(guard.isRepeatAfterRelease(
            key(DOWN, 500, KeyEvent.ACTION_DOWN, RIGHT, 1, 8, 106, 769)));
        assertFalse(guard.isRepeatAfterRelease(
            key(DOWN, 500, KeyEvent.ACTION_DOWN, RIGHT, 1, 7, 107, 769)));
        assertFalse(guard.isRepeatAfterRelease(
            key(DOWN, 500, KeyEvent.ACTION_DOWN, RIGHT, 1, 7, 106, 257)));
        assertFalse(guard.isRepeatAfterRelease(
            key(DOWN, 500, KeyEvent.ACTION_DOWN, KeyEvent.KEYCODE_DPAD_LEFT, 1, 7, 106, 769)));
        assertFalse(guard.isRepeatAfterRelease(
            key(DOWN + 700, 500, KeyEvent.ACTION_DOWN, RIGHT, 1, 7, 106, 769)));
    }

    private static KeyEvent key(long down, long elapsed, int action, int code,
                                int repeat, int device, int scan, int source) {
        return new KeyEvent(down, down + elapsed, action, code, repeat, 0, device, scan, 0, source);
    }
}
