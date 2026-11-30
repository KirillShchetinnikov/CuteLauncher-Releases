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
    @Test public void mediaKeysDispatchOneDownUpPairWithoutAdb() throws Exception {
        var keys = Map.of(
            "media_play_pause", 85, "media_stop", 86, "media_next", 87, "media_previous", 88,
            "media_rewind", 89, "media_fast_forward", 90, "media_record", 130);
        var service = Robolectric.buildService(LauncherAccessibilityService.class).get();
        var audio = shadowOf(service.getSystemService(AudioManager.class));
        try (var remapper = new RemoteButtonRemapper(service, operation -> {
            throw new AssertionError("Media-session keys must not use ADB");
        })) {
            for (var key : keys.entrySet()) {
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

    @Test public void shellKeysSendOneExactCommandAndLetItsEchoPass() throws Exception {
        var keys = Map.ofEntries(Map.entry("settings", 176), Map.entry("menu", 82), Map.entry("info", 165),
            Map.entry("page_up", 92), Map.entry("page_down", 93), Map.entry("copy", 278), Map.entry("paste", 279),
            Map.entry("channel_up", 166), Map.entry("channel_down", 167), Map.entry("last_channel", 229),
            Map.entry("media_audio_track", 222), Map.entry("captions", 175));
        var service = Robolectric.buildService(LauncherAccessibilityService.class).get();
        var activeRemapper = new AtomicReference<RemoteButtonRemapper>();
        var echoedKey = new AtomicInteger();
        var echoConsumed = new AtomicBoolean();
        var commands = new CopyOnWriteArrayList<String>();
        var shell = new AdbBridge.Shell() {
            @Override public String execute(String command) {
                if (command.equals("id -u")) return "2000";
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
                }
            }
        }
    }

    @Test public void missingAdbStopsTheSequenceWithAnUnavailableResult() throws Exception {
        var service = Robolectric.buildService(LauncherAccessibilityService.class).get();
        var audio = shadowOf(service.getSystemService(AudioManager.class));
        try (var remapper = new RemoteButtonRemapper(service, operation -> {
            throw new IllegalStateException("ADB unavailable");
        })) {
            RemoteButtonRemapper.updated(configuration(Map.of("keyCode", 165, "enabled", true, "action", "info", "target", "",
                "following", List.of(Map.of("action", "media_play_pause", "target", "", "delaySeconds", 0)))));
            press(remapper, 165);
            awaitCompletion();
            assertEquals("unavailable", RemoteButtonRemapper.status);
            assertTrue(audio.getDispatchedMediaKeyEvents().isEmpty());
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

    private static void press(RemoteButtonRemapper remapper, int code) {
        long downTime = SystemClock.uptimeMillis();
        assertTrue(remapper.event(physicalEvent(downTime, KeyEvent.ACTION_DOWN, code, 0)));
        assertTrue(remapper.event(physicalEvent(downTime, KeyEvent.ACTION_DOWN, code, 1)));
        assertTrue(remapper.event(physicalEvent(downTime, KeyEvent.ACTION_UP, code, 0)));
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
