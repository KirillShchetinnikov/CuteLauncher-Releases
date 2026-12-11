package com.leanbitlab.ltvL;

import android.accessibilityservice.AccessibilityService;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.res.Configuration;
import android.view.KeyEvent;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.view.accessibility.AccessibilityEvent;
import java.util.concurrent.ArrayBlockingQueue;
import java.util.concurrent.RejectedExecutionException;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;
import androidx.annotation.NonNull;

public class LauncherAccessibilityService extends AccessibilityService {
    static final String HOME_CONTROL = "launcher_control", OVERRIDE_HOME = "override_home";
    private RemoteButtonRemapper remapper;
    private VolumeOverlay volumeOverlay;
    private SleepTimerOverlay sleepTimerOverlay;
    private OverlayReadoutLayout readoutLayout;
    private VolumeKeyFilterPause volumePause;
    private VolumeKeyRepeater volumeRepeater;
    private int volumeWindowId = -1;
    private final Handler main = new Handler(Looper.getMainLooper());
    private int volumeGeneration;
    private final ThreadPoolExecutor windows = new ThreadPoolExecutor(0, 1, 15, TimeUnit.SECONDS,
            new ArrayBlockingQueue<>(4));
    private boolean volumeWatchEnabled, remapperEnabled;
    private SharedPreferences homeControl;
    private final SharedPreferences.OnSharedPreferenceChangeListener homeControlChanged = (preferences, key) -> {
        if (key == null || OVERRIDE_HOME.equals(key)) refreshKeyFilter();
    };
    private final java.util.Map<String, Boolean> systemPackages = new java.util.LinkedHashMap<>();
    static void volumeConfigured(RemoteMappingConfiguration config) {
        var service = active.get();
        if (service == null || service.volumePause == null) return;
        service.volumeGeneration++;
        service.remapperEnabled = config.enabled;
        service.refreshKeyFilter();
        service.volumePause.configure(config);
        service.volumeRepeater.configure(config);
        service.volumeWatchEnabled = config.enabled && (config.volumeMode.equals("auto") || config.volumeMode.equals("timed"));
    }
    static boolean homeOverrideEnabled(Context context) {
        return context.getSharedPreferences(HOME_CONTROL, MODE_PRIVATE).getBoolean(OVERRIDE_HOME, false);
    }
    static void keyFilterDemandChanged() {
        var service = active.get();
        if (service != null) service.refreshKeyFilter();
    }
    private void refreshKeyFilter() {
        if (volumePause != null) volumePause.setDemand(remapperEnabled || homeOverrideEnabled(this),
            RemoteButtonLearning.active() || RemoteButtonsBridge.capturing());
    }
    private Boolean volumeVisible(int windowId) {
        if (windowId < 0 || (getServiceInfo().getCapabilities()
                & android.accessibilityservice.AccessibilityServiceInfo.CAPABILITY_CAN_RETRIEVE_WINDOW_CONTENT) == 0) return null;
        var windows = getWindows();
        if (windows.isEmpty()) return null;
        for (var window : windows) if (window.getId() == windowId) return true;
        return false;
    }
    private boolean systemPackage(String pkg) {
        if (pkg == null) return false;
        Boolean known = systemPackages.get(pkg);
        if (known != null) return known;
        boolean system = false;
        try {
            system = (getPackageManager().getApplicationInfo(pkg, 0).flags
                & (android.content.pm.ApplicationInfo.FLAG_SYSTEM | android.content.pm.ApplicationInfo.FLAG_UPDATED_SYSTEM_APP)) != 0;
        } catch (android.content.pm.PackageManager.NameNotFoundException ignored) { }
        if (systemPackages.size() >= 32) systemPackages.remove(systemPackages.keySet().iterator().next());
        systemPackages.put(pkg, system); return system;
    }
    private boolean volumePanel(AccessibilityEvent event) {
        String pkg = event.getPackageName() == null ? null : event.getPackageName().toString();
        String name = event.getClassName() == null ? null : event.getClassName().toString();
        if (!systemPackage(pkg)) return false;
        if (VolumeKeyFilterPause.panel(pkg, name, null, true)) return true;
        // Only inspect metadata of the event source, never walk another app's UI tree.
        android.view.accessibility.AccessibilityNodeInfo source = event.getSource();
        if (source == null) return false;
        try { return VolumeKeyFilterPause.panel(pkg, name, source.getViewIdResourceName(), true); }
        finally { source.recycle(); }
    }
    private RemotePanelWindow panel;
    private RemotePanelWindow recents;
    static boolean closeRecentsIfOpen() {
        var service = active.get();
        if (service == null || service.recents == null || !service.recents.isOpen()) return false;
        service.recents.requestClose();
        return true;
    }
    static boolean showRecents() {
        var service = active.get();
        if (service == null) return false;
        if (service.panel != null) service.panel.close();
        if (service.recents == null) service.recents = new RemotePanelWindow(service, true);
        return service.recents.toggle();
    }
    RemotePanelLaunchPolicy.ToggleResult togglePanel() {
        if (recents != null) recents.close();
        return MainActivity.remotePanelPolicy.toggle(panel != null && panel.isOpen(), () -> {
            if (panel == null) panel = new RemotePanelWindow(this);
            return panel.toggle();
        }, MainActivity::panelBlocked);
    }
    static boolean showPanel() {
        var service = active.get();
        return service != null && service.togglePanel() == RemotePanelLaunchPolicy.ToggleResult.TOGGLED;
    }
    void dismissPanel() { if (panel != null) panel.requestClose(); if (recents != null) recents.requestClose(); }
    static void homeOpened() {
        var service = active.get();
        if (service != null) service.dismissPanel();
    }
    private static volatile java.lang.ref.WeakReference<LauncherAccessibilityService> active = new java.lang.ref.WeakReference<>(null);
    @Override protected void onServiceConnected() {
        super.onServiceConnected();
        disconnectKeyHandling();
        active = new java.lang.ref.WeakReference<>(this);
        PermissionRecoveryScheduler.serviceConnected(this);
        var info = getServiceInfo();
        info.eventTypes |= android.view.accessibility.AccessibilityEvent.TYPE_WINDOW_STATE_CHANGED
            | android.view.accessibility.AccessibilityEvent.TYPE_WINDOWS_CHANGED; // Keep framework window cache current.
        info.packageNames = null; // Vendor SystemUI packages differ; validate system ownership per event.
        info.flags |= android.accessibilityservice.AccessibilityServiceInfo.FLAG_RETRIEVE_INTERACTIVE_WINDOWS
            | android.accessibilityservice.AccessibilityServiceInfo.FLAG_REPORT_VIEW_IDS;
        setServiceInfo(info);
        volumePause = new VolumeKeyFilterPause(main, this::getServiceInfo, this::setServiceInfo, () -> {
            if (remapper != null) remapper.filterPaused();
            RemoteButtonLearning.reset();
        }, callback -> {
            int windowId = volumeWindowId;
            try {
                windows.execute(() -> {
                    boolean visible;
                    try { visible = Boolean.TRUE.equals(volumeVisible(windowId)); }
                    catch (RuntimeException unavailable) { visible = false; }
                    boolean result = visible;
                    main.post(() -> callback.accept(result));
                });
            } catch (RejectedExecutionException busy) {
                callback.accept(false);
            }
        });
        volumeRepeater = new VolumeKeyRepeater(main, direction -> {
            var audio = getSystemService(android.media.AudioManager.class);
            if (audio != null) audio.adjustSuggestedStreamVolume(direction, android.media.AudioManager.USE_DEFAULT_STREAM_TYPE,
                android.media.AudioManager.FLAG_SHOW_UI);
        });
        closeOverlays();
        remapper = new RemoteButtonRemapper(this);
        homeControl = getSharedPreferences(HOME_CONTROL, MODE_PRIVATE);
        homeControl.registerOnSharedPreferenceChangeListener(homeControlChanged);
        refreshKeyFilter();
        readoutLayout = new OverlayReadoutLayout(this);
        volumeOverlay = new VolumeOverlay(this, this::readoutsBlocked, readoutLayout.volume);
        sleepTimerOverlay = new SleepTimerOverlay(this, this::readoutsBlocked, readoutLayout.timer);
        RemoteButtonsBridge.serviceChanged();
    }

