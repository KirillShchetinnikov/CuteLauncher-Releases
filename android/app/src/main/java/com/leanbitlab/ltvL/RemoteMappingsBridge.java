package com.leanbitlab.ltvL;

import android.content.Context;
import android.os.Handler;
import android.os.Looper;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.concurrent.Executor;
import java.util.function.BooleanSupplier;
import io.flutter.plugin.common.BinaryMessenger;
import io.flutter.plugin.common.MethodChannel;

final class RemoteMappingsBridge implements AutoCloseable {
    private final MethodChannel channel;
    private final RemoteMappingStore store;
    private final Context context;
    private final Handler main = new Handler(Looper.getMainLooper());
    private final BooleanSupplier permission;
    private volatile boolean closed;
    private boolean takingScreenshot;
    private final ScreenshotNotice screenshotNotice;
    private final Runnable learningTimeout = RemoteButtonLearning::cancel;
    RemoteMappingsBridge(Context context, BinaryMessenger messenger, Executor io, BooleanSupplier permission) {
        this.context = context.getApplicationContext();
        screenshotNotice = new ScreenshotNotice(this.context);
        this.permission = permission; store = new RemoteMappingStore(context);
        channel = new MethodChannel(messenger, "cutelauncher/remote_mappings");
        channel.setMethodCallHandler((call, result) -> {
            switch (call.method) {
                case "editing":
                    RemoteButtonRemapper.setEditing(Boolean.TRUE.equals(call.arguments));
                    if (!RemoteButtonRemapper.editing) RemoteButtonLearning.cancel();
                    result.success(null); break;
                case "learn":
                    if (!permission.getAsBoolean() || !LauncherAccessibilityService.connected()) {
                        result.error("permission_denied", "Service unavailable", null); break;
                    }
                    RemoteButtonLearning.start(code -> {
                        main.removeCallbacks(learningTimeout);
                        if (!closed) result.success(code);
                    });
                    main.postDelayed(learningTimeout, 30_000); break;
                case "cancelLearn": RemoteButtonLearning.cancel(); result.success(null); break;
                case "takeScreenshot":
                    takeScreenshot(io, result); break;
                case "screenshotInfo": case "saveScreenshotSettings":
                    io.execute(() -> {
                        try {
                            var settings = call.method.equals("screenshotInfo")
                                ? RemoteScreenshotSettings.load(this.context)
                                : RemoteScreenshotSettings.save(this.context, (Map<?, ?>) call.arguments);
                            main.post(() -> { if (!closed) result.success(settings.toMap()); });
                        } catch (IllegalArgumentException | ClassCastException invalid) {
                            main.post(() -> { if (!closed) result.error("invalid_argument", "Invalid screenshot settings", null); });
                        } catch (java.io.IOException failure) {
                            main.post(() -> { if (!closed) result.error("unavailable", "Screenshot settings unavailable", null); });
                        }
                    }); break;
                case "info": case "save": case "setEnabled": case "setSeparateAdbSession":
                    RemoteMappingConfiguration value;
                    try {
                        if ((call.method.equals("setEnabled") || call.method.equals("setSeparateAdbSession"))
                                && !(call.arguments instanceof Boolean))
                            throw new IllegalArgumentException();
                        value = call.method.equals("save")
                            ? RemoteMappingConfiguration.fromMap((Map<?, ?>)call.arguments) : null;
                    } catch (RuntimeException invalid) {
                        result.error("invalid_argument", "Invalid mapping", DiagnosticErrorDetails.from(invalid)); break;
                    }
                    io.execute(() -> {
                        try {
                            RemoteMappingConfiguration loaded;
                            if (value != null) { store.save(value); loaded = value; }
                            else if (call.method.equals("setEnabled")) loaded = store.setEnabled((Boolean)call.arguments);
                            else loaded = store.load();
                            if (call.method.equals("setSeparateAdbSession")
                                    && !LocalAdbSessions.get(this.context).setSeparateRemapper((Boolean) call.arguments))
                                throw new java.io.IOException("ADB session setting was not saved");
                            Map<String, Object> info = info(loaded);
                            main.post(() -> {
                                if (closed) return;
                                if (value != null || call.method.equals("setEnabled")) RemoteButtonRemapper.updated(loaded);
                                info.put("permission", permission.getAsBoolean());
                                info.put("connected", LauncherAccessibilityService.connected());
                                info.put("status", RemoteButtonRemapper.status);
                                result.success(info);
                            });
                        } catch (Exception ignored) {
                            main.post(() -> { if (!closed) result.error("unavailable", "Mappings unavailable", DiagnosticErrorDetails.from(ignored)); });
                        }
                    }); break;
                default: result.notImplemented();
            }
        });
    }
    private void takeScreenshot(Executor io, MethodChannel.Result result) {
        if (takingScreenshot) {
            result.error("already_requesting", "Screenshot in progress", null);
            return;
        }
        var settings = RemoteScreenshotSettings.load(context);
        takingScreenshot = true;
        main.postDelayed(() -> io.execute(() -> {
            try {
                String path = RemoteAdbCommand.captureScreenshot(context, settings.folder(),
                    LocalAdbSessions.Caller.MANUAL, () -> !closed);
                main.post(() -> {
                    if (closed) return;
                    takingScreenshot = false;
                    screenshotNotice.show(path);
                    result.success(null);
                });
            } catch (Exception | LinkageError failure) {
                main.post(() -> {
                    if (closed) return;
                    takingScreenshot = false;
                    result.error("unavailable", "Screenshot failed", null);
                });
            }
        }), settings.delay() * 1000L);
    }

    private Map<String, Object> info(RemoteMappingConfiguration configuration) {
        Map<String, Object> result = new LinkedHashMap<>(configuration.toMap());
        result.put("separateAdbSession", LocalAdbSessions.get(context).separateRemapper());
        try { result.put("tclScreenOff", TclScreenOff.available(context)); }
        catch (RuntimeException unavailable) { result.put("tclScreenOff", false); }
        result.put("directHdmi", TvInputLaunch.supportsDirectHdmi());
        result.put("tvActions", RemoteTvActions.available(context));
        return result;
    }
    @Override public void close() {
        RemoteButtonLearning.cancel(); main.removeCallbacksAndMessages(null);
        screenshotNotice.close();
        closed = true; RemoteButtonRemapper.editing = false; channel.setMethodCallHandler(null);
    }
}
