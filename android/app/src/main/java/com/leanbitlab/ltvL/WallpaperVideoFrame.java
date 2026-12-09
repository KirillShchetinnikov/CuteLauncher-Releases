package com.leanbitlab.ltvL;

import android.content.Context;
import android.graphics.Bitmap;
import android.media.MediaMetadataRetriever;
import android.net.Uri;
import android.util.LruCache;

import androidx.annotation.NonNull;
import androidx.annotation.Nullable;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.IOException;

final class WallpaperVideoFrame {
    private static final int MAX_EDGE = 640;
    private static final long MAX_VIDEO_BYTES = 256L * 1024 * 1024;
    private static final LruCache<String, byte[]> CACHE = new LruCache<>(4);

    @Nullable
    static synchronized byte[] load(@NonNull Context context, @Nullable String source,
                                    @Nullable Number modified, @Nullable Number size) {
        if (source == null) return null;
        Uri uri = Uri.parse(source);
        long length = size == null ? 0 : size.longValue();
        long revision = modified == null ? 0 : modified.longValue();
        String path = uri.getPath();
        if ("file".equals(uri.getScheme()) && path != null) {
            File file = new File(path);
            if (!file.isFile()) return null;
            length = file.length();
            revision = file.lastModified();
        } else if (!"content".equals(uri.getScheme())) {
            return null;
        }
        if (length > MAX_VIDEO_BYTES) return null;
        String key = revision > 0 && length > 0 ? source + "\n" + revision + ":" + length : null;
        if (key != null) {
            byte[] cached = CACHE.get(key);
            if (cached != null) return cached;
        }

        MediaMetadataRetriever retriever = new MediaMetadataRetriever();
        Bitmap frame = null;
        try {
            retriever.setDataSource(context, uri);
            frame = retriever.getScaledFrameAtTime(0, MediaMetadataRetriever.OPTION_CLOSEST_SYNC,
                    MAX_EDGE, MAX_EDGE);
            if (frame == null) return null;
            ByteArrayOutputStream output = new ByteArrayOutputStream();
            if (!frame.compress(Bitmap.CompressFormat.JPEG, 85, output)) return null;
            byte[] bytes = output.toByteArray();
            if (key != null) CACHE.put(key, bytes);
            return bytes;
        } catch (RuntimeException error) {
            return null;
        } finally {
            if (frame != null) frame.recycle();
            try {
                retriever.release();
            } catch (IOException | RuntimeException ignored) {
                // Frame extraction is optional even if the media service disconnected.
            }
        }
    }
}
