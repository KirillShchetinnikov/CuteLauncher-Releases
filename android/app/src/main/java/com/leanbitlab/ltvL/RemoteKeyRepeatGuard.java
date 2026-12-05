package com.leanbitlab.ltvL;

import android.view.KeyEvent;
import java.util.ArrayDeque;

/** Input filter and window dispatch run on the same Android main thread. */
final class RemoteKeyRepeatGuard {
    static final RemoteKeyRepeatGuard INSTANCE = new RemoteKeyRepeatGuard();
    private static final int RELEASE_LIMIT = 32;
    private final ArrayDeque<Release> releases = new ArrayDeque<>(RELEASE_LIMIT);

    void observeRelease(KeyEvent event) {
        if (event.getAction() != KeyEvent.ACTION_UP || !isNavigationKey(event.getKeyCode())) return;
        var release = new Release(event.getDeviceId(), event.getSource(), event.getScanCode(),
            event.getKeyCode(), event.getDownTime(), event.getEventTime());
        if (release.equals(releases.peekLast())) return;
        if (releases.size() == RELEASE_LIMIT) releases.removeFirst();
        releases.addLast(release);
    }

    boolean isRepeatAfterRelease(KeyEvent event) {
        if (event.getAction() != KeyEvent.ACTION_DOWN || event.getRepeatCount() <= 0
                || !isNavigationKey(event.getKeyCode())) return false;
        // Android may dispatch generated repeats before the real UP reaches the window.
        // The input filter has already seen UP with the original timestamp.
        for (var previous : releases) {
            if (previous.matches(event) && event.getEventTime() > previous.releasedAt()) return true;
        }
        return false;
    }

    static boolean isNavigationKey(int code) {
        return switch (code) {
            case KeyEvent.KEYCODE_DPAD_UP, KeyEvent.KEYCODE_DPAD_DOWN,
                 KeyEvent.KEYCODE_DPAD_LEFT, KeyEvent.KEYCODE_DPAD_RIGHT,
                 KeyEvent.KEYCODE_DPAD_CENTER, KeyEvent.KEYCODE_ENTER,
                 KeyEvent.KEYCODE_NUMPAD_ENTER, KeyEvent.KEYCODE_BUTTON_A,
                 KeyEvent.KEYCODE_BUTTON_SELECT, KeyEvent.KEYCODE_BUTTON_START,
                 KeyEvent.KEYCODE_SPACE -> true;
            default -> false;
        };
    }

    private record Release(int device, int source, int scan, int code, long pressedAt, long releasedAt) {
        boolean matches(KeyEvent event) {
            return device == event.getDeviceId() && source == event.getSource()
                && scan == event.getScanCode() && code == event.getKeyCode()
                && pressedAt == event.getDownTime();
        }
    }
}
