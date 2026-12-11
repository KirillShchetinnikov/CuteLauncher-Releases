package com.leanbitlab.ltvL;

import android.accessibilityservice.AccessibilityService;
import android.accessibilityservice.AccessibilityServiceInfo;
import android.content.Intent;
import android.content.pm.ApplicationInfo;
import android.provider.Settings;
import android.view.KeyEvent;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import org.json.JSONObject;
import org.junit.Test;
import org.junit.runner.RunWith;
import org.robolectric.Robolectric;
import org.robolectric.RobolectricTestRunner;
import org.robolectric.annotation.Config;
import org.robolectric.annotation.GraphicsMode;
import org.robolectric.annotation.Implementation;
import org.robolectric.annotation.Implements;
import org.robolectric.annotation.SQLiteMode;
import org.robolectric.shadow.api.Shadow;
import org.robolectric.shadows.ShadowService;
import static org.junit.Assert.*;
import static org.robolectric.Shadows.shadowOf;

@RunWith(RobolectricTestRunner.class)
@Config(sdk = {28, 30, 36}, shadows = AccessibilityKeyFilterTest.KeyFilterShadow.class)
@GraphicsMode(GraphicsMode.Mode.LEGACY)
@SQLiteMode(SQLiteMode.Mode.LEGACY)
public class AccessibilityKeyFilterTest {
    static void awaitAppLaunch() {
        var loop = shadowOf(android.os.Looper.getMainLooper());
        loop.idle();
        long until = System.nanoTime() + java.util.concurrent.TimeUnit.SECONDS.toNanos(5);
        while ("busy".equals(RemoteButtonRemapper.status) && System.nanoTime() < until) {
            java.util.concurrent.locks.LockSupport.parkNanos(1_000_000);
            loop.idle();
        }
        assertNotEquals("busy", RemoteButtonRemapper.status);
    }

    @Test public void directionsPassThroughWithTimingAndPreserveReleaseAndLearning() {
        var controller = Robolectric.buildService(LauncherAccessibilityService.class).create();
        var service = controller.get();
        service.onServiceConnected();
        try {
            configureRemapper(true);
            NativeShellDiagnostics.start();
            RemoteInputDiagnostics.start(101L);
            var learned = new ArrayList<Integer>();
            RemoteButtonLearning.start(learned::add);
            long time = android.os.SystemClock.uptimeMillis() - 100;
            for (int code : List.of(19, 20, 21, 22)) {
                assertFalse(service.onKeyEvent(new KeyEvent(time, time, KeyEvent.ACTION_DOWN, code, 0)));
                assertFalse(service.onKeyEvent(new KeyEvent(time, time + 30, KeyEvent.ACTION_DOWN, code, 1)));
                assertFalse(service.onKeyEvent(new KeyEvent(time, time + 60, KeyEvent.ACTION_UP, code, 0)));
                assertTrue(RemoteKeyRepeatGuard.INSTANCE.isRepeatAfterRelease(
                        new KeyEvent(time, time + 90, KeyEvent.ACTION_DOWN, code, 2)));
            }
            assertTrue(learned.isEmpty());
            assertTrue(RemoteButtonLearning.active());
            RemoteButtonLearning.cancel();
            RemoteInputDiagnostics.stop();
            assertFalse(service.onKeyEvent(new KeyEvent(time, time, KeyEvent.ACTION_DOWN, 22, 0)));
            var events = (List<?>) RemoteInputDiagnostics.snapshot().get("events");
            assertEquals(12, events.size());
            for (Object item : events) {
                var row = (Map<?, ?>) item;
                assertEquals(false, row.get("handled"));
                assertEquals(true, row.get("filterEnabled"));
                assertEquals(true, row.get("remapperEnabled"));
                assertTrue((long) row.get("handlerUs") >= 0);
                assertEquals((long) row.get("receivedUptimeMs") - (long) row.get("eventUptimeMs"), row.get("deliveryMs"));
                assertTrue((long) row.get("deliveryMs") >= 40);
            }
        } finally {
            RemoteInputDiagnostics.clear();
            NativeShellDiagnostics.clear();
            controller.destroy();
        }
    }

