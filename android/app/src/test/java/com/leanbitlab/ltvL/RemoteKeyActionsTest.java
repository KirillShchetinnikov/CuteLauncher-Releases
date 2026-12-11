package com.leanbitlab.ltvL;

import android.media.AudioManager;
import android.os.Looper;
import android.os.SystemClock;
import android.view.InputDevice;
import android.view.KeyCharacterMap;
import android.view.KeyEvent;
import java.time.Duration;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.CopyOnWriteArrayList;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.concurrent.atomic.AtomicReference;
import org.json.JSONObject;
import org.junit.Test;
import org.junit.runner.RunWith;
import org.robolectric.Robolectric;
import org.robolectric.RobolectricTestRunner;
import org.robolectric.annotation.Config;
import static org.junit.Assert.*;
import static org.robolectric.Shadows.shadowOf;

@RunWith(RobolectricTestRunner.class)
@Config(sdk = {28, 36})
public class RemoteKeyActionsTest {
    private static final Map<String, Integer> MEDIA_KEYS = Map.of(
        "media_play_pause", 85, "media_play", 126, "media_pause", 127, "media_stop", 86,
        "media_next", 87, "media_previous", 88, "media_rewind", 89, "media_fast_forward", 90,
        "media_record", 130);

    @Test public void existingDiagnosticMappingsBecomeOneAction() throws Exception {
        var parsed = configuration(Map.of(
            "keyCode", 165, "enabled", true, "action", "diagnostics_start", "target", "",
            "following", List.of(Map.of("action", "diagnostics_save", "target", "", "delaySeconds", 3))));
        var steps = parsed.binding(165).steps();
        assertEquals(List.of("diagnostics_toggle", "diagnostics_toggle"),
            steps.stream().map(RemoteMappingConfiguration.Step::action).collect(java.util.stream.Collectors.toList()));
        assertEquals(3000, steps.get(1).delayMillis());
    }

    @Test public void ordinaryMediaKeysUseMediaSessionEvenWithConfirmedAdb() throws Exception {
        var service = Robolectric.buildService(LauncherAccessibilityService.class).get();
        confirmAdb(service);
        var audio = shadowOf(service.getSystemService(AudioManager.class));
        try (var remapper = new RemoteButtonRemapper(service, operation -> {
            throw new AssertionError("Ordinary media keys must use the media session");
        })) {
            for (var key : MEDIA_KEYS.entrySet()) {
                for (boolean sequence : new boolean[]{false, true}) {
                    audio.clearDispatchedMediaKeyEvents();
                    trigger(remapper, key, sequence);
                    var events = audio.getDispatchedMediaKeyEvents();
                    assertEquals(key.getKey(), 2, events.size());
                    assertEquals(key.getValue().intValue(), events.get(0).getKeyCode());
                    assertEquals(key.getValue().intValue(), events.get(1).getKeyCode());
                    assertEquals(KeyEvent.ACTION_DOWN, events.get(0).getAction());
                    assertEquals(KeyEvent.ACTION_UP, events.get(1).getAction());
                    assertEquals(events.get(0).getDownTime(), events.get(1).getDownTime());
                    assertEquals("success", RemoteButtonRemapper.status);
                }
            }
        }
    }

    @Test public void keepsFastAdbForEnabledAssignmentsIncludingLaterStepsAndHold() throws Exception {
        var service = Robolectric.buildService(LauncherAccessibilityService.class).get();
        var keep = new AtomicBoolean();
        var policy = new RemoteButtonRemapper.AdbSession() {
            @Override public String run(AdbBridge.Session<String> operation) { throw new AssertionError(); }
            @Override public void setKeepOpen(boolean required) { keep.set(required); }
        };
        var row = new HashMap<String, Object>(Map.of("keyCode", 165, "trigger", "hold", "enabled", true,
            "action", "media_play_pause", "target", ""));
        try (var remapper = new RemoteButtonRemapper(service, policy)) {
            RemoteButtonRemapper.updated(configuration(row));
            assertFalse(keep.get());
            row.put("following", List.of(Map.of("action", "media_play_pause_adb", "target", "", "delaySeconds", 0)));
            RemoteButtonRemapper.updated(configuration(row));
            assertTrue(keep.get());
            row.put("enabled", false);
            RemoteButtonRemapper.updated(configuration(row));
            assertFalse(keep.get());
            row.put("enabled", true);
            RemoteButtonRemapper.updated(RemoteMappingConfiguration.fromMap(Map.of("enabled", false, "bindings", List.of(row))));
            assertFalse(keep.get());
            row.remove("following");
            row.put("action", "adb_shell");
            row.put("target", "echo test");
            RemoteButtonRemapper.updated(configuration(row));
            assertTrue(keep.get());
        }
        assertFalse(keep.get());
    }

