package com.leanbitlab.ltvL;

import android.content.Context;
import android.os.Looper;
import dadb.AdbKeyPair;
import java.io.File;
import java.io.IOException;
import java.net.InetAddress;
import java.net.ServerSocket;
import java.net.Socket;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.nio.charset.StandardCharsets;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.Executors;
import java.util.concurrent.TimeUnit;
import org.junit.After;
import org.junit.Before;
import org.junit.Test;
import org.junit.runner.RunWith;
import org.robolectric.RobolectricTestRunner;
import org.robolectric.RuntimeEnvironment;
import org.robolectric.Shadows;
import org.robolectric.annotation.Config;
import static com.leanbitlab.ltvL.AdbConnectionCheckTest.readPacket;
import static com.leanbitlab.ltvL.AdbConnectionCheckTest.sendPacket;
import static org.junit.Assert.*;

@RunWith(RobolectricTestRunner.class)
@Config(sdk = 28)
public class LocalAdbSessionTest {
    private static final String PLAY = RemoteAdbCommand.bounded("input keyevent 85");
    private static final byte[] EMPTY = new byte[0];
    private final Context context = RuntimeEnvironment.getApplication();
    private final java.util.concurrent.ExecutorService server = Executors.newSingleThreadExecutor();
    private ServerSocket listener;
    private File privateKey, publicKey;
    private LocalAdbSessions sessions;

    private LocalAdbSession session(long idleMs) {
        sessions = new LocalAdbSessions(context, idleMs);
        return sessions.fast;
    }

    @Before public void setup() throws Exception {
        var dir = new File(context.getNoBackupFilesDir(), "adb");
        assertTrue(dir.mkdirs());
        privateKey = new File(dir, "private-key");
        publicKey = new File(dir, "public-key");
        AdbKeyPair.generate(privateKey, publicKey);
        listener = new ServerSocket(0, 4, InetAddress.getByName("127.0.0.1"));
        listener.setSoTimeout(4000);
        context.getSharedPreferences("adb_connection", 0).edit().putInt("port", listener.getLocalPort()).commit();
    }

    @After public void cleanup() throws Exception {
        if (sessions != null) sessions.close();
        listener.close();
        server.shutdownNow();
    }

    private Socket accept() throws Exception {
        var socket = listener.accept();
        readPacket(socket, 0x4e584e43, null);
        sendPacket(socket, 0x4e584e43, 0x01000001, 4096, "device::features=shell_v2;".getBytes(StandardCharsets.UTF_8));
        return socket;
    }

    private static void expectOpen(Socket socket, int id, String command) throws Exception {
        assertArrayEquals(("shell,v2,raw:" + command + "\0").getBytes(StandardCharsets.UTF_8),
            readPacket(socket, 0x4e45504f, id));
    }

    private static void reply(Socket socket, int id, String command, String output) throws Exception {
        reply(socket, id, command, output, 0);
    }

    private static void reply(Socket socket, int id, String command, String output, int exitCode) throws Exception {
        expectOpen(socket, id, command);
        sendPacket(socket, 0x59414b4f, 7, id, EMPTY);
        finishShell(socket, id, output, exitCode);
    }

    private static void finishShell(Socket socket, int id, String output, int exitCode) throws Exception {
        byte[] text = output.getBytes(StandardCharsets.UTF_8);
        byte[] packets = ByteBuffer.allocate(11 + text.length).order(ByteOrder.LITTLE_ENDIAN)
            .put((byte) 1).putInt(text.length).put(text).put((byte) 3).putInt(1).put((byte) exitCode).array();
        sendPacket(socket, 0x45545257, 7, id, packets);
        readPacket(socket, 0x59414b4f, id);
        readPacket(socket, 0x45534c43, id);
    }

    @Test public void replacementCommitsAfterRemoval() throws Exception {
        verifyReplacement("success");
    }

    @Test public void replacementReportsFailedCommitAfterRemoval() throws Exception {
        verifyReplacement("partial");
    }

