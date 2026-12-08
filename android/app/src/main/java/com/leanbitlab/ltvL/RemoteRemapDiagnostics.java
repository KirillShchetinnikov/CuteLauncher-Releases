package com.leanbitlab.ltvL;

import android.os.SystemClock;
import android.view.KeyEvent;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/** Recent configured button presses in the current process, accessed on the main thread. */
final class RemoteRemapDiagnostics {
    private static final int CAPACITY = 32;
    private static final Map<Key, Press> presses = new LinkedHashMap<>();
    private static long dropped;

    private record Key(int deviceId, int keyCode, long downTime) {
        static Key from(KeyEvent event) {
            return new Key(event.getDeviceId(), event.getKeyCode(), event.getDownTime());
        }
    }

    static void observe(KeyEvent event) {
        boolean down = event.getAction() == KeyEvent.ACTION_DOWN && event.getRepeatCount() == 0;
        if (!down && event.getAction() != KeyEvent.ACTION_UP) return;
        Key key = Key.from(event);
        Press press = presses.get(key);
        if (press == null) {
            if (presses.size() == CAPACITY) {
                var oldest = presses.keySet().iterator();
                oldest.next();
                oldest.remove();
                dropped++;
            }
            press = new Press(key.keyCode(), SystemClock.elapsedRealtime());
            presses.put(key, press);
        }
        if (down) press.receivedDown = true;
        else {
            press.receivedUp = true;
            press.cancelledUp = event.isCanceled();
        }
    }

    static Press find(KeyEvent event) { return presses.get(Key.from(event)); }

    static Map<String, Object> snapshot() {
        var rows = new ArrayList<Map<String, Object>>(presses.size());
        for (Press press : presses.values()) rows.add(press.snapshot());
        return Map.of("presses", rows, "dropped", dropped);
    }

    static void clear() {
        presses.clear();
        dropped = 0;
    }

    static void serviceClosed() {
        for (Press press : presses.values()) press.interruptPending();
    }

    private static final class Step {
        private final String action;
        private String result = "not_started";
        private String launchRoute, launchReason;

        Step(String action) { this.action = action; }

        Map<String, Object> snapshot() {
            if (launchRoute == null) return Map.of("action", action, "result", result);
            return Map.of("action", action, "result", result, "launchRoute", launchRoute, "launchReason", launchReason);
        }
    }

    static final class Press {
        private final int keyCode;
        private final long elapsedRealtimeMs;
        private boolean receivedDown, receivedUp, cancelledUp, handledByRemapper;
        private String trigger = "none";
        private final List<Step> steps = new ArrayList<>();

        private Press(int keyCode, long elapsedRealtimeMs) {
            this.keyCode = keyCode;
            this.elapsedRealtimeMs = elapsedRealtimeMs;
        }

        void handled() { handledByRemapper = true; }

        void select(RemoteMappingConfiguration.Binding binding) {
            trigger = binding.trigger();
            steps.clear();
            for (var step : binding.steps()) steps.add(new Step(step.action()));
        }

        void result(int index, String result) { steps.get(index).result = result; }

        void launch(int index, String route, String reason) {
            Step step = steps.get(index);
            step.launchRoute = route;
            step.launchReason = reason;
        }

        void cancelUnstarted() {
            for (Step step : steps) {
                if (step.result.equals("not_started")) step.result = "cancelled";
            }
        }

        private void interruptPending() {
            for (Step step : steps) {
                if (step.result.equals("pending")) step.result = "interrupted";
            }
        }

        private Map<String, Object> snapshot() {
            var history = new ArrayList<Map<String, Object>>(steps.size());
            for (Step step : steps) history.add(step.snapshot());
            return Map.of("keyCode", keyCode, "elapsedRealtimeMs", elapsedRealtimeMs,
                "receivedDown", receivedDown, "receivedUp", receivedUp, "cancelledUp", cancelledUp,
                "handledByRemapper", handledByRemapper, "trigger", trigger, "steps", history);
        }
    }
}
