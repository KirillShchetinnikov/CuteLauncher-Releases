package com.leanbitlab.ltvL;

import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.os.Handler;
import android.os.Looper;
import android.provider.Settings;
import androidx.annotation.NonNull;
import io.flutter.embedding.android.FlutterActivity;
import io.flutter.embedding.android.FlutterActivityLaunchConfigs.BackgroundMode;
import io.flutter.embedding.engine.FlutterEngine;
import io.flutter.plugin.common.EventChannel;
import io.flutter.plugin.common.MethodChannel;
import java.util.concurrent.Callable;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/** Separate translucent task so Back can return to the window that opened the menu. */
public final class AllAppsActivity extends FlutterActivity {
    private final Handler main = new Handler(Looper.getMainLooper());
    private final Runnable finishPanel = this::finish;
    private final ExecutorService worker = Executors.newFixedThreadPool(2);
    private LauncherAppsEventStreamHandler appEvents;
    private BackgroundStartup background;
    private DocumentFiles documents;
    private LocalWallpaperFiles localFiles;
    private LegacyStorageAccess legacyStorage;
    private MethodChannel control;
    private boolean closing, displayed;

    static boolean open(Context context) {
        try {
            context.startActivity(new Intent(Intent.ACTION_ALL_APPS)
                .setClass(context, AllAppsActivity.class).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK));
            return true;
        } catch (RuntimeException unavailable) {
            return false;
        }
    }

    @Override public FlutterEngine provideFlutterEngine(@NonNull Context context) {
        return LauncherEngineGroup.panel(context, "allAppsMain");
    }

    @Override protected BackgroundMode getBackgroundMode() { return BackgroundMode.transparent; }
    @Override public boolean shouldDestroyEngineWithHost() { return true; }
    @Override public boolean shouldHandleDeeplinking() { return false; }

    @Override public void onFlutterUiDisplayed() {
        super.onFlutterUiDisplayed();
        displayed = true;
    }

    @Override public void onBackPressed() {
        if (displayed) super.onBackPressed();
        else requestClose();
    }

    @Override public void configureFlutterEngine(@NonNull FlutterEngine engine) {
        LauncherAccessibilityService.homeOpened();
        var messenger = engine.getDartExecutor().getBinaryMessenger();
        var catalog = new ApplicationCatalog(this);
        legacyStorage = new LegacyStorageAccess(this);
        localFiles = new LocalWallpaperFiles(this, worker);
        documents = new DocumentFiles(this, worker, legacyStorage);
        var localDocuments = new LocalDocumentFiles(this, worker, localFiles);
        background = new BackgroundStartup(this);
        AdbBridge.register(this, messenger, worker);
        ImeVisibilityBridge.register(this, messenger);
        NightOverlayService.register(this, messenger, worker);
        TclBlueLight.register(this, messenger, worker);
        new MethodChannel(messenger, "cutelauncher/auto_launch").setMethodCallHandler((call, result) -> {
            if (!background.handle(call.method, call.arguments, result)) result.notImplemented();
        });
        appEvents = new LauncherAppsEventStreamHandler(this, worker, main::post);
        new EventChannel(messenger, "me.efesser.flauncher/event_apps").setStreamHandler(appEvents);
        control = new MethodChannel(messenger, "cutelauncher/remote_panel");
        control.setMethodCallHandler((call, result) -> {
            switch (call.method) {
                case "close" -> { result.success(null); requestClose(); }
                case "closed" -> { result.success(null); main.post(finishPanel); }
                default -> result.notImplemented();
            }
        });
        new MethodChannel(messenger, "me.efesser.flauncher/method").setMethodCallHandler((call, result) -> {
            try {
                switch (call.method) {
                    case "getPackageName" -> result.success(getPackageName());
                    case "getApplications" -> load(catalog::getApplications, result);
                    case "getApplicationIcon" -> load(() -> catalog.getCachedArtwork(call.arguments(), false), result);
                    case "getApplicationBanner" -> load(() -> catalog.getCachedArtwork(call.arguments(), true), result);
                    case "getPackedIcon" -> load(() -> catalog.packedIcon(call.argument("pack"), call.argument("package")), result);
                    case "launchApp" -> {
                        String pkg = call.arguments();
                        var manager = getPackageManager();
                        Intent intent = manager.getLeanbackLaunchIntentForPackage(pkg);
                        result.success(start(intent != null ? intent : manager.getLaunchIntentForPackage(pkg)));
                    }
                    case "launchActivityFromAction" -> result.success(
                        Settings.ACTION_SETTINGS.equals(call.arguments()) && RemoteTvActions.openSettings(this));
                    case "openAppInfo" -> result.success(start(new Intent(Settings.ACTION_APPLICATION_DETAILS_SETTINGS,
                        Uri.fromParts("package", call.arguments(), null))));
                    case "uninstallApp" -> result.success(start(new Intent(Intent.ACTION_DELETE,
                        Uri.fromParts("package", call.arguments(), null))));
                    case "filePickerAvailable" -> result.success(documents.pickerAvailable(call.argument("operation")));
                    case "requestFileStorage" -> localFiles.request(Boolean.TRUE.equals(call.argument("write")), result);
                    case "browseLocalFiles" -> localFiles.browse(call.argument("path"), call.argument("kind"),
                        Boolean.TRUE.equals(call.argument("showHidden")), Boolean.TRUE.equals(call.argument("initial")),
                        call.argument("startFolder"), result);
                    case "localDocumentOperation" -> localDocuments.operate(call.argument("operation"),
                        call.argument("selected"), call.argument("source"), call.argument("name"), result);
                    case "pickImageDocument" -> documents.open("image/*", LocalDocumentFiles.limit(call.method), result);
                    case "pickReplacementApk" -> documents.open(AppReplacement.MIME, AppReplacement.MAX_BYTES, result);
                    case "inspectReplacementApk", "replaceApp" -> load(() -> AppReplacement.handle(this, call.method,
                        call.argument("path"), call.argument("oldPackage"), call.argument("newPackage")), result);
                    case "playClickSound" -> {
                        getSystemService(android.media.AudioManager.class)
                            .playSoundEffect(android.media.AudioManager.FX_KEY_CLICK, 1f);
                        result.success(null);
                    }
                    default -> result.notImplemented();
                }
            } catch (RuntimeException error) {
                result.error("unavailable", "Operation unavailable", DiagnosticErrorDetails.from(error));
            }
        });
    }

    private <T> void load(Callable<T> read, MethodChannel.Result result) {
        ApplicationLoader.load(worker, main::post, read,
            value -> { if (!isDestroyed()) result.success(value); },
            error -> { if (!isDestroyed()) result.error("unavailable", "Operation unavailable",
                DiagnosticErrorDetails.from(error)); });
    }

    private boolean start(Intent intent) {
        if (intent == null) return false;
        try { startActivity(intent); return true; }
        catch (RuntimeException unavailable) { return false; }
    }

    private void requestClose() {
        if (closing) return;
        closing = true;
        control.invokeMethod("dispose", null);
        main.postDelayed(finishPanel, 1500);
    }

    @Override protected void onActivityResult(int requestCode, int resultCode, Intent data) {
        super.onActivityResult(requestCode, resultCode, data);
        if (requestCode == DocumentFiles.REQUEST) documents.complete(resultCode, data);
        if (requestCode == LocalWallpaperFiles.REQUEST) localFiles.complete();
    }

    @Override public void onRequestPermissionsResult(int requestCode, @NonNull String[] permissions,
                                                      @NonNull int[] grantResults) {
        super.onRequestPermissionsResult(requestCode, permissions, grantResults);
        if (requestCode == LegacyStorageAccess.REQUEST) legacyStorage.complete();
        if (requestCode == LocalWallpaperFiles.REQUEST) localFiles.complete();
    }

    @Override public void cleanUpFlutterEngine(@NonNull FlutterEngine engine) {
        main.removeCallbacksAndMessages(null);
        appEvents.onCancel(null);
        background.close();
        localFiles.close();
        legacyStorage.close();
        NightOverlayService.detachVisibility(engine.getDartExecutor().getBinaryMessenger());
        // Let any document/database changes become visible to an existing Home.
        LauncherActivity.allAppsClosed();
        super.cleanUpFlutterEngine(engine);
    }

    @Override protected void onDestroy() {
        super.onDestroy();
        worker.shutdownNow();
    }
}