    static void launcherVisibilityChanged(boolean visible) {
        var service = active.get();
        if (service == null) return;
        if (visible) {
            service.dismissPanel();
            service.hideVolumeOverlay();
        }
        service.refreshSleepTimerOverlay();
    }

    static void overlayAnchorsChanged() {
        var service = active.get();
        if (service != null && service.readoutLayout != null) service.readoutLayout.refresh();
    }

    static void overlayPanelStyleChanged(@NonNull OverlayPanelStyle style) {
        var service = active.get();
        if (service != null && service.readoutLayout != null) service.readoutLayout.setPanelStyle(style);
    }

    @Override public void onConfigurationChanged(@NonNull Configuration configuration) {
        super.onConfigurationChanged(configuration);
        if (readoutLayout != null) readoutLayout.configurationChanged();
    }

    void hideVolumeOverlay() {
        if (volumeOverlay != null) volumeOverlay.hide();
    }

    private boolean blackScreenVisible() { return remapper != null && remapper.blackScreenVisible(); }

    private boolean readoutsBlocked() {
        return MainActivity.remotePanelPolicy.launcherVisible() || blackScreenVisible();
    }

    void blackScreenVisibilityChanged() {
        refreshSleepTimerOverlay();
    }

    private void refreshSleepTimerOverlay() {
        if (sleepTimerOverlay != null) sleepTimerOverlay.refresh();
    }

