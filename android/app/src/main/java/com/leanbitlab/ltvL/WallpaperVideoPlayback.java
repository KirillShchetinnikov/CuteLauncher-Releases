package com.leanbitlab.ltvL;

import android.content.Context;
import android.media.MediaCodec;
import android.media.MediaExtractor;
import android.media.MediaFormat;
import android.media.MediaPlayer;
import android.net.Uri;
import android.os.Handler;
import android.util.Log;
import android.view.Surface;

import java.io.IOException;
import java.nio.ByteBuffer;
import java.util.Map;

/** A silent Android player. All operations run on its owner's media thread. */
final class WallpaperVideoPlayback {
    static final String TAG = "WallpaperVideo";

    interface Listener {
        void ready(int width, int height, long durationMs);
        void completed();
        void error(Exception failure);
    }

    private final Handler worker;
    private final Listener listener;
    private final MediaCodec.BufferInfo output = new MediaCodec.BufferInfo();
    private final Runnable decode = this::decode;
    private MediaPlayer player;
    private MediaExtractor extractor;
    private MediaCodec codec;
    private String videoMime;
    private boolean prepared;
    private boolean playing;
    private boolean looping;
    private boolean endOfInput;
    private boolean completed;
    private int pendingOutput = -1;
    private long positionMs;
    private long clockNs = Long.MIN_VALUE;

    WallpaperVideoPlayback(Handler worker, Listener listener) {
        this.worker = worker;
        this.listener = listener;
    }

    void open(Context context, Uri source, String engine, Surface surface) throws IOException {
        if ("mediaPlayer".equals(engine)) {
            player = new MediaPlayer();
            player.setDataSource(context, source);
            player.setSurface(surface);
            player.setVolume(0f, 0f);
            player.setOnErrorListener((current, what, extra) -> {
                if (player == current) listener.error(new IOException("MediaPlayer error " + what + "/" + extra));
                return true;
            });
            player.setOnCompletionListener(current -> {
                if (player == current) ended();
            });
            player.setOnPreparedListener(current -> {
                if (player != current) return;
                try {
                    prepared = true;
                    current.setLooping(looping);
                    listener.ready(current.getVideoWidth(), current.getVideoHeight(), current.getDuration());
                } catch (RuntimeException failure) {
                    listener.error(failure);
                }
            });
            player.prepareAsync();
            return;
        }
        if (!"mediaCodec".equals(engine)) throw new IllegalArgumentException("Unknown wallpaper player");

        extractor = new MediaExtractor();
        extractor.setDataSource(context, source, null);
        for (int index = 0; index < extractor.getTrackCount(); index++) {
            MediaFormat format = extractor.getTrackFormat(index);
            String mime = format.getString(MediaFormat.KEY_MIME);
            if (mime == null || !mime.startsWith("video/")) continue;
            int width = format.getInteger(MediaFormat.KEY_WIDTH);
            int height = format.getInteger(MediaFormat.KEY_HEIGHT);
            if (width <= 0 || height <= 0 || Math.max(width, height) > 3840 || Math.min(width, height) > 2160) {
                throw new IOException("Invalid video dimensions");
            }
            extractor.selectTrack(index);
            videoMime = mime;
            codec = MediaCodec.createDecoderByType(mime);
            codec.configure(format, surface, null, 0);
            codec.start();
            Log.i(TAG, "mediaCodec decoder=" + codec.getName() + " size=" + width + "x" + height);
            int rotation = format.containsKey(MediaFormat.KEY_ROTATION)
                    ? format.getInteger(MediaFormat.KEY_ROTATION) : 0;
            long durationUs = format.containsKey(MediaFormat.KEY_DURATION)
                    ? format.getLong(MediaFormat.KEY_DURATION) : 0;
            boolean rotated = rotation == 90 || rotation == 270;
            prepared = true;
            listener.ready(rotated ? height : width, rotated ? width : height, durationUs / 1000);
            return;
        }
        throw new IOException("Video track missing");
    }

    void setLooping(boolean value) {
        looping = value;
        if (player != null && prepared) player.setLooping(value);
    }

    void play() {
        if (!prepared || playing) return;
        if (completed) seek(0);
        playing = true;
        if (player != null) {
            player.start();
        } else {
            clockNs = Long.MIN_VALUE;
            worker.post(decode);
        }
    }

