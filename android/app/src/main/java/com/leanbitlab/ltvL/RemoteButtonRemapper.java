package com.leanbitlab.ltvL;

import android.content.Intent;
import android.media.AudioManager;
import android.os.Handler;
import android.os.Looper;
import android.os.PowerManager;
import android.os.SystemClock;
import android.view.InputDevice;
import android.view.KeyCharacterMap;
import android.view.KeyEvent;
import android.widget.Toast;
import static android.accessibilityservice.AccessibilityService.*;
import java.util.Map;
import java.util.concurrent.*;

/** Service-owned executor. No action depends on the Flutter engine being alive. */
final class RemoteButtonRemapper implements AutoCloseable {
    private static final Map<String, Integer> ADB_KEY_CODES = Map.ofEntries(
        Map.entry("settings", KeyEvent.KEYCODE_SETTINGS),
        Map.entry("menu", KeyEvent.KEYCODE_MENU),
        Map.entry("info", KeyEvent.KEYCODE_INFO),
        Map.entry("page_up", KeyEvent.KEYCODE_PAGE_UP),
        Map.entry("page_down", KeyEvent.KEYCODE_PAGE_DOWN),
        Map.entry("copy", KeyEvent.KEYCODE_COPY),
        Map.entry("paste", KeyEvent.KEYCODE_PASTE),
        Map.entry("channel_up", KeyEvent.KEYCODE_CHANNEL_UP),
        Map.entry("channel_down", KeyEvent.KEYCODE_CHANNEL_DOWN),
        Map.entry("last_channel", KeyEvent.KEYCODE_LAST_CHANNEL),
        Map.entry("media_audio_track", KeyEvent.KEYCODE_MEDIA_AUDIO_TRACK),
        Map.entry("captions", KeyEvent.KEYCODE_CAPTIONS),
        Map.entry("prog_green", KeyEvent.KEYCODE_PROG_GREEN),
        Map.entry("prog_red", KeyEvent.KEYCODE_PROG_RED),
        Map.entry("prog_blue", KeyEvent.KEYCODE_PROG_BLUE),
        Map.entry("prog_yellow", KeyEvent.KEYCODE_PROG_YELLOW));
    private static final Map<String, Integer> MEDIA_KEY_CODES = Map.of(
        "media_play_pause", KeyEvent.KEYCODE_MEDIA_PLAY_PAUSE,
        "media_play", KeyEvent.KEYCODE_MEDIA_PLAY,
        "media_pause", KeyEvent.KEYCODE_MEDIA_PAUSE,
        "media_stop", KeyEvent.KEYCODE_MEDIA_STOP,
        "media_next", KeyEvent.KEYCODE_MEDIA_NEXT,
        "media_previous", KeyEvent.KEYCODE_MEDIA_PREVIOUS,
        "media_rewind", KeyEvent.KEYCODE_MEDIA_REWIND,
        "media_fast_forward", KeyEvent.KEYCODE_MEDIA_FAST_FORWARD,
        "media_record", KeyEvent.KEYCODE_MEDIA_RECORD);

