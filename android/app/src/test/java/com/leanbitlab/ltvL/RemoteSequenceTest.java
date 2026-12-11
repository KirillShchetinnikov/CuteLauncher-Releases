package com.leanbitlab.ltvL;

import android.os.Looper;
import android.accessibilityservice.AccessibilityService;
import android.os.SystemClock;
import android.view.KeyEvent;
import java.lang.ref.WeakReference;
import java.time.Duration;
import java.util.Collections;
import java.util.List;
import java.util.Map;
import org.json.JSONObject;
import org.junit.Test;
import org.junit.runner.RunWith;
import org.robolectric.Robolectric;
import org.robolectric.RobolectricTestRunner;
import org.robolectric.annotation.Config;
import org.robolectric.util.ReflectionHelpers;
import static org.junit.Assert.*;
import static org.robolectric.Shadows.shadowOf;

@RunWith(RobolectricTestRunner.class)
@Config(sdk = 28)
public class RemoteSequenceTest {
    private static RemoteMappingConfiguration sequence(String first, List<?> following) {
        return RemoteMappingConfiguration.fromMap(Map.of("enabled", true, "bindings", List.of(
            Map.of("enabled", true, "keyCode", 190, "action", first, "target", "", "following", following))));
    }
    private static Map<String, Object> step(String action, String target, int delay) {
        return Map.of("action", action, "target", target, "delaySeconds", delay);
    }
    private static void press(RemoteButtonRemapper remapper) {
        assertTrue(remapper.event(new KeyEvent(KeyEvent.ACTION_DOWN, 190)));
        assertTrue(remapper.event(new KeyEvent(KeyEvent.ACTION_UP, 190)));
        org.robolectric.Shadows.shadowOf(android.os.Looper.getMainLooper()).idle();
    }

    @Test public void validatesLimitAndProtectsLocalCommandsAtEveryPosition() throws Exception {
        var command = step("adb_shell", "true", 2);
        var ten = sequence("home", Collections.nCopies(9, command));
        assertThrows(IllegalArgumentException.class, () -> sequence("home", Collections.nCopies(10, command)));
        assertThrows(IllegalArgumentException.class, () -> sequence("home", List.of(step("home", "", -1))));
        assertEquals(ten.binding(190), RemoteMappingStore.decode(new JSONObject(ten.toMap())).binding(190));
        assertNull(RemoteMappingStore.decodePortable(new JSONObject(ten.toMap(false))).binding(190));
        assertThrows(IllegalArgumentException.class, () -> RemoteMappingStore.decodePortable(new JSONObject(ten.toMap())));
    }

    @Test public void newAssignmentsAcceptIgnoreOnlyAsTheSoleAction() {
        var ignore = step("ignore", "", 2);
        assertEquals("ignore", sequence("ignore", List.of()).binding(190).action());
        assertThrows(IllegalArgumentException.class, () -> sequence("ignore", List.of(step("home", "", 0))));
        assertThrows(IllegalArgumentException.class, () -> sequence("home", List.of(ignore)));
        assertThrows(IllegalArgumentException.class, () -> sequence("home", List.of(ignore, step("back", "", 0))));
        assertThrows(IllegalArgumentException.class, () -> sequence("ignore", List.of(ignore)));
    }

    @Test @Config(sdk = 36) public void sendsNavigationKeysOnlyAfterPauseCompletes() {
        var service = Robolectric.buildService(LauncherAccessibilityService.class).get();
        var main = shadowOf(Looper.getMainLooper());
        try (var remapper = new RemoteButtonRemapper(service)) {
            RemoteButtonRemapper.updated(sequence("dpad_up", List.of(
                step("pause", "10", 0), step("dpad_down", "", 0), step("dpad_left", "", 0),
                step("dpad_right", "", 0), step("dpad_center", "", 0))));
            press(remapper);
            main.idleFor(Duration.ofMillis(9999));
            assertEquals(List.of(AccessibilityService.GLOBAL_ACTION_DPAD_UP), shadowOf(service).getGlobalActionsPerformed());
            main.idleFor(Duration.ofMillis(1));
            assertEquals(List.of(AccessibilityService.GLOBAL_ACTION_DPAD_UP, AccessibilityService.GLOBAL_ACTION_DPAD_DOWN,
                AccessibilityService.GLOBAL_ACTION_DPAD_LEFT, AccessibilityService.GLOBAL_ACTION_DPAD_RIGHT,
                AccessibilityService.GLOBAL_ACTION_DPAD_CENTER), shadowOf(service).getGlobalActionsPerformed());
        }
    }