    @Test public void shellKeysSendOneExactCommandAndLetItsEchoPass() throws Exception {
        var keys = new HashMap<>(Map.ofEntries(Map.entry("settings", 176), Map.entry("menu", 82), Map.entry("info", 165),
            Map.entry("page_up", 92), Map.entry("page_down", 93), Map.entry("copy", 278), Map.entry("paste", 279),
            Map.entry("channel_up", 166), Map.entry("channel_down", 167), Map.entry("last_channel", 229),
            Map.entry("media_audio_track", 222), Map.entry("captions", 175),
            Map.entry("prog_green", 184), Map.entry("prog_red", 183),
            Map.entry("prog_blue", 186), Map.entry("prog_yellow", 185)));
        MEDIA_KEYS.forEach((action, code) -> keys.put(action + "_adb", code));
        var service = Robolectric.buildService(LauncherAccessibilityService.class).get();
        var audio = shadowOf(service.getSystemService(AudioManager.class));
        var activeRemapper = new AtomicReference<RemoteButtonRemapper>();
        var echoedKey = new AtomicInteger();
        var echoConsumed = new AtomicBoolean();
        var commands = new CopyOnWriteArrayList<String>();
        var shell = new AdbBridge.Shell() {
            @Override public String execute(String command) {
                commands.add(command);
                long downTime = SystemClock.uptimeMillis();
                for (int action : new int[]{KeyEvent.ACTION_DOWN, KeyEvent.ACTION_UP}) {
                    var echo = new KeyEvent(downTime, downTime, action, echoedKey.get(), 0, 0,
                        KeyCharacterMap.VIRTUAL_KEYBOARD, 0, 0, InputDevice.SOURCE_KEYBOARD);
                    if (activeRemapper.get().event(echo)) echoConsumed.set(true);
                }
                return "";
            }
            @Override public void close() {}
        };
        try (var remapper = new RemoteButtonRemapper(service, operation -> operation.run(shell))) {
            activeRemapper.set(remapper);
            for (var key : keys.entrySet()) {
                echoedKey.set(key.getValue());
                for (boolean sequence : new boolean[]{false, true}) {
                    commands.clear();
                    trigger(remapper, key, sequence);
                    awaitCompletion();
                    assertEquals(key.getKey(), "success", RemoteButtonRemapper.status);
                    assertEquals(key.getKey(), List.of(RemoteAdbCommand.bounded("input keyevent " + key.getValue())), commands);
                    assertFalse(key.getKey(), echoConsumed.get());
                    assertTrue(key.getKey(), audio.getDispatchedMediaKeyEvents().isEmpty());
                }
            }
        }
    }

    @Test public void twoPressesDuringColdOpenRunInOrder() throws Exception {
        var service = Robolectric.buildService(LauncherAccessibilityService.class).get();
        var opening = new java.util.concurrent.CountDownLatch(1);
        var ready = new java.util.concurrent.CountDownLatch(1);
        var completed = new java.util.concurrent.CountDownLatch(2);
        var commands = new CopyOnWriteArrayList<String>();
        try (var remapper = new RemoteButtonRemapper(service, operation -> {
            opening.countDown();
            if (!ready.await(3, java.util.concurrent.TimeUnit.SECONDS)) throw new AssertionError("Open timeout");
            return operation.run(command -> {
                commands.add(command);
                completed.countDown();
                return "";
            });
        })) {
            RemoteButtonRemapper.updated(RemoteMappingConfiguration.fromMap(Map.of("enabled", true, "bindings", List.of(
                Map.of("keyCode", 85, "enabled", true, "action", "media_play_pause_adb", "target", ""),
                Map.of("keyCode", 165, "enabled", true, "action", "info", "target", "")))));
            press(remapper, 85);
            assertTrue(opening.await(3, java.util.concurrent.TimeUnit.SECONDS));
            press(remapper, 165);
            ready.countDown();
            assertTrue(completed.await(3, java.util.concurrent.TimeUnit.SECONDS));
            assertEquals(List.of(RemoteAdbCommand.bounded("input keyevent 85"),
                RemoteAdbCommand.bounded("input keyevent 165")), commands);
        }
    }