    private static RemoteButtonRemapper current;
    static boolean editing;
    static volatile String status = "idle";
    private final LauncherAccessibilityService service;
    private final AdbSession fastSession;
    private final AdbSession manualSession;
    private final BlackScreenWindow blackScreen;
    private final TvPowerConfirmation powerConfirmation;
    private final ScreenshotNotice screenshotNotice;
    private Toast errorToast;
    private final Handler main = new Handler(Looper.getMainLooper());
    private final ExecutorService storage = Executors.newSingleThreadExecutor();
    private final ThreadPoolExecutor power = new ThreadPoolExecutor(1, 1, 30, TimeUnit.SECONDS,
        new SynchronousQueue<>(), new ThreadPoolExecutor.AbortPolicy());
    private final ThreadPoolExecutor launchQueries = boundedWorker();
    private final ThreadPoolExecutor adbKeys = boundedWorker();
    private final ThreadPoolExecutor adbCommands = boundedWorker();
    private static ThreadPoolExecutor boundedWorker() {
        var worker = new ThreadPoolExecutor(1, 1, 30, TimeUnit.SECONDS, new ArrayBlockingQueue<>(2));
        worker.allowCoreThreadTimeOut(true);
        return worker;
    }
    private final ThreadPoolExecutor network = new ThreadPoolExecutor(1, 1, 30, TimeUnit.SECONDS,
        new ArrayBlockingQueue<>(2), new ThreadPoolExecutor.AbortPolicy());
    private final RemoteMappingPolicy policy = new RemoteMappingPolicy();
    private volatile RemoteMappingConfiguration configuration = RemoteMappingConfiguration.empty();
    private volatile boolean closed;
    private volatile int injectingKeyCode = KeyEvent.KEYCODE_UNKNOWN;
    private int generation;
    private Execution recentsRequest;
    private Execution screenshotRequest;
    private Runnable pendingScreenshot;
    private final ConcurrentMap<String, Sequence> sequences = new ConcurrentHashMap<>();
    private static final class Sequence {
        private final RemoteRemapDiagnostics.Press press;
        Sequence(RemoteRemapDiagnostics.Press press) { this.press = press; }
        void cancelUnstarted() { if (press != null) press.cancelUnstarted(); }
    }
    private record Execution(RemoteMappingConfiguration.Binding mapping, int index, Sequence token,
                             RemoteRemapDiagnostics.Press press) {
        String action() { return mapping.steps().get(index).action(); }
        String target() { return mapping.steps().get(index).target(); }
        void record(String result) {
            if (press != null) press.result(index, "idle".equals(result) ? "cancelled" : result);
        }
        void recordLaunch(String route, String reason) {
            if (press != null) press.launch(index, route, reason);
        }
    }
    private boolean current(Execution step) {
        return !closed && (step.token() == null || sequences.get(step.mapping().slot()) == step.token())
            && step.mapping().equals(step.mapping().trigger().equals("press")
                ? configuration.pressBinding(step.mapping().keyCode())
                : configuration.binding(step.mapping().keyCode(), step.mapping().trigger()));
    }
    static void setEditing(boolean value) {
        editing = value;
        if (value && current != null) current.cancelSequences();
    }
    private int actionEpoch;

    private void cancelSequences() {
        actionEpoch++;
        for (var token : sequences.values()) cancelSequence(token);
        sequences.clear();
    }
    private void cancelSequence(Sequence token) {
        main.removeCallbacksAndMessages(token);
        token.cancelUnstarted();
    }
    private record HeldKey(int device, int code) {}
    private final java.util.Map<HeldKey, Runnable> holdTimers = new java.util.HashMap<>();

    interface AdbSession {
        String run(AdbBridge.Session<String> operation) throws Exception;
        default void setKeepOpen(boolean required) {}
    }

    RemoteButtonRemapper(LauncherAccessibilityService service) {
        this(service, new AdbSession() {
            public String run(AdbBridge.Session<String> action) throws Exception {
                return LocalAdbSessions.get(service).fast.run(action);
            }
            public void setKeepOpen(boolean required) {
                LocalAdbSessions.get(service).fast.setKeepOpen(required);
            }
        }, action -> {
            synchronized (AdbBridge.LOCK) { return LocalAdbSessions.Caller.MAPPED_MANUAL.run(service, action); }
        });
    }

    RemoteButtonRemapper(LauncherAccessibilityService service, AdbSession adbSession) {
        this(service, adbSession, adbSession);
    }

    RemoteButtonRemapper(LauncherAccessibilityService service, AdbSession fast, AdbSession manual) {
        this.service = service; current = this;
        fastSession = fast;
        manualSession = manual;
        blackScreen = new BlackScreenWindow(service, service::blackScreenVisibilityChanged);
        powerConfirmation = new TvPowerConfirmation(service);
        screenshotNotice = new ScreenshotNotice(service);
        network.allowCoreThreadTimeOut(true);
        power.allowCoreThreadTimeOut(true);
        int expected = ++generation;
        storage.execute(() -> {
            try {
                RemoteScreenshotSettings.load(service);
                RemoteMappingConfiguration loaded = new RemoteMappingStore(service).load();
                main.post(() -> { if (!closed && current == this && generation == expected) applyConfiguration(loaded); });
            } catch (Exception ignored) { if (!closed) status = "storage_error"; }
        });
        storage.shutdown();
    }