    @Test public void disablingRemapperCancelsAnAcceptedButNotYetStartedAction() {
        var controller = Robolectric.buildService(LauncherAccessibilityService.class).create();
        var service = controller.get();
        service.onServiceConnected();
        try {
            int code = KeyEvent.KEYCODE_PROG_RED;
            var binding = new RemoteMappingConfiguration.Binding(code, true, "all_apps", "");
            RemoteButtonRemapper.updated(new RemoteMappingConfiguration(true, Map.of(binding.slot(), binding)));
            assertTrue(service.onKeyEvent(new KeyEvent(100, 100, KeyEvent.ACTION_DOWN, code, 0)));
            assertTrue(service.onKeyEvent(new KeyEvent(100, 115, KeyEvent.ACTION_UP, code, 0)));
            configureRemapper(false);
            shadowOf(android.os.Looper.getMainLooper()).idle();
            KeyFilterShadow activities = Shadow.extract(service);
            assertNull(activities.getNextStartedActivity());
            assertFalse(filtering(service));
        } finally {
            controller.destroy();
        }
    }

    @Test public void serviceFiltersOnlyForSavedSettingsOrActiveLearning() {
        var controller = Robolectric.buildService(LauncherAccessibilityService.class).create();
        var service = controller.get();
        service.onServiceConnected();
        try {
            assertTrue(LauncherAccessibilityService.connected());
            assertFalse(filtering(service));

            var home = service.getSharedPreferences(LauncherAccessibilityService.HOME_CONTROL, 0);
            home.edit().putBoolean(LauncherAccessibilityService.OVERRIDE_HOME, true).commit();
            assertTrue(filtering(service));
            configureRemapper(true);
            home.edit().putBoolean(LauncherAccessibilityService.OVERRIDE_HOME, false).commit();
            assertTrue(filtering(service));
            configureRemapper(false);
            assertFalse(filtering(service));

            var learned = new ArrayList<Integer>();
            RemoteButtonLearning.start(learned::add);
            assertTrue(filtering(service));
            assertTrue(service.onKeyEvent(new KeyEvent(1, 1, KeyEvent.ACTION_DOWN, KeyEvent.KEYCODE_HOME, 0)));
            assertTrue(service.onKeyEvent(new KeyEvent(1, 2, KeyEvent.ACTION_UP, KeyEvent.KEYCODE_HOME, 0)));
            assertEquals(java.util.List.of(KeyEvent.KEYCODE_HOME), learned);
            assertFalse(filtering(service));
            RemoteButtonLearning.start(learned::add);
            RemoteButtonLearning.cancel();
            assertFalse(filtering(service));

            home.edit().putBoolean(LauncherAccessibilityService.OVERRIDE_HOME, true).commit();
            assertTrue(filtering(service));
            service.onUnbind(new Intent());
            assertFalse(filtering(service));
            assertFalse(LauncherAccessibilityService.connected());

            service.onServiceConnected();
            assertTrue(filtering(service));
            home.edit().remove(LauncherAccessibilityService.OVERRIDE_HOME).commit();
            assertFalse(filtering(service));
        } finally {
            controller.destroy();
        }
    }

    @Test public void recordsConfiguredRedButtonAndFailedAppLaunchWithoutItsTarget() {
        RemoteRemapDiagnostics.clear();
        var controller = Robolectric.buildService(LauncherAccessibilityService.class).create();
        var service = controller.get();
        service.onServiceConnected();
        try {
            int red = KeyEvent.KEYCODE_PROG_RED;
            var binding = new RemoteMappingConfiguration.Binding(red, true, "app", "com.example.private_target");
            var otherApp = TvCleanerHandlersTest.handler(binding.target());
            shadowOf(service.getPackageManager()).addResolveInfoForIntent(new Intent(Settings.ACTION_SETTINGS), otherApp);
            RemoteButtonRemapper.updated(new RemoteMappingConfiguration(true, Map.of(binding.slot(), binding)));
            service.onKeyEvent(new KeyEvent(90, 90, KeyEvent.ACTION_DOWN, KeyEvent.KEYCODE_PROG_GREEN, 0));
            for (int action : List.of(KeyEvent.ACTION_DOWN, KeyEvent.ACTION_UP)) {
                assertTrue(service.onKeyEvent(new KeyEvent(100, 100 + action, action, red, 0)));
            }
            awaitAppLaunch();
            var history = RemoteRemapDiagnostics.snapshot();
            var presses = (List<?>)history.get("presses");
            assertEquals(1, presses.size());
            var press = (Map<?, ?>)presses.get(0);
            assertEquals(red, press.get("keyCode"));
            assertEquals(true, press.get("receivedDown"));
            assertEquals(true, press.get("receivedUp"));
            assertEquals(true, press.get("handledByRemapper"));
            assertEquals("press", press.get("trigger"));
            assertEquals(List.of(Map.of("action", "app", "result", "unavailable",
                "launchRoute", "package_lookup", "launchReason", "no_launch_intent")), press.get("steps"));
            assertFalse(history.toString().contains("com.example.private_target"));
        } finally {
            controller.destroy();
            RemoteRemapDiagnostics.clear();
        }
    }

