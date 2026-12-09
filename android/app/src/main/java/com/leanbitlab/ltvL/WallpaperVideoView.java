package com.leanbitlab.ltvL;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.SurfaceTexture;
import android.net.Uri;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.Looper;
import android.util.Log;
import android.view.Surface;
import android.view.TextureView;
import android.view.View;

import androidx.annotation.NonNull;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import io.flutter.plugin.common.BinaryMessenger;
import io.flutter.plugin.common.MethodChannel;
import io.flutter.plugin.common.StandardMessageCodec;
import io.flutter.plugin.platform.PlatformView;
import io.flutter.plugin.platform.PlatformViewFactory;
import io.flutter.plugin.platform.PlatformViewRegistry;

/** Video output on a native TextureView, with decoder ownership on a media thread. */
final class WallpaperVideoView implements PlatformView, TextureView.SurfaceTextureListener {
    static final String TYPE = "cutelauncher/wallpaper_video";

    static void register(PlatformViewRegistry registry, BinaryMessenger messenger) {
        registry.registerViewFactory(TYPE, new PlatformViewFactory(StandardMessageCodec.INSTANCE) {
            @Override public PlatformView create(@NonNull Context context, int id, Object arguments) {
                Map<?, ?> options = (Map<?, ?>) arguments;
                return new WallpaperVideoView(context, id, messenger,
                        Uri.parse((String) options.get("uri")), (String) options.get("engine"));
            }
        });
    }

    static void validate(Context context, String value, String engine, boolean checkPlayback,
                         MethodChannel.Result result) {
        Uri uri = Uri.parse(value);
        if (!"file".equals(uri.getScheme())) {
            result.error("wallpaper_video", "Expected a local wallpaper file", null);
            return;
        }
        Handler main = new Handler(Looper.getMainLooper());
        HandlerThread thread = new HandlerThread("WallpaperVideoValidation");
        thread.start();
        Handler worker = new Handler(thread.getLooper());
        worker.post(() -> {
            class Validation implements WallpaperVideoPlayback.Listener {
                final WallpaperVideoPlayback playback = new WallpaperVideoPlayback(worker, this);
                final SurfaceTexture texture = new SurfaceTexture(false);
                final Surface surface = new Surface(texture);
                final Runnable timeout = () -> error(new IllegalStateException("Wallpaper decoder timed out"));
                Map<String, Number> metadata;
                boolean finished;

                void finish(Exception failure) {
                    if (finished) return;
                    finished = true;
                    worker.removeCallbacks(timeout);
                    try {
                        playback.close();
                    } catch (RuntimeException error) {
                        if (failure == null) failure = error;
                    } finally {
                        surface.release();
                        texture.release();
                    }
                    Exception finalFailure = failure;
                    main.post(() -> {
                        if (finalFailure == null) result.success(metadata);
                        else sendError(result, finalFailure);
                    });
                    thread.quitSafely();
                }

                @Override public void ready(int width, int height, long durationMs) {
                    metadata = Map.of("width", width, "height", height, "duration", durationMs);
                    if (checkPlayback) playback.play();
                    else finish(null);
                }
                @Override public void completed() {
                    finish(new IllegalStateException("Video ended before the first frame"));
                }
                @Override public void error(Exception failure) { finish(failure); }
            }
            try {
                Validation validation = new Validation();
                validation.texture.setOnFrameAvailableListener(ignored -> validation.finish(null), worker);
                worker.postDelayed(validation.timeout, 20_000);
                try {
                    validation.playback.open(context, uri, engine, validation.surface);
                } catch (Exception failure) {
                    validation.error(failure);
                }
            } catch (RuntimeException failure) {
                main.post(() -> sendError(result, failure));
                thread.quitSafely();
            }
        });
    }

    private final Context context;
    private final Uri source;
    private final String engine;
    private final TextureView texture;
    private final MethodChannel channel;
    private final Handler main = new Handler(Looper.getMainLooper());
    private final HandlerThread thread = new HandlerThread("WallpaperVideo");
    private final Handler worker;
    private final List<MethodChannel.Result> closingReplies = new ArrayList<>();
    private boolean closing;
    private boolean reportedFrame;
    private Surface surface;
    private WallpaperVideoPlayback playback;
    private MethodChannel.Result initializing;
    private boolean opened;
    private boolean wantPlay;
    private boolean looping;
    private long position;

