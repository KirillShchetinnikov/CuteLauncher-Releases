package com.leanbitlab.ltvL;

import android.os.Looper;
import android.os.SystemClock;
import android.view.KeyEvent;
import java.time.Duration;
import java.util.List;
import java.util.Map;
import org.junit.Test;
import org.junit.runner.RunWith;
import org.robolectric.Robolectric;
import org.robolectric.RobolectricTestRunner;
import org.robolectric.annotation.Config;
import org.robolectric.shadows.ShadowToast;

import static org.junit.Assert.*;
import static org.robolectric.Shadows.shadowOf;

@RunWith(RobolectricTestRunner.class)
@Config(sdk = {28, 36})
public class RemotePanelRemapperTest {
    private static final int KEY = 4514;

    @Test public void blockedPanelOnHomeDoesNotShowAnErrorToast() {
        var service = Robolectric.buildService(LauncherAccessibilityService.class).get();
        var launcher = new Object();
        var policy = MainActivity.remotePanelPolicy;
        policy.started(launcher);
        try (var remapper = new RemoteButtonRemapper(service)) {
            pressPanelButton(remapper);
            assertNull(ShadowToast.getTextOfLatestToast());
            assertEquals("blocked", RemoteButtonRemapper.status);
        } finally {
            policy.stopped(launcher);
        }
    }

    @Test public void failedPanelToggleStillShowsAnErrorToast() {
        var service = Robolectric.buildService(FailingPanelService.class).get();
        try (var remapper = new RemoteButtonRemapper(service)) {
            pressPanelButton(remapper);
            assertEquals(service.getString(R.string.remap_error_unavailable), ShadowToast.getTextOfLatestToast());
            assertEquals("unavailable", RemoteButtonRemapper.status);
        }
    }

    @Test public void buttonHistoryIsBoundedAndClearsWithoutRetainingInputDeviceData() {
        RemoteRemapDiagnostics.clear();
        int red = KeyEvent.KEYCODE_PROG_RED;
        try {
            for (int i = 1; i <= 33; i++) {
                RemoteRemapDiagnostics.observe(new KeyEvent(i, i, KeyEvent.ACTION_DOWN, red, 0));
                RemoteRemapDiagnostics.observe(new KeyEvent(i, i, KeyEvent.ACTION_DOWN, red, 1));
            }
            var history = RemoteRemapDiagnostics.snapshot();
            var rows = (List<?>)history.get("presses");
            assertEquals(32, rows.size());
            assertEquals(1L, history.get("dropped"));
            assertEquals(List.of(), ((Map<?, ?>)rows.get(0)).get("steps"));
            assertFalse(((Map<?, ?>)rows.get(0)).containsKey("deviceId"));
        } finally {
            RemoteRemapDiagnostics.clear();
        }
        assertEquals(Map.of("presses", List.of(), "dropped", 0L), RemoteRemapDiagnostics.snapshot());
    }

    @Test public void recordsHoldResultBeforeReleaseAndKeepsReleaseAfterUnassigningTheKey() {
        RemoteRemapDiagnostics.clear();
        var service = Robolectric.buildService(LauncherAccessibilityService.class).get();
        int red = KeyEvent.KEYCODE_PROG_RED;
        var config = RemoteMappingConfiguration.fromMap(Map.of("enabled", true, "bindings", List.of(
            Map.of("keyCode", red, "enabled", true, "trigger", "hold", "action", "ignore", "target", ""))));
        try (var remapper = new RemoteButtonRemapper(service)) {
            RemoteButtonRemapper.updated(config);
            long now = SystemClock.uptimeMillis();
            var down = new KeyEvent(now, now, KeyEvent.ACTION_DOWN, red, 0);
            remapper.observeKey(down);
            assertTrue(remapper.event(down));
            shadowOf(Looper.getMainLooper()).idleFor(Duration.ofMillis(RemoteMappingPolicy.HOLD_MS));

            var rows = (List<?>)RemoteRemapDiagnostics.snapshot().get("presses");
            var hold = (Map<?, ?>)rows.get(0);
            assertEquals("hold", hold.get("trigger"));
            assertEquals(false, hold.get("receivedUp"));
            assertEquals(List.of(Map.of("action", "ignore", "result", "success")), hold.get("steps"));

            RemoteButtonRemapper.updated(RemoteMappingConfiguration.empty());
            var up = new KeyEvent(now, SystemClock.uptimeMillis(), KeyEvent.ACTION_UP, red, 0);
            remapper.observeKey(up);
            assertTrue(remapper.event(up));
            org.robolectric.Shadows.shadowOf(android.os.Looper.getMainLooper()).idle();
            rows = (List<?>)RemoteRemapDiagnostics.snapshot().get("presses");
            assertEquals(1, rows.size());
            assertEquals(true, ((Map<?, ?>)rows.get(0)).get("receivedUp"));
        } finally {
            RemoteRemapDiagnostics.clear();
        }
    }

    public static class FailingPanelService extends LauncherAccessibilityService {
        @Override RemotePanelLaunchPolicy.ToggleResult togglePanel() {
            return RemotePanelLaunchPolicy.ToggleResult.FAILED;
        }
    }

    private static void pressPanelButton(RemoteButtonRemapper remapper) {
        var binding = new RemoteMappingConfiguration.Binding(KEY, true, "panel", "");
        RemoteButtonRemapper.editing = false;
        RemoteButtonRemapper.updated(new RemoteMappingConfiguration(true, Map.of(binding.slot(), binding)));
        assertTrue(remapper.event(new KeyEvent(100, 100, KeyEvent.ACTION_DOWN, KEY, 0)));
        assertTrue(remapper.event(new KeyEvent(100, 110, KeyEvent.ACTION_UP, KEY, 0)));
        org.robolectric.Shadows.shadowOf(android.os.Looper.getMainLooper()).idle();
    }
}