    @Test public void fastKeyCanFinishWhileCustomAdbCommandIsRunning() throws Exception {
        var service = Robolectric.buildService(LauncherAccessibilityService.class).get();
        var started = new CountDownLatch(1);
        var release = new CountDownLatch(1);
        var played = new CountDownLatch(1);
        var done = new CountDownLatch(1);
        try (var remapper = new RemoteButtonRemapper(service,
                operation -> operation.run(command -> {
                    assertEquals(RemoteAdbCommand.bounded("input keyevent 85"), command);
                    played.countDown();
                    return "";
                }),
                operation -> operation.run(command -> {
                    assertEquals(RemoteAdbCommand.bounded("echo custom"), command);
                    started.countDown();
                    if (!release.await(4, TimeUnit.SECONDS)) throw new AssertionError("Command timed out");
                    done.countDown();
                    return "";
                }))) {
            RemoteButtonRemapper.updated(RemoteMappingConfiguration.fromMap(Map.of("enabled", true, "bindings", List.of(
                Map.of("keyCode", 85, "enabled", true, "action", "media_play_pause_adb", "target", ""),
                Map.of("keyCode", 165, "enabled", true, "action", "adb_shell", "target", "echo custom")))));
            press(remapper, 165);
            assertTrue(started.await(2, TimeUnit.SECONDS));
            press(remapper, 85);
            assertTrue(played.await(2, TimeUnit.SECONDS));
            release.countDown();
            assertTrue(done.await(2, TimeUnit.SECONDS));
        } finally { release.countDown(); }
    }

    @Test public void adbMediaKeysReportTransportFailureWithoutUsingTheMediaSession() throws Exception {
        var service = Robolectric.buildService(LauncherAccessibilityService.class).get();
        var audio = shadowOf(service.getSystemService(AudioManager.class));
        var failAfterSubmitting = new AtomicBoolean();
        var shell = new AdbBridge.Shell() {
            @Override public String execute(String command) {
                throw new IllegalStateException("Connection lost during key command");
            }
            @Override public void close() {}
        };
        try (var remapper = new RemoteButtonRemapper(service, operation -> {
            if (!failAfterSubmitting.get()) throw new IllegalStateException("ADB unavailable");
            return operation.run(shell);
        })) {
            var key = Map.entry("media_play_pause_adb", KeyEvent.KEYCODE_MEDIA_PLAY_PAUSE);
            trigger(remapper, key, false);
            awaitCompletion();
            assertEquals("unavailable", RemoteButtonRemapper.status);
            assertTrue(audio.getDispatchedMediaKeyEvents().isEmpty());

            failAfterSubmitting.set(true);
            trigger(remapper, key, false);
            awaitCompletion();
            assertEquals("unavailable", RemoteButtonRemapper.status);
            assertTrue(audio.getDispatchedMediaKeyEvents().isEmpty());
        }
    }

