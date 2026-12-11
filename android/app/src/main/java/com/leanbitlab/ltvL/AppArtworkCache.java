package com.leanbitlab.ltvL;

import java.io.BufferedInputStream;
import java.io.BufferedOutputStream;
import java.io.DataInputStream;
import java.io.DataOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.StandardCopyOption;
import java.util.Arrays;
import java.util.Comparator;
import java.util.Map;
import java.util.concurrent.atomic.AtomicLong;
import java.util.zip.CRC32;

/** Bounded disk cache of Android artwork. Use it from the image worker pool. */
final class AppArtworkCache {
    private static final int MAX_IMAGE_BYTES = 4 * 1024 * 1024;
    private static final int MAX_FILES = 384;
    private static final Object WRITE_LOCK = new Object();
    private final File directory;
    private static AppArtworkCache shared;
    private volatile int maxBytes = 32 * 1024 * 1024;
    private volatile long generation;
    private final AtomicLong hits = new AtomicLong(), reads = new AtomicLong(), readNanos = new AtomicLong();
    private long writes, writeNanos, waitNanos, errors;

    static synchronized AppArtworkCache shared(File root, int initialMiB) {
        if (shared == null || !shared.directory.getParentFile().equals(root)) {
            shared = new AppArtworkCache(root);
            shared.maxBytes = initialMiB * 1024 * 1024;
        }
        return shared;
    }

    long generation() { return generation; }

    Map<String, Long> manage(int limitMiB, boolean clear) throws IOException {
        return manage(limitMiB, clear, false);
    }

    Map<String, Long> manage(int limitMiB, boolean clear, boolean sync) throws IOException {
        synchronized (WRITE_LOCK) {
            int budget = limitMiB * 1024 * 1024;
            boolean trimRequired = sync || clear || budget == 0 || budget < maxBytes;
            if (clear || budget == 0) generation++;
            maxBytes = budget;
            long freed = 0;
            if (trimRequired && directory.exists()) {
                freed = trim(null, 0, clear ? 0 : budget);
                if (clear || budget == 0) Files.deleteIfExists(new File(directory, "pending").toPath());
            }
            File[] files = directory.exists() ? entries(null) : new File[0];
            long bytes = 0;
            for (File file : files) bytes += file.length();
            return Map.of("bytes", bytes, "entries", (long) files.length, "freed", freed,
                    "reads", reads.get(), "diskHits", hits.get(), "writes", writes,
                    "readUs", readNanos.get() / 1000, "writeUs", writeNanos / 1000,
                    "queueWaitUs", waitNanos / 1000, "writeErrors", errors);
        }
    }

    AppArtworkCache(File cacheDirectory) {
        directory = new File(cacheDirectory, "app-artwork-v1");
    }

    byte[] read(String packageName, boolean banner, String revision) {
        if (maxBytes == 0) return null;
        long start = System.nanoTime();
        reads.incrementAndGet();
        try (var input = new DataInputStream(new BufferedInputStream(
                new FileInputStream(file(packageName, banner))))) {
            if (!revision.equals(input.readUTF())) return null;
            int length = input.readInt();
            if (length < 0 || length > MAX_IMAGE_BYTES) return null;
            int expectedChecksum = input.readInt();
            byte[] bytes = new byte[length];
            input.readFully(bytes);
            if (expectedChecksum != checksum(bytes) || input.read() != -1) return null;
            hits.incrementAndGet();
            return bytes;
        } catch (IOException ignored) {
            return null;
        } finally {
            readNanos.addAndGet(System.nanoTime() - start);
        }
    }

    void save(String packageName, boolean banner, String revision, byte[] bytes) {
        save(packageName, banner, revision, bytes, generation);
    }

    void save(String packageName, boolean banner, String revision, byte[] bytes, long expectedGeneration) {
        if (maxBytes == 0 || bytes.length > MAX_IMAGE_BYTES) return;
        long queued = System.nanoTime();
        synchronized (WRITE_LOCK) {
            if (expectedGeneration != generation || maxBytes == 0) return;
            long start = System.nanoTime();
            waitNanos += start - queued;
            File pending = new File(directory, "pending");
            try {
                Files.createDirectories(directory.toPath());
                try (var output = new DataOutputStream(new BufferedOutputStream(new FileOutputStream(pending)))) {
                    output.writeUTF(revision);
                    output.writeInt(bytes.length);
                    output.writeInt(checksum(bytes));
                    output.write(bytes);
                }
                if (pending.length() > maxBytes) return;
                trim(file(packageName, banner), pending.length(), maxBytes);
                Files.move(pending.toPath(), file(packageName, banner).toPath(),
                        StandardCopyOption.ATOMIC_MOVE, StandardCopyOption.REPLACE_EXISTING);
                writes++;
            } catch (IOException ignored) {
                errors++;
                // Cache storage is optional. The caller still receives the generated artwork.
            } finally {
                pending.delete();
                writeNanos += System.nanoTime() - start;
            }
        }
    }

    private File file(String packageName, boolean banner) {
        return new File(directory, packageName + (banner ? ".banner" : ".icon"));
    }

    private File[] entries(File replacement) throws IOException {
        File[] files = directory.listFiles((dir, name) ->
                (name.endsWith(".banner") || name.endsWith(".icon")) && (replacement == null || !name.equals(replacement.getName())));
        if (files == null) throw new IOException("Artwork cache directory unavailable");
        return files;
    }

    private long trim(File replacement, long incomingBytes, int budget) throws IOException {
        File[] files = entries(replacement);
        long bytes = incomingBytes;
        int count = files.length + (replacement == null ? 0 : 1);
        for (File file : files) bytes += file.length();
        if (budget > 0 && bytes <= budget && count <= MAX_FILES) return 0;
        long before = bytes;

        Arrays.sort(files, Comparator.comparingLong(File::lastModified));
        for (File file : files) {
            long length = file.length();
            Files.deleteIfExists(file.toPath());
            bytes -= length;
            count--;
            if (budget > 0 && bytes <= budget && count <= MAX_FILES) break;
        }
        return before - bytes;
    }

    private static int checksum(byte[] bytes) {
        CRC32 crc = new CRC32();
        crc.update(bytes);
        return (int) crc.getValue();
    }
}
