/*
 * FLauncher
 * Copyright (C) 2021  Oscar Rojas
 *
 * This program is free software: you can redistribute it and/or modify
 * it under the terms of the GNU General Public License as published by
 * the Free Software Foundation, either version 3 of the License, or
 * (at your option) any later version.
 *
 * This program is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
 * GNU General Public License for more details.
 *
 * You should have received a copy of the GNU General Public License
 * along with this program.  If not, see <https://www.gnu.org/licenses/>.
 */

package com.leanbitlab.ltvL;

import android.app.NotificationManager;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.IntentFilter;
import android.content.Intent;
import android.content.pm.*;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.provider.Settings;
import android.os.Handler;
import android.os.Looper;
import android.view.KeyEvent;
import android.view.WindowManager;

import androidx.annotation.NonNull;

import java.util.Map;

import io.flutter.embedding.android.FlutterActivity;
import io.flutter.embedding.android.RenderMode;
import io.flutter.FlutterInjector;
import io.flutter.embedding.engine.FlutterEngine;
import io.flutter.embedding.engine.FlutterEngineGroup;
import io.flutter.embedding.engine.dart.DartExecutor;
import io.flutter.plugin.common.BinaryMessenger;
import io.flutter.plugin.common.EventChannel;
import io.flutter.plugin.common.MethodChannel;

import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;


public class LauncherActivity extends FlutterActivity {
    @Override public boolean dispatchKeyEvent(KeyEvent event) {
        RemoteKeyRepeatGuard.INSTANCE.observeRelease(event);
        if (RemoteKeyRepeatGuard.INSTANCE.isRepeatAfterRelease(event)) {
            RemoteInputDiagnostics.observe("discardedRepeat", event, true);
            return true;
        }
        RemoteInputDiagnostics.observe("activity", event, null);
        if (event.getKeyCode() == KeyEvent.KEYCODE_VOLUME_UP
                || event.getKeyCode() == KeyEvent.KEYCODE_VOLUME_DOWN) {
            // Let ViewRoot's native fallback handle the original DOWN/repeats/UP.
            // Flutter's asynchronous redispatch can break held volume keys on TVs.
            return false;
        }
        return super.dispatchKeyEvent(event);
    }

    private RenderMode selectedRenderMode;

    @Override protected void onCreate(Bundle state) {
        configureRenderWindow();
        super.onCreate(state);
    }

    void configureRenderWindow() {
        // Flutter's normal SurfaceView renders independently of the Android decor.
        if (needsAcceleratedRenderWindow()) {
            getWindow().addFlags(WindowManager.LayoutParams.FLAG_HARDWARE_ACCELERATED);
        }
    }