    private void closeOverlays() {
        if (readoutLayout != null) { readoutLayout.close(); readoutLayout = null; }
        if (volumeOverlay != null) { volumeOverlay.close(); volumeOverlay = null; }
        if (sleepTimerOverlay != null) { sleepTimerOverlay.close(); sleepTimerOverlay = null; }
    }

    @Override public boolean onUnbind(@NonNull Intent intent) {
        closeOverlays();
        disconnectKeyHandling();
        return super.onUnbind(intent);
    }

    private void disconnectKeyHandling() {
        if (homeControl != null) {
            homeControl.unregisterOnSharedPreferenceChangeListener(homeControlChanged);
            homeControl = null;
        }
        if (active.get() == this) {
            active.clear();
            RemoteButtonLearning.reset();
            RemoteButtonsBridge.serviceChanged();
        }
        if (volumePause != null) { volumePause.close(); volumePause = null; }
        if (volumeRepeater != null) { volumeRepeater.close(); volumeRepeater = null; }
        if (remapper != null) { remapper.close(); remapper = null; }
        volumeGeneration++;
        volumeWatchEnabled = remapperEnabled = false;
        volumeWindowId = -1;
    }

    static boolean connected() { return active.get() != null; }
    @Override public void onDestroy() {
        closeOverlays();
        disconnectKeyHandling();
        windows.shutdown();
        if (recents != null) { recents.close(); recents = null; }
        if (panel != null) { panel.close(); panel = null; }
        super.onDestroy();
    }
    static boolean canSleep() {
        LauncherAccessibilityService service = active.get();
        try {
            return service != null && (android.os.Build.VERSION.SDK_INT < 30 || service.getSystemActions().stream()
                .anyMatch(action -> action.getId() == GLOBAL_ACTION_LOCK_SCREEN));
        } catch (RuntimeException e) { return false; }
    }
    static boolean sleep() {
        LauncherAccessibilityService service = active.get();
        try { return service != null && service.performGlobalAction(GLOBAL_ACTION_LOCK_SCREEN); }
        catch (RuntimeException e) { return false; }
    }
    @Override
    public void onAccessibilityEvent(AccessibilityEvent event) {
        if (!volumeWatchEnabled || volumePause == null || event == null ||
                event.getEventType() != AccessibilityEvent.TYPE_WINDOW_STATE_CHANGED) return;
        // The framework recycles the original on return. Only the worker touches the copy.
        var copy = AccessibilityEvent.obtain(event);
        int generation = volumeGeneration;
        int windowId = event.getWindowId();
        long received = SystemClock.uptimeMillis();
        try {
            windows.execute(() -> {
                try {
                    if (!volumePanel(copy)) return;
                    main.post(() -> {
                        if (generation != volumeGeneration || volumePause == null ||
                                SystemClock.uptimeMillis() - received > 1000) return;
                        volumeWindowId = windowId;
                        volumePause.panelShown();
                    });
                } catch (RuntimeException unavailable) {
                    // The window or service may already be gone.
                } finally {
                    copy.recycle();
                }
            });
        } catch (RejectedExecutionException busy) {
            copy.recycle();
        }
    }