    @Test public void rejectsInvalidPauseAndNavigationTargets() {
        for (String invalid : List.of("", "0", "-1", "1.5", "2147483648"))
            assertThrows(IllegalArgumentException.class, () -> sequence("home", List.of(step("pause", invalid, 0))));
        assertThrows(IllegalArgumentException.class, () -> sequence("home", List.of(step("dpad_center", "extra", 0))));
    }

    @Test @Config(sdk = 36) public void restoresAndRunsSubsecondPausesAtTheirExactDeadlines() throws Exception {
        var service = Robolectric.buildService(LauncherAccessibilityService.class).get();
        var main = shadowOf(Looper.getMainLooper());
        for (String target : List.of("0.1", "0.3", "0.5")) {
            long millis = Long.parseLong(target.substring(2)) * 100;
            var config = sequence("dpad_up", List.of(step("pause", target, 0), step("dpad_down", "", 0)));
            var restored = RemoteMappingStore.decodePortable(new JSONObject(config.toMap()));
            try (var remapper = new RemoteButtonRemapper(service)) {
                RemoteButtonRemapper.updated(restored);
                int before = shadowOf(service).getGlobalActionsPerformed().size();
                press(remapper);
                main.idleFor(Duration.ofMillis(millis - 1));
                assertEquals(before + 1, shadowOf(service).getGlobalActionsPerformed().size());
                main.idleFor(Duration.ofMillis(1));
                assertEquals(before + 2, shadowOf(service).getGlobalActionsPerformed().size());
            }
            var packed = sequence("home", List.of(Map.of("action", "back", "target", "", "delaySeconds", millis / 1000.0)));
            assertEquals(millis, RemoteMappingStore.decode(new JSONObject(packed.toMap())).binding(190).steps().get(1).delayMillis());
        }
    }

    @Test public void storedIgnoreStepsPreserveOtherCommandsAndTheirSpacing() throws Exception {
        var stored = new JSONObject(Map.of("enabled", true, "bindings", List.of(
            Map.of("enabled", true, "keyCode", 190, "action", "ignore", "target", "", "following", List.of(
                step("home", "", 0), step("ignore", "", 2), step("back", "", 3), step("ignore", "", 0))),
            Map.of("enabled", true, "keyCode", 191, "action", "ignore", "target", "", "following", List.of(step("ignore", "", 1))))));
        var config = RemoteMappingStore.decode(stored);
        assertEquals(List.of(new RemoteMappingConfiguration.Step("home", "", 0),
            new RemoteMappingConfiguration.Step("back", "", 5000)), config.binding(190).steps());
        assertEquals(List.of(new RemoteMappingConfiguration.Step("ignore", "", 0)), config.binding(191).steps());
        assertEquals(config.bindings, RemoteMappingConfiguration.fromMap(config.toMap()).bindings);
    }

    @Test public void waitsBetweenCommandsAndCancelsPendingStepWhenDisabled() {
        var service = Robolectric.buildService(LauncherAccessibilityService.class).get();
        var main = shadowOf(Looper.getMainLooper());
        try (var remapper = new RemoteButtonRemapper(service)) {
            RemoteButtonRemapper.updated(sequence("home", List.of(step("black_overlay", "", 2))));
            press(remapper);
            main.idleFor(Duration.ofMillis(1999));
            assertFalse(remapper.blackScreenVisible());
            main.idleFor(Duration.ofMillis(1));
            assertTrue(remapper.blackScreenVisible());
            press(remapper);
            RemoteButtonRemapper.updated(RemoteMappingConfiguration.empty());
            main.idleFor(Duration.ofSeconds(2));
            assertFalse(remapper.blackScreenVisible());
        }
    }