    @Test public void failedStagingAbandonsSessionWithoutRemovingOldApp() throws Exception {
        verifyReplacement("operation_failed");
    }

    private void verifyReplacement(String expectedStatus) throws Exception {
        sessions = LocalAdbSessions.get(context);
        String oldPkg = "example.old", target = "example.new", own = context.getPackageName();
        var old = new android.content.pm.PackageInfo();
        old.packageName = oldPkg;
        old.applicationInfo = new android.content.pm.ApplicationInfo();
        old.applicationInfo.packageName = oldPkg;
        Shadows.shadowOf(context.getPackageManager()).installPackage(old);
        File apk = new File(context.getCacheDir(), "selection.apk");
        byte[] bytes = {0, 10, -1, 1};
        java.nio.file.Files.write(apk.toPath(), bytes);
        var peer = server.submit(() -> {
            try (var socket = accept()) {
                reply(socket, 1, "id -u", "2000");
                reply(socket, 2, "am get-current-user", "0");
                reply(socket, 3, "pm list packages --user 0 -U " + own,
                    "package:" + own + " uid:" + android.os.Process.myUid());
                reply(socket, 4, "pm install-create -R --user 0 --pkg " + target + " -S 4",
                    "Success: created install session [13]");
                expectOpen(socket, 5, "pm install-write -S 4 13 base.apk -");
                sendPacket(socket, 0x59414b4f, 7, 5, EMPTY);
                assertArrayEquals(new byte[]{0, 4, 0, 0, 0, 0, 10, -1, 1}, readPacket(socket, 0x45545257, 5));
                sendPacket(socket, 0x59414b4f, 7, 5, EMPTY);
                if (expectedStatus.equals("operation_failed")) {
                    finishShell(socket, 5, "Failure", 1);
                    reply(socket, 6, "pm install-abandon 13", "Success");
                } else {
                    finishShell(socket, 5, "Success: streamed 4 bytes", 0);
                    reply(socket, 6, "pm uninstall --user 0 " + oldPkg, "Success");
                    if (expectedStatus.equals("success")) {
                        reply(socket, 7, "pm install-commit 13", "Success");
                    } else {
                        reply(socket, 7, "pm install-commit 13", "Failure", 1);
                        reply(socket, 8, "pm install-abandon 13", "Success");
                    }
                }
            }
            return null;
        });
        var status = AppReplacement.replace(context, apk, oldPkg, target);
        peer.get(5, TimeUnit.SECONDS);
        assertEquals(expectedStatus, status);
    }

    @Test public void reusesOneVerifiedSocketUntilIdleAfterCompletion() throws Exception {
        var idleClose = new CountDownLatch(1);
        var peer = server.submit(() -> {
            try (var socket = accept()) {
                reply(socket, 1, "id -u", "2000\n");
                reply(socket, 2, PLAY, "");
                reply(socket, 3, PLAY, "");
                assertEquals(-1, socket.getInputStream().read());
                idleClose.countDown();
            }
            try (var next = accept()) {
                reply(next, 1, "id -u", "0\n");
                reply(next, 2, PLAY, "");
                assertEquals(-1, next.getInputStream().read());
            }
            return null;
        });
        var session = session(200);
        try (session) {
            session.run(shell -> {
                shell.execute(PLAY);
                Thread.sleep(300); // Still part of this operation.
                return "";
            });
            session.run(shell -> shell.execute(PLAY));
            assertTrue(idleClose.await(3, TimeUnit.SECONDS));
            session.run(shell -> shell.execute(PLAY));
            assertTrue(AdbShellIdentity.takeWarning(context));
            assertFalse(AdbShellIdentity.takeWarning(context));
        }
        assertThrows(IOException.class, () -> session.run(shell -> shell.execute(PLAY)));
        peer.get(4, TimeUnit.SECONDS);
    }