    @Override
    public void onInterrupt() {
        if (remapper != null) remapper.interrupt();
        if (volumeRepeater != null) volumeRepeater.stop();
    }

    @Override
    protected boolean onKeyEvent(KeyEvent event) {
        boolean trace = RemoteInputDiagnostics.tracing(event);
        long received = trace ? SystemClock.uptimeMillis() : 0;
        long start = trace ? System.nanoTime() : 0;
        RemoteKeyRepeatGuard.INSTANCE.observeRelease(event);
        boolean handled;
        switch (event.getKeyCode()) {
            case KeyEvent.KEYCODE_DPAD_UP, KeyEvent.KEYCODE_DPAD_DOWN,
                 KeyEvent.KEYCODE_DPAD_LEFT, KeyEvent.KEYCODE_DPAD_RIGHT -> {
                // Directions cannot be assigned. Keep physical repeats and the original UP intact.
                if (RemoteButtonsBridge.capturing()) RemoteButtonsBridge.observe(event);
                handled = false;
            }
            default -> {
                if (remapper != null) remapper.observeKey(event);
                handled = handleLauncherKey(event);
            }
        }
        if (trace) RemoteInputDiagnostics.filterEvent(event, handled, received, start,
                volumePause != null && volumePause.filterEnabled(), remapperEnabled);
        return handled;
    }

    private boolean handleLauncherKey(KeyEvent event) {
        if (volumeRepeater != null && volumeRepeater.event(event)) return true;
        if (volumePause != null && volumePause.paused()) return false;
        RemoteButtonsBridge.observe(event);
        if (remapper != null && remapper.confirmingPower()) {
            if (remapper.event(event)) return true;
            // Let the dialog receive Back and D-pad, even over an open launcher panel.
            if (event.getKeyCode() != KeyEvent.KEYCODE_HOME) return false;
            remapper.cancelPowerConfirmation();
        } else {
            if (remapper != null && remapper.dismissBlackScreenOnBack(event)) return true;
            if (recents != null && recents.event(event)) return true;
            if (panel != null && panel.event(event)) return true;
            if (remapper != null && remapper.event(event)) return true;
            if (RemoteButtonLearning.event(event)) return true;
        }
        if (event.getKeyCode() == KeyEvent.KEYCODE_HOME && homeOverrideEnabled(this)) {
            if (event.getAction() == KeyEvent.ACTION_DOWN) {
                Intent intent = new Intent(this, MainActivity.class);
                intent.putExtra("return_home", true);
                intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_CLEAR_TOP);
                startActivity(intent);
            }
            return true; // Consume Home key event
        }
        return super.onKeyEvent(event);
    }
}