    void pause() {
        if (!playing) return;
        playing = false;
        worker.removeCallbacks(decode);
        if (player != null && prepared) player.pause();
    }

    long position() {
        return player != null && prepared ? player.getCurrentPosition() : positionMs;
    }

    void addDiagnosticState(Map<String, Object> output) {
        output.put("positionMs", position());
        if (codec != null) {
            output.put("decoder", codec.getName());
            if (videoMime != null) output.put("videoMime", videoMime);
        } else if (player != null && prepared) {
            var metrics = player.getMetrics();
            if (metrics == null) return;
            String mime = metrics.getString(MediaPlayer.MetricsConstants.MIME_TYPE_VIDEO);
            if (mime != null) output.put("videoMime", mime);
            output.put("mediaFrames", metrics.getInt(MediaPlayer.MetricsConstants.FRAMES, -1));
            output.put("mediaDropped", metrics.getInt(MediaPlayer.MetricsConstants.FRAMES_DROPPED, -1));
        }
    }

    void seek(long milliseconds) {
        completed = false;
        if (player != null && prepared) {
            player.seekTo(milliseconds, MediaPlayer.SEEK_CLOSEST_SYNC);
        } else if (codec != null) {
            extractor.seekTo(milliseconds * 1000, MediaExtractor.SEEK_TO_PREVIOUS_SYNC);
            codec.flush();
            endOfInput = false;
            pendingOutput = -1;
            positionMs = milliseconds;
            clockNs = Long.MIN_VALUE;
            if (playing) {
                worker.removeCallbacks(decode);
                worker.post(decode);
            }
        }
    }

    private void ended() {
        playing = false;
        completed = true;
        listener.completed();
    }

    private void decode() {
        if (!playing || codec == null) return;
        try {
            if (!endOfInput) feed();
            if (pendingOutput < 0) pendingOutput = codec.dequeueOutputBuffer(output, 0);
            if (pendingOutput >= 0) {
                if ((output.flags & MediaCodec.BUFFER_FLAG_END_OF_STREAM) != 0 && output.size == 0) {
                    codec.releaseOutputBuffer(pendingOutput, false);
                    pendingOutput = -1;
                    if (looping) seek(0);
                    else ended();
                    return;
                }
                long now = System.nanoTime();
                long ptsNs = output.presentationTimeUs * 1000;
                if (clockNs == Long.MIN_VALUE || now - (clockNs + ptsNs) > 150_000_000) {
                    clockNs = now - ptsNs;
                }
                long delayMs = (clockNs + ptsNs - now) / 1_000_000;
                if (delayMs > 0) {
                    worker.postDelayed(decode, delayMs);
                    return;
                }
                codec.releaseOutputBuffer(pendingOutput, true);
                positionMs = output.presentationTimeUs / 1000;
                pendingOutput = -1;
                if ((output.flags & MediaCodec.BUFFER_FLAG_END_OF_STREAM) != 0) {
                    if (looping) seek(0);
                    else ended();
                    return;
                }
            }
            worker.postDelayed(decode, 4);
        } catch (RuntimeException failure) {
            playing = false;
            listener.error(failure);
        }
    }

    private void feed() {
        int index = codec.dequeueInputBuffer(0);
        if (index < 0) return;
        ByteBuffer input = codec.getInputBuffer(index);
        if (input == null) throw new IllegalStateException("Input buffer missing");
        input.clear();
        int bytes = extractor.readSampleData(input, 0);
        if (bytes < 0) {
            endOfInput = true;
            codec.queueInputBuffer(index, 0, 0, 0, MediaCodec.BUFFER_FLAG_END_OF_STREAM);
        } else {
            codec.queueInputBuffer(index, 0, bytes, extractor.getSampleTime(), 0);
            extractor.advance();
        }
    }

    void close() {
        playing = false;
        prepared = false;
        worker.removeCallbacks(decode);
        MediaPlayer oldPlayer = player;
        player = null;
        try {
            if (oldPlayer != null) oldPlayer.release();
        } finally {
            try {
                if (codec != null) codec.release();
            } finally {
                if (extractor != null) extractor.release();
                codec = null;
                extractor = null;
            }
        }
    }
}