    private void applyConfiguration(RemoteMappingConfiguration config) {
        configuration = config;
        boolean keepOpen = config.enabled && config.bindings.values().stream()
            .filter(RemoteMappingConfiguration.Binding::enabled)
            .flatMap(binding -> binding.steps().stream())
            .anyMatch(step -> requiresAdb(step.action()));
        fastSession.setKeepOpen(keepOpen);
        LauncherAccessibilityService.volumeConfigured(config);
    }

    private static boolean requiresAdb(String action) {
        if (adbKeyCode(action) != null) return true;
        return switch (action) {
            case "adb_shell", "screenshot", "tcl_epg", "shutdown", "reboot", "reboot_immediate" -> true;
            default -> android.os.Build.VERSION.SDK_INT < 33 && action.startsWith("dpad_");
        };
    }

    static void updated(RemoteMappingConfiguration configuration) {
        if (current != null) {
            current.generation++;
            current.cancelSequences();
            current.applyConfiguration(configuration);
            current.cancelRecents();
            current.cancelPowerConfirmation();
            if (!configuration.enabled || configuration.bindings.values().stream()
                    .noneMatch(binding -> binding.enabled() && binding.contains("black_overlay"))) {
                current.blackScreen.close();
            }
        }
        status = "idle";
    }
    boolean dismissBlackScreenOnBack(KeyEvent event) { return blackScreen.back(event); }
    boolean confirmingPower() { return powerConfirmation.isOpen(); }
    void cancelPowerConfirmation() { powerConfirmation.close(); }
    boolean blackScreenVisible() { return blackScreen.isVisible(); }
    private RemoteMappingConfiguration.Binding shortBinding(int code, boolean suspended) {
        if (suspended) return null;
        return configuration.pressBinding(code);
    }
    private boolean assignmentsPaused() {
        return confirmingPower() || editing || RemoteButtonsBridge.capturing() || RemoteButtonLearning.active();
    }
    void observeKey(KeyEvent event) {
        int action = event.getAction();
        if (action != KeyEvent.ACTION_UP && (action != KeyEvent.ACTION_DOWN || event.getRepeatCount() != 0)) return;
        if (isAdbEcho(event)) return;
        int code = event.getKeyCode();
        var config = configuration;
        boolean assigned = config.bindings.containsKey(code + ":press") || config.bindings.containsKey(code + ":hold");
        boolean continuing = action == KeyEvent.ACTION_UP && RemoteRemapDiagnostics.find(event) != null;
        if (continuing || assigned && !event.isPrintingKey()) {
            RemoteRemapDiagnostics.observe(event);
        }
    }
    private boolean isAdbEcho(KeyEvent event) {
        return event.getKeyCode() == injectingKeyCode && event.getDeviceId() == KeyCharacterMap.VIRTUAL_KEYBOARD
            && event.getScanCode() == 0 && event.getSource() == InputDevice.SOURCE_KEYBOARD;
    }
    boolean event(KeyEvent event) {
        // Shell key events can echo into the filter on some firmware while the command runs.
        if (isAdbEcho(event)) return false;
        boolean suspended = assignmentsPaused();
        RemoteMappingConfiguration.Binding binding = shortBinding(event.getKeyCode(), suspended);
        RemoteMappingConfiguration.Binding hold = suspended ? null : configuration.binding(event.getKeyCode(), "hold");
        RemoteMappingPolicy.Decision decision = policy.event(event.getDeviceId(), event.getKeyCode(),
            event.getAction(), event.getRepeatCount(), event.getDownTime(), event.getEventTime(), event.isCanceled(), binding, hold);
        var press = decision.consume() && event.getRepeatCount() == 0 ? RemoteRemapDiagnostics.find(event) : null;
        if (press != null) press.handled();
        HeldKey key = new HeldKey(event.getDeviceId(), event.getKeyCode());
        if (event.getAction() == KeyEvent.ACTION_UP || event.getAction() == KeyEvent.ACTION_DOWN && event.getRepeatCount() == 0) {
            Runnable old = holdTimers.remove(key); if (old != null) main.removeCallbacks(old);
        }
        if (decision.consume() && hold != null && event.getAction() == KeyEvent.ACTION_DOWN && event.getRepeatCount() == 0) {
            long downTime = event.getDownTime();
            Runnable timer = () -> {
                holdTimers.remove(key);
                boolean paused = closed || assignmentsPaused();
                var action = policy.hold(key.device, key.code, downTime, android.os.SystemClock.uptimeMillis(),
                    shortBinding(key.code, paused), paused ? null : configuration.binding(key.code, "hold"));
                if (action != null) execute(action, press);
            };
            holdTimers.put(key, timer);
            main.postAtTime(timer, downTime + RemoteMappingPolicy.HOLD_MS);
        }
        if (decision.fire() != null) {
            // Return the consume decision to Android before starting any UI or system action.
            var action = decision.fire();
            int epoch = actionEpoch;
            main.post(() -> {
                if (!closed && epoch == actionEpoch && !assignmentsPaused()) execute(action, press);
            });
        }
        return decision.consume();
    }
    private void execute(RemoteMappingConfiguration.Binding binding, RemoteRemapDiagnostics.Press press) {
        if (press != null) press.select(binding);
        Sequence token = null;
        if (binding.steps().size() > 1 || binding.action().equals("pause")) {
            token = new Sequence(press);
            Sequence previous = sequences.put(binding.slot(), token);
            if (previous != null) cancelSequence(previous);
        }
        executeStep(new Execution(binding, 0, token, press));
    }

