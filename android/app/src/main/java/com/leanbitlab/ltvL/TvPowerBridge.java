package com.leanbitlab.ltvL;

import android.content.Context;
import android.os.Handler;
import android.os.Looper;
import android.os.PowerManager;
import java.io.File;
import java.io.IOException;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.RejectedExecutionException;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.function.Consumer;
import dadb.AdbConnectionClosedException;
import dadb.AdbKeyPair;
import dadb.Dadb;
import io.flutter.plugin.common.BinaryMessenger;
import io.flutter.plugin.common.MethodChannel;

/** Explicit power requests; only fixed commands over the existing local ADB trust. */
final class TvPowerBridge {
    private static final AtomicBoolean busy = new AtomicBoolean();
    // A confirmed request must finish even if the overlay closes.
    private static final ExecutorService menuWorker = Executors.newSingleThreadExecutor();
    enum Operation {
        SLEEP, REBOOT, SHUTDOWN, TCL_SCREEN_OFF;

        static Operation fromMethod(String method) {
            return switch (method) {
                case "sleep" -> SLEEP;
                case "reboot" -> REBOOT;
                case "shutdown" -> SHUTDOWN;
                default -> null;
            };
        }
    }

    static void register(Context activity, BinaryMessenger messenger) {
        Context c = activity.getApplicationContext();
        new MethodChannel(messenger, "cutelauncher/tv_power").setMethodCallHandler((call, result) -> {
            Operation operation = Operation.fromMethod(call.method);
            if (operation == null) {
                result.notImplemented(); return;
            }
            request(c, operation, menuWorker, status -> {
                if (status.equals("success")) result.success(true);
                else result.error(status, "Power request " + status, null);
            });
        });
    }

    static void requestTclScreenOff(Context context, ExecutorService worker, Consumer<String> result) {
        request(context, Operation.TCL_SCREEN_OFF, worker, LocalAdbSessions.Caller.MAPPED_MANUAL, result);
    }

    /** Shared by settings and service-owned mappings. Callback runs on main. */
    static void request(Context context, Operation operation, ExecutorService worker, Consumer<String> result) {
        request(context, operation, worker, LocalAdbSessions.Caller.MANUAL, result);
    }

    static void request(Context context, Operation operation, ExecutorService worker, LocalAdbSessions.Caller caller,
                        Consumer<String> result) {
        Context c = context.getApplicationContext();
        Handler main = new Handler(Looper.getMainLooper());
        if (!busy.compareAndSet(false, true)) { result.accept("busy"); return; }
        try {
            PowerManager power = c.getSystemService(PowerManager.class);
            if (operation == Operation.SLEEP && ((power != null && !power.isInteractive()) || LauncherAccessibilityService.sleep())) {
                busy.set(false); result.accept("success"); return;
            }
            worker.execute(() -> {
                boolean accepted = false;
                try { accepted = adb(c, operation, caller); }
                catch (Exception | LinkageError failure) { NativeShellDiagnostics.failure("tvPower", failure); }
                final boolean sent = accepted;
                main.post(() -> {
                    busy.set(false);
                    result.accept(sent ? "success" : "unavailable");
                });
            });
        } catch (RejectedExecutionException failure) {
            busy.set(false); result.accept("busy");
        } catch (RuntimeException failure) {
            busy.set(false); result.accept("unavailable");
        }
    }

    private static boolean adb(Context c, Operation operation, LocalAdbSessions.Caller caller) throws Exception {
        if (operation == Operation.REBOOT) {
            // The reboot service acknowledges by disconnecting its transport.
            File dir = new File(c.getNoBackupFilesDir(), "adb");
            File privateKey = new File(dir, "private-key"), publicKey = new File(dir, "public-key");
            if (!privateKey.isFile() || !publicKey.isFile()) return false;
            int port = c.getSharedPreferences("adb_connection", 0).getInt("port", 5555);
            try (Dadb adb = Dadb.create("127.0.0.1", port, AdbKeyPair.read(privateKey, publicKey), 2000, 15000)) {
                return reboot(adb);
            }
        }
        try (var adb = caller.open(c, 2000, 3000)) {
            String command = switch (operation) {
                // Detach shutdown so the shell can acknowledge dispatch before power-off.
                case SHUTDOWN -> "sh -c 'sleep 1; svc power shutdown' >/dev/null 2>&1 </dev/null &";
                case SLEEP -> "input keyevent KEYCODE_SLEEP";
                case TCL_SCREEN_OFF -> TclScreenOff.SHELL_COMMAND;
                default -> throw new IllegalArgumentException();
            };
            return NativeShellDiagnostics.execute(adb, command, "tvPower").getExitCode() == 0;
        }
    }

    private static boolean reboot(Dadb adb) throws Exception {
        try (var stream = adb.open("reboot:")) {
            var source = stream.getSource();
            try {
                // adbd writes an error on refusal and otherwise waits for the transport to drop.
                if (source.request(1)) {
                    var reply = source.getBuffer();
                    throw new IOException("ADB reboot failed: " + reply.readUtf8(Math.min(256, reply.size())).trim());
                }
                throw new IOException("ADB reboot stream closed without a transport disconnect");
            } catch (AdbConnectionClosedException failure) {
                // Dadb can fail while acknowledging a received error packet.
                if (source.getBuffer().size() != 0) throw failure;
                return true;
            }
        }
    }
}
