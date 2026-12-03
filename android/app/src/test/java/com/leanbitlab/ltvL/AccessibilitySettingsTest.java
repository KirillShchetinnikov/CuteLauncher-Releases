package com.leanbitlab.ltvL;

import android.content.ActivityNotFoundException;
import android.content.Intent;
import android.content.pm.ActivityInfo;
import android.content.pm.ResolveInfo;
import android.provider.Settings;
import java.util.ArrayList;
import java.util.List;
import org.junit.Test;
import org.junit.runner.RunWith;
import org.robolectric.Robolectric;
import org.robolectric.RobolectricTestRunner;
import org.robolectric.annotation.Config;
import org.robolectric.util.ReflectionHelpers;
import static org.junit.Assert.*;
import static org.robolectric.Shadows.shadowOf;

@RunWith(RobolectricTestRunner.class)
@Config(sdk = {29, 36})
public class AccessibilitySettingsTest {
    public static class Host extends LauncherActivity {
        final List<String> started = new ArrayList<>();
        boolean rejectAccessibility;

        @Override public void startActivity(Intent intent) {
            started.add(intent.getAction());
            if (rejectAccessibility && Settings.ACTION_ACCESSIBILITY_SETTINGS.equals(intent.getAction())) {
                throw new ActivityNotFoundException();
            }
        }

        void resolveAccessibility(String packageName, String activityName) {
            var target = new ResolveInfo();
            target.activityInfo = new ActivityInfo();
            target.activityInfo.packageName = packageName;
            target.activityInfo.name = activityName;
            target.isDefault = true;
            shadowOf(getPackageManager()).addResolveInfoForIntent(
                new Intent(Settings.ACTION_ACCESSIBILITY_SETTINGS), target);
        }
    }

    @Test public void frameworkStubOpensGeneralSettingsWithoutStartingStub() {
        var host = Robolectric.buildActivity(Host.class).get();
        host.resolveAccessibility("com.google.android.tv.frameworkpackagestubs",
            "com.google.android.tv.frameworkpackagestubs.Stubs$SettingsStub");

        assertTrue(open(host));
        assertEquals(List.of(Settings.ACTION_SETTINGS), host.started);
    }

    @Test public void realAccessibilityPageOpensDirectly() {
        var host = Robolectric.buildActivity(Host.class).get();
        host.resolveAccessibility("com.android.tv.settings",
            "com.android.tv.settings.oemlink.AccessibilitySettingsActivity");

        assertTrue(open(host));
        assertEquals(List.of(Settings.ACTION_ACCESSIBILITY_SETTINGS), host.started);
    }

    @Test public void failedDirectLaunchStillFallsBack() {
        var host = Robolectric.buildActivity(Host.class).get();
        host.rejectAccessibility = true;

        assertTrue(open(host));
        assertEquals(List.of(Settings.ACTION_ACCESSIBILITY_SETTINGS, Settings.ACTION_SETTINGS), host.started);
    }

    private static boolean open(Host host) {
        return ReflectionHelpers.callInstanceMethod(LauncherActivity.class, host, "openAccessibilitySettings");
    }
}