    @Test public void lostAcknowledgementNeverReplaysAndNextRequestChecksNewUid() throws Exception {
        var peer = server.submit(() -> {
            try (var socket = accept()) {
                reply(socket, 1, "id -u", "2000");
                expectOpen(socket, 2, PLAY); // The action arrived, but the reply is lost.
            }
            try (var rejected = accept()) {
                reply(rejected, 1, "id -u", "1007");
                assertEquals(-1, rejected.getInputStream().read());
            }
            try (var recovered = accept()) {
                reply(recovered, 1, "id -u", "2000");
                reply(recovered, 2, "echo next", "next\n");
            }
            return null;
        });
        try (var session = session(2000)) {
            assertThrows(Exception.class, () -> session.run(shell -> shell.execute(PLAY)));
            assertThrows(IOException.class, () -> session.run(shell -> shell.execute(PLAY)));
            assertEquals("next\n", session.run(shell -> shell.execute("echo next")));
        }
        peer.get(4, TimeUnit.SECONDS);
    }

    @Test public void replacingKeysAndChangingPortInvalidatesWarmConnection() throws Exception {
        var peer = server.submit(() -> {
            for (int i = 0; i < 2; i++) {
                try (var socket = accept()) {
                    reply(socket, 1, "id -u", "2000");
                    reply(socket, 2, PLAY, "");
                    assertEquals(-1, socket.getInputStream().read());
                }
            }
            return null;
        });
        try (var session = session(30000)) {
            session.run(shell -> shell.execute(PLAY));
            AdbKeyPair.generate(privateKey, publicKey);
            session.run(shell -> shell.execute(PLAY));
            context.getSharedPreferences("adb_connection", 0).edit().putInt("port", 0).commit();
            Shadows.shadowOf(Looper.getMainLooper()).idle();
            peer.get(4, TimeUnit.SECONDS); // Close even without another command.
            assertThrows(IOException.class, () -> session.run(shell -> shell.execute(PLAY)));
        }
    }

    @Test public void disconnectBetweenPressesAndOwnerShutdown() throws Exception {
        var dropped = new CountDownLatch(1);
        var peer = server.submit(() -> {
            try (var first = accept()) {
                reply(first, 1, "id -u", "2000");
                reply(first, 2, PLAY, "");
            }
            dropped.countDown();
            try (var next = accept()) {
                reply(next, 1, "id -u", "2000");
                reply(next, 2, PLAY, "");
                assertEquals(-1, next.getInputStream().read());
            }
            return null;
        });
        try (var session = session(30000)) {
            session.run(shell -> shell.execute(PLAY));
            assertTrue(dropped.await(4, TimeUnit.SECONDS));
            assertThrows(Exception.class, () -> session.run(shell -> shell.execute(PLAY)));
            session.run(shell -> shell.execute(PLAY));
        }
        peer.get(4, TimeUnit.SECONDS); // Owner closes the live socket well before its idle deadline.
    }

    @Test public void recentsAndMappedShellUseManualWhileBackgroundAndKeysHaveTheirOwnSockets() throws Exception {
        context.getSharedPreferences("adb_connection", 0).edit()
            .putString("connection_snapshot", "{\"status\":\"ready\"}").commit();
        sessions = LocalAdbSessions.get(context);
        var peer = server.submit(() -> {
            try (var background = accept()) {
                reply(background, 1, "id -u", "2000");
                reply(background, 2, "echo poll", "poll");
                try (var manual = accept()) {
                    reply(manual, 1, "id -u", "2000"); // RecentAppsBridge.access
                    reply(manual, 2, "echo begin", "begin");
                    try (var key = accept()) {
                        reply(key, 1, "id -u", "2000");
                        reply(key, 2, PLAY, "");
                    }
                    reply(manual, 3, "echo end", "end");
                }
                reply(background, 3, "head -n 1 /proc/stat", "cpu  1 2 3 4");
            }
            return null;
        });
        var started = new CountDownLatch(1);
        var release = new CountDownLatch(1);
        var workers = Executors.newFixedThreadPool(3);
        var polling = new CountDownLatch(1);
        try {
            var poll = workers.submit(() -> LocalAdbSessions.Caller.BACKGROUND.run(context, shell -> {
                shell.execute("echo poll");
                polling.countDown();
                if (!release.await(4, TimeUnit.SECONDS)) throw new AssertionError("Poll timed out");
                return "";
            }));
            assertTrue(polling.await(4, TimeUnit.SECONDS));
            assertEquals(true, RecentAppsBridge.access(context).get("adb"));
            var management = workers.submit(() -> LocalAdbSessions.Caller.MAPPED_MANUAL.run(context, shell -> {
                shell.execute("echo begin");
                started.countDown();
                if (!release.await(4, TimeUnit.SECONDS)) throw new AssertionError("Management timed out");
                return shell.execute("echo end");
            }));
            assertTrue(started.await(4, TimeUnit.SECONDS));
            var cpu = new SystemCpuAdb();
            assertNull(workers.submit(() -> cpu.read(context, 1, true, false).counters()).get(1, TimeUnit.SECONDS));
            assertEquals("", sessions.fast.run(shell -> shell.execute(PLAY)));
            release.countDown();
            poll.get(2, TimeUnit.SECONDS);
            assertEquals("end", management.get(2, TimeUnit.SECONDS));
            assertArrayEquals(new long[]{10, 4},
                workers.submit(() -> cpu.read(context, 2, true, false).counters()).get(2, TimeUnit.SECONDS));
            peer.get(4, TimeUnit.SECONDS);
        } finally {
            release.countDown();
            workers.shutdownNow();
        }
    }