    @Test public void missingAdbStopsTheSequenceWithAnUnavailableResult() throws Exception {
        RemoteRemapDiagnostics.clear();
        var service = Robolectric.buildService(LauncherAccessibilityService.class).get();
        var audio = shadowOf(service.getSystemService(AudioManager.class));
        try (var remapper = new RemoteButtonRemapper(service, operation -> {
            throw new IllegalStateException("ADB unavailable");
        })) {
            RemoteButtonRemapper.updated(configuration(Map.of("keyCode", 165, "enabled", true, "action", "info", "target", "",
                "following", List.of(Map.of("action", "media_play_pause", "target", "", "delaySeconds", 0)))));
            long time = SystemClock.uptimeMillis();
            for (int action : List.of(KeyEvent.ACTION_DOWN, KeyEvent.ACTION_UP)) {
                var input = physicalEvent(time, action, 165, 0);
                remapper.observeKey(input);
                assertTrue(remapper.event(input));
                org.robolectric.Shadows.shadowOf(android.os.Looper.getMainLooper()).idle();
            }
            awaitCompletion();
            assertEquals("unavailable", RemoteButtonRemapper.status);
            assertTrue(audio.getDispatchedMediaKeyEvents().isEmpty());
            var presses = (List<?>)RemoteRemapDiagnostics.snapshot().get("presses");
            var recorded = (Map<?, ?>)presses.get(0);
            assertEquals(List.of(
                Map.of("action", "info", "result", "unavailable"),
                Map.of("action", "media_play_pause", "result", "not_started")), recorded.get("steps"));
        } finally {
            RemoteRemapDiagnostics.clear();
        }
    }

    private static void trigger(RemoteButtonRemapper remapper, Map.Entry<String, Integer> key,
                                boolean sequence) throws Exception {
        // Use the destination key itself as the source to detect re-entry into the same assignment.
        String action = key.getKey();
        int code = key.getValue();
        var row = new HashMap<String, Object>(Map.of("keyCode", code, "enabled", true, "action", action, "target", ""));
        assertThrows(IllegalArgumentException.class, () -> configuration(
            Map.of("keyCode", code, "enabled", true, "action", action, "target", "unexpected")));
        if (sequence) {
            row.put("action", "pause");
            row.put("target", "0.1");
            row.put("following", List.of(Map.of("action", action, "target", "", "delaySeconds", 0)));
        }
        RemoteButtonRemapper.updated(configuration(row));
        press(remapper, code);
        if (sequence) {
            var main = shadowOf(Looper.getMainLooper());
            main.idleFor(Duration.ofMillis(99));
            assertEquals("idle", RemoteButtonRemapper.status);
            main.idleFor(Duration.ofMillis(1));
        }
    }

    private static RemoteMappingConfiguration configuration(Map<String, Object> row) throws Exception {
        var parsed = RemoteMappingConfiguration.fromMap(Map.of("enabled", true, "bindings", List.of(row)));
        var stored = RemoteMappingStore.decode(new JSONObject(parsed.toMap()));
        assertEquals(parsed.bindings, stored.bindings);
        return stored;
    }

    private static void confirmAdb(LauncherAccessibilityService service) {
        service.getSharedPreferences("adb_connection", 0).edit()
            .putString("connection_snapshot", "{\"status\":\"ready\"}").apply();
    }

    private static void press(RemoteButtonRemapper remapper, int code) {
        long downTime = SystemClock.uptimeMillis();
        assertTrue(remapper.event(physicalEvent(downTime, KeyEvent.ACTION_DOWN, code, 0)));
        assertTrue(remapper.event(physicalEvent(downTime, KeyEvent.ACTION_DOWN, code, 1)));
        assertTrue(remapper.event(physicalEvent(downTime, KeyEvent.ACTION_UP, code, 0)));
        org.robolectric.Shadows.shadowOf(android.os.Looper.getMainLooper()).idle();
        assertFalse(remapper.event(physicalEvent(downTime, KeyEvent.ACTION_UP, code, 0)));
    }

    private static KeyEvent physicalEvent(long downTime, int action, int code, int repeat) {
        return new KeyEvent(downTime, downTime, action, code, repeat, 0, 7, 42, 0, InputDevice.SOURCE_DPAD);
    }

    private static void awaitCompletion() throws InterruptedException {
        var main = shadowOf(Looper.getMainLooper());
        long deadline = System.nanoTime() + Duration.ofSeconds(3).toNanos();
        while ("busy".equals(RemoteButtonRemapper.status) && System.nanoTime() < deadline) {
            Thread.sleep(5);
            main.idle();
        }
    }
}