    private void executeStep(Execution binding) {
        if (!current(binding)) {
            binding.record("cancelled");
            return;
        }
        if (assignmentsPaused()) {
            complete(binding, "idle");
            return;
        }
        binding.record("pending");
        try {
            String result = dispatch(binding);
            if (result != null) complete(binding, result);
        } catch (RejectedExecutionException busy) {
            complete(binding, "busy");
        } catch (SecurityException denied) {
            fail(binding, "unavailable", R.string.remap_error_permission);
        } catch (RuntimeException unavailable) {
            complete(binding, "unavailable");
        }
    }

    /** A null result means the action reports completion through its callback. */
    private String dispatch(Execution binding) {
        return switch (binding.action()) {
            case "ignore" -> "success";
            case "all_apps" -> availability(AllAppsActivity.open(service));
            case "pause" -> {
                long millis = RemoteMappingConfiguration.pauseMillis(binding.target());
                main.postDelayed(() -> complete(binding, "success"), binding.token(), millis);
                yield null;
            }
            case "dpad_up" -> pressDpad(binding, GLOBAL_ACTION_DPAD_UP, KeyEvent.KEYCODE_DPAD_UP);
            case "dpad_down" -> pressDpad(binding, GLOBAL_ACTION_DPAD_DOWN, KeyEvent.KEYCODE_DPAD_DOWN);
            case "dpad_left" -> pressDpad(binding, GLOBAL_ACTION_DPAD_LEFT, KeyEvent.KEYCODE_DPAD_LEFT);
            case "dpad_right" -> pressDpad(binding, GLOBAL_ACTION_DPAD_RIGHT, KeyEvent.KEYCODE_DPAD_RIGHT);
            case "dpad_center" -> pressDpad(binding, GLOBAL_ACTION_DPAD_CENTER, KeyEvent.KEYCODE_DPAD_CENTER);
            case "recents" -> {
                requestRecents(binding);
                yield null;
            }
            case "panel" -> switch (service.togglePanel()) {
                case TOGGLED -> "success";
                case BLOCKED -> "blocked";
                case FAILED -> "unavailable";
            };
            case "home" -> {
                service.dismissPanel();
                Intent home = new Intent(service, MainActivity.class);
                home.putExtra("return_home", true);
                home.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_CLEAR_TOP);
                service.startActivity(home);
                yield "success";
            }
            case "back" -> availability(service.performGlobalAction(
                android.accessibilityservice.AccessibilityService.GLOBAL_ACTION_BACK));
            case "toggle_night_mode" -> {
                NightOverlayService.toggleMode(service);
                yield "success";
            }
            case "diagnostics_toggle", "launcher_update" -> {
                if (binding.action().equals("launcher_update")) service.dismissPanel();
                LauncherActivity.runRemoteAction(service, binding.action(), () -> current(binding) && !assignmentsPaused(),
                    result -> complete(binding, result));
                yield null;
            }
            case "black_overlay" -> {
                service.hideVolumeOverlay();
                blackScreen.toggle();
                yield "success";
            }
            case "tcl_screen_off" -> {
                if (!TclScreenOff.available(service)) yield "unavailable";
                try {
                    yield availability(service.startService(TclScreenOff.intent()) != null);
                } catch (IllegalStateException backgroundStartDenied) {
                    status = "busy";
                    TvPowerBridge.requestTclScreenOff(service, power, result -> complete(binding, result));
                    yield null;
                }
            }
            case "app" -> launchApp(binding);
            case "hdmi" -> {
                service.dismissPanel();
                yield availability(TvInputLaunch.openHdmi(service, binding.target()));
            }
            case "live_tv", "display_settings", "wifi_settings", "bluetooth_settings", "sound_settings",
                    "manage_apps_settings", "storage_settings", "accessibility_settings", "captioning_settings" -> {
                service.dismissPanel();
                yield availability(RemoteTvActions.open(service, binding.action()));
            }
            case "tcl_epg", "adb_shell" -> {
                if (binding.action().equals("tcl_epg")) service.dismissPanel();
                status = "busy";
                boolean epg = binding.action().equals("tcl_epg");
                adbCommands.execute(() -> {
                    if (epg && !RemoteTvActions.tclEpgAvailable(service)) {
                        main.post(() -> complete(binding, "unavailable"));
                        return;
                    }
                    runAdbAction(binding, epg ? RemoteTvActions.TCL_EPG_COMMAND : binding.target(), KeyEvent.KEYCODE_UNKNOWN);
                });
                yield null;
            }
            case "screenshot" -> {
                scheduleScreenshot(binding);
                yield null;
            }
            case "sleep_timer" -> {
                power.execute(() -> {
                    if (!current(binding)) {
                        main.post(() -> binding.record("cancelled"));
                        return;
                    }
                    String result = SleepTimerBridge.startPreset(service, binding.target());
                    main.post(() -> complete(binding, result));
                });
                yield null;
            }
            case "mute" -> availability(RemoteTvActions.toggleMute(service));
            case "sleep", "reboot", "shutdown" -> {
                var operation = TvPowerBridge.Operation.fromMethod(binding.action());
                if (powerConfirmation.show(operation, () -> {
                    if (assignmentsPaused() || !current(binding)) {
                        binding.record("cancelled");
                        return;
                    }
                    requestPower(binding, operation);
                }, () -> binding.record("cancelled"))) cancelPendingActions();
                else binding.record("busy");
                yield null;
            }
            case "sleep_immediate", "reboot_immediate" -> {
                var operation = binding.action().equals("reboot_immediate")
                    ? TvPowerBridge.Operation.REBOOT : TvPowerBridge.Operation.SLEEP;
                requestPower(binding, operation);
                yield null;
            }
            case "webhook" -> {
                status = "busy";
                network.execute(() -> webhook(binding));
                yield null;
            }
            default -> pressRemoteKey(binding);
        };
    }

    private void requestPower(Execution binding, TvPowerBridge.Operation operation) {
        status = "busy";
        TvPowerBridge.request(service, operation, power, LocalAdbSessions.Caller.MAPPED_MANUAL, result -> complete(binding, result));
    }

    private void requestRecents(Execution binding) {
        if (recentsRequest != null && current(recentsRequest)) {
            if (binding.token() != null) complete(binding, "busy");
            else binding.record("busy");
            return;
        }
        cancelRecents();
        recentsRequest = binding;
        try {
            RecentAppsBridge.open(service, network, main, LocalAdbSessions.Caller.MAPPED_MANUAL,
                () -> !closed && recentsRequest == binding && current(binding) && !assignmentsPaused()
                    && service.getSystemService(PowerManager.class).isInteractive(),
                result -> {
                    if (recentsRequest != binding) return;
                    recentsRequest = null;
                    switch (result) {
                        case OPENED -> complete(binding, "success");
                        case ADB_REQUIRED -> fail(binding, "unavailable", R.string.recent_apps_adb_required);
                        case ACCESSIBILITY_REQUIRED -> fail(binding, "unavailable", R.string.recent_apps_accessibility_required);
                        case UNAVAILABLE -> complete(binding, "unavailable");
                        case CANCELLED -> complete(binding, "idle");
                    }
                });
        } catch (RuntimeException failure) {
            recentsRequest = null;
            throw failure;
        }
    }

    private static String availability(boolean available) {
        return available ? "success" : "unavailable";
    }

    private record LaunchTarget(String route, Intent intent, String error) {}

    private LaunchTarget resolveApp(String target) {
        try {
            if (RemoteTvActions.isSettingsPackage(service, target)) {
                return new LaunchTarget("settings_action", null, null);
            }
            var packages = service.getPackageManager();
            Intent app = packages.getLeanbackLaunchIntentForPackage(target);
            if (app != null) return new LaunchTarget("package_leanback", app, null);
            app = packages.getLaunchIntentForPackage(target);
            return new LaunchTarget(app == null ? "package_lookup" : "package_launcher", app, null);
        } catch (RuntimeException error) {
            return new LaunchTarget("package_lookup", null,
                    error instanceof SecurityException ? "security_exception" : "runtime_exception");
        }
    }

    private String launchApp(Execution binding) {
        int epoch = actionEpoch;
        status = "busy";
        launchQueries.execute(() -> {
            var target = resolveApp(binding.target());
            main.post(() -> {
                if (epoch != actionEpoch || !current(binding) || assignmentsPaused()) {
                    complete(binding, "idle");
                    return;
                }
                try {
                    service.dismissPanel();
                    String route = target.route();
                    if (target.error() != null) {
                        binding.recordLaunch(route, target.error());
                        fail(binding, "unavailable", "security_exception".equals(target.error())
                                ? R.string.remap_error_permission : R.string.remap_error_app);
                        return;
                    }
                    RemoteTvActions.LaunchResult result;
                    if ("settings_action".equals(route)) {
                        var launch = RemoteTvActions.launchSettings(service, binding.target());
                        route = launch.route();
                        result = launch.result();
                    } else if (target.intent() == null) {
                        result = RemoteTvActions.LaunchResult.NO_LAUNCH_INTENT;
                    } else {
                        result = RemoteTvActions.tryStartActivity(service,
                                target.intent().addFlags(Intent.FLAG_ACTIVITY_NEW_TASK));
                    }
                    String outcome = appLaunchResult(binding, route, result);
                    if (outcome != null) complete(binding, outcome);
                } catch (RuntimeException error) {
                    binding.recordLaunch(target.route(), error instanceof SecurityException
                            ? "security_exception" : "runtime_exception");
                    fail(binding, "unavailable", error instanceof SecurityException
                            ? R.string.remap_error_permission : R.string.remap_error_app);
                }
            });
        });
        return null;
    }

    private String appLaunchResult(Execution binding, String route, RemoteTvActions.LaunchResult result) {
        binding.recordLaunch(route, result.code());
        if (result == RemoteTvActions.LaunchResult.SECURITY_EXCEPTION) {
            fail(binding, "unavailable", R.string.remap_error_permission);
            return null;
        }
        return availability(result == RemoteTvActions.LaunchResult.STARTED);
    }

    private void scheduleScreenshot(Execution binding) {
        if (pendingScreenshot != null) {
            if (current(screenshotRequest)) {
                if (binding.token() != null) complete(binding, "busy");
                else binding.record("busy");
                return;
            }
            cancelScheduledScreenshot();
        }
        var settings = RemoteScreenshotSettings.load(service);
        if (settings.delay() == 0) {
            captureScreenshot(binding, settings.folder());
            return;
        }
        screenshotRequest = binding;
        pendingScreenshot = () -> {
            pendingScreenshot = null;
            screenshotRequest = null;
            if (!current(binding)) {
                binding.record("cancelled");
                return;
            }
            try {
                captureScreenshot(binding, settings.folder());
            } catch (RejectedExecutionException busy) {
                complete(binding, "busy");
            }
        };
        main.postDelayed(pendingScreenshot, settings.delay() * 1000L);
    }

    private void cancelScheduledScreenshot() {
        if (pendingScreenshot != null) {
            main.removeCallbacks(pendingScreenshot);
            screenshotRequest.record("cancelled");
            pendingScreenshot = null;
            screenshotRequest = null;
        }
    }

    private void captureScreenshot(Execution binding, String folder) {
        status = "busy";
        power.execute(() -> {
            if (closed) return;
            try {
                String path = RemoteAdbCommand.captureScreenshot(service, folder,
                    LocalAdbSessions.Caller.MAPPED_MANUAL, () -> current(binding));
                main.post(() -> {
                    complete(binding, path == null ? "idle" : "success");
                    if (!closed && path != null) screenshotNotice.show(path);
                });
            } catch (Exception | LinkageError unavailable) {
                main.post(() -> complete(binding, "unavailable"));
            }
        });
    }

    private String pressDpad(Execution binding, int systemAction, int keyCode) {
        if (android.os.Build.VERSION.SDK_INT >= 33 && service.performGlobalAction(systemAction)) return "success";
        return pressAdbKey(binding, keyCode);
    }

    private static Integer adbKeyCode(String action) {
        if (action.endsWith("_adb")) return MEDIA_KEY_CODES.get(action.substring(0, action.length() - 4));
        return ADB_KEY_CODES.get(action);
    }

    private String pressRemoteKey(Execution binding) {
        Integer adbKey = adbKeyCode(binding.action());
        if (adbKey != null) return pressAdbKey(binding, adbKey);
        Integer mediaKey = MEDIA_KEY_CODES.get(binding.action());
        if (mediaKey == null) return "unavailable";
        AudioManager audio = service.getSystemService(AudioManager.class);
        if (audio == null) return "unavailable";
        long now = SystemClock.uptimeMillis();
        KeyEvent down = new KeyEvent(now, now, KeyEvent.ACTION_DOWN, mediaKey, 0);
        audio.dispatchMediaKeyEvent(down);
        audio.dispatchMediaKeyEvent(KeyEvent.changeAction(down, KeyEvent.ACTION_UP));
        return "success";
    }

    private String pressAdbKey(Execution binding, int keyCode) {
        status = "busy";
        adbKeys.execute(() -> runAdbAction(binding, "input keyevent " + keyCode, keyCode));
        return null;
    }

    private void runAdbAction(Execution binding, String command, int keyCode) {
        if (!current(binding)) {
            main.post(() -> binding.record("cancelled"));
            return;
        }
        try {
            boolean key = keyCode != KeyEvent.KEYCODE_UNKNOWN;
            String result = (key ? fastSession : manualSession).run(shell -> {
                if (!current(binding))
                    return "idle";
                if (key) injectingKeyCode = keyCode;
                try {
                    shell.execute(RemoteAdbCommand.bounded(command));
                } finally {
                    if (key) injectingKeyCode = KeyEvent.KEYCODE_UNKNOWN;
                }
                return "success";
            });
            main.post(() -> complete(binding, result));
        } catch (Exception | LinkageError unavailable) {
            main.post(() -> complete(binding, "unavailable"));
        }
    }

    private void fail(Execution binding, String result, int message, Object... arguments) {
        binding.record(result);
        if (!current(binding)) return;
        if (binding.token() != null) sequences.remove(binding.mapping().slot(), binding.token());
        finish(result, message, arguments);
    }

    private void complete(Execution binding, String result) {
        binding.record(result);
        if (!current(binding)) return;
        if (binding.token() != null) {
            int next = binding.index() + 1;
            if ("success".equals(result) && next < binding.mapping().steps().size()) {
                var step = new Execution(binding.mapping(), next, binding.token(), binding.press());
                long delay = binding.mapping().steps().get(next).delayMillis();
                main.postAtTime(() -> executeStep(step), binding.token(), android.os.SystemClock.uptimeMillis() + delay);
            } else {
                sequences.remove(binding.mapping().slot(), binding.token());
            }
        }
        int message = switch (result) {
            case "success", "blocked", "idle" -> 0;
            case "busy" -> R.string.remap_error_busy;
            default -> switch (binding.action()) {
                case "app" -> R.string.remap_error_app;
                case "hdmi" -> R.string.remap_error_hdmi;
                case "tcl_epg", "adb_shell", "dpad_up", "dpad_down", "dpad_left", "dpad_right", "dpad_center" -> R.string.remap_error_adb_command;
                case "screenshot" -> R.string.screenshot_failed;
                case "sleep", "sleep_immediate", "reboot", "reboot_immediate", "shutdown" -> R.string.remap_error_power;
                default -> adbKeyCode(binding.action()) != null
                    ? R.string.remap_error_adb_command : R.string.remap_error_unavailable;
            };
        };
        finish(result, message);
    }

    /** Called on the service main thread, including asynchronous results. */
    private void finish(String result, int message, Object... arguments) {
        if (closed) return;
        status = result;
        if (message == 0) return;
        if (errorToast != null) errorToast.cancel();
        errorToast = Toast.makeText(service, service.getString(message, arguments), Toast.LENGTH_LONG);
        errorToast.show();
    }

    private void webhook(Execution binding) {
        if (!current(binding)) return;
        try {
            int code = RemoteWebhookClient.post(binding.target(), 5000);
            main.post(() -> {
                if (code >= 200 && code < 300) complete(binding, "success");
                else fail(binding, "network_error", R.string.remap_error_webhook_http, code);
            });
        } catch (java.net.SocketTimeoutException timeout) {
            main.post(() -> fail(binding, "network_error", R.string.remap_error_webhook_timeout));
        } catch (Exception ignored) {
            main.post(() -> fail(binding, "network_error", R.string.remap_error_webhook));
        }
    }
    void interrupt() {
        cancelSequences();
        blackScreen.close();
        cancelPowerConfirmation();
        cancelPendingActions();
    }
    private void cancelPendingActions() {
        cancelRecents();
        policy.cancelActions(); holdTimers.values().forEach(main::removeCallbacks); holdTimers.clear();
    }
    private void cancelRecents() {
        if (recentsRequest != null) recentsRequest.record("cancelled");
        recentsRequest = null;
    }
    void filterPaused() {
        interrupt();
        policy.clear(); // UP may pass outside the service while filtering is disabled.
    }
    @Override public void close() {
        closed = true;
        cancelSequences();
        if (errorToast != null) errorToast.cancel();
        cancelRecents();
        cancelScheduledScreenshot();
        screenshotNotice.close();
        blackScreen.close();
        cancelPowerConfirmation();
        // Allow an accepted bounded power request to finish and release the shared busy guard.
        power.shutdown();
        launchQueries.shutdownNow();
        adbKeys.getQueue().clear();
        adbKeys.shutdown();
        adbCommands.getQueue().clear();
        adbCommands.shutdown();
        policy.clear(); holdTimers.values().forEach(main::removeCallbacks); holdTimers.clear(); storage.shutdownNow(); network.shutdownNow();
        if (current == this) {
            RemoteRemapDiagnostics.serviceClosed();
            fastSession.setKeepOpen(false);
            current = null;
        }
    }
}