    @Test public void shortPollTimeoutAppliesToAnAlreadyWarmSocket() throws Exception {
        var peer = server.submit(() -> {
            try (var socket = accept()) {
                reply(socket, 1, "id -u", "2000");
                reply(socket, 2, "echo warm", "warm");
                expectOpen(socket, 3, "echo slow");
                // With the old (10 second) timeout the client would still be waiting here.
                socket.setSoTimeout(2500);
                assertEquals(-1, socket.getInputStream().read());
            }
            return null;
        });
        var lane = session(30000);
        lane.run(shell -> shell.execute("echo warm"));
        try (var poll = lane.open(750, 150)) {
            assertThrows(Exception.class, () -> poll.execute("echo slow"));
            assertThrows(IOException.class, () -> poll.execute("echo no-replay"));
        }
        peer.get(3, TimeUnit.SECONDS);
    }

    @Test public void configurationChangeClosesAllThreeIdleSocketsWithoutANewRequest() throws Exception {
        sessions = LocalAdbSessions.get(context);
        var peer = server.submit(() -> {
            try (var fast = accept()) {
                reply(fast, 1, "id -u", "0");
                reply(fast, 2, PLAY, "");
                try (var manual = accept()) {
                    reply(manual, 1, "id -u", "2000");
                    reply(manual, 2, "echo manual", "manual");
                    try (var background = accept()) {
                        reply(background, 1, "id -u", "2000");
                        reply(background, 2, "echo poll", "poll");
                        assertEquals(-1, background.getInputStream().read());
                    }
                    assertEquals(-1, manual.getInputStream().read());
                    assertEquals(-1, fast.getInputStream().read());
                }
            }
            return null;
        });
        sessions.fast.run(shell -> shell.execute(PLAY));
        AdbBridge.recentSession(context, shell -> shell.execute("echo manual"));
        sessions.background.run(shell -> shell.execute("echo poll"));
        context.getSharedPreferences("adb_connection", 0).edit().putBoolean("tls", true).commit();
        Shadows.shadowOf(Looper.getMainLooper()).idle();
        peer.get(4, TimeUnit.SECONDS);
    }

