package com.leanbitlab.ltvL;

import dadb.AdbConnection;
import dadb.AdbKeyPair;
import dadb.AdbShellStream;
import dadb.AdbShellResponse;
import java.io.File;
import java.io.IOException;
import java.net.InetSocketAddress;
import java.net.Socket;
import java.nio.file.Files;
import java.security.MessageDigest;
import java.util.Arrays;
import java.util.concurrent.ScheduledFuture;
import java.util.concurrent.ScheduledThreadPoolExecutor;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.locks.ReentrantLock;

/** One application-owned, serial TCP transport. A lease covers a whole operation on one worker. */
final class LocalAdbSession implements AutoCloseable {
    private static final ScheduledThreadPoolExecutor CLEANUP = new ScheduledThreadPoolExecutor(2);
    static {
        CLEANUP.setRemoveOnCancelPolicy(true);
        CLEANUP.setKeepAliveTime(10, TimeUnit.SECONDS);
        CLEANUP.allowCoreThreadTimeOut(true);
    }

    private final LocalAdbSessions owner;
    private final ReentrantLock lock = new ReentrantLock(true);
    private volatile boolean closed;
    private volatile boolean keepOpen;
    private ScheduledFuture<?> expiry;
    private ScheduledFuture<?> reconnect;
    private volatile AdbConnection connection;
    private Socket socket;
    private int port;
    private long revision;
    private byte[] keyDigest;
    private AdbShellResponse identity;

    LocalAdbSession(LocalAdbSessions owner) {
        this.owner = owner;
    }

    private boolean singleUse(boolean mappedManual) {
        if (this == owner.fast) return owner.separateRemapper();
        var caller = this == owner.background ? LocalAdbSessions.Caller.BACKGROUND : LocalAdbSessions.Caller.MANUAL;
        return (mappedManual && owner.separateRemapper()) || !caller.persistent(owner.context.getSharedPreferences("adb_connection", 0));
    }

    <T> T run(AdbBridge.Session<T> operation) throws Exception {
        return run(operation, false);
    }

    <T> T run(AdbBridge.Session<T> operation, boolean mappedManual) throws Exception {
        try (var lease = open(5000, 10000, 0, mappedManual)) {
            try {
                return operation.run(lease::execute);
            } catch (Exception | LinkageError failure) {
                lease.failed();
                throw failure;
            }
        }
    }

    Lease open(int connectMs, int readMs) throws Exception {
        return open(connectMs, readMs, 0);
    }

    Lease open(int connectMs, int readMs, int expectedPort) throws Exception {
        return open(connectMs, readMs, expectedPort, false);
    }

    Lease open(int connectMs, int readMs, int expectedPort, boolean mappedManual) throws Exception {
        if (lock.isHeldByCurrentThread()) throw new IllegalStateException("Nested ADB lease");
        if (!lock.tryLock(connectMs, TimeUnit.MILLISECONDS)) throw new IOException("ADB busy");
        return acquire(connectMs, readMs, expectedPort, mappedManual);
    }

    Lease tryOpen(int connectMs, int readMs, int expectedPort) throws Exception {
        return !lock.isHeldByCurrentThread() && lock.tryLock() ? acquire(connectMs, readMs, expectedPort, false) : null;
    }

    private Lease acquire(int connectMs, int readMs, int expectedPort, boolean mappedManual) throws Exception {
        try {
            boolean singleUse = singleUse(mappedManual);
            if (singleUse && connection != null) reset();
            var previous = connection;
            prepare(connectMs, readMs, expectedPort);
            return new Lease(singleUse, this != owner.fast && connection != previous, mappedManual);
        } catch (Exception | LinkageError failure) {
            try { connectionFailed(failure); } finally { lock.unlock(); }
            throw failure;
        }
    }

    private void prepare(int connectMs, int readMs, int expectedPort) throws Exception {
        if (closed) throw new IOException("ADB session closed");
        var context = owner.context;
        var prefs = context.getSharedPreferences("adb_connection", 0);
        var dir = new File(context.getNoBackupFilesDir(), "adb");
        if (!dir.isDirectory()) throw new IOException("ADB keys unavailable");
        owner.watch(prefs, dir);
        long configuration = owner.revision;
        int requested = prefs.getInt("port", 5555);
        if (prefs.getBoolean("tls", false) || requested < 1024 || requested > 65535
                || (expectedPort != 0 && requested != expectedPort))
            throw new IOException("ADB unavailable");
        var privateKey = new File(dir, "private-key");
        var publicKey = new File(dir, "public-key");
        var digest = MessageDigest.getInstance("SHA-256");
        digest.update(Files.readAllBytes(privateKey.toPath()));
        byte[] keys = digest.digest(Files.readAllBytes(publicKey.toPath()));
        if (connection == null || configuration != revision || requested != port
                || !Arrays.equals(keys, keyDigest) || expired()) {
            reset();
            // DadbImpl.connection() may silently replace a closed socket. Bind every
            // shell-v2 stream, including the identity check, to this one transport.
            socket = new Socket();
            socket.setTcpNoDelay(true);
            socket.connect(new InetSocketAddress("127.0.0.1", requested), connectMs);
            socket.setSoTimeout(readMs);
            connection = AdbConnection.Companion.connect(socket, AdbKeyPair.read(privateKey, publicKey),
                AdbConnection.WRITE_TIMEOUT_MILLIS);
            identity = NativeShellDiagnostics.execute(this::exchange, "id -u", "localAdb");
            if (identity.getExitCode() != 0 || !AdbShellIdentity.supported(context, identity.getOutput().trim()))
                throw new UnsupportedIdentity();
            if (configuration != owner.revision || requested != prefs.getInt("port", 5555) || prefs.getBoolean("tls", false))
                throw new IOException("ADB configuration changed during connection");
            port = requested;
            revision = configuration;
            keyDigest = keys;
        } else socket.setSoTimeout(readMs);
        if (expiry != null) expiry.cancel(false);
        expiry = null;
        cancelReconnect();
    }

