package com.leanbitlab.ltvL;

import android.os.Handler;
import android.os.Looper;
import java.util.function.BooleanSupplier;
import java.util.function.IntConsumer;

/** Only the currently stopped Home may finish, even if a Dart reply arrives late. */
final class HiddenHomeRelease {
    private final Handler handler = new Handler(Looper.getMainLooper());
    private final BooleanSupplier allowed;
    private final Runnable finish;
    private final Runnable check;
    private boolean stopped;
    private int generation;

    HiddenHomeRelease(BooleanSupplier allowed, IntConsumer askHome, Runnable finish) {
        this.allowed = allowed;
        this.finish = finish;
        check = () -> {
            if (stopped && allowed.getAsBoolean()) askHome.accept(generation);
        };
    }

    void stop() {
        cancel();
        stopped = true;
        if (allowed.getAsBoolean()) handler.postDelayed(check, 6000);
    }

    void cancel() {
        stopped = false;
        generation++;
        handler.removeCallbacks(check);
    }

    void reply(int token, boolean busy) {
        if (!stopped || token != generation || !allowed.getAsBoolean()) return;
        if (busy) {
            handler.removeCallbacks(check);
            handler.postDelayed(check, 6000);
        } else {
            cancel();
            finish.run();
        }
    }
}
