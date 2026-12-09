package com.leanbitlab.ltvL;

import android.content.Context;
import android.os.Process;
import java.io.File;
import java.io.RandomAccessFile;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Collections;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.TimeoutException;
import java.util.regex.Pattern;

/** Read only this process's recent media errors; no ADB, root or READ_LOGS permission. */
final class VideoPlaybackDiagnostics {
    private static final Pattern EPOCH = Pattern.compile("^\\s*(\\d{10}\\.\\d+)");
    private static final Pattern DECODER = Pattern.compile("\\b(?:OMX|c2)\\.[A-Za-z0-9._-]{1,112}\\b");

    static String collect(Context context) {
        try {
            String log = read(context, 8192, "160", "threadtime", "ExoPlayerImplInternal:W",
                    "MediaCodec:E", "CCodec:E", "ACodec:E", "MediaCodecVideoRenderer:W");
            if (log.isEmpty()) return "No recent media errors in application process";
            return "GL texture compatibility: " + forceSurfaceTexture() + "\n" + log;
        } catch (TimeoutException ignored) {
            return "Media log collection timed out";
        } catch (Exception ignored) {
            return "Media log unavailable on this firmware";
        }
    }

    /** Export names observed in this process only, without exporting raw log lines. */
    static Map<String, Object> trace(Context context, long sinceMs) {
        var decoders = new LinkedHashSet<String>();
        var consumers = new LinkedHashSet<String>();
        boolean available = false;
        try {
            String log = read(context, 64 * 1024, "512", "epoch", "MediaCodec:I", "CCodec:I",
                    "ACodec:I", "MediaCodecVideoRenderer:I", "BufferQueueProducer:I", "BufferQueueConsumer:I");
            available = true;
            for (String line : log.split("\n")) {
                var time = EPOCH.matcher(line);
                if (!time.find() || Double.parseDouble(time.group(1)) * 1000 < sinceMs) continue;
                var names = DECODER.matcher(line);
                while (names.find() && decoders.size() < 8) decoders.add(names.group());
                if (line.contains("ImageReader")) consumers.add("imageReader");
                if (line.contains("SurfaceTexture") || line.contains("GLConsumer")) consumers.add("surfaceTexture");
                if (line.contains("SurfaceView")) consumers.add("surfaceView");
            }
        } catch (Exception ignored) {
            // Some firmware does not expose codec tags to the app process.
        }
        return Map.of("available", available, "forceSurfaceTexture", forceSurfaceTexture(),
                "observedDecoders", new ArrayList<>(decoders), "observedConsumers", new ArrayList<>(consumers));
    }

    private static boolean forceSurfaceTexture() {
        return io.flutter.embedding.engine.renderer.FlutterRenderer.debugForceSurfaceProducerGlTextures;
    }

    private static String read(Context context, int limit, String lines, String format, String... tags)
            throws Exception {
        File temporary = null;
        java.lang.Process reader = null;
        try {
            temporary = File.createTempFile("video-log-", ".tmp", context.getCacheDir());
            var args = new ArrayList<>(List.of("logcat", "-d", "-t", lines, "--pid=" + Process.myPid(), "-v", format));
            Collections.addAll(args, tags);
            args.add("*:S");
            reader = new ProcessBuilder(args)
                .redirectErrorStream(true).redirectOutput(temporary).start();
            if (!reader.waitFor(2, TimeUnit.SECONDS)) {
                reader.destroyForcibly();
                throw new TimeoutException("Media log collection timed out");
            }
            if (reader.exitValue() != 0) throw new IllegalStateException("Media log unavailable on this firmware");
            try (RandomAccessFile input = new RandomAccessFile(temporary, "r")) {
                int count = (int) Math.min(input.length(), limit);
                input.seek(input.length() - count);
                byte[] bytes = new byte[count];
                input.readFully(bytes);
                return new String(bytes, StandardCharsets.UTF_8);
            }
        } finally {
            if (reader != null && reader.isAlive()) reader.destroyForcibly();
            if (temporary != null) temporary.delete();
        }
    }
}