    @Test public void savedRedButtonOpensSystemSettingsWithoutALauncherActivity() throws Exception {
        var controller = Robolectric.buildService(LauncherAccessibilityService.class).create();
        var service = controller.get();
        service.onServiceConnected();
        RemoteRemapDiagnostics.clear();
        try {
            String target = "vendor.tv.settings";
            var manager = service.getPackageManager();
            var settings = TvCleanerHandlersTest.handler(target);
            settings.activityInfo.applicationInfo.flags = ApplicationInfo.FLAG_SYSTEM;
            settings.activityInfo.applicationInfo.enabled = true;
            shadowOf(manager).addResolveInfoForIntent(new Intent(Settings.ACTION_SETTINGS), settings);
            assertNull(manager.getLeanbackLaunchIntentForPackage(target));
            assertNull(manager.getLaunchIntentForPackage(target));

            KeyFilterShadow activities = Shadow.extract(service);
            assertTrue(RemoteTvActions.openSettings(service));
            assertEquals(Settings.ACTION_SETTINGS, activities.getNextStartedActivity().getAction());

            int red = KeyEvent.KEYCODE_PROG_RED;
            var mapping = new RemoteMappingConfiguration.Binding(red, true, "app", target);
            var saved = new RemoteMappingConfiguration(true, Map.of(mapping.slot(), mapping));
            RemoteButtonRemapper.updated(RemoteMappingStore.decode(new JSONObject(saved.toMap())));
            assertTrue(service.onKeyEvent(new KeyEvent(100, 100, KeyEvent.ACTION_DOWN, red, 0)));
            assertTrue(service.onKeyEvent(new KeyEvent(100, 101, KeyEvent.ACTION_UP, red, 0)));

            assertNull(activities.getNextStartedActivity());
            awaitAppLaunch();
            var launched = activities.getNextStartedActivity();
            assertNotNull("The existing package assignment must open system settings", launched);
            assertEquals(Settings.ACTION_SETTINGS, launched.getAction());
            assertEquals(target, launched.getPackage());
            assertEquals("success", RemoteButtonRemapper.status);
            var history = (List<?>)RemoteRemapDiagnostics.snapshot().get("presses");
            var press = (Map<?, ?>)history.get(0);
            assertEquals(List.of(Map.of("action", "app", "result", "success",
                "launchRoute", "settings_action", "launchReason", "started")), press.get("steps"));
        } finally {
            controller.destroy();
            RemoteRemapDiagnostics.clear();
        }
    }

    private static void configureRemapper(boolean enabled) {
        RemoteButtonRemapper.updated(new RemoteMappingConfiguration(enabled, Map.of()));
    }

    private static boolean filtering(LauncherAccessibilityService service) {
        return (service.getServiceInfo().flags & AccessibilityServiceInfo.FLAG_REQUEST_FILTER_KEY_EVENTS) != 0;
    }

    @Implements(AccessibilityService.class)
    public static class KeyFilterShadow extends ShadowService {
        private AccessibilityServiceInfo info = new AccessibilityServiceInfo();
        @Implementation protected AccessibilityServiceInfo getServiceInfo() { return info; }
        @Implementation protected void setServiceInfo(AccessibilityServiceInfo value) { info = value; }
    }
}