    private WallpaperVideoView(Context context, int id, BinaryMessenger messenger, Uri source, String engine) {
        this.context = context.getApplicationContext();
        this.source = source;
        this.engine = engine;
        thread.start();
        worker = new Handler(thread.getLooper());
        texture = new TextureView(context);
        texture.setOpaque(false);
        texture.setFocusable(false);
        texture.setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_NO);
        texture.setSurfaceTextureListener(this);
        channel = new MethodChannel(messenger, TYPE + "/" + id);
        channel.setMethodCallHandler((call, result) -> {
            if ("dispose".equals(call.method)) {
                close(result);
            } else if (closing) {
                result.error("closed", "Wallpaper player closed", null);
            } else if ("diagnosticSample".equals(call.method)) {
                diagnosticSample(result);
            } else {
                worker.post(() -> {
                    try {
                        switch (call.method) {
                            case "initialize" -> {
                                initializing = result;
                                opened = true;
                                open();
                                return;
                            }
                            case "play" -> {
                                wantPlay = true;
                                if (playback != null) playback.play();
                            }
                            case "pause" -> {
                                wantPlay = false;
                                if (playback != null) playback.pause();
                            }
                            case "loop" -> {
                                looping = Boolean.TRUE.equals(call.arguments);
                                if (playback != null) playback.setLooping(looping);
                            }
                            case "seek" -> {
                                position = ((Number) call.arguments).longValue();
                                if (playback != null) playback.seek(position);
                            }
                            default -> {
                                main.post(result::notImplemented);
                                return;
                            }
                        }
                        main.post(() -> result.success(null));
                    } catch (RuntimeException failure) {
                        main.post(() -> sendError(result, failure));
                    }
                });
            }
        });
    }

    private void diagnosticSample(MethodChannel.Result result) {
        Map<String, Object> values = new HashMap<>();
        values.put("textureUpdated", reportedFrame);
        values.put("hardwareAccelerated", texture.isHardwareAccelerated());
        if (reportedFrame && texture.isAvailable()) {
            Bitmap bitmap = null;
            try {
                bitmap = texture.getBitmap(12, 8);
                if (bitmap != null) {
                    int[] colors = new int[96];
                    bitmap.getPixels(colors, 0, 12, 0, 0, 12, 8);
                    byte[] rgba = new byte[colors.length * 4];
                    for (int i = 0; i < colors.length; i++) {
                        int color = colors[i];
                        rgba[i * 4] = (byte) (color >>> 16);
                        rgba[i * 4 + 1] = (byte) (color >>> 8);
                        rgba[i * 4 + 2] = (byte) color;
                        rgba[i * 4 + 3] = (byte) (color >>> 24);
                    }
                    values.put("rgba", rgba);
                }
            } catch (RuntimeException ignored) {
                // Frame readback is optional and must not interrupt playback.
            } finally {
                if (bitmap != null) bitmap.recycle();
            }
        }
        worker.post(() -> {
            try {
                if (playback != null) playback.addDiagnosticState(values);
            } catch (RuntimeException ignored) {
                // The surface or player may already be closing.
            }
            main.post(() -> result.success(values));
        });
    }

    private void open() {
        if (!opened || surface == null || playback != null) return;
        playback = new WallpaperVideoPlayback(worker, new WallpaperVideoPlayback.Listener() {
            @Override public void ready(int width, int height, long durationMs) {
                if (width <= 0 || height <= 0 || durationMs <= 0
                        || Math.max(width, height) > 3840 || Math.min(width, height) > 2160) {
                    failed(new IllegalArgumentException("Invalid wallpaper video metadata"));
                    return;
                }
                MethodChannel.Result result = initializing;
                initializing = null;
                if (result != null) {
                    main.post(() -> result.success(Map.of("width", width, "height", height, "duration", durationMs)));
                }
                playback.setLooping(looping);
                if (position > 0) playback.seek(position);
                if (wantPlay) playback.play();
                Log.i(WallpaperVideoPlayback.TAG, engine + " ready " + width + "x" + height);
            }
            @Override public void completed() {
                wantPlay = false;
                main.post(() -> channel.invokeMethod("completed", null));
            }
            @Override public void error(Exception failure) { failed(failure); }
        });
        try {
            if (!"file".equals(source.getScheme()) && !"content".equals(source.getScheme())) {
                throw new IllegalArgumentException("Wallpaper video URI must be local");
            }
            playback.open(context, source, engine, surface);
        } catch (Exception failure) {
            failed(failure);
        }
    }

    private void failed(Exception failure) {
        Log.w(WallpaperVideoPlayback.TAG, engine + " failed", failure);
        MethodChannel.Result result = initializing;
        initializing = null;
        main.post(() -> {
            if (result != null) sendError(result, failure);
            else channel.invokeMethod("error", failure.toString());
        });
    }

    private static void sendError(MethodChannel.Result result, Exception failure) {
        result.error("wallpaper_video", failure.toString(), null);
    }

    private void releaseSurface() {
        try {
            if (playback != null) playback.close();
        } finally {
            playback = null;
            if (surface != null) surface.release();
            surface = null;
        }
    }

    @Override public View getView() { return texture; }
    @Override public void dispose() { close(null); }

    private void close(MethodChannel.Result reply) {
        if (reply != null) closingReplies.add(reply);
        if (closing) return;
        closing = true;
        texture.setSurfaceTextureListener(null);
        worker.post(() -> {
            Exception error = null;
            try {
                releaseSurface();
            } catch (RuntimeException failure) {
                error = failure;
            }
            if (initializing != null) {
                MethodChannel.Result result = initializing;
                initializing = null;
                main.post(() -> result.error("closed", "Wallpaper player closed", null));
            }
            Exception releaseError = error;
            main.post(() -> {
                for (MethodChannel.Result result : closingReplies) {
                    if (releaseError == null) result.success(null);
                    else sendError(result, releaseError);
                }
                closingReplies.clear();
                channel.setMethodCallHandler(null);
            });
            thread.quitSafely();
        });
    }

    @Override public void onSurfaceTextureAvailable(@NonNull SurfaceTexture available, int width, int height) {
        reportedFrame = false;
        Surface target = new Surface(available);
        worker.post(() -> {
            surface = target;
            open();
        });
    }

    @Override public void onSurfaceTextureSizeChanged(@NonNull SurfaceTexture texture, int width, int height) { }

    @Override public boolean onSurfaceTextureDestroyed(@NonNull SurfaceTexture destroyed) {
        worker.post(() -> {
            try {
                if (playback != null) position = playback.position();
            } catch (RuntimeException ignored) {
                position = 0;
            }
            try {
                releaseSurface();
            } catch (RuntimeException failure) {
                failed(failure);
            } finally {
                destroyed.release();
            }
        });
        if (!closing) channel.invokeMethod("surfaceLost", null);
        return false;
    }

    @Override public void onSurfaceTextureUpdated(@NonNull SurfaceTexture updated) {
        if (closing || reportedFrame) return;
        reportedFrame = true;
        Log.i(WallpaperVideoPlayback.TAG, engine + " first-frame");
        channel.invokeMethod("frame", null);
    }
}
