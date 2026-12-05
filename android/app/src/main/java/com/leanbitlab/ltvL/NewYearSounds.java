package com.leanbitlab.ltvL;

import android.content.Context;
import android.media.AudioAttributes;
import android.media.SoundPool;
import android.os.SystemClock;

import java.util.HashSet;
import java.util.Set;

/** Short local cues, decoded once per midnight scene. Uses the TV's media volume. */
final class NewYearSounds {
    private SoundPool pool;
    private final Set<Integer> ready = new HashSet<>();
    private int tick, finale, pending;
    private long requestedAt;

    void play(Context context, boolean midnight) {
        if (pool == null) {
            pool = new SoundPool.Builder().setMaxStreams(2).setAudioAttributes(
                    new AudioAttributes.Builder().setUsage(AudioAttributes.USAGE_MEDIA)
                            .setContentType(AudioAttributes.CONTENT_TYPE_SONIFICATION).build()).build();
            pool.setOnLoadCompleteListener((loadedPool, id, status) -> {
                if (loadedPool != pool || status != 0) return;
                ready.add(id);
                if (pending == id && SystemClock.elapsedRealtime() - requestedAt < 300) {
                    playSample(id);
                }
            });
            tick = pool.load(context, R.raw.new_year_chime, 1);
            finale = pool.load(context, R.raw.new_year_finale, 1);
        }
        pending = midnight ? finale : tick;
        requestedAt = SystemClock.elapsedRealtime();
        if (ready.contains(pending)) playSample(pending);
    }

    private void playSample(int id) {
        pending = 0;
        pool.play(id, 1f, 1f, 1, 0, 1f);
    }

    void close() {
        if (pool == null) return;
        pool.release();
        pool = null;
        pending = 0;
        ready.clear();
    }
}