    @Test public void defaultGeneralSessionStaysOpenUntilOwnerClosesWhileFastSessionExpires() throws Exception {
        sessions = new LocalAdbSessions(context, 200);
        var fastClosed = new CountDownLatch(1);
        var peer = server.submit(() -> {
            try (var fast = accept()) {
                reply(fast, 1, "id -u", "2000");
                reply(fast, 2, PLAY, "");
                try (var general = accept()) {
                    reply(general, 1, "id -u", "2000");
                    reply(general, 2, "echo poll", "poll");
                    assertEquals(-1, fast.getInputStream().read());
                    fastClosed.countDown();
                    reply(general, 3, "echo poll", "poll");
                    reply(general, 4, "echo poll", "poll");
                    assertEquals(-1, general.getInputStream().read());
                }
            }
            return null;
        });
        sessions.fast.run(shell -> shell.execute(PLAY));
        sessions.manual.run(shell -> shell.execute("echo poll"));
        assertTrue(fastClosed.await(1, TimeUnit.SECONDS));
        for (int i = 0; i < 2; i++) {
            Thread.sleep(650);
            assertEquals("poll", sessions.manual.run(shell -> shell.execute("echo poll")));
        }
        sessions.close();
        peer.get(3, TimeUnit.SECONDS);
    }

    @Test public void temporaryModeDropsIdleSocketAndCreatesOneVerifiedSocketPerOperation() throws Exception {
        sessions = LocalAdbSessions.get(context);
        var prefs = context.getSharedPreferences("adb_connection", 0);
        var idleClosed = new CountDownLatch(1);
        var peer = server.submit(() -> {
            try (var warm = accept()) {
                reply(warm, 1, "id -u", "2000");
                reply(warm, 2, "echo warm", "warm");
                assertEquals(-1, warm.getInputStream().read());
                idleClosed.countDown();
            }
            for (int i = 0; i < 2; i++) {
                try (var temporary = accept()) {
                    reply(temporary, 1, "id -u", "2000");
                    reply(temporary, 2, "echo one", "one");
                    reply(temporary, 3, "echo two", "two");
                    assertEquals(-1, temporary.getInputStream().read());
                }
            }
            return null;
        });
        assertTrue(LocalAdbSessions.Caller.MANUAL.persistent(prefs));
        AdbBridge.recentSession(context, shell -> shell.execute("echo warm"));
        assertTrue(LocalAdbSessions.Caller.MANUAL.setPersistent(prefs, false));
        Shadows.shadowOf(Looper.getMainLooper()).idle();
        assertTrue(idleClosed.await(2, TimeUnit.SECONDS));
        for (int i = 0; i < 2; i++) {
            try (var lease = sessions.manual.open(1000, 4000)) {
                assertEquals("one", lease.execute("echo one"));
                if (i == 1) assertTrue(LocalAdbSessions.Caller.MANUAL.setPersistent(prefs, true));
                assertEquals("two", lease.execute("echo two"));
            }
        }
        peer.get(3, TimeUnit.SECONDS);
    }

    @Test public void independentModesInheritThePreviousChoiceOnUpgrade() {
        var prefs = context.getSharedPreferences("adb_connection", 0);
        var manual = LocalAdbSessions.Caller.MANUAL;
        var background = LocalAdbSessions.Caller.BACKGROUND;
        assertTrue(manual.persistent(prefs));
        assertTrue(background.persistent(prefs));
        prefs.edit().putBoolean("persistent_general_session", false).commit();
        assertFalse(manual.persistent(prefs));
        assertFalse(background.persistent(prefs));
        assertTrue(background.setPersistent(prefs, true));
        assertFalse(manual.persistent(prefs));
        assertTrue(manual.setPersistent(prefs, true));
        assertTrue(background.setPersistent(prefs, false));
        assertTrue(manual.persistent(prefs));
        assertTrue(LocalAdbSessions.Caller.MAPPED_MANUAL.persistent(prefs));
        assertFalse(background.persistent(prefs));
    }

