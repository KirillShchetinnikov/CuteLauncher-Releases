package com.leanbitlab.ltvL;

import android.content.Context;
import android.content.SharedPreferences;
import android.os.FileObserver;
import java.io.File;
import java.util.concurrent.TimeUnit;

/** Independent background, manual and fast remote-key sockets use the same local authorization. */
final class LocalAdbSessions implements AutoCloseable {
    private static final String LEGACY_PERSISTENT_GENERAL = "persistent_general_session";
    private static final String PERSISTENT_BACKGROUND = "persistent_background_session";
    private static final String PERSISTENT_MANUAL = "persistent_manual_session";
    private static final String SEPARATE_REMAPPER = "separate_remapper_session";
    final LocalAdbSession fast;
    final LocalAdbSession manual;
    final LocalAdbSession background;
    final Context context;
    final long fastIdleMillis;
    volatile long revision;
    private SharedPreferences.OnSharedPreferenceChangeListener settings;
    private FileObserver keys;
    private boolean closed;

    LocalAdbSessions(Context context) {
        this(context, TimeUnit.MINUTES.toMillis(1));
    }

    LocalAdbSessions(Context context, long fastIdleMillis) {
        this.context = context;
        this.fastIdleMillis = fastIdleMillis;
        fast = new LocalAdbSession(this);
        manual = new LocalAdbSession(this);
        background = new LocalAdbSession(this);
    }

    boolean separateRemapper() {
        return context.getSharedPreferences("adb_connection", 0).getBoolean(SEPARATE_REMAPPER, false);
    }

    boolean setSeparateRemapper(boolean enabled) {
        boolean saved = saveMode(context.getSharedPreferences("adb_connection", 0), SEPARATE_REMAPPER, enabled, false);
        if (saved) fast.refreshRetention();
        return saved;
    }

    private static synchronized boolean saveMode(SharedPreferences prefs, String key, boolean enabled, boolean fallback) {
        boolean previous = prefs.getBoolean(key, fallback);
        if (prefs.edit().putBoolean(key, enabled).commit()) return true;
        // Android updates the in-memory preference even when the disk write fails.
        prefs.edit().putBoolean(key, previous).apply();
        return false;
    }

    static LocalAdbSessions get(Context context) {
        return ((LauncherApplication) context.getApplicationContext()).adbSessions;
    }

    enum Caller {
        BACKGROUND, MANUAL, MAPPED_MANUAL;

        private String persistenceKey() {
            return this == BACKGROUND ? PERSISTENT_BACKGROUND : PERSISTENT_MANUAL;
        }

        boolean persistent(SharedPreferences prefs) {
            // Until this socket is configured separately, inherit the pre-split choice.
            return prefs.getBoolean(persistenceKey(), prefs.getBoolean(LEGACY_PERSISTENT_GENERAL, true));
        }

        boolean setPersistent(SharedPreferences prefs, boolean enabled) {
            return saveMode(prefs, persistenceKey(), enabled, prefs.getBoolean(LEGACY_PERSISTENT_GENERAL, true));
        }

        private LocalAdbSession lane(Context context) {
            var sessions = get(context);
            return this == BACKGROUND ? sessions.background : sessions.manual;
        }

        LocalAdbSession.Lease open(Context context, int connectMs, int readMs) throws Exception {
            return open(context, connectMs, readMs, 0);
        }

        LocalAdbSession.Lease open(Context context, int connectMs, int readMs, int expectedPort) throws Exception {
            return lane(context).open(connectMs, readMs, expectedPort, this == MAPPED_MANUAL);
        }

        <T> T run(Context context, AdbBridge.Session<T> action) throws Exception {
            return lane(context).run(action, this == MAPPED_MANUAL);
        }
    }

    synchronized void watch(SharedPreferences prefs, File directory) {
        if (closed) throw new IllegalStateException("ADB owner closed");
        if (settings == null) {
            settings = (saved, name) -> {
                if (name == null || name.equals("port") || name.equals("tls")) invalidate();
                else if (PERSISTENT_BACKGROUND.equals(name) && !Caller.BACKGROUND.persistent(saved)) background.invalidate();
                else if (PERSISTENT_MANUAL.equals(name) && !Caller.MANUAL.persistent(saved)) manual.invalidate();
            };
            prefs.registerOnSharedPreferenceChangeListener(settings);
        }
        if (keys != null) return;
        keys = new FileObserver(directory.getPath(), FileObserver.CLOSE_WRITE | FileObserver.CREATE
                | FileObserver.DELETE | FileObserver.MOVED_FROM | FileObserver.MOVED_TO
                | FileObserver.DELETE_SELF | FileObserver.MOVE_SELF) {
            @Override public void onEvent(int event, String path) {
                synchronized (LocalAdbSessions.this) {
                    if (keys != this) return;
                    if ((event & (DELETE_SELF | MOVE_SELF)) != 0) {
                        stopWatching();
                        keys = null;
                    }
                    if (path == null || path.equals("private-key") || path.equals("public-key")) invalidate();
                }
            }
        };
        keys.startWatching();
    }

    private synchronized void invalidate() {
        revision++;
        fast.invalidate();
        manual.invalidate();
        background.invalidate();
    }

    @Override public synchronized void close() {
        closed = true;
        if (keys != null) keys.stopWatching();
        keys = null;
        if (settings != null) context.getSharedPreferences("adb_connection", 0)
            .unregisterOnSharedPreferenceChangeListener(settings);
        fast.close();
        manual.close();
        background.close();
    }
}
