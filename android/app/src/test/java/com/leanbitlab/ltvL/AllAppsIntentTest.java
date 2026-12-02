package com.leanbitlab.ltvL;

import android.content.Intent;
import android.content.pm.PackageManager;
import io.flutter.plugin.common.BinaryMessenger;
import io.flutter.plugin.common.MethodCall;
import io.flutter.plugin.common.StandardMethodCodec;
import java.nio.ByteBuffer;
import java.util.ArrayList;
import java.util.List;
import org.junit.Test;
import org.junit.runner.RunWith;
import org.robolectric.Robolectric;
import org.robolectric.RobolectricTestRunner;
import org.robolectric.RuntimeEnvironment;
import org.robolectric.Shadows;
import org.robolectric.annotation.Config;

import static org.junit.Assert.*;

@RunWith(RobolectricTestRunner.class)
@Config(sdk = {28, 36})
public class AllAppsIntentTest {
    @Test public void resolvesToTheExportedGatewayAndForwardsOnlyTheAction() {
        var application = RuntimeEnvironment.getApplication();
        var intent = new Intent(Intent.ACTION_ALL_APPS).setPackage(application.getPackageName());
        var resolved = application.getPackageManager().resolveActivity(intent, PackageManager.MATCH_DEFAULT_ONLY);
        assertNotNull(resolved);
        assertEquals(MainActivity.class.getName(), resolved.activityInfo.name);
        assertTrue(resolved.activityInfo.exported);
        CrashLoopGuard.retry(application);

        intent.putExtra("return_home", true);
        try (var controller = Robolectric.buildActivity(MainActivity.class, intent).create()) {
            var forwarded = Shadows.shadowOf(controller.get()).getNextStartedActivity();
            assertNotNull(forwarded);
            assertEquals(LauncherActivity.class.getName(), forwarded.getComponent().getClassName());
            assertEquals(Intent.ACTION_ALL_APPS, forwarded.getAction());
            assertNull(forwarded.getExtras());
        }
    }

    @Test public void deliversColdAndWarmEntriesOnceAndPreservesHome() {
        var allApps = new Intent(Intent.ACTION_ALL_APPS);
        var launcher = Robolectric.buildActivity(LauncherActivity.class, allApps).get();
        var messenger = new HomeMessenger();
        launcher.registerHomeEvents(messenger);
        assertTrue(messenger.events.isEmpty());

        messenger.subscription("listen");
        messenger.subscription("cancel");
        messenger.subscription("listen");
        assertEquals(List.of("open_all_apps"), messenger.events);

        launcher.onNewIntent(new Intent(Intent.ACTION_MAIN).addCategory(Intent.CATEGORY_HOME));
        launcher.onNewIntent(allApps);
        assertEquals(List.of("open_all_apps", true, "open_all_apps"), messenger.events);
    }

    private static final class HomeMessenger implements BinaryMessenger {
        private final List<Object> events = new ArrayList<>();
        private BinaryMessageHandler subscriptionHandler;

        void subscription(String method) {
            var message = StandardMethodCodec.INSTANCE.encodeMethodCall(new MethodCall(method, null));
            message.flip();
            subscriptionHandler.onMessage(message, reply -> assertNotNull(reply));
        }

        @Override public void send(String channel, ByteBuffer message) {
            message.flip();
            events.add(StandardMethodCodec.INSTANCE.decodeEnvelope(message));
        }

        @Override public void send(String channel, ByteBuffer message, BinaryReply callback) {
            send(channel, message);
        }

        @Override public void setMessageHandler(String channel, BinaryMessageHandler handler) {
            subscriptionHandler = handler;
        }
    }
}