    private boolean needsAcceleratedRenderWindow() {
        // Android 12 can leave the IME surface hidden when the host window uses software rendering.
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S && Build.VERSION.SDK_INT <= Build.VERSION_CODES.S_V2) {
            return true;
        }
        String engine = getSharedPreferences("FlutterSharedPreferences", MODE_PRIVATE)
                .getString("flutter.wallpaper_video_engine", "exoPlayer");
        return getRenderMode() == RenderMode.texture || "mediaPlayer".equals(engine) || "mediaCodec".equals(engine);
    }

    private boolean hasAcceleratedRenderWindow() {
        var decor = getWindow().getDecorView();
        if (decor.isAttachedToWindow()) return decor.isHardwareAccelerated();
        return (getWindow().getAttributes().flags & WindowManager.LayoutParams.FLAG_HARDWARE_ACCELERATED) != 0;
    }

    @NonNull @Override public RenderMode getRenderMode() {
        // On SEI KP1, the separate Flutter SurfaceView flickers beneath the night
        // overlay during UI updates. TextureView removes that extra display layer.
        // Select once at Activity creation; toggling night mode must not recreate Home.
        if (selectedRenderMode == null) selectedRenderMode = RenderCompatibility.enabled(this)
                ? RenderMode.texture : super.getRenderMode();
        return selectedRenderMode;
    }

    private Map<String, Object> renderCompatibilityState() {
        return Map.of("automatic", RenderCompatibility.automatic(),
                "enabled", RenderCompatibility.enabled(this),
                "active", getRenderMode() == RenderMode.texture);
    }

    @Override public FlutterEngine provideFlutterEngine(@NonNull Context context) {
        var group = LauncherEngineGroup.get(context, getFlutterShellArgs().toArray());
        String bundle = getAppBundlePath();
        if (bundle == null || bundle.isEmpty()) {
            bundle = FlutterInjector.instance().flutterLoader().findAppBundlePath();
        }
        String library = getDartEntrypointLibraryUri();
        var entrypoint = library == null
                ? new DartExecutor.DartEntrypoint(bundle, getDartEntrypointFunctionName())
                : new DartExecutor.DartEntrypoint(bundle, library, getDartEntrypointFunctionName());
        String route = getInitialRoute();
        if (route == null && shouldHandleDeeplinking() && getIntent().getData() != null) {
            route = getIntent().getData().toString();
        }
        // A provided engine registers plugins once in the group, before custom channels.
        return group.createAndRunEngine(new FlutterEngineGroup.Options(context)
                .setDartEntrypoint(entrypoint).setDartEntrypointArgs(getDartEntrypointArgs())
                .setInitialRoute(route == null ? "/" : route)
                .setWaitForRestorationData(shouldRestoreAndSaveState()));
    }
    // This Activity owns its engine; sharing resources must not retain a hidden Home.
    @Override public boolean shouldDestroyEngineWithHost() { return true; }
    private final String METHOD_CHANNEL = "me.efesser.flauncher/method";
    private final String APPS_EVENT_CHANNEL = "me.efesser.flauncher/event_apps";
    private final String NETWORK_EVENT_CHANNEL = "me.efesser.flauncher/event_network";
    private final String NOTIFICATIONS_EVENT_CHANNEL = "me.efesser.flauncher/event_notifications";
    private final String WEATHER_EVENT_CHANNEL = "me.efesser.flauncher/event_weather";
    private final String WATCH_NEXT_EVENT_CHANNEL = "me.efesser.flauncher/event_watch_next";
    private MethodChannel.Result pendingPermissionResult;
    private WeatherLocationBridge weatherLocationBridge;
    static final String OPEN_ADB_SETTINGS = "open_adb_settings";
    static final String OPEN_ACCESSIBILITY_SETTINGS = "open_accessibility_settings";
    private Object pendingHomeEvent;

    private String takeAccessSettings(Intent intent) {
        for (String destination : new String[] {OPEN_ADB_SETTINGS, OPEN_ACCESSIBILITY_SETTINGS}) {
            if (intent.getBooleanExtra(destination, false)) {
                intent.removeExtra(destination);
                return destination;
            }
        }
        return null;
    }
    private EventChannel.EventSink homeSink;
    private MethodChannel launcherActions;
    private boolean resumed;
    private static PendingLauncherAction pendingLauncherAction;
    private record PendingLauncherAction(String action, java.util.function.BooleanSupplier valid,
                                         java.util.function.Consumer<String> complete) {}

    static void runRemoteAction(Context context, String action, java.util.function.BooleanSupplier valid,
                                java.util.function.Consumer<String> complete) {
        LauncherActivity host = panelHost.get();
        if (host != null && (host.isFinishing() || host.isDestroyed())) host = null;
        boolean foreground = action.equals("launcher_update")
            || action.equals("diagnostics_toggle") && android.os.Build.VERSION.SDK_INT < 29
                && context.checkSelfPermission(android.Manifest.permission.WRITE_EXTERNAL_STORAGE)
                    != android.content.pm.PackageManager.PERMISSION_GRANTED;
        if (host != null && host.homeSink != null
                && (!foreground || host.resumed && host.hasWindowFocus())) {
            host.deliverRemoteAction(action, complete);
            return;
        }
        if (pendingLauncherAction != null) {
            complete.accept("busy");
            return;
        }
        var pending = new PendingLauncherAction(action, valid, complete);
        pendingLauncherAction = pending;
        try {
            Intent intent = new Intent(context, host == null ? MainActivity.class : LauncherActivity.class)
                .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_SINGLE_TOP);
            context.startActivity(intent);
        } catch (RuntimeException error) {
            pendingLauncherAction = null;
            complete.accept("unavailable");
            return;
        }
        new Handler(Looper.getMainLooper()).postDelayed(() -> {
            if (pendingLauncherAction != pending) return;
            pendingLauncherAction = null;
            complete.accept("unavailable");
        }, 15_000);
    }

    private void deliverPendingRemoteAction() {
        if (!resumed || !hasWindowFocus() || homeSink == null || pendingLauncherAction == null) return;
        var pending = pendingLauncherAction;
        pendingLauncherAction = null;
        if (pending.valid().getAsBoolean()) deliverRemoteAction(pending.action(), pending.complete());
    }

    private void deliverRemoteAction(String action, java.util.function.Consumer<String> complete) {
        launcherActions.invokeMethod(action, null, new MethodChannel.Result() {
            public void success(Object response) {
                if (!(response instanceof Map<?, ?> result) || !(result.get("status") instanceof String status)) {
                    complete.accept("unavailable");
                    return;
                }
                if (result.get("notice") instanceof String notice)
                    android.widget.Toast.makeText(getApplicationContext(), notice, android.widget.Toast.LENGTH_LONG).show();
                complete.accept(status);
            }
            public void error(String code, String message, Object details) { complete.accept("unavailable"); }
            public void notImplemented() { complete.accept("unavailable"); }
        });
    }

    private final java.util.Set<Integer> awaitingResults = new java.util.HashSet<>();
    private final HiddenHomeRelease hiddenHome = new HiddenHomeRelease(
            () -> !isFinishing() && !isDestroyed() && !isChangingConfigurations()
                    && awaitingResults.isEmpty() && pendingPermissionResult == null
                    && getSharedPreferences("FlutterSharedPreferences", MODE_PRIVATE)
                        .getBoolean("flutter.memory_saver_enabled", false),
            this::checkHiddenHome,
            this::finish);

    private void checkHiddenHome(int token) {
        if (homeSink == null) hiddenHome.reply(token, true); // Flutter is still starting.
        else homeSink.success(Map.of("releaseHiddenHome", token));
    }

    private void sendHomeEvent(Object event) {
        if (homeSink != null) homeSink.success(event);
        else pendingHomeEvent = event;
    }

    void registerHomeEvents(BinaryMessenger messenger) {
        new EventChannel(messenger, "me.efesser.flauncher/event_home").setStreamHandler(new EventChannel.StreamHandler() {
            public void onListen(Object arguments, EventChannel.EventSink events) {
                homeSink = events;
                adbRootWarning();
                String accessSettings = takeAccessSettings(getIntent());
                Object event = accessSettings != null ? accessSettings : pendingHomeEvent;
                pendingHomeEvent = null;
                if (event != null) events.success(event);
                deliverPendingRemoteAction();
            }
            public void onCancel(Object arguments) { homeSink = null; }
        });
    }
    private static java.lang.ref.WeakReference<LauncherActivity> panelHost = new java.lang.ref.WeakReference<>(null);
    static void panelClosed() {
        LauncherActivity host = panelHost.get();
        if (host != null && host.homeSink != null) host.homeSink.success("preferences_changed");
    }
    static void allAppsClosed() {
        LauncherActivity host = panelHost.get();
        if (host != null && host.homeSink != null) host.homeSink.success("all_apps_closed");
    }
    static void panelBlocked() {
        LauncherActivity host = panelHost.get();
        if (host != null && host.homeSink != null) host.homeSink.success("remote_panel_blocked");
    }
    static void adbRootWarning() {
        LauncherActivity host = panelHost.get();
        if (host != null && host.homeSink != null && AdbShellIdentity.warningPending(host)) {
            host.homeSink.success(AdbShellIdentity.NOTICE_EVENT);
        }
    }
    static final RemotePanelLaunchPolicy remotePanelPolicy =
        new RemotePanelLaunchPolicy(LauncherAccessibilityService::launcherVisibilityChanged);
    @Override protected void onStart() {
        hiddenHome.cancel();
        super.onStart();
        remotePanelPolicy.started(this);
    }
    @Override protected void onStop() {
        remotePanelPolicy.stopped(this);
        OverlayWidgetAnchors.persist(this);
        super.onStop();
        hiddenHome.stop();
    }
    private ApplicationCatalog applicationCatalog;
    private LauncherAppsEventStreamHandler appsEvents;
    private NetworkEventStreamHandler networkEvents;
    private WeatherEventStreamHandler weatherEvents;
    private NetworkStatistics networkStatistics;
    private TvInputBridge tvInputBridge;
    private NotificationBridge notificationBridge;
    private final NotificationPopupBridge notificationPopups = new NotificationPopupBridge(LauncherNotificationListenerService::transferPopups);
    private WatchNextBridge watchNextBridge;
    private WatchNextBridge appChannelsObserver;
    private AppChannelsBridge appChannelsBridge;
    private MediaBridge mediaBridge;
    private DocumentFiles documentFiles;
    private WallpaperFolder wallpaperFolder;
    private BackupFolder backupFolder;
    private LegacyStorageAccess legacyStorageAccess;
    private AutoLaunchBridge autoLaunch;
    private TvImeEditorBridge tvImeEditorBridge;
    private RemoteButtonsBridge remoteButtons;
    private RemoteMappingsBridge remoteMappings;
    private RecentAppsBridge recentApps;

    @Override public void cleanUpFlutterEngine(@NonNull FlutterEngine flutterEngine) {
        hiddenHome.cancel();
        if (networkEvents != null) { networkEvents.close(); networkEvents = null; }
        if (weatherEvents != null) { weatherEvents.close(); weatherEvents = null; }
        if (appsEvents != null) { appsEvents.close(); appsEvents = null; }
        if (wallpaperFolder != null) wallpaperFolder.local.close();
        if (legacyStorageAccess != null) { legacyStorageAccess.close(); legacyStorageAccess = null; }
        if (tvInputBridge != null) { tvInputBridge.close(); tvInputBridge = null; }
        if (remoteMappings != null) { remoteMappings.close(); remoteMappings = null; }
        if (recentApps != null) { recentApps.close(); recentApps = null; }
        if (remoteButtons != null) { remoteButtons.close(); remoteButtons = null; }
        if (tvImeEditorBridge != null) { tvImeEditorBridge.dispose(); tvImeEditorBridge = null; }
        NightOverlayService.detachVisibility(flutterEngine.getDartExecutor().getBinaryMessenger());
        if (weatherLocationBridge != null) { weatherLocationBridge.dispose(); weatherLocationBridge = null; }
        BatterySettingsGuide.close(this);
        if (autoLaunch != null) { autoLaunch.close(); autoLaunch=null; }
        if (vpnBridge != null) { vpnBridge.close(); vpnBridge = null; }
        if (audioStatus != null) { audioStatus.close(); audioStatus = null; }
        if (remoteBattery != null) { remoteBattery.close(); remoteBattery = null; }
        if (releaseTimerListener != null) { releaseTimerListener.run(); releaseTimerListener = null; }
        if (storageStatus != null) { storageStatus.close(); storageStatus = null; }
        if (systemStatus != null) { systemStatus.close(); systemStatus = null; }
        if (networkSpeed != null) { networkSpeed.close(); networkSpeed = null; }
        if (notificationBridge != null) notificationBridge.onCancel(null);
        notificationPopups.onCancel(null);
        if (watchNextBridge != null) watchNextBridge.onCancel(null);
        if (appChannelsObserver != null) appChannelsObserver.onCancel(null);
        if (mediaBridge != null) mediaBridge.onCancel(null);
        if (panelHost.get() == this) panelHost.clear();
        super.cleanUpFlutterEngine(flutterEngine);
    }

    @Override public void startActivityForResult(Intent intent, int requestCode, Bundle options) {
        super.startActivityForResult(intent, requestCode, options);
        if (requestCode >= 0) awaitingResults.add(requestCode);
    }

    @Override
    protected void onActivityResult(int requestCode, int resultCode, Intent data) {
        awaitingResults.remove(requestCode);
        super.onActivityResult(requestCode, resultCode, data);
        if (requestCode == DocumentFiles.REQUEST && documentFiles != null) documentFiles.complete(resultCode, data);
        if (requestCode == BackupFolder.REQUEST && backupFolder != null) backupFolder.complete(resultCode, data);
        if (requestCode == WallpaperFolder.REQUEST && wallpaperFolder != null) wallpaperFolder.complete(resultCode, data);
        if (requestCode == LocalWallpaperFiles.REQUEST && wallpaperFolder != null) wallpaperFolder.local.complete();
    }

    @Override
    public void onNewIntent(@NonNull Intent intent) {
        hiddenHome.cancel();
        super.onNewIntent(intent);
        setIntent(intent);
        if (autoLaunch != null) autoLaunch.onEntry(intent);
        String accessSettings = takeAccessSettings(intent);
        if (accessSettings != null) {
            sendHomeEvent(accessSettings);
            return;
        }
        if ((Intent.ACTION_MAIN.equals(intent.getAction()) && intent.hasCategory(Intent.CATEGORY_HOME))
                || intent.getBooleanExtra("return_home", false)) {
            LauncherAccessibilityService.homeOpened();
            sendHomeEvent(true);
        }
    }
    private VpnBridge vpnBridge;
    private AudioStatusBridge audioStatus;
    private RemoteBatteryBridge remoteBattery;
    private Runnable releaseTimerListener;
    private StorageStatusBridge storageStatus;
    private SystemStatusBridge systemStatus;
    private NetworkSpeedBridge networkSpeed;
    private static final ExecutorService sIoExecutor = Executors.newFixedThreadPool(4);
    // Image decode/PNG must not queue behind slow ADB or system statistics.
    private static final ExecutorService sImageExecutor = Executors.newFixedThreadPool(2);
    private final BroadcastReceiver clockChanges = new BroadcastReceiver() {
        @Override public void onReceive(Context context, Intent intent) {
            if (homeSink != null) homeSink.success("wall_clock_changed");
        }
    };
    @Override protected void onResume() {
        super.onResume();
        IntentFilter clockFilter = new IntentFilter(Intent.ACTION_TIME_CHANGED);
        clockFilter.addAction(Intent.ACTION_TIMEZONE_CHANGED);
        androidx.core.content.ContextCompat.registerReceiver(this, clockChanges, clockFilter,
                androidx.core.content.ContextCompat.RECEIVER_NOT_EXPORTED);
        adbRootWarning();
        if (appsEvents != null) appsEvents.foreground(true);
        BatterySettingsGuide.close(this);
        if(autoLaunch!=null) autoLaunch.resume();
        // Give Android time to rebind services after an APK replacement.
        permissionRecoveryHandler.removeCallbacks(permissionRecovery);
        permissionRecoveryHandler.postDelayed(permissionRecovery, 3000);
    }
    @Override public void onPostResume() {
        super.onPostResume();
        resumed = true;
        deliverPendingRemoteAction();
    }
    private final android.os.Handler permissionRecoveryHandler = new android.os.Handler(android.os.Looper.getMainLooper());
    private final Runnable permissionRecovery = () -> {
        Context app = getApplicationContext();
        sIoExecutor.execute(() -> PermissionRecoveryScheduler.foreground(app));
    };
    private final NewYearSounds newYearSounds = new NewYearSounds();

    @Override protected void onPause() {
        resumed = false;
        newYearSounds.close();
        unregisterReceiver(clockChanges);
        if (appsEvents != null) appsEvents.foreground(false);
        permissionRecoveryHandler.removeCallbacks(permissionRecovery);
        Context app = getApplicationContext();
        sIoExecutor.execute(() -> UpdatePermissionRecovery.snapshot(app));
        RemoteButtonRemapper.editing = false; RemoteButtonLearning.cancel(); LauncherNotificationListenerService.launcherPaused(); if(autoLaunch!=null) autoLaunch.pause(); super.onPause();
    }
    @Override public void onUserInteraction() { if(autoLaunch!=null) autoLaunch.cancel(); super.onUserInteraction(); }
    @Override public void onWindowFocusChanged(boolean focused) {
        super.onWindowFocusChanged(focused);
        if (autoLaunch != null) autoLaunch.focus(focused);
        if (focused) deliverPendingRemoteAction();
    }

    @Override
    public void configureFlutterEngine(@NonNull FlutterEngine flutterEngine) {
        VideoSurfaceCompatibility.configure(this);
        super.configureFlutterEngine(flutterEngine);
        new MethodChannel(flutterEngine.getDartExecutor().getBinaryMessenger(), "cutelauncher/crash_guard")
            .setMethodCallHandler((call, result) -> {
                if (!call.method.equals("fatal")) { result.notImplemented(); return; }
                sIoExecutor.execute(() -> {
                    boolean blocked = CrashLoopGuard.dartFailure(this);
                    runOnUiThread(() -> {
                        result.success(blocked);
                        if (blocked && !isFinishing()) {
                            startActivity(new Intent(this, MainActivity.class)); finish();
                        }
                    });
                });
            });
        panelHost = new java.lang.ref.WeakReference<>(this);
        weatherLocationBridge = new WeatherLocationBridge(this, flutterEngine.getDartExecutor().getBinaryMessenger());

        BinaryMessenger messenger = flutterEngine.getDartExecutor().getBinaryMessenger();
        launcherActions = new MethodChannel(messenger, "cutelauncher/remote_mappings");
        new MethodChannel(messenger, "cutelauncher/remote_panel").setMethodCallHandler((call, result) -> {
            if (call.method.equals("show")) result.success(LauncherAccessibilityService.showPanel());
            else result.notImplemented();
        });
        remoteButtons = new RemoteButtonsBridge(this, messenger, this::isAccessibilityServiceEnabled);
        remoteMappings = new RemoteMappingsBridge(this, messenger, sIoExecutor, this::isAccessibilityServiceEnabled);
        recentApps = new RecentAppsBridge(this, messenger, sIoExecutor, () -> {});
        autoLaunch = new AutoLaunchBridge(this, messenger);
        vpnBridge = new VpnBridge(this, messenger, sIoExecutor);
        audioStatus = new AudioStatusBridge(this, messenger, sIoExecutor);
        remoteBattery = new RemoteBatteryBridge(this, messenger, sIoExecutor);
        storageStatus = new StorageStatusBridge(this, messenger, sIoExecutor);
        systemStatus = new SystemStatusBridge(this, messenger, sIoExecutor);
        networkSpeed = new NetworkSpeedBridge(this, messenger, sIoExecutor);
        autoLaunch.onEntry(getIntent());
        UpdateBridge.register(this, messenger, sIoExecutor);
        ImeVisibilityBridge.register(this, messenger);
        tvImeEditorBridge = new TvImeEditorBridge(this, messenger);
        AdbBridge.register(this, messenger, sIoExecutor);
        AppPermissions.register(this, messenger, sIoExecutor);
        releaseTimerListener = SleepTimerBridge.register(this, messenger, sIoExecutor);
        TvPowerBridge.register(this, messenger);
        CloudAccountBridge.register(this, messenger, sIoExecutor);
        WeatherTokenBridge.register(this, messenger);
        DriveAccountBridge.register(this, messenger, sIoExecutor);
        SmbBackupBridge.register(this, messenger);
        NativeSyncBridge.register(this, messenger);
        NightOverlayService.register(this, messenger, sIoExecutor);
        TclBlueLight.register(this, messenger, sIoExecutor);
        applicationCatalog = new ApplicationCatalog(this);
        networkStatistics = new NetworkStatistics(this);
        tvInputBridge = new TvInputBridge(this, messenger);
        notificationBridge = new NotificationBridge(this);
        mediaBridge = new MediaBridge(this, sIoExecutor);
        mediaBridge.register(messenger, notificationBridge);
        watchNextBridge = new WatchNextBridge(this);
        appChannelsObserver = new WatchNextBridge(this,
                android.media.tv.TvContract.Channels.CONTENT_URI,
                android.media.tv.TvContract.PreviewPrograms.CONTENT_URI);
        appChannelsBridge = new AppChannelsBridge(this);
        legacyStorageAccess = new LegacyStorageAccess(this);
        documentFiles = new DocumentFiles(this, sIoExecutor, legacyStorageAccess);
        wallpaperFolder = new WallpaperFolder(this, sIoExecutor);
        WallpaperVideoView.register(flutterEngine.getPlatformViewsController().getRegistry(), messenger);
        backupFolder = new BackupFolder(this, sIoExecutor, legacyStorageAccess);
        registerHomeEvents(messenger);

        new MethodChannel(messenger, METHOD_CHANNEL).setMethodCallHandler((call, result) -> {
            try {
            switch (call.method) {
                case "releaseHiddenHome" -> {
                    Integer token = call.argument("token");
                    if (token != null) hiddenHome.reply(token, Boolean.TRUE.equals(call.argument("busy")));
                    result.success(null);
                }
                case "resetApplicationData" -> result.success(ApplicationReset.request(this));
                case "getNativeShellDiagnostics" -> result.success(NativeShellDiagnostics.snapshot());
                case "getQuickPanelWidgetDiagnostics" -> result.success(RemotePanelWindow.lastWidgetDiagnostics());
                case "clearQuickPanelWidgetDiagnostics" -> { RemotePanelWindow.clearWidgetDiagnostics(); result.success(null); }
                case "startNativeShellDiagnostics" -> {
                    NativeShellDiagnostics.start();
                    RemoteInputDiagnostics.start(call.arguments());
                    result.success(true);
                }
                case "stopNativeShellDiagnostics" -> {
                    RemoteInputDiagnostics.stop();
                    NativeShellDiagnostics.stop();
                    result.success(true);
                }
                case "getRemoteInputDiagnostics" -> result.success(RemoteInputDiagnostics.snapshot());
                case "getRemoteInputAdbLog" -> ApplicationLoader.load(sIoExecutor, this::runOnUiThread,
                    () -> RemoteInputDiagnostics.adbLog(getApplicationContext()), result::success,
                    error -> result.success(Map.of("status", "unavailable")));
                case "enableBackgroundVideoCompatibility" -> result.success(VideoSurfaceCompatibility.enableAfterFailure(this));
                case "getVideoPlaybackLog" -> ApplicationLoader.load(sIoExecutor,
                        task -> new Handler(Looper.getMainLooper()).post(task),
                        () -> VideoPlaybackDiagnostics.collect(this), result::success,
                        error -> result.success("Media log unavailable on this firmware"));
                case "getVideoPlaybackTrace" -> ApplicationLoader.load(sIoExecutor, this::runOnUiThread,
                        () -> VideoPlaybackDiagnostics.trace(getApplicationContext(), ((Number) call.arguments).longValue()),
                        result::success, error -> result.success(Map.of("available", false)));
                case "getRenderCompatibility" -> result.success(renderCompatibilityState());
                case "setRenderCompatibility" -> {
                    Object enabled = call.argument("enabled");
                    if (!(enabled instanceof Boolean)) {
                        result.error("invalid", "Expected a boolean", null);
                        break;
                    }
                    ApplicationLoader.load(sIoExecutor,
                            task -> new Handler(Looper.getMainLooper()).post(task),
                            () -> { RenderCompatibility.save(this, (Boolean) enabled); return true; },
                            saved -> result.success(renderCompatibilityState()),
                            error -> result.error("render_save_failed", "Unable to save render compatibility", null));
                }
                case "applyRenderCompatibility" -> {
                    result.success(true);
                    new Handler(Looper.getMainLooper()).post(() -> {
                        if (!isFinishing() && !isDestroyed()) {
                            getIntent().removeExtra("background_mode");
                            recreate();
                        }
                    });
                }
                case "clearNativeShellDiagnostics" -> {
                    RemoteInputDiagnostics.clear();
                    NativeShellDiagnostics.clear();
                    result.success(true);
                }
                case "clearRemoteRemapDiagnostics" -> {
                    RemoteRemapDiagnostics.clear();
                    result.success(true);
                }
                case "getTvCompatibilityDiagnostics" -> ApplicationLoader.load(sIoExecutor,
                        task -> new Handler(Looper.getMainLooper()).post(task),
                        () -> TvCompatibilityDiagnostics.collect(this, this::isAccessibilityServiceEnabled), result::success,
                        error -> result.error("diagnostics_unavailable", "Unable to read compatibility metadata", DiagnosticErrorDetails.from(error)));
                case "getBackupDeviceIdentity" -> result.success(BackupDeviceIdentity.create(
                    android.provider.Settings.Secure.getString(getContentResolver(), android.provider.Settings.Secure.ANDROID_ID),
                    Build.MANUFACTURER, Build.MODEL));
                case "getDiagnosticEnvironment" -> result.success(Map.of(
                    "androidApi", Build.VERSION.SDK_INT,
                    "device", Map.of("manufacturer", Build.MANUFACTURER, "model", Build.MODEL,
                        "androidRelease", Build.VERSION.RELEASE, "buildId", Build.ID, "firmware", Build.DISPLAY),
                    "defaultHome", isDefaultLauncher(),
                    "overlayAllowed", checkOverlayPermission(),
                    "notificationsAllowed", getSystemService(android.app.NotificationManager.class).areNotificationsEnabled(),
                    "notificationListenerAllowed", notificationBridge.checkNotificationListenerPermission(),
                    "accessibilityEnabled", isAccessibilityServiceEnabled(),
                    "writeSettingsAllowed", checkWriteSettingsPermission(),
                    "remoteRemapper", RemoteRemapDiagnostics.snapshot(),
                    "watchNextAllowed", watchNextBridge.checkWatchNextPermission()));
                case "filePickerAvailable" -> result.success(documentFiles.pickerAvailable(call.argument("operation"), call.argument("name")));
                case "requestFileStorage" -> wallpaperFolder.local.request(Boolean.TRUE.equals(call.argument("write")), result);
                case "browseLocalFiles" -> wallpaperFolder.local.browse(call.argument("path"), call.argument("kind"),
                    Boolean.TRUE.equals(call.argument("showHidden")), Boolean.TRUE.equals(call.argument("initial")),
                    call.argument("startFolder"), result);
                case "localDocumentOperation" -> new LocalDocumentFiles(this, sIoExecutor, wallpaperFolder.local)
                    .operate(call.argument("operation"), call.argument("selected"), call.argument("source"), call.argument("name"), result);
                case "pickImageDocument" -> documentFiles.open("image/*", 8L * 1024 * 1024, result);
                case "pickReplacementApk" -> documentFiles.open(AppReplacement.MIME, AppReplacement.MAX_BYTES, result);
                case "inspectReplacementApk", "replaceApp" -> ApplicationLoader.load(sIoExecutor, this::runOnUiThread,
                    () -> AppReplacement.handle(this, call.method, call.argument("path"),
                        call.argument("oldPackage"), call.argument("newPackage")),
                    result::success, error -> result.error("replacement_failed", "Unable to replace application",
                        DiagnosticErrorDetails.from(error)));
                case "pickWallpaperDocument" -> documentFiles.openWallpaper(result);
                case "pickWallpaperFolder" -> wallpaperFolder.pick(result);
                case "requestWallpaperStorage" -> wallpaperFolder.local.request(result);
                case "browseWallpaperFolders" -> wallpaperFolder.local.browse(call.argument("path"), result);
                case "listWallpaperFolder" -> wallpaperFolder.list(call.argument("uri"), Boolean.TRUE.equals(call.argument("recursive")), result);
                case "listWallpaperVideos" -> wallpaperFolder.listVideos(call.argument("uri"), result);
                case "listWallpaperMedia" -> wallpaperFolder.listMedia(call.argument("uri"), Boolean.TRUE.equals(call.argument("recursive")), result);
                case "readWallpaperFolderImage" -> wallpaperFolder.read(call.argument("uri"), result);
                case "readWallpaperVideoFrame" -> ApplicationLoader.load(sIoExecutor, this::runOnUiThread,
                        () -> WallpaperVideoFrame.load(getApplicationContext(), call.argument("uri"),
                                call.argument("modified"), call.argument("size")), result::success,
                        error -> result.success(null));
                case "validateNativeWallpaperVideo" -> WallpaperVideoView.validate(getApplicationContext(),
                        call.argument("uri"), call.argument("engine"),
                        Boolean.TRUE.equals(call.argument("checkPlayback")), result);
                case "wallpaperVideoWindowReady" -> result.success(hasAcceleratedRenderWindow());
                case "applyWallpaperVideoWindow" -> {
                    boolean restart = needsAcceleratedRenderWindow() != hasAcceleratedRenderWindow()
                            && !isFinishing() && !isDestroyed();
                    result.success(restart);
                    if (restart) new Handler(Looper.getMainLooper()).post(() -> {
                        if (isFinishing() || isDestroyed()) return;
                        // Activity.recreate can preserve the old, software-rendered window.
                        startActivity(new Intent(this, MainActivity.class)
                                .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_CLEAR_TASK));
                    });
                }
                case "releaseWallpaperFolder" -> wallpaperFolder.release(call.argument("uri"), result);
                case "pickBackupFolder" -> backupFolder.pick(result);
                case "backupFolderOperation" -> backupFolder.operate(call.argument("operation"), call.argument("uri"), call.argument("name"), call.argument("path"), result);
                case "pickDriveClientDocument" -> documentFiles.open("*/*", 64L * 1024, result);
                case "pickBackupDocument" -> documentFiles.open("*/*", 64L * 1024 * 1024, result);
                case "pickWebhookDocument" -> documentFiles.open("text/plain", 64L * 1024, result);
                case "pickAdbCommandDocument" -> documentFiles.open("*/*", LocalDocumentFiles.limit("pickAdbCommandDocument"), result);
                case "pickWeatherTokenDocument", "pickWeatherServerDocument", DocumentFiles.PICK_SMB_ADDRESS ->
                    documentFiles.openTextDocument(call.method, LocalDocumentFiles.limit(call.method), result);
                case "pickCleanerListDocument" -> documentFiles.openNamed("*/*", 256L * 1024, result);
                case "pickCleanerDocument" -> documentFiles.open("*/*", 256L * 1024, result);
                case "saveBackupDocument" -> documentFiles.save(call.argument("path"), call.argument("name"), result);
                case "saveDiagnosticsDocument" -> documentFiles.saveReport(call.argument("path"), call.argument("name"), result);
                case "saveDiagnosticsDownloads" -> documentFiles.saveDiagnosticsDownloads(call.argument("path"), call.argument("name"), result);
                case "saveBackupDownloads" -> documentFiles.saveDownloads(call.argument("path"), false, null, result);
                case "saveWallpaperDownloads" -> documentFiles.saveDownloads(call.argument("path"), true, call.argument("videoExtension"), result);
                case "artworkCache" -> ApplicationLoader.load(sIoExecutor,
                        task -> new Handler(Looper.getMainLooper()).post(task),
                        () -> applicationCatalog.manageArtwork(call.arguments()), result::success,
                        error -> result.error("artwork_cache", "Artwork cache unavailable", DiagnosticErrorDetails.from(error)));
                case "getProcessMemoryUsage" -> ApplicationLoader.load(sIoExecutor,
                        task -> new Handler(Looper.getMainLooper()).post(task),
                        () -> MemoryDiagnostics.snapshot(getApplicationContext()), result::success,
                        error -> result.error("memory_unavailable", "Unable to measure process memory", DiagnosticErrorDetails.from(error)));
                case "getApplications" -> ApplicationLoader.load(sIoExecutor,
                        task -> new Handler(Looper.getMainLooper()).post(task), applicationCatalog::getApplications,
                        result::success,
                        error -> result.error("applications_unavailable", "Unable to query installed applications", DiagnosticErrorDetails.from(error)));
                case "getDiagnosticApplications" -> ApplicationLoader.load(sIoExecutor,
                        task -> new Handler(Looper.getMainLooper()).post(task), applicationCatalog::getDiagnosticApplications,
                        result::success,
                        error -> result.error("applications_unavailable", "Unable to query diagnostic applications", DiagnosticErrorDetails.from(error)));
                case "getLauncherApplications" -> ApplicationLoader.load(sIoExecutor,
                        this::runOnUiThread, applicationCatalog::getLauncherApplications, result::success,
                        error -> result.error("applications_unavailable", "Unable to query launcher applications", DiagnosticErrorDetails.from(error)));
                case "getIconPacks" -> ApplicationLoader.load(sIoExecutor, this::runOnUiThread,
                        applicationCatalog.iconPacks::available, result::success,
                        error -> result.error("icon_packs_unavailable", "Unable to read icon packs", DiagnosticErrorDetails.from(error)));
                case "getPackedIcon" -> ApplicationLoader.load(sImageExecutor, this::runOnUiThread,
                        () -> applicationCatalog.packedIcon(call.argument("pack"), call.argument("package")),
                        result::success, error -> result.success(new byte[0]));
                case "getApplicationBanner" -> ApplicationLoader.load(sImageExecutor,
                        task -> new Handler(Looper.getMainLooper()).post(task),
                        () -> applicationCatalog.getCachedArtwork(call.arguments(), true), result::success,
                        error -> result.success(new byte[0]));
                case "getApplicationIcon" -> ApplicationLoader.load(sImageExecutor,
                        task -> new Handler(Looper.getMainLooper()).post(task),
                        () -> applicationCatalog.getCachedArtwork(call.arguments(), false), result::success,
                        error -> result.success(new byte[0]));
                case "launchActivityFromAction" -> { if(autoLaunch!=null) autoLaunch.cancel(); result.success(launchActivityFromAction(call.arguments())); }
                case "launchApp" -> { if(autoLaunch!=null) autoLaunch.cancel(); result.success(launchApp(call.arguments())); }
                case "openUrl" -> result.success(openUrl(call.arguments()));
                case "openSettings" -> result.success(openSettings());
                case "openScreensaverSettings" -> result.success(openScreensaverSettings());
                case "getScreensaverCapabilities" -> ApplicationLoader.load(sIoExecutor,
                        task -> new Handler(Looper.getMainLooper()).post(task),
                        () -> new ScreensaverBridge(this).capabilities(), result::success,
                        error -> result.error("unavailable", "Screensaver capabilities unavailable", DiagnosticErrorDetails.from(error)));
                case "openAppInfo" -> result.success(openAppInfo(call.arguments()));
                case "uninstallApp" -> result.success(uninstallApp(call.arguments()));
                case "isDefaultLauncher" -> result.success(isDefaultLauncher());
                case "checkForGetContentAvailability" -> result.success(checkForGetContentAvailability());
                case "startAmbientMode" -> result.success(startAmbientMode());
                case "getActiveNetworkInformation" -> ApplicationLoader.load(sIoExecutor,
                        this::runOnUiThread, networkStatistics::getActiveNetworkInformation,
                        result::success, error -> result.error("network_unavailable", "Unable to query network", DiagnosticErrorDetails.from(error)));
                case "getTrafficUsage" -> ApplicationLoader.load(sIoExecutor,
                        task -> new Handler(Looper.getMainLooper()).post(task),
                        () -> networkStatistics.getTrafficUsage(call.argument("period")), result::success,
                        error -> result.error("usage_unavailable", "Unable to query data usage", DiagnosticErrorDetails.from(error)));
                case "getDailyDataUsage", "getWeeklyDataUsage", "getMonthlyDataUsage" -> {
                    java.util.concurrent.Callable<Long> query = switch (call.method) {
                        case "getWeeklyDataUsage" -> networkStatistics::getWeeklyDataUsage;
                        case "getMonthlyDataUsage" -> networkStatistics::getMonthlyDataUsage;
                        default -> networkStatistics::getDailyDataUsage;
                    };
                    ApplicationLoader.load(sIoExecutor,
                            task -> new Handler(Looper.getMainLooper()).post(task), query,
                            usage -> {
                                if (usage == -1) result.error("PERMISSION_DENIED", "Usage stats permission not granted", null);
                                else result.success(usage);
                            },
                            error -> result.error("usage_unavailable", "Unable to query data usage", DiagnosticErrorDetails.from(error)));
                }
                case "checkUsageStatsPermission" -> ApplicationLoader.load(sIoExecutor,
                        task -> new Handler(Looper.getMainLooper()).post(task),
                        networkStatistics::checkUsageStatsPermission, result::success,
                        error -> result.error("usage_unavailable", "Unable to check usage permission", DiagnosticErrorDetails.from(error)));
                case "requestUsageStatsPermission" -> {
                    networkStatistics.requestUsageStatsPermission();
                    result.success(null);
                }
                case "checkWriteSettingsPermission" -> result.success(checkWriteSettingsPermission());
                case "requestWriteSettingsPermission" -> result.success(requestWriteSettingsPermission());
                case "restoreSystemBrightness" -> sIoExecutor.execute(() -> {
                    boolean restored = restoreSystemBrightness();
                    runOnUiThread(() -> result.success(restored));
                });
                case "setSystemBrightness" -> {
                    int brightness = call.argument("brightness");
                    sIoExecutor.execute(() -> {
                        boolean applied = setSystemBrightness(brightness);
                        runOnUiThread(() -> result.success(applied));
                    });
                }
                case "openDefaultLauncherSettings" -> result.success(openDefaultLauncherSettings());
                case "openWifiSettings" -> result.success(openWifiSettings());
                case "openVpnSettings" -> result.success(openVpnSettings());
                case "getTvInputs" -> ApplicationLoader.load(sIoExecutor,
                        task -> new Handler(Looper.getMainLooper()).post(task),
                        tvInputBridge::getTvInputs, result::success,
                        error -> result.error("inputs_unavailable", "Unable to query TV inputs", DiagnosticErrorDetails.from(error)));
                case "launchTvInput" -> { if(autoLaunch!=null) autoLaunch.cancel(); result.success(tvInputBridge.launchTvInput(call.arguments())); }
                case "checkNotificationListenerPermission" -> result.success(notificationBridge.checkNotificationListenerPermission());
                case "requestNotificationListenerPermission" -> result.success(notificationBridge.requestNotificationListenerPermission());
                case "openAppNotificationSettings" -> result.success(notificationBridge.openAppNotificationSettings());
                case "getActiveNotifications" -> ApplicationLoader.load(sIoExecutor,
                        task -> new Handler(Looper.getMainLooper()).post(task),
                        notificationBridge::getActiveNotifications, result::success,
                        error -> result.error("notifications_unavailable", "Unable to query notifications", DiagnosticErrorDetails.from(error)));
                case "setNotificationPopupPresentation" -> {
                    LauncherNotificationListenerService.setPresentation(this, call.arguments());
                    result.success(null);
                }
                case "openNotification" -> result.success(notificationBridge.openNotification(call.argument("key")));
                case "dismissNotification" -> {
                    String key = call.argument("key");
                    result.success(notificationBridge.dismissNotification(key));
                }
                case "dismissAllNotifications" -> result.success(notificationBridge.dismissAllNotifications());
                case "checkOverlayPermission" -> result.success(checkOverlayPermission());
                case "requestOverlayPermission" -> result.success(requestOverlayPermission());
                case "checkAccessibilityPermission" -> result.success(isAccessibilityServiceEnabled());
                case "setOverlayWidgetCenter" -> {
                    String id = call.argument("id");
                    Integer x = call.argument("x"), y = call.argument("y");
                    if (x != null && y != null) OverlayWidgetAnchors.record(this, id, x, y);
                    result.success(null);
                }
                case "setOverlayPanelAppearance" -> {
                    OverlayPanelStyle.record(this, call.arguments());
                    result.success(null);
                }
                case "requestAccessibilityPermission" -> result.success(openAccessibilitySettings());
                case "checkWatchNextPermission" -> result.success(watchNextBridge.checkWatchNextPermission());
                case "checkAppChannelsPermission" -> result.success(checkSelfPermission("android.permission.READ_TV_LISTINGS") == android.content.pm.PackageManager.PERMISSION_GRANTED);
                case "requestAppChannelsPermission", "requestWatchNextPermission" -> {
                    if (call.method.equals("requestAppChannelsPermission")
                            ? checkSelfPermission("android.permission.READ_TV_LISTINGS") == android.content.pm.PackageManager.PERMISSION_GRANTED
                            : watchNextBridge.checkWatchNextPermission()) {
                        result.success(true);
                    } else {
                        if (pendingPermissionResult != null) {
                            result.error("ALREADY_REQUESTING", "A permission request is already in progress", null);
                        } else {
                            pendingPermissionResult = result;
                            requestPermissions(new String[]{"android.permission.READ_TV_LISTINGS"}, 1002);
                        }
                    }
                }
                case "getAppChannels" -> {
                    java.util.List<String> selected = call.argument("selected");
                    ApplicationLoader.load(sIoExecutor, this::runOnUiThread,
                            () -> appChannelsBridge.channels(selected), result::success,
                            error -> result.error("app_channels_unavailable", "Unable to read app channels", DiagnosticErrorDetails.from(error)));
                }
                case "launchAppChannelProgram" -> result.success(appChannelsBridge.launch(
                        call.argument("intentUri"), call.argument("packageName")));
                case "getWatchNextPrograms" -> ApplicationLoader.load(sIoExecutor,
                        task -> new Handler(Looper.getMainLooper()).post(task),
                        watchNextBridge::getWatchNextPrograms, result::success,
                        error -> result.error("watch_next_unavailable", "Unable to query Watch Next", DiagnosticErrorDetails.from(error)));
                case "deleteWatchNextProgram" -> {
                    Number id = call.argument("id");
                    if (id != null) {
                        result.success(watchNextBridge.deleteWatchNextProgram(id.longValue()));
                    } else {
                        result.error("INVALID_ARGUMENT", "Missing id", null);
                    }
                }
                case "getWatchNextPoster" -> {
                    String posterArtUri = call.argument("posterArtUri");
                    sImageExecutor.execute(() -> {
                        byte[] posterBytes = watchNextBridge.getWatchNextPoster(posterArtUri);
                        runOnUiThread(() -> result.success(posterBytes));
                    });
                }
                case "launchWatchNextProgram" -> {
                    String intentUri = call.argument("intentUri");
                    result.success(watchNextBridge.launchWatchNextProgram(intentUri));
                }
                case "getLatestWeatherData" -> result.success(getLatestWeatherData());
                case "isBreezyWeatherInstalled" -> ApplicationLoader.load(sIoExecutor,
                        this::runOnUiThread, this::isBreezyWeatherInstalled,
                        result::success, error -> result.success(false));
                case "openBreezyWeather" -> result.success(openBreezyWeather());
                case "getPackageName" -> result.success(getPackageName());
                case "newYearSound" -> {
                    String cue = call.argument("cue");
                    if ("stop".equals(cue)) newYearSounds.close();
                    else if (hasWindowFocus() && ("tick".equals(cue) || "finale".equals(cue))) {
                        newYearSounds.play(this, "finale".equals(cue));
                    }
                    result.success(null);
                }
                case "playClickSound" -> {
                    ((android.media.AudioManager) getSystemService(AUDIO_SERVICE))
                            .playSoundEffect(android.media.AudioManager.FX_KEY_CLICK, 1.0f);
                    result.success(null);
                }
                default -> result.notImplemented();
            }
            } catch (SecurityException error) {
                result.error("PERMISSION_DENIED", "Permission denied", DiagnosticErrorDetails.from(error));
            } catch (android.content.ActivityNotFoundException error) {
                result.error("unsupported", "No compatible handler", DiagnosticErrorDetails.from(error));
            } catch (IllegalArgumentException error) {
                result.error("INVALID_ARGUMENT", "Invalid argument", DiagnosticErrorDetails.from(error));
            } catch (Exception error) {
                result.error("operation_failed", "Operation failed", DiagnosticErrorDetails.from(error));
            }
        });

        appsEvents = new LauncherAppsEventStreamHandler(this, sIoExecutor, this::runOnUiThread);
        new EventChannel(messenger, APPS_EVENT_CHANNEL).setStreamHandler(appsEvents);

        networkEvents = new NetworkEventStreamHandler(this);
        new EventChannel(messenger, NETWORK_EVENT_CHANNEL).setStreamHandler(networkEvents);

        new EventChannel(messenger, NOTIFICATIONS_EVENT_CHANNEL).setStreamHandler(notificationBridge);
        new EventChannel(messenger, "me.efesser.flauncher/event_notification_popup").setStreamHandler(notificationPopups);

        weatherEvents = new WeatherEventStreamHandler(this);
        new EventChannel(messenger, WEATHER_EVENT_CHANNEL).setStreamHandler(weatherEvents);

        new EventChannel(messenger, WATCH_NEXT_EVENT_CHANNEL).setStreamHandler(watchNextBridge);
        new EventChannel(messenger, "me.efesser.flauncher/event_app_channels").setStreamHandler(appChannelsObserver);
    }

    private boolean launchActivityFromAction(String action) {
        // Prevent Intent Action Injection by only allowing known actions
        if (Settings.ACTION_SETTINGS.equals(action)) {
            return RemoteTvActions.openSettings(this);
        }
        return false;
    }

    private boolean launchApp(String packageName) {
        PackageManager packageManager = getPackageManager();
        Intent intent = packageManager.getLeanbackLaunchIntentForPackage(packageName);

        if (intent == null) {
            intent = packageManager.getLaunchIntentForPackage(packageName);
        }

        return tryStartActivity(intent);
    }

    private boolean openUrl(String url) {
        try {
            Intent intent = new Intent(Intent.ACTION_VIEW, Uri.parse(url));
            return tryStartActivity(intent);
        } catch (Exception e) {
            return false;
        }
    }

    private boolean openSettings() {
        return launchActivityFromAction(Settings.ACTION_SETTINGS);
    }

    private boolean openAppInfo(String packageName) {
        Intent intent = new Intent(Settings.ACTION_APPLICATION_DETAILS_SETTINGS)
                .setData(Uri.fromParts("package", packageName, null));

        return tryStartActivity(intent);
    }

    private boolean uninstallApp(String packageName) {
        Intent intent = new Intent(Intent.ACTION_DELETE)
                .setData(Uri.fromParts("package", packageName, null));

        return tryStartActivity(intent);
    }

    private boolean checkForGetContentAvailability() {
        return documentFiles != null && documentFiles.imageAvailable();
    }

    private boolean isDefaultLauncher() {
        Intent intent = new Intent(Intent.ACTION_MAIN).addCategory(Intent.CATEGORY_HOME);
        ResolveInfo defaultLauncher = getPackageManager().resolveActivity(intent, 0);

        if (defaultLauncher != null && defaultLauncher.activityInfo != null) {
            return defaultLauncher.activityInfo.packageName.equals(getPackageName());
        }

        return false;
    }

    private boolean startAmbientMode() {
        return new ScreensaverBridge(this).startAmbientMode();
    }

    private boolean tryStartActivity(Intent intent) {
        boolean success = true;

        try {
            startActivity(intent);
        } catch (Exception ignored) {
            success = false;
        }

        return success;
    }

    private boolean checkWriteSettingsPermission() {
        return Settings.System.canWrite(this);
    }

    private boolean requestWriteSettingsPermission() {
        try {
            Intent intent = new Intent(Settings.ACTION_MANAGE_WRITE_SETTINGS,
                    Uri.parse("package:" + getPackageName()));
            intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            if (tryStartActivity(intent)) {
                return true;
            }
        } catch (Exception ignored) {}
        try {
            Intent intent = new Intent(Settings.ACTION_MANAGE_WRITE_SETTINGS);
            intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            if (tryStartActivity(intent)) {
                return true;
            }
        } catch (Exception ignored) {}
        try {
            Intent intent = new Intent(Settings.ACTION_SETTINGS);
            intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            return tryStartActivity(intent);
        } catch (Exception ignored) {}
        return false;
    }

    private boolean setSystemBrightness(int brightness) {
        if (brightness < 0 || brightness > 255) return false;
        if (TclBacklight.available()) return TclBacklight.apply(this, brightness);
        return SystemBrightnessWriter.apply(brightness,
                () -> checkWriteSettingsPermission() && saveOriginalBrightness(),
                () -> Settings.System.putInt(getContentResolver(), Settings.System.SCREEN_BRIGHTNESS_MODE,
                        Settings.System.SCREEN_BRIGHTNESS_MODE_MANUAL),
                () -> Settings.System.putInt(getContentResolver(), Settings.System.SCREEN_BRIGHTNESS, brightness));
    }

    // Separate from exported Flutter preferences: this baseline belongs to this device.
    private boolean saveOriginalBrightness() {
        android.content.SharedPreferences state = getSharedPreferences("brightness_restore", MODE_PRIVATE);
        if (state.contains("mode")) return true;
        try {
            int mode = Settings.System.getInt(getContentResolver(), Settings.System.SCREEN_BRIGHTNESS_MODE);
            int value = Settings.System.getInt(getContentResolver(), Settings.System.SCREEN_BRIGHTNESS);
            return state.edit().putInt("mode", mode).putInt("value", value).commit();
        } catch (Exception e) {
            return false;
        }
    }

    private boolean restoreSystemBrightness() {
        if (!TclBacklight.restore(this)) return false;
        android.content.SharedPreferences state = getSharedPreferences("brightness_restore", MODE_PRIVATE);
        if (!state.contains("mode")) return true;
        if (!checkWriteSettingsPermission()) return false;
        try {
            boolean valueWritten = Settings.System.putInt(getContentResolver(), Settings.System.SCREEN_BRIGHTNESS,
                    state.getInt("value", 0));
            boolean modeWritten = Settings.System.putInt(getContentResolver(), Settings.System.SCREEN_BRIGHTNESS_MODE,
                    state.getInt("mode", Settings.System.SCREEN_BRIGHTNESS_MODE_MANUAL));
            return valueWritten && modeWritten && state.edit().clear().commit();
        } catch (Exception e) {
            return false; // Keep the baseline so a later retry can restore it.
        }
    }

    private boolean openDefaultLauncherSettings() {
        // 1. Try Android TV home settings
        Intent homeIntent = new Intent(Settings.ACTION_HOME_SETTINGS);
        if (tryStartActivity(homeIntent)) {
            return true;
        }

        // 2. Try manage default apps settings
        Intent defaultAppsIntent = new Intent(Settings.ACTION_MANAGE_DEFAULT_APPS_SETTINGS);
        if (tryStartActivity(defaultAppsIntent)) {
            return true;
        }

        // 3. Fallback to main settings
        return launchActivityFromAction(Settings.ACTION_SETTINGS);
    }

    private boolean openWifiSettings() {
        // 1. Try Android Q+ WiFi panel
        if (Build.VERSION.SDK_INT >= 29 && tryStartActivity(new Intent(Settings.Panel.ACTION_WIFI))) {
            return true;
        }

        // 2. Try standard WiFi settings
        Intent wifiIntent = new Intent(Settings.ACTION_WIFI_SETTINGS);
        if (tryStartActivity(wifiIntent)) {
            return true;
        }

        // 3. Fallback to general wireless settings
        Intent wirelessIntent = new Intent(Settings.ACTION_WIRELESS_SETTINGS);
        if (tryStartActivity(wirelessIntent)) {
            return true;
        }

        // 4. Final fallback - open main settings
        return launchActivityFromAction(Settings.ACTION_SETTINGS);
    }

    private boolean openVpnSettings() {
        // 1. Try standard VPN settings
        Intent vpnIntent = new Intent(Settings.ACTION_VPN_SETTINGS);
        if (tryStartActivity(vpnIntent)) {
            return true;
        }

        // 2. Fallback to general wireless settings
        Intent wirelessIntent = new Intent(Settings.ACTION_WIRELESS_SETTINGS);
        if (tryStartActivity(wirelessIntent)) {
            return true;
        }

        // 3. Final fallback - open main settings
        return launchActivityFromAction(Settings.ACTION_SETTINGS);
    }

    private boolean openScreensaverSettings() {
        return new ScreensaverBridge(this).openSettings();
    }

    private boolean checkOverlayPermission() {
        return Settings.canDrawOverlays(this);
    }

    private boolean requestOverlayPermission() {
        try {
            Intent intent = new Intent(Settings.ACTION_MANAGE_OVERLAY_PERMISSION,
                    Uri.parse("package:" + getPackageName()));
            intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            startActivity(intent);
            return true;
        } catch (Exception e) {
            try {
                Intent intent = new Intent(Settings.ACTION_MANAGE_OVERLAY_PERMISSION);
                intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
                startActivity(intent);
                return true;
            } catch (Exception ex) {
                ex.printStackTrace();
                return false;
            }
        }
    }

    private boolean isAccessibilityServiceEnabled() {
        String service = getPackageName() + "/" + LauncherAccessibilityService.class.getName();
        int accessibilityEnabled = 0;
        try {
            accessibilityEnabled = Settings.Secure.getInt(
                getContentResolver(),
                Settings.Secure.ACCESSIBILITY_ENABLED
            );
        } catch (Settings.SettingNotFoundException e) {
            e.printStackTrace();
        }

        if (accessibilityEnabled == 1) {
            String settingValue = Settings.Secure.getString(
                getContentResolver(),
                Settings.Secure.ENABLED_ACCESSIBILITY_SERVICES
            );
            if (settingValue != null) {
                String[] services = settingValue.split(":");
                for (String s : services) {
                    if (s.equalsIgnoreCase(service)) {
                        return true;
                    }
                }
            }
        }
        return false;
    }

    private boolean openAccessibilitySettings() {
        return RemoteTvActions.openAccessibilitySettings(this);
    }

    private String getLatestWeatherData() {
        android.content.SharedPreferences prefs = getSharedPreferences(WeatherReceiver.PREFS_NAME, Context.MODE_PRIVATE);
        return prefs.getString(WeatherReceiver.KEY_WEATHER_JSON, null);
    }

    private boolean isBreezyWeatherInstalled() {
        try {
            getPackageManager().getPackageInfo("org.breezyweather", 0);
            return true;
        } catch (PackageManager.NameNotFoundException e) {
            return false;
        }
    }

    private boolean openBreezyWeather() {
        try {
            Intent launchIntent = getPackageManager().getLaunchIntentForPackage("org.breezyweather");
            if (launchIntent != null) {
                launchIntent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
                startActivity(launchIntent);
                return true;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    @Override
    public void onRequestPermissionsResult(int requestCode, @NonNull String[] permissions, @NonNull int[] grantResults) {
        super.onRequestPermissionsResult(requestCode, permissions, grantResults);
        if (requestCode == LegacyStorageAccess.REQUEST && legacyStorageAccess != null) legacyStorageAccess.complete();
        if (requestCode == LocalWallpaperFiles.REQUEST && wallpaperFolder != null) wallpaperFolder.local.complete();
        if (requestCode == WeatherLocationBridge.PERMISSION_REQUEST && weatherLocationBridge != null) {
            weatherLocationBridge.onPermissionResult();
        }
        if (requestCode == RemoteBatteryBridge.PERMISSION_REQUEST && remoteBattery != null) {
            remoteBattery.onPermissionResult();
        }
        if (requestCode == 1002) {
            if (pendingPermissionResult != null) {
                boolean granted = grantResults.length > 0 && grantResults[0] == PackageManager.PERMISSION_GRANTED;
                pendingPermissionResult.success(granted);
                pendingPermissionResult = null;
            }
        }
    }
}
