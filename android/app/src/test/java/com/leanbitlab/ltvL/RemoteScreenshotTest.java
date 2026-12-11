package com.leanbitlab.ltvL;

import android.os.Looper;
import android.view.KeyEvent;
import android.view.WindowManager;
import android.widget.LinearLayout;
import android.widget.TextView;
import java.io.IOException;
import java.time.Duration;
import java.util.Map;
import org.junit.Test;
import org.junit.runner.RunWith;
import org.robolectric.Robolectric;
import org.robolectric.RobolectricTestRunner;
import org.robolectric.RuntimeEnvironment;
import org.robolectric.Shadows;
import org.robolectric.annotation.Config;
import org.robolectric.shadow.api.Shadow;
import org.robolectric.shadows.ShadowWindowManagerImpl;
import org.robolectric.util.ReflectionHelpers;
import static org.junit.Assert.*;

@RunWith(RobolectricTestRunner.class)
@Config(sdk = {28, 36})
public class RemoteScreenshotTest {
    @Test public void settingsRetainDefaultsAndRejectInvalidChanges() throws Exception {
        var context = RuntimeEnvironment.getApplication();
        assertEquals(Map.of("folder", "/sdcard/Download", "delay", 0),
            RemoteScreenshotSettings.load(context).toMap());

        String folder = RemoteScreenshotSettings.DEFAULT_FOLDER;
        var saved = RemoteScreenshotSettings.save(context, Map.of("folder", folder, "delay", 15));
        assertEquals(folder, saved.folder());
        assertEquals(15, saved.delay());
        for (String invalid : new String[]{"relative/path", "/data/local/tmp", folder + "\nother"}) {
            assertThrows(IllegalArgumentException.class, () ->
                RemoteScreenshotSettings.save(context, Map.of("folder", invalid, "delay", 15)));
        }
        assertThrows(IllegalArgumentException.class, () ->
            RemoteScreenshotSettings.save(context, Map.of("folder", folder, "delay", 4)));
        assertEquals(saved, RemoteScreenshotSettings.load(context));
    }

    @Test public void captureQuotesDestinationAndReturnsFullPathOnlyAfterShellSucceeds() throws Exception {
        String folder = "/storage/ABCD-1234/A & B's `photos`";
        String[] command = {null};
        var shell = new AdbBridge.Shell() {
            @Override public String execute(String value) {
                command[0] = value;
                return "";
            }
            @Override public void close() {}
        };
        String path = RemoteAdbCommand.saveScreenshot(shell, folder);
        assertTrue(path.startsWith(folder + "/"));
        String name = path.substring(folder.length() + 1);
        assertTrue(name.matches("CuteLauncher_\\d{4}-\\d{2}-\\d{2}_\\d{2}-\\d{2}-\\d{2}-\\d{3}\\.png"));
        assertEquals(RemoteAdbCommand.bounded("cd '/storage/ABCD-1234/A & B'\\''s `photos`' || exit 1\n"
            + "tmp=$(mktemp .cutelauncher-XXXXXX) || exit 1\n"
            + "trap 'rm -f \"$tmp\"' EXIT\n"
            + "screencap -p > \"$tmp\" && test -s \"$tmp\" && test ! -e " + name
            + " && mv -n \"$tmp\" " + name + " && test ! -e \"$tmp\" && test -f " + name), command[0]);
        var failedShell = new AdbBridge.Shell() {
            @Override public String execute(String value) throws IOException { throw new IOException("Capture failed"); }
            @Override public void close() {}
        };
        assertThrows(IOException.class, () -> RemoteAdbCommand.saveScreenshot(failedShell, folder));
    }

    @Test public void keyPressSchedulesOneCaptureAndIgnoresATimerForRemovedAssignment() throws Exception {
        var service = Robolectric.buildService(LauncherAccessibilityService.class).get();
        RemoteScreenshotSettings.save(service, Map.of("folder", "/sdcard/Download", "delay", 3));
        int key = 4137;
        var binding = new RemoteMappingConfiguration.Binding(key, true, "screenshot", "");
        var main = Shadows.shadowOf(Looper.getMainLooper());
        try (var remapper = new RemoteButtonRemapper(service)) {
            RemoteButtonRemapper.editing = false;
            RemoteButtonRemapper.updated(new RemoteMappingConfiguration(true, Map.of(binding.slot(), binding)));
            press(remapper, key, 100);
            Runnable pending = ReflectionHelpers.getField(remapper, "pendingScreenshot");
            assertNotNull(pending);
            main.idleFor(Duration.ofSeconds(2));
            press(remapper, key, 200);
            assertSame(pending, ReflectionHelpers.getField(remapper, "pendingScreenshot"));
            assertEquals("idle", RemoteButtonRemapper.status);

            RemoteButtonRemapper.updated(RemoteMappingConfiguration.empty());
            main.idleFor(Duration.ofSeconds(1));
            assertNull(ReflectionHelpers.getField(remapper, "pendingScreenshot"));
            assertEquals("idle", RemoteButtonRemapper.status);

            RemoteButtonRemapper.updated(new RemoteMappingConfiguration(true, Map.of(binding.slot(), binding)));
            press(remapper, key, 300);
            main.idleFor(Duration.ofMillis(2999));
            assertEquals("idle", RemoteButtonRemapper.status);
            main.idleFor(Duration.ofMillis(1));
            assertNull(ReflectionHelpers.getField(remapper, "pendingScreenshot"));
            assertNotEquals("idle", RemoteButtonRemapper.status);
        }
    }

    @Test public void backgroundNoticeShowsTheFullPathWithoutTakingInputAndExpires() {
        var service = Robolectric.buildService(LauncherAccessibilityService.class).get();
        var windows = (ShadowWindowManagerImpl) Shadow.extract(service.getSystemService(WindowManager.class));
        String path = "/storage/emulated/0/My screenshots/CuteLauncher_2026-11-29_19-42-08-135.png";
        var notice = new ScreenshotNotice(service);
        try {
            notice.show(path);
            assertEquals(1, windows.getViews().size());
            var card = (LinearLayout) windows.getViews().get(0);
            assertEquals(service.getString(R.string.screenshot_saved), ((TextView) card.getChildAt(0)).getText());
            assertEquals(path, ((TextView) card.getChildAt(1)).getText());
            var params = (WindowManager.LayoutParams) card.getLayoutParams();
            assertEquals(WindowManager.LayoutParams.TYPE_ACCESSIBILITY_OVERLAY, params.type);
            assertTrue((params.flags & WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE) != 0);
            assertTrue((params.flags & WindowManager.LayoutParams.FLAG_NOT_TOUCHABLE) != 0);
            Shadows.shadowOf(Looper.getMainLooper()).idleFor(Duration.ofSeconds(5));
            assertTrue(windows.getViews().isEmpty());
        } finally {
            notice.close();
        }
    }

    private static void press(RemoteButtonRemapper remapper, int key, long time) {
        assertTrue(remapper.event(new KeyEvent(time, time, KeyEvent.ACTION_DOWN, key, 0)));
        assertTrue(remapper.event(new KeyEvent(time, time + 10, KeyEvent.ACTION_UP, key, 0)));
        org.robolectric.Shadows.shadowOf(android.os.Looper.getMainLooper()).idle();
    }
}
