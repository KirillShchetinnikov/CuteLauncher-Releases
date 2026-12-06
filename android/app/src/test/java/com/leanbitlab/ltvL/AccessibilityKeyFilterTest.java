package com.leanbitlab.ltvL;

import android.accessibilityservice.AccessibilityService;
import android.accessibilityservice.AccessibilityServiceInfo;
import android.content.Intent;
import android.view.KeyEvent;
import java.util.ArrayList;
import java.util.Map;
import org.junit.Test;
import org.junit.runner.RunWith;
import org.robolectric.Robolectric;
import org.robolectric.RobolectricTestRunner;
import org.robolectric.annotation.Config;
import org.robolectric.annotation.GraphicsMode;
import org.robolectric.annotation.Implementation;
import org.robolectric.annotation.Implements;
import org.robolectric.annotation.SQLiteMode;
import org.robolectric.shadows.ShadowService;
import static org.junit.Assert.*;

@RunWith(RobolectricTestRunner.class)
@Config(sdk = {28, 36}, shadows = AccessibilityKeyFilterTest.KeyFilterShadow.class)
@GraphicsMode(GraphicsMode.Mode.LEGACY)
@SQLiteMode(SQLiteMode.Mode.LEGACY)
public class AccessibilityKeyFilterTest {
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