    @Test public void changingEitherModeClosesOnlyItsOwnIdleSocket() throws Exception {
        sessions = LocalAdbSessions.get(context);
        var prefs = context.getSharedPreferences("adb_connection", 0);
        var peer = server.submit(() -> {
            try (var poll = accept()) {
                reply(poll, 1, "id -u", "2000");
                reply(poll, 2, "echo poll", "poll");
                try (var ui = accept()) {
                    reply(ui, 1, "id -u", "2000");
                    reply(ui, 2, "echo manual", "manual");
                    assertEquals(-1, ui.getInputStream().read());
                }
                reply(poll, 3, "echo poll", "poll");
                try (var ui = accept()) {
                    reply(ui, 1, "id -u", "2000");
                    reply(ui, 2, "echo manual", "manual");
                    assertEquals(-1, poll.getInputStream().read());
                    try (var once = accept()) {
                        reply(once, 1, "id -u", "2000");
                        reply(once, 2, "echo poll", "poll");
                        assertEquals(-1, once.getInputStream().read());
                    }
                    reply(ui, 3, "echo manual", "manual");
                }
            }
            return null;
        });
        var background = LocalAdbSessions.Caller.BACKGROUND;
        var manual = LocalAdbSessions.Caller.MANUAL;
        background.run(context, shell -> shell.execute("echo poll"));
        manual.run(context, shell -> shell.execute("echo manual"));
        assertTrue(manual.setPersistent(prefs, false));
        Shadows.shadowOf(Looper.getMainLooper()).idle();
        background.run(context, shell -> shell.execute("echo poll"));
        assertTrue(manual.setPersistent(prefs, true));
        manual.run(context, shell -> shell.execute("echo manual"));
        assertTrue(background.setPersistent(prefs, false));
        Shadows.shadowOf(Looper.getMainLooper()).idle();
        background.run(context, shell -> shell.execute("echo poll"));
        manual.run(context, shell -> shell.execute("echo manual"));
        peer.get(3, TimeUnit.SECONDS);
    }

    @Test public void disablingPersistenceLetsTheInFlightOperationFinish() throws Exception {
        sessions = LocalAdbSessions.get(context);
        var peer = server.submit(() -> {
            try (var socket = accept()) {
                reply(socket, 1, "id -u", "2000");
                reply(socket, 2, "echo before", "before");
                reply(socket, 3, "echo after", "after");
                assertEquals(-1, socket.getInputStream().read());
            }
            return null;
        });
        AdbBridge.recentSession(context, shell -> {
            shell.execute("echo before");
            assertTrue(LocalAdbSessions.Caller.MANUAL.setPersistent(context.getSharedPreferences("adb_connection", 0), false));
            Shadows.shadowOf(Looper.getMainLooper()).idle();
            return shell.execute("echo after");
        });
        peer.get(3, TimeUnit.SECONDS);
    }

    @Test public void generalSessionIsRetainedAfterTheFirstSuccessfulRequest() throws Exception {
        sessions = LocalAdbSessions.get(context);
        var peer = server.submit(() -> {
            try (var failed = accept()) {
                reply(failed, 1, "id -u", "2000");
                reply(failed, 2, "false", "", 1);
                assertEquals(-1, failed.getInputStream().read());
            }
            try (var retained = accept()) {
                reply(retained, 1, "id -u", "2000");
                reply(retained, 2, "echo first", "first");
                reply(retained, 3, "false", "", 1);
                reply(retained, 4, "echo next", "next");
            }
            return null;
        });
        var general = sessions.manual;
        assertThrows(IOException.class, () -> general.run(shell -> shell.execute("false")));
        assertEquals("first", general.run(shell -> shell.execute("echo first")));
        assertThrows(IOException.class, () -> general.run(shell -> shell.execute("false")));
        assertEquals("next", general.run(shell -> shell.execute("echo next")));
        peer.get(3, TimeUnit.SECONDS);
    }

    @Test public void selectedBindingPreopensOneSocketUntilRemoved() throws Exception {
        var lane = session(250);
        var ready = new CountDownLatch(1);
        var peer = server.submit(() -> {
            try (var socket = accept()) {
                reply(socket, 1, "id -u", "2000");
                ready.countDown();
                reply(socket, 2, PLAY, "");
                reply(socket, 3, PLAY, "");
                assertEquals(-1, socket.getInputStream().read());
            }
            return null;
        });
        lane.setKeepOpen(true);
        assertTrue(ready.await(3, TimeUnit.SECONDS)); // Before the first user command.
        Thread.sleep(400);
        lane.run(shell -> shell.execute(PLAY));
        Thread.sleep(400);
        lane.setKeepOpen(false);
        lane.run(shell -> shell.execute(PLAY)); // Still usable during the normal idle interval.
        peer.get(3, TimeUnit.SECONDS);
    }

