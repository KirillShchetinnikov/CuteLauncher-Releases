package com.leanbitlab.ltvL;

import android.content.Intent;
import android.content.pm.ActivityInfo;
import android.content.pm.PackageManager;
import android.view.KeyEvent;
import java.util.List;
import java.util.Map;
import org.junit.Test;
import org.junit.runner.RunWith;
import org.robolectric.Robolectric;
import org.robolectric.RobolectricTestRunner;
import org.robolectric.RuntimeEnvironment;
import org.robolectric.Shadows;
import org.robolectric.annotation.Config;

import static org.junit.Assert.*;

@RunWith(RobolectricTestRunner.class)
@Config(sdk = {28, 36})
public class AllAppsIntentTest {
    @Test public void resolvesDirectlyToTheExportedPanelInItsOwnTask() {
        var application = RuntimeEnvironment.getApplication();
        var intent = new Intent(Intent.ACTION_ALL_APPS).setPackage(application.getPackageName());
        var resolved = application.getPackageManager().resolveActivity(intent, PackageManager.MATCH_DEFAULT_ONLY);
        assertNotNull(resolved);
        assertEquals(AllAppsActivity.class.getName(), resolved.activityInfo.name);
        assertTrue(resolved.activityInfo.exported);
        assertNull(resolved.activityInfo.taskAffinity);
        assertEquals(ActivityInfo.LAUNCH_SINGLE_TASK, resolved.activityInfo.launchMode);
        assertTrue((resolved.activityInfo.flags & ActivityInfo.FLAG_EXCLUDE_FROM_RECENTS) != 0);
    }

    @Test public void legacyExplicitGatewayForwardsOnlyTheActionToThePanel() {
        var application = RuntimeEnvironment.getApplication();
        var intent = new Intent(Intent.ACTION_ALL_APPS).setClass(application, MainActivity.class);
        intent.putExtra("return_home", true);
        try (var controller = Robolectric.buildActivity(MainActivity.class, intent).create()) {
            var forwarded = Shadows.shadowOf(controller.get()).getNextStartedActivity();
            assertNotNull(forwarded);
            assertEquals(AllAppsActivity.class.getName(), forwarded.getComponent().getClassName());
            assertEquals(Intent.ACTION_ALL_APPS, forwarded.getAction());
            assertNull(forwarded.getExtras());
            assertTrue(controller.get().isFinishing());
        }
    }

    @Test public void remoteActionUsesTheSamePanel() {
        var service = Robolectric.buildService(LauncherAccessibilityService.class).get();
        int key = KeyEvent.KEYCODE_PROG_BLUE;
        var binding = Map.of("keyCode", key, "enabled", true, "action", "all_apps", "target", "");
        var config = RemoteMappingConfiguration.fromMap(Map.of("enabled", true, "bindings", List.of(binding)));
        try (var remapper = new RemoteButtonRemapper(service)) {
            RemoteButtonRemapper.editing = false;
            RemoteButtonRemapper.updated(config);
            assertTrue(remapper.event(new KeyEvent(100, 100, KeyEvent.ACTION_DOWN, key, 0)));
            assertTrue(remapper.event(new KeyEvent(100, 110, KeyEvent.ACTION_UP, key, 0)));
            org.robolectric.Shadows.shadowOf(android.os.Looper.getMainLooper()).idle();
            var started = Shadows.shadowOf(service).getNextStartedActivity();
            assertNotNull(started);
            assertEquals(AllAppsActivity.class.getName(), started.getComponent().getClassName());
            assertEquals(Intent.ACTION_ALL_APPS, started.getAction());
            assertEquals(Intent.FLAG_ACTIVITY_NEW_TASK, started.getFlags());
        }
    }
}