    static final class UnsupportedIdentity extends IOException {}

    interface ShellConnection extends NativeShellDiagnostics.Command, AutoCloseable {}

    final class Lease implements ShellConnection {
        private final boolean firstGeneralOperation;
        private final boolean mappedManual;
        private boolean closeAfterUse;
        private boolean released;

        private Lease(boolean singleUse, boolean firstGeneralOperation, boolean mappedManual) {
            this.mappedManual = mappedManual;
            this.closeAfterUse = singleUse;
            this.firstGeneralOperation = firstGeneralOperation;
        }

        private void failed() {
            if (firstGeneralOperation) closeAfterUse = true;
        }

        @Override public AdbShellResponse shell(String command) throws Exception {
            if (released || !lock.isHeldByCurrentThread() || connection == null) throw new IOException("ADB lease closed");
            try {
                var response = command.equals("id -u") ? identity : exchange(command);
                if (response.getExitCode() != 0) failed();
                return response;
            } catch (Exception | LinkageError failure) {
                // OPEN contains the command. Never reconnect within a lease or replay a lost reply.
                connectionFailed(failure);
                throw failure;
            }
        }

        String execute(String command) throws Exception {
            var response = shell(command);
            if (response.getExitCode() != 0) throw new IOException("ADB command rejected");
            return response.getOutput();
        }

        String writeInstallSession(int session, File apk) throws Exception {
            if (released || !lock.isHeldByCurrentThread() || connection == null) throw new IOException("ADB lease closed");
            String command = "pm install-write -S " + apk.length() + " " + session + " base.apk -";
            try (var input = new java.io.FileInputStream(apk);
                 var stream = new AdbShellStream(connection.open("shell,v2,raw:" + command))) {
                byte[] chunk = new byte[32 * 1024];
                int count;
                while ((count = input.read(chunk)) != -1) {
                    stream.write(0, count == chunk.length ? chunk : Arrays.copyOf(chunk, count));
                }
                // install-write consumes exactly -S bytes from stdin.
                var response = stream.readAll();
                return response.getExitCode() == 0 ? response.getOutput() : "";
            } catch (Exception failure) {
                connectionFailed(failure);
                throw failure;
            }
        }

        @Override public void close() {
            if (released) return;
            if (!lock.isHeldByCurrentThread()) throw new IllegalStateException("ADB lease belongs to another worker");
            released = true;
            try {
                if (closeAfterUse || singleUse(mappedManual)) reset();
                else if (LocalAdbSession.this == owner.fast) scheduleExpiry();
            } finally { lock.unlock(); }
        }
    }

    private AdbShellResponse exchange(String command) throws Exception {
        try (var stream = new AdbShellStream(connection.open("shell,v2,raw:" + command))) {
            return stream.readAll();
        }
    }

    void setKeepOpen(boolean required) {
        if (closed || keepOpen == required) return;
        keepOpen = required;
        refreshRetention();
    }

    void refreshRetention() {
        CLEANUP.execute(this::applyRetention);
    }

    private void applyRetention() {
        lock.lock();
        try {
            cancelReconnect();
            if (closed) return;
            if (singleUse(false)) {
                reset();
                return;
            }
            if (!keepOpen) {
                if (expiry == null) scheduleExpiry();
                return;
            }
            if (expiry != null) expiry.cancel(false);
            expiry = null;
            if (connection == null) {
                try { prepare(5000, 10000, 0); }
                catch (Exception | LinkageError unavailable) { connectionFailed(unavailable); }
            }
        } finally { lock.unlock(); }
    }

    private void connectionFailed(Throwable failure) {
        reset();
        cancelReconnect();
        if (keepOpen && !closed && !singleUse(false) && !(failure instanceof dadb.AdbAuthException
                || failure instanceof UnsupportedIdentity || failure instanceof LinkageError))
            reconnect = CLEANUP.schedule(this::applyRetention, owner.fastIdleMillis, TimeUnit.MILLISECONDS);
    }

    private void cancelReconnect() {
        if (reconnect != null) reconnect.cancel(false);
        reconnect = null;
    }

    private void scheduleExpiry() {
        if (!keepOpen && !closed && connection != null)
            expiry = CLEANUP.schedule(this::closeIfExpired, owner.fastIdleMillis, TimeUnit.MILLISECONDS);
    }

    void invalidate() {
        var watched = connection;
        if (watched == null && !keepOpen) return;
        CLEANUP.execute(() -> {
            lock.lock();
            try { if (connection == watched) reset(); } finally { lock.unlock(); }
            if (keepOpen) applyRetention();
        });
    }

    private boolean expired() {
        return !keepOpen && expiry != null && expiry.getDelay(TimeUnit.NANOSECONDS) <= 0;
    }

    private void closeIfExpired() {
        lock.lock();
        try { if (expired()) reset(); } finally { lock.unlock(); }
    }

    private void reset() {
        if (expiry != null) expiry.cancel(false);
        expiry = null;
        if (connection != null) connection.close();
        connection = null;
        if (socket != null) {
            try { socket.close(); } catch (IOException ignored) {}
            socket = null;
        }
        keyDigest = null;
        identity = null;
    }

    @Override public void close() {
        closed = true;
        CLEANUP.execute(() -> {
            lock.lock();
            try { cancelReconnect(); reset(); } finally { lock.unlock(); }
        });
    }
}