    @Test public void pinnedTransportRecoversWithoutRepeatingAnUnacknowledgedAction() throws Exception {
        var lane = session(200);
        var ready = new CountDownLatch(1);
        var recovered = new CountDownLatch(1);
        var peer = server.submit(() -> {
            try (var first = accept()) {
                reply(first, 1, "id -u", "2000");
                ready.countDown();
                expectOpen(first, 2, PLAY);
            }
            try (var next = accept()) {
                reply(next, 1, "id -u", "0");
                recovered.countDown();
                assertEquals(-1, next.getInputStream().read()); // Only the handshake and identity probe.
            }
            return null;
        });
        lane.setKeepOpen(true);
        assertTrue(ready.await(3, TimeUnit.SECONDS));
        assertThrows(Exception.class, () -> lane.run(shell -> shell.execute(PLAY)));
        assertTrue(recovered.await(3, TimeUnit.SECONDS));
        lane.setKeepOpen(false);
        peer.get(3, TimeUnit.SECONDS);
    }

    @Test public void prewarmStopsAfterRejectedIdentity() throws Exception {
        var lane = session(100);
        var peer = server.submit(() -> {
            try (var socket = accept()) {
                reply(socket, 1, "id -u", "1007");
                assertEquals(-1, socket.getInputStream().read());
            }
            listener.setSoTimeout(350);
            assertThrows(java.net.SocketTimeoutException.class, listener::accept);
            return null;
        });
        lane.setKeepOpen(true);
        peer.get(3, TimeUnit.SECONDS);
    }

    @Test public void separateRemapperUsesFreshKeyAndManualConnectionsWithoutClosingBackground() throws Exception {
        sessions = LocalAdbSessions.get(context);
        assertFalse(sessions.separateRemapper());
        var warmed = new CountDownLatch(1);
        var unpinned = new CountDownLatch(1);
        var rewarmed = new CountDownLatch(1);
        var peer = server.submit(() -> {
            try (var background = accept()) {
                reply(background, 1, "id -u", "2000");
                reply(background, 2, "echo poll", "poll");
                try (var pinned = accept()) {
                    reply(pinned, 1, "id -u", "2000");
                    warmed.countDown();
                    assertEquals(-1, pinned.getInputStream().read());
                    unpinned.countDown();
                }
                for (String action : new String[]{PLAY, PLAY, "echo custom", "echo custom"}) {
                    try (var once = accept()) {
                        reply(once, 1, "id -u", "2000");
                        reply(once, 2, action, "");
                        assertEquals(-1, once.getInputStream().read());
                    }
                }
                reply(background, 3, "echo poll", "poll");
                try (var pinned = accept()) {
                    reply(pinned, 1, "id -u", "2000");
                    rewarmed.countDown();
                    reply(pinned, 2, PLAY, "");
                    reply(pinned, 3, PLAY, "");
                }
            }
            return null;
        });
        sessions.background.run(shell -> shell.execute("echo poll"));
        sessions.fast.setKeepOpen(true);
        assertTrue(warmed.await(3, TimeUnit.SECONDS));
        assertTrue(sessions.setSeparateRemapper(true));
        assertTrue(unpinned.await(3, TimeUnit.SECONDS));
        for (int i = 0; i < 2; i++) sessions.fast.run(shell -> shell.execute(PLAY));
        for (int i = 0; i < 2; i++) LocalAdbSessions.Caller.MAPPED_MANUAL.run(context, shell -> shell.execute("echo custom"));
        assertEquals("poll", sessions.background.run(shell -> shell.execute("echo poll")));
        assertTrue(sessions.setSeparateRemapper(false));
        assertTrue(rewarmed.await(3, TimeUnit.SECONDS));
        for (int i = 0; i < 2; i++) sessions.fast.run(shell -> shell.execute(PLAY));
        peer.get(4, TimeUnit.SECONDS);
    }
}