    @Test public void timerReadsEditedDurationOnEachStartAndKeepsDeadlineIfPresetDeleted() {
        var service = Robolectric.buildService(LauncherAccessibilityService.class).get();
        ReflectionHelpers.setStaticField(LauncherAccessibilityService.class, "active", new WeakReference<>(service));
        var prefs = service.getSharedPreferences("FlutterSharedPreferences", 0);
        String key = "flutter.sleep_timer_configuration";
        for (int seconds : new int[]{1800, 2700}) {
            prefs.edit().putString(key, "{\"presets\":[{\"id\":\"custom_1\",\"seconds\":" + seconds + "}]}").commit();
            assertEquals("success", SleepTimerBridge.startPreset(service, "custom_1"));
            assertEquals(seconds * 1000L, SleepTimerBridge.activeDeadline(service) - SystemClock.elapsedRealtime());
        }
        long saved = SleepTimerBridge.activeDeadline(service);
        prefs.edit().putString(key, "{\"presets\":[]}").commit();
        assertEquals("unavailable", SleepTimerBridge.startPreset(service, "custom_1"));
        assertEquals(saved, SleepTimerBridge.activeDeadline(service));
    }

    @Test public void restartsWaitOnAnotherPressAndStopsOnFailure() {
        var service = Robolectric.buildService(LauncherAccessibilityService.class).get();
        var main = shadowOf(Looper.getMainLooper());
        try (var remapper = new RemoteButtonRemapper(service)) {
            RemoteButtonRemapper.updated(sequence("home", List.of(step("black_overlay", "", 2))));
            press(remapper);
            main.idleFor(Duration.ofSeconds(1));
            press(remapper);
            main.idleFor(Duration.ofSeconds(1));
            assertFalse(remapper.blackScreenVisible());
            main.idleFor(Duration.ofSeconds(1));
            assertTrue(remapper.blackScreenVisible());
            remapper.interrupt();
            RemoteButtonRemapper.updated(sequence("home", List.of(step("app", "missing.app", 0), step("black_overlay", "", 0))));
            press(remapper);
            main.idle();
            AccessibilityKeyFilterTest.awaitAppLaunch();
            assertEquals("unavailable", RemoteButtonRemapper.status);
            assertFalse(remapper.blackScreenVisible());
        }
    }

    @Test public void delayedTimerUsesCurrentPresetAndContinuesAfterTheAlarmIsSet() throws Exception {
        var service = Robolectric.buildService(LauncherAccessibilityService.class).get();
        ReflectionHelpers.setStaticField(LauncherAccessibilityService.class, "active", new WeakReference<>(service));
        var main = shadowOf(Looper.getMainLooper());
        var prefs = service.getSharedPreferences("FlutterSharedPreferences", 0);
        String key = "flutter.sleep_timer_configuration";
        String preset = "{\"presets\":[{\"id\":\"evening\",\"seconds\":%d}]}";
        prefs.edit().putString(key, preset.formatted(1800)).commit();
        try (var remapper = new RemoteButtonRemapper(service)) {
            RemoteButtonRemapper.updated(sequence("home", List.of(
                step("sleep_timer", "evening", 2), step("black_overlay", "", 0))));
            press(remapper);
            main.idleFor(Duration.ofSeconds(1));
            assertEquals(0, SleepTimerBridge.activeDeadline(service));
            prefs.edit().putString(key, preset.formatted(2700)).commit();
            long earliest = SystemClock.elapsedRealtime() + 1000 + 2700000L;
            main.idleFor(Duration.ofSeconds(1));
            // Alarm scheduling runs off the Android main thread.
            long timeout = System.nanoTime() + Duration.ofSeconds(3).toNanos();
            while (!remapper.blackScreenVisible() && System.nanoTime() < timeout) {
                Thread.sleep(5);
                main.idle();
            }
            assertTrue(remapper.blackScreenVisible());
            long deadline = SleepTimerBridge.activeDeadline(service);
            assertTrue(deadline >= earliest);
            assertTrue(deadline <= SystemClock.elapsedRealtime() + 2700000L);
        }
    }
}
