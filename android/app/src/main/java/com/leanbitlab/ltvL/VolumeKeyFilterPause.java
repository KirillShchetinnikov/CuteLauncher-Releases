package com.leanbitlab.ltvL;

import android.accessibilityservice.AccessibilityServiceInfo;
import android.os.Handler;
import android.os.SystemClock;
import android.view.accessibility.AccessibilityEvent;
import java.util.function.Consumer;
import java.util.function.Supplier;

/** Native volume owns DOWN/repeat/UP while filtering is temporarily suspended. */
final class VolumeKeyFilterPause implements AutoCloseable {
    static final long PAUSE_MS = 5000, MAX_PAUSE_MS = 60000;
    private final Handler handler;
    private final Supplier<AccessibilityServiceInfo> read;
    private final Consumer<AccessibilityServiceInfo> write;
    private final Runnable cancelHeldActions;
    private final Consumer<Consumer<Boolean>> checkVisible;
    private int probe;
    private boolean filtering;
    boolean filterEnabled() { return filtering; }
    private final Runnable resume = this::resume;
    private boolean requested, temporary, paused, closed;
    private String mode = "off";
    private long duration = PAUSE_MS, deadline;

    VolumeKeyFilterPause(Handler handler, Supplier<AccessibilityServiceInfo> read,
            Consumer<AccessibilityServiceInfo> write, Runnable cancelHeldActions) {
        this(handler, read, write, cancelHeldActions, () -> null);
    }
    VolumeKeyFilterPause(Handler handler, Supplier<AccessibilityServiceInfo> read,
            Consumer<AccessibilityServiceInfo> write, Runnable cancelHeldActions, Supplier<Boolean> visible) {
        this(handler, read, write, cancelHeldActions, done -> done.accept(visible.get()));
    }
    VolumeKeyFilterPause(Handler handler, Supplier<AccessibilityServiceInfo> read,
            Consumer<AccessibilityServiceInfo> write, Runnable cancelHeldActions,
            Consumer<Consumer<Boolean>> checkVisible) {
        this.handler = handler; this.read = read; this.write = write;
        this.cancelHeldActions = cancelHeldActions; this.checkVisible = checkVisible;
    }
    void configure(RemoteMappingConfiguration config) {
        String next = config.enabled ? config.volumeMode : "off";
        long nextDuration = config.volumePauseSeconds * 1000L;
        if (!next.equals(mode) || duration != nextDuration) {
            handler.removeCallbacks(resume); restore();
            mode = next; duration = nextDuration;
        }
    }
    void setDemand(boolean persistent, boolean temporary) {
        requested = persistent || temporary;
        this.temporary = temporary;
        if (!requested || temporary) {
            probe++;
            handler.removeCallbacks(resume);
            paused = false;
        }
        updateFlag();
    }
    boolean paused() { return paused; }
    static boolean panel(String pkg, String name, String resourceId, boolean systemPackage) {
        if (!systemPackage) return false;
        String type = name == null ? "" : name.toLowerCase(java.util.Locale.ROOT);
        String id = resourceId == null ? "" : resourceId.toLowerCase(java.util.Locale.ROOT);
        return type.contains("volume") && (type.contains("dialog") || type.contains("panel") || type.contains("overlay"))
            || id.matches(".*:id/(volume_dialog|volume_dialog_root|volume_panel|volume_panel_root)");
    }
    void event(AccessibilityEvent event) {
        event(event, event != null && panel(String.valueOf(event.getPackageName()),
            String.valueOf(event.getClassName()), null, "com.android.systemui".contentEquals(
                event.getPackageName() == null ? "" : event.getPackageName())));
    }
    void event(AccessibilityEvent event, boolean recognized) {
        if (event != null && event.getEventType() == AccessibilityEvent.TYPE_WINDOW_STATE_CHANGED && recognized)
            panelShown();
    }
    void panelShown() {
        if (closed || !requested || temporary || !(mode.equals("auto") || mode.equals("timed"))) return;
        probe++;
        if (!paused) {
            paused = true;
            deadline = SystemClock.uptimeMillis() + MAX_PAUSE_MS;
            updateFlag();
        }
        schedule(duration);
    }
    private void schedule(long delay) {
        handler.removeCallbacks(resume);
        handler.postDelayed(resume, Math.max(0, Math.min(delay, deadline - SystemClock.uptimeMillis())));
    }
    private void resume() {
        if (closed || !paused || !mode.equals("auto") || SystemClock.uptimeMillis() >= deadline) {
            restore();
            return;
        }
        int request = ++probe;
        // The hard deadline still applies if a vendor window query never returns.
        handler.postAtTime(resume, deadline);
        try {
            checkVisible.accept(visible -> {
                if (request != probe || closed || !paused) return;
                handler.removeCallbacks(resume);
                if (Boolean.TRUE.equals(visible)) schedule(1000); else restore();
            });
        } catch (RuntimeException unavailable) {
            handler.removeCallbacks(resume);
            restore();
        }
    }
    private void restore() {
        if (!paused) return;
        probe++;
        paused = false;
        updateFlag();
    }
    private void updateFlag() {
        AccessibilityServiceInfo info = read.get();
        if (info == null) return;
        int flag = AccessibilityServiceInfo.FLAG_REQUEST_FILTER_KEY_EVENTS;
        boolean enable = !closed && requested && !paused;
        filtering = enable;
        if (enable == ((info.flags & flag) != 0)) return;
        if (enable) info.flags |= flag;
        else info.flags &= ~flag;
        write.accept(info);
        if (!enable) cancelHeldActions.run(); // UP may pass outside this service.
    }
    @Override public void close() {
        closed = true;
        handler.removeCallbacks(resume);
        paused = false;
        updateFlag();
    }
}
