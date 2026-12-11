package com.leanbitlab.ltvL;

import android.content.Context;
import android.os.Process;
import android.os.SystemClock;
import android.util.Log;
import android.view.KeyEvent;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.Map;

/** Passive, explicitly enabled by extended recording in the diagnostic build. */
final class RemoteInputDiagnostics {
    private static final String TAG = "CuteRemoteInput";
    private static final int LIMIT = 512;
    private static final ArrayDeque<Map<String, Object>> events = new ArrayDeque<>();
    private static long session;
    private static int dropped;
    private static volatile boolean active;

    static synchronized void start(Number id) {
        clear();
        if (id == null) return;
        session = id.longValue();
        active = true;
    }

    static synchronized void stop() { active = false; }

    static synchronized void clear() {
        stop();
        session = 0;
        dropped = 0;
        events.clear();
    }

    static void observe(String stage, KeyEvent key, Boolean handled) {
        if (!active || !RemoteKeyRepeatGuard.isNavigationKey(key.getKeyCode())) return;
        record(stage, key, handled, SystemClock.uptimeMillis(), -1, false, false);
    }

    static boolean tracing(KeyEvent key) {
        return active && RemoteKeyRepeatGuard.isNavigationKey(key.getKeyCode());
    }

    static void filterEvent(KeyEvent key, boolean handled, long received, long startNanos,
                            boolean filtering, boolean remapping) {
        long durationUs = (System.nanoTime() - startNanos) / 1000;
        record("accessibility", key, handled, received, durationUs, filtering, remapping);
    }

    private static synchronized void record(String stage, KeyEvent key, Boolean handled,
            long received, long durationUs, boolean filtering, boolean remapping) {
        if (!active || NativeShellDiagnostics.activeGeneration() == 0) return;
        var event = new LinkedHashMap<String, Object>();
        event.put("stage", stage);
        event.put("observedAtMs", System.currentTimeMillis());
        event.put("eventUptimeMs", key.getEventTime());
        event.put("receivedUptimeMs", received);
        event.put("deliveryMs", received - key.getEventTime());
        if (durationUs >= 0) {
            event.put("handlerUs", durationUs);
            event.put("filterEnabled", filtering);
            event.put("remapperEnabled", remapping);
        }
        event.put("downUptimeMs", key.getDownTime());
        event.put("keyCode", key.getKeyCode());
        event.put("action", key.getAction());
        event.put("repeat", key.getRepeatCount());
        event.put("deviceId", key.getDeviceId());
        event.put("scanCode", key.getScanCode());
        event.put("source", key.getSource());
        event.put("flags", key.getFlags());
        if (handled != null) event.put("handled", handled);
        if (events.size() == LIMIT) {
            events.removeFirst();
            dropped++;
        }
        events.addLast(event);
        // Never synchronously format or write logcat from the global key filter.
        if (durationUs < 0) Log.i(TAG, "session=" + session + " " + event);
    }

    static synchronized Map<String, Object> snapshot() {
        return Map.of("events", new ArrayList<>(events), "dropped", dropped);
    }

    static Map<String, Object> adbLog(Context context) {
        final long id;
        synchronized (RemoteInputDiagnostics.class) { id = session; }
        if (id == 0) return Map.of("status", "noRecording");
        try {
            String command = "logcat -d --pid=" + Process.myPid()
                    + " -v brief -s " + TAG + ":I '*:S'"
                    + " | grep -F 'session=" + id + " ' | tail -n 128";
            var output = AdbBridge.recentSession(context, shell -> shell.execute(command));
            var lines = new ArrayList<String>();
            String marker = "session=" + id + " ";
            for (String line : output.split("\\r?\\n")) {
                if (line.contains(marker) && lines.size() < 128) lines.add(line);
            }
            return lines.isEmpty() ? Map.of("status", "empty") : Map.of("status", "ok", "lines", lines);
        } catch (Exception | LinkageError failure) {
            return Map.of("status", "unavailable");
        }
    }
}
