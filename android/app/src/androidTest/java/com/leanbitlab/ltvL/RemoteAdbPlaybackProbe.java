package com.leanbitlab.ltvL;

import android.app.Activity;
import android.app.Instrumentation;
import android.content.Context;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.ParcelFileDescriptor;
import android.os.SystemClock;
import android.view.KeyEvent;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.Executors;
import java.util.concurrent.Future;
import java.util.concurrent.TimeUnit;
import java.util.regex.Pattern;

/** Drive the production remapper with a foreground player, without modifying saved mappings. */
public final class RemoteAdbPlaybackProbe extends Instrumentation {
    private RemoteButtonRemapper remapper;
    private boolean backgroundLoad;

    @Override public void onCreate(Bundle args) {
        super.onCreate(args);
        backgroundLoad = "1".equals(args.getString("background"));
        start();
    }

    private static final class TestService extends LauncherAccessibilityService {
        TestService(Context context) { attachBaseContext(context); }
    }

    private String shell(String command) throws Exception {
        var automation = getUiAutomation(android.app.UiAutomation.FLAG_DONT_SUPPRESS_ACCESSIBILITY_SERVICES);
        try (var input = new ParcelFileDescriptor.AutoCloseInputStream(automation.executeShellCommand(command))) {
            return new String(input.readAllBytes(), StandardCharsets.UTF_8);
        }
    }

    private static List<String> playbackEvents(String audioDump, String playerId) {
        var events = new ArrayList<String>();
        var pattern = Pattern.compile("(?m)^.*player piid:" + playerId + " event:(?:paused|started)$");
        var matcher = pattern.matcher(audioDump);
        while (matcher.find()) events.add(matcher.group());
        return events;
    }

    @Override public void onStart() {
        var report = new Bundle();
        int result = Activity.RESULT_CANCELED;
        var worker = Executors.newSingleThreadExecutor();
        try {
            if (!Build.HARDWARE.contains("ranchu") && !Build.HARDWARE.contains("goldfish"))
                throw new IllegalStateException("Emulator required");
            String pid = shell("pidof -s ar.tvplayer.tv").trim();
            String audio = shell("dumpsys audio");
            var player = Pattern.compile("AudioPlaybackConfiguration piid:(\\d+)[^\\n]* u/pid:\\d+/"
                + Pattern.quote(pid) + " state:started").matcher(audio);
            if (!player.find()) throw new IllegalStateException("Start playback in TiviMate first");
            String playerId = player.group(1);
            var previousEvents = playbackEvents(audio, playerId);
            var config = RemoteMappingConfiguration.fromMap(Map.of("enabled", true, "bindings", List.of(
                Map.of("keyCode", 165, "enabled", true, "action", "media_play_pause_adb", "target", ""))));
            runOnMainSync(() -> {
                remapper = new RemoteButtonRemapper(new TestService(getTargetContext()));
                RemoteButtonRemapper.updated(config);
            });
            double[] times = new double[30];
            var main = new Handler(Looper.getMainLooper());
            Future<?> background = null;
            if (backgroundLoad) {
                var acquired = new CountDownLatch(1);
                background = worker.submit(() -> AdbBridge.recentSession(getTargetContext(), adb -> {
                    adb.execute("id -u");
                    acquired.countDown();
                    return adb.execute("sleep 3");
                }));
                if (!acquired.await(15, TimeUnit.SECONDS)) throw new AssertionError("Background ADB unavailable");
            }
            for (int i = 0; i < times.length; i++) {
                var accepted = new CountDownLatch(1);
                long[] start = new long[1];
                main.post(() -> {
                    start[0] = SystemClock.elapsedRealtimeNanos();
                    if (remapper.event(new KeyEvent(KeyEvent.ACTION_DOWN, 165))
                            && remapper.event(new KeyEvent(KeyEvent.ACTION_UP, 165))
                            && "busy".equals(RemoteButtonRemapper.status)) accepted.countDown();
                });
                if (!accepted.await(3, TimeUnit.SECONDS)) throw new AssertionError("Press not accepted");
                while ("busy".equals(RemoteButtonRemapper.status)
                        && SystemClock.elapsedRealtimeNanos() - start[0] < 20_000_000_000L) SystemClock.sleep(1);
                times[i] = (SystemClock.elapsedRealtimeNanos() - start[0]) / 1e6;
                if (!"success".equals(RemoteButtonRemapper.status))
                    throw new AssertionError("Press " + (i + 1) + ": " + RemoteButtonRemapper.status);
                SystemClock.sleep(250);
            }
            double[] warm = Arrays.copyOfRange(times, 1, times.length);
            if (background != null) background.get(5, TimeUnit.SECONDS);
            Arrays.sort(warm);
            var events = playbackEvents(shell("dumpsys audio"), playerId);
            events.removeAll(previousEvents);
            if (events.size() != times.length) throw new AssertionError("Player transitions: " + events.size());
            for (int i = 0; i < events.size(); i++) {
                if (!events.get(i).endsWith(i % 2 == 0 ? "event:paused" : "event:started"))
                    throw new AssertionError("Unexpected player transition " + (i + 1));
            }
            double[] polls = new double[30];
            for (int i = 0; i < polls.length; i++) {
                long start = SystemClock.elapsedRealtimeNanos();
                String value = AdbBridge.recentSession(getTargetContext(), adb -> adb.execute("echo poll"));
                if (!"poll".equals(value.trim())) throw new AssertionError("Invalid poll response");
                polls[i] = (SystemClock.elapsedRealtimeNanos() - start) / 1e6;
            }
            Arrays.sort(polls);
            report.putString("stream", String.format(Locale.ROOT,
                "30 presses: first %.1f ms, median of following 29 %.1f ms. TiviMate paused/resumed 15 times. "
                    + "Background load: %b. Median of 30 polls: %.1f ms.%n",
                times[0], warm[14], backgroundLoad, (polls[14] + polls[15]) / 2));
            result = Activity.RESULT_OK;
        } catch (Throwable failure) {
            report.putString("stream", "FAIL " + failure);
        } finally {
            worker.shutdownNow();
            if (remapper != null) runOnMainSync(remapper::close);
            finish(result, report);
        }
    }
}
