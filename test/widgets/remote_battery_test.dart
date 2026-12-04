import 'dart:async';
import 'dart:convert';

import 'package:flauncher/l10n/app_localizations.dart';
import 'package:flauncher/home_widget_lifecycle.dart';
import 'package:flauncher/providers/foreground_work.dart';
import 'package:flauncher/providers/remote_battery_service.dart';
import 'package:flauncher/providers/remote_panel_service.dart';
import 'package:flauncher/providers/settings_service.dart';
import 'package:flauncher/remote_battery_preferences.dart';
import 'package:flauncher/remote_battery_history.dart';
import 'package:flauncher/settings_import.dart';
import 'package:flauncher/widgets/remote_battery_widget.dart';
import 'package:flauncher/widgets/remote_battery_summary.dart';
import 'package:flauncher/widgets/settings/remote_battery_settings_page.dart';
import 'package:flauncher/widgets/settings/settings_panel.dart';
import 'package:flauncher/widgets/settings/settings_section.dart';
import 'package:flauncher/widgets/settings/settings_slider_tile.dart';
import 'package:flauncher/widgets/settings/widget_placement_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  final binding = TestWidgetsFlutterBinding.ensureInitialized();
  const channel = MethodChannel('cutelauncher/remote_battery');
  const debounce = Duration(milliseconds: 150);

  testWidgets('HOME leaves the displayed charge, subscription and polling deadline intact', (tester) async {
    binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    final host = Object();
    HomeWidgetLifecycle.attachHome(host);
    final service = RemoteBatteryService(channel: channel, interval: const Duration(seconds: 1));
    final calls = <String>[];
    final nextRead = Completer<Map<String, int>>();
    var reads = 0;
    binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, (call) async {
      calls.add(call.method);
      if (call.method != 'snapshot') return null;
      return ++reads == 1 ? {'percent': 41} : nextRead.future;
    });
    addTearDown(() {
      service.dispose();
      HomeWidgetLifecycle.detachHome(host);
      binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, null);
    });
    service.setVisible('home', true);
    await tester.pump(debounce);
    expect(service.percent, 41);
    expect(calls, ['watch', 'snapshot']);
    await tester.pump(const Duration(milliseconds: 600));
    binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    expect(service.percent, 41);
    HomeWidgetLifecycle.homeIntent();
    binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pump(debounce);
    expect(calls, ['watch', 'snapshot']);
    expect(service.percent, 41);
    await tester.pump(const Duration(milliseconds: 250));
    await tester.pump(debounce);
    expect(calls, ['watch', 'snapshot', 'snapshot']);
    binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    HomeWidgetLifecycle.homeIntent();
    binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    expect(service.percent, 41);
    nextRead.complete({'percent': 40});
    await tester.pump();
    expect(service.percent, 40);
    expect(calls, ['watch', 'snapshot', 'snapshot']);
    service.setVisible('home', false);
  });

  testWidgets('battery menu progresses from held level to loss and forecast', (
    tester,
  ) async {
    Future<void> show(
      int? live,
      List<List<int>> points, {
      int drops = 0,
      int since = 0,
    }) async {
      final history = RemoteBatteryHistory.parse(
        jsonEncode({
          'startLevel': 42,
          'startDay': 0,
          'since': since,
          'drops': drops,
          'points': points,
        }),
      );
      await tester.pumpWidget(
        MaterialApp(
          locale: const Locale('ru'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: RemoteBatterySummary(level: live, history: history),
          ),
        ),
      );
      await tester.pumpAndSettle();
    }

    await show(42, [
      [0, 42],
    ]);
    expect(find.text('Текущий заряд 42%'), findsOneWidget);
    expect(find.textContaining('с сегодняшнего дня'), findsOneWidget);
    await show(42, [
      [0, 42],
      [2, 42],
    ]);
    expect(find.text('Держится уже 2 дня'), findsOneWidget);
    await show(
      41,
      [
        [0, 42],
        [2, 42],
        [6, 41],
      ],
      drops: 1,
      since: 6,
    );
    expect(find.text('За последние 6 дней заряд снизился на 1%'), findsOneWidget);
    expect(find.textContaining('Средний расход'), findsNothing);
    await show(
      38,
      [
        [0, 42],
        [6, 41],
        [14, 38],
      ],
      drops: 2,
      since: 14,
    );
    expect(find.text('Средний расход — 2% в неделю'), findsOneWidget);
    expect(find.text('До разряда примерно 4 мес.'), findsOneWidget);
    expect(find.text('История заряда'), findsOneWidget);
    await show(
      null,
      [
        [0, 42],
        [6, 41],
        [14, 38],
      ],
      drops: 2,
      since: 14,
    );
    expect(find.textContaining('Последний замер — 38%'), findsOneWidget);
    expect(find.textContaining('До разряда'), findsNothing);
  });

  Future<void> changed(bool? screenOn) =>
      binding.defaultBinaryMessenger.handlePlatformMessage(
        channel.name,
        channel.codec.encodeMethodCall(MethodCall('changed', screenOn)),
        (_) {},
      );

  testWidgets('Home readiness and foreground gate the shared reads', (
    tester,
  ) async {
    final work = ForegroundWork(now: tester.binding.clock.now);
    final service = RemoteBatteryService(channel: channel, work: work);
    final messenger = binding.defaultBinaryMessenger;
    var reads = 0, notifications = 0;
    service.addListener(() => notifications++);
    messenger.setMockMethodCallHandler(channel, (call) async {
      if (call.method != 'snapshot') return null;
      reads++;
      return {'percent': 60};
    });
    addTearDown(() {
      service.dispose();
      work.dispose();
      messenger.setMockMethodCallHandler(channel, null);
    });

    const queueDelay = Duration(milliseconds: 350);
    service.setVisible('home', true);
    await tester.pump(queueDelay);
    expect(reads, 0);
    work.homeReady();
    await tester.pump(queueDelay);
    expect(reads, 1);
    expect(notifications, 1);

    await changed(null);
    await changed(null);
    await tester.pump(queueDelay);
    expect(reads, 2);
    expect(notifications, 1);

    service.didChangeAppLifecycleState(AppLifecycleState.paused);
    await tester.pump(const Duration(minutes: 6));
    expect(reads, 2);
    expect(service.percent, 60);
    service.didChangeAppLifecycleState(AppLifecycleState.resumed);
    expect(service.percent, 60);
    await tester.pump(queueDelay);
    expect(reads, 3);
    expect(notifications, 1);
    service.setVisible('home', false);
  });

  testWidgets('a validated recent reading appears before live data and expires on disconnect', (tester) async {
    final service = RemoteBatteryService(channel: channel);
    final messenger = binding.defaultBinaryMessenger;
    final live = Completer<Map<String, dynamic>>();
    messenger.setMockMethodCallHandler(channel, (call) async {
      if (call.method == 'watch' && call.arguments == true) return 33;
      if (call.method == 'snapshot') return live.future;
      return null;
    });
    addTearDown(() {
      service.dispose();
      messenger.setMockMethodCallHandler(channel, null);
    });
    service.setVisible('home', true);
    await tester.pump();
    expect(service.percent, 33);
    await tester.pump(debounce);
    live.complete({'percent': 32});
    await tester.pump();
    expect(service.percent, 32);
    await messenger.handlePlatformMessage(channel.name,
      channel.codec.encodeMethodCall(const MethodCall('changed', 'invalidate')), (_) {});
    expect(service.percent, isNull);
    service.setVisible('home', false);
  });

  testWidgets('only a returning known remote gets the earlier queue slot', (tester) async {
    final work = ForegroundWork(now: tester.binding.clock.now)..homeReady();
    final service = RemoteBatteryService(channel: channel, work: work);
    final messenger = binding.defaultBinaryMessenger;
    var reads = 0;
    messenger.setMockMethodCallHandler(channel, (call) async {
      if (call.method != 'snapshot') return null;
      reads++;
      return {'percent': 50, 'activeId': 'a', 'devices': [{'id': 'a', 'name': 'Remote'}]};
    });
    addTearDown(() {
      service.dispose();
      work.dispose();
      messenger.setMockMethodCallHandler(channel, null);
    });
    service.setVisible('home', true);
    await tester.pump(const Duration(milliseconds: 150));
    expect(reads, 0);
    await tester.pump(const Duration(milliseconds: 200));
    expect(reads, 1);
    service.didChangeAppLifecycleState(AppLifecycleState.paused);
    service.didChangeAppLifecycleState(AppLifecycleState.resumed);
    await tester.pump(const Duration(milliseconds: 150));
    expect(reads, 2);
    service.setVisible('home', false);
  });

  testWidgets(
    'visible copies share a read, then pause with the screen or last owner',
    (tester) async {
      final service = RemoteBatteryService(channel: channel);
      final calls = <MethodCall>[];
      final messenger = binding.defaultBinaryMessenger;
      final wakeRead = Completer<Map<String, Object?>>();
      var reads = 0;
      messenger.setMockMethodCallHandler(channel, (call) async {
        calls.add(call);
        if (call.method != 'snapshot') return null;
        return switch (++reads) {
          1 => {'percent': 0},
          2 => wakeRead.future,
          _ => throw PlatformException(code: 'unavailable'),
        };
      });
      addTearDown(() {
        service.dispose();
        messenger.setMockMethodCallHandler(channel, null);
      });

      Future<void> show({required bool first, required bool second}) =>
          tester.pumpWidget(
            ChangeNotifierProvider.value(
              value: service,
              child: MaterialApp(
                locale: const Locale('ru'),
                localizationsDelegates: AppLocalizations.localizationsDelegates,
                supportedLocales: AppLocalizations.supportedLocales,
                home: Scaffold(
                  body: Row(
                    children: [
                      RemoteBatteryWidget(visible: first),
                      RemoteBatteryWidget(visible: second),
                    ],
                  ),
                ),
              ),
            ),
          );

      await show(first: false, second: false);
      await tester.pump(debounce);
      expect(calls, isEmpty);
      expect(find.text('—'), findsNWidgets(2));

      await show(first: true, second: true);
      await tester.pump(debounce);
      expect(calls.map((call) => call.method), ['watch', 'snapshot']);
      expect(find.text('0%'), findsNWidgets(2));
      expect(
        find.descendant(
          of: find.byType(RemoteBatteryWidget),
          matching: find.byType(CustomPaint),
        ),
        findsNWidgets(2),
      );

      await changed(false);
      await tester.pump(const Duration(minutes: 6));
      expect(find.text('0%'), findsNWidgets(2));
      expect(reads, 1);

      await changed(true);
      await tester.pump(debounce);
      expect(reads, 2);
      expect(find.text('0%'), findsNWidgets(2));
      wakeRead.complete({'percent': 52});
      await tester.pumpAndSettle();
      expect(find.text('52%'), findsNWidgets(2));

      await show(first: false, second: false);
      await tester.pump(const Duration(minutes: 6));
      expect(calls.map((call) => call.method), [
        'watch',
        'snapshot',
        'snapshot',
        'watch',
      ]);
      expect(calls.last.arguments, false);

      await show(first: true, second: true);
      expect(find.text('52%'), findsNWidgets(2));
      await tester.pump(debounce);
      await tester.pumpAndSettle();
      expect(reads, 3);
      expect(find.text('—'), findsNWidgets(2));
      expect(find.byIcon(Icons.battery_unknown), findsNWidgets(2));
      await tester.pumpWidget(const SizedBox());
    },
  );

  testWidgets(
    'battery level and warning follow the shared display preferences',
    (tester) async {
      SharedPreferences.setMockInitialValues({});
      final settings = SettingsService(await SharedPreferences.getInstance());
      final battery = RemoteBatteryService(channel: channel);
      final messenger = binding.defaultBinaryMessenger;
      var percent = 9;
      messenger.setMockMethodCallHandler(channel, (call) async {
        return call.method == 'snapshot' ? {'percent': percent} : null;
      });
      addTearDown(settings.dispose);
      addTearDown(() {
        battery.dispose();
        messenger.setMockMethodCallHandler(channel, null);
      });
      await tester.pumpWidget(
        MultiProvider(
          providers: [
            ChangeNotifierProvider.value(value: settings),
            ChangeNotifierProvider.value(value: battery),
          ],
          child: const MaterialApp(
            locale: Locale('en'),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: Scaffold(body: RemoteBatteryWidget()),
          ),
        ),
      );
      await tester.pump(debounce);
      await tester.pump();
      final glyph = find.descendant(
        of: find.byType(RemoteBatteryWidget),
        matching: find.byType(CustomPaint),
      );
      final low = tester.widget<Text>(find.text('9%')).style!.color;
      expect(low, isNotNull);

      percent = 10;
      await changed(null);
      await tester.pump(debounce);
      await tester.pump();
      expect(tester.widget<Text>(find.text('10%')).style?.color, isNull);
      await settings.setRemoteBatteryLowThreshold(11);
      await tester.pump();
      expect(tester.widget<Text>(find.text('10%')).style?.color, low);
      final colored = tester.widget<CustomPaint>(glyph).painter!;

      await settings.setShowRemoteBatteryPercent(false);
      await tester.pump();
      expect(find.text('10%'), findsNothing);
      expect(glyph, findsOneWidget);
      await settings.setRemoteBatteryLowColorEnabled(false);
      await tester.pump();
      expect(
        tester.widget<CustomPaint>(glyph).painter!.shouldRepaint(colored),
        isTrue,
      );

      await settings.setShowRemoteBatteryPercent(true);
      await tester.pump();
      expect(tester.widget<Text>(find.text('10%')).style?.color, isNull);
      expect(settings.remoteBatteryLowThreshold, 11);
      await settings.setRemoteBatteryLowColorEnabled(true);
      await tester.pump();
      expect(tester.widget<Text>(find.text('10%')).style?.color, low);
      expect(
        compatibleSettings({
          showRemoteBatteryPercentKey: false,
          remoteBatteryLowThresholdKey: 31,
        }, settings.exportSettingsMap()),
        {showRemoteBatteryPercentKey: false},
      );
      await tester.pumpWidget(const SizedBox());
    },
  );

  test(
    'a legacy zero threshold keeps the warning off on update and import',
    () async {
      SharedPreferences.setMockInitialValues({remoteBatteryLowThresholdKey: 0});
      final settings = SettingsService(await SharedPreferences.getInstance());
      addTearDown(settings.dispose);
      expect(settings.remoteBatteryLowColorEnabled, isFalse);
      expect(
        settings.remoteBatteryLowThreshold,
        remoteBatteryDefaultLowThreshold,
      );
      expect(
        compatibleSettings({
          remoteBatteryLowThresholdKey: 0,
        }, settings.exportSettingsMap()),
        {
          remoteBatteryLowThresholdKey: 0,
          remoteBatteryLowColorEnabledKey: false,
        },
      );
      await settings.setRemoteBatteryLowColorEnabled(true);
      expect(settings.remoteBatteryLowColorEnabled, isTrue);
      expect(
        settings.remoteBatteryLowThreshold,
        remoteBatteryDefaultLowThreshold,
      );
    },
  );

  testWidgets(
    'a read cancelled before screen wake never supplies a stale value',
    (tester) async {
      final firstRead = Completer<Map<String, Object?>>();
      final messenger = binding.defaultBinaryMessenger;
      var reads = 0;
      messenger.setMockMethodCallHandler(channel, (call) async {
        if (call.method != 'snapshot') return null;
        return ++reads == 1 ? firstRead.future : {'percent': 67};
      });
      final service = RemoteBatteryService(channel: channel);
      addTearDown(() {
        service.dispose();
        messenger.setMockMethodCallHandler(channel, null);
      });

      service.setVisible('panel', true);
      await tester.pump(debounce);
      expect(reads, 1);
      await changed(false);
      await changed(true);
      await tester.pump(debounce);
      expect(reads, 1);

      firstRead.complete({'percent': 20});
      await tester.pump();
      expect(service.percent, isNull);
      await tester.pump(debounce);
      expect(reads, 2);
      expect(service.percent, 67);
      service.setVisible('panel', false);
    },
  );

  testWidgets('interrupted snapshots keep the last charge', (tester) async {
    final service = RemoteBatteryService(channel: channel);
    final messenger = binding.defaultBinaryMessenger;
    Map<String, Object> snapshot = {'percent': 50};
    messenger.setMockMethodCallHandler(channel, (call) async {
      return call.method == 'snapshot' ? snapshot : null;
    });
    addTearDown(() {
      service.dispose();
      messenger.setMockMethodCallHandler(channel, null);
    });

    service.setVisible('home', true);
    await tester.pump(debounce);
    expect(service.percent, 50);

    snapshot = {'screenOn': false, 'batteryRead': 'screenOff'};
    await changed(null);
    await tester.pump(debounce);
    expect(service.percent, 50);

    snapshot = {'screenOn': true, 'batteryRead': 'cancelled'};
    await changed(true);
    await tester.pump(debounce);
    expect(service.percent, 50);

    snapshot = {
      'screenOn': true,
      'batteryRead': 'selectedDeviceUnavailable',
      'devices': const [],
    };
    await changed(null);
    await tester.pump(debounce);
    expect(service.percent, isNull);
    expect(service.selectedUnavailable, isTrue);
    service.setVisible('home', false);
  });

  testWidgets('battery settings groups work with the remote', (tester) async {
    SharedPreferences.setMockInitialValues({
      'remote_panel_configuration': '{"hidden":[],"leftOrder":["settings"]}',
    });
    final prefs = await SharedPreferences.getInstance();
    final settings = SettingsService(prefs);
    final remote = RemotePanelService(prefs);
    final battery = RemoteBatteryService(channel: channel);
    bool? permission = false;
    var permissionRequests = 0;
    String? selected;
    final messenger = binding.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(channel, (call) async {
      switch (call.method) {
        case 'bluetoothPermission':
          return permission;
        case 'requestBluetoothPermission':
          permissionRequests++;
          permission = true;
        case 'selectDevice':
          selected = call.arguments as String?;
          return true;
        case 'snapshot':
          return {
            'devices': [
              {'id': 'keyboard', 'name': 'UR02 Keyboard'},
            ],
            'selectedId': ?selected,
            if (selected != null) 'selectedName': 'UR02 Keyboard',
          };
      }
      return null;
    });
    addTearDown(settings.dispose);
    addTearDown(remote.dispose);
    addTearDown(() {
      battery.dispose();
      messenger.setMockMethodCallHandler(channel, null);
    });
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider.value(value: settings),
          ChangeNotifierProvider.value(value: remote),
          ChangeNotifierProvider.value(value: battery),
        ],
        child: const MaterialApp(
          locale: Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: SettingsPanel(
              initialRoute: RemoteBatterySettingsPage.routeName,
            ),
          ),
        ),
      ),
    );
    expect(settings.showRemoteBatteryInStatusBar, isFalse);
    expect(remote.visible('remoteBattery'), isFalse);
    final l = AppLocalizations.of(
      tester.element(find.byType(RemoteBatterySettingsPage)),
    )!;
    await tester.pumpAndSettle();
    final settingsList = find.descendant(
      of: find.byType(RemoteBatterySettingsPage),
      matching: find.byType(ListView),
    );
    final sections =
        tester.widget<ListView>(settingsList).childrenDelegate
            as SliverChildListDelegate;
    expect(sections.children.map((child) => (child as SettingsSection).title), [
      l.settingsGroupDisplay,
      l.settingsGroupSource,
      l.groupLowBattery,
    ]);

    void expectFocus(String label, String section) {
      final row = find.text(label).hitTestable();
      expect(row, findsOneWidget);
      final element = tester.element(row);
      expect(
        element.findAncestorWidgetOfExactType<SettingsSection>()?.title,
        section,
        reason: label,
      );
      expect(Focus.of(element).hasPrimaryFocus, isTrue, reason: label);
    }

    Future<void> moveDownTo(String label, String section) async {
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pumpAndSettle();
      expectFocus(label, section);
    }

    expect(find.text(l.remoteBatteryBluetoothPermission), findsOneWidget);
    expect(find.text(l.requestPermission), findsOneWidget);
    expect(find.text(l.homeAuto), findsOneWidget);
    expectFocus(l.informationObjectPlacement, l.settingsGroupDisplay);
    await moveDownTo(l.remoteBatteryShowPercent, l.settingsGroupDisplay);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(settings.showRemoteBatteryPercent, isFalse);
    await moveDownTo(l.remoteBatteryDevice, l.settingsGroupSource);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    await tester.tap(find.text('UR02 Keyboard'));
    await tester.pumpAndSettle();
    expect(selected, 'keyboard');
    expect(find.text('UR02 Keyboard'), findsOneWidget);
    expectFocus(l.remoteBatteryDevice, l.settingsGroupSource);
    await moveDownTo(l.remoteBatteryBluetoothPermission, l.settingsGroupSource);
    await moveDownTo(l.remoteBatteryColorLowCharge, l.groupLowBattery);
    await moveDownTo(l.remoteBatteryLowThreshold, l.groupLowBattery);
    final slider = find.byType(SettingsSliderTile);
    expect(
      tester.widget<SettingsSliderTile>(slider).options,
      List<int>.generate(30, (i) => i + 1),
    );
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pumpAndSettle();
    expect(settings.remoteBatteryLowThreshold, 11);
    final colorSwitch = find.text(l.remoteBatteryColorLowCharge);
    await tester.ensureVisible(colorSwitch);
    await tester.tap(colorSwitch);
    await tester.pumpAndSettle();
    expect(settings.remoteBatteryLowColorEnabled, isFalse);
    expect(tester.widget<SettingsSliderTile>(slider).enabled, isFalse);
    expect(settings.remoteBatteryLowThreshold, 11);
    await tester.tap(colorSwitch);
    await tester.pumpAndSettle();
    expect(settings.remoteBatteryLowColorEnabled, isTrue);
    expect(tester.widget<SettingsSliderTile>(slider).enabled, isTrue);
    expect(settings.remoteBatteryLowThreshold, 11);
    expect(find.text(l.topPanel), findsNothing);
    expect(find.text(l.remotePanel), findsNothing);
    final placementLink = find.text(l.informationObjectPlacement);
    await tester.scrollUntilVisible(
      placementLink,
      -150,
      scrollable: find.byType(Scrollable).last,
    );
    await tester.pumpAndSettle();
    final placementFocus = Focus.of(tester.element(placementLink));
    await tester.tap(placementLink);
    await tester.pumpAndSettle();
    expect(
      tester.widget<WidgetPlacementPage>(find.byType(WidgetPlacementPage)).id,
      'remoteBattery',
    );
    expect(slider, findsNothing);
    expect(find.byType(RemoteBatteryDeviceButton), findsNothing);
    await tester.tap(find.text(l.topPanel));
    await tester.pumpAndSettle();
    expect(settings.showRemoteBatteryInStatusBar, isTrue);
    expect(remote.visible('remoteBattery'), isFalse);
    await tester.tap(find.text(l.remotePanel));
    await tester.pumpAndSettle();
    expect(remote.visible('remoteBattery'), isTrue);
    expect(
      settings.exportSettingsMap()['show_remote_battery_in_status_bar'],
      isTrue,
    );
    final restored = RemotePanelService(prefs);
    addTearDown(restored.dispose);
    expect(restored.visible('remoteBattery'), isTrue);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(placementFocus.hasPrimaryFocus, isTrue);
    expect(permissionRequests, 0);
    await tester.ensureVisible(find.text(l.remoteBatteryBluetoothPermission));
    await tester.pumpAndSettle();
    await tester.tap(find.text(l.remoteBatteryBluetoothPermission));
    await tester.pumpAndSettle();
    expect(permissionRequests, 1);
    expect(find.text(l.granted), findsOneWidget);
    permission = null;
    await battery.refreshBluetoothPermission();
    await tester.pumpAndSettle();
    expect(find.text(l.remoteBatteryBluetoothPermission), findsNothing);
    final device = find.text(l.remoteBatteryDevice);
    await tester.ensureVisible(device);
    Focus.of(tester.element(device)).requestFocus();
    await tester.pumpAndSettle();
    await moveDownTo(l.remoteBatteryColorLowCharge, l.groupLowBattery);
    await tester.pumpWidget(const SizedBox());
  });
}
