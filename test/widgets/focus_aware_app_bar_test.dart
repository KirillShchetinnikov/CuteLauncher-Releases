import 'package:flauncher/providers/new_year_service.dart';
import 'package:flauncher/widgets/new_year_decorations.dart';
import 'dart:async';
import 'package:flauncher/adaptive_landscape.dart';
import 'package:flauncher/information_formats.dart';
import 'package:flauncher/overlay_position.dart';
import 'package:flauncher/providers/weather_service.dart';
import 'package:flauncher/providers/sleep_timer_service.dart';
import 'package:flauncher/sleep_timer_configuration.dart';
import 'package:flauncher/widgets/sleep_timer_menu.dart';
import 'package:flauncher/widgets/quick_actions_menu.dart';
import 'package:flauncher/quick_actions.dart';
import 'package:flauncher/widgets/settings/inputs_panel.dart';
import 'package:flauncher/providers/appearance_service.dart';
import 'package:flauncher/l10n/app_localizations.dart';
import 'package:flauncher/widgets/combined_information.dart';
import 'package:flauncher/widgets/weather_forecast_menu.dart';
import 'package:flauncher/widgets/panel_calendar_dialog.dart';
import 'package:flauncher/widgets/top_panel_item.dart';
import 'package:flauncher/widgets/menu_header_action.dart';
import 'package:flauncher/widgets/settings/information_settings_page.dart';
import 'package:flauncher/providers/remote_panel_service.dart';
import 'package:flauncher/providers/remote_battery_service.dart';
import 'package:flauncher/widgets/remote_battery_menu.dart';
import 'package:flauncher/widgets/remote_battery_widget.dart';
import 'package:flauncher/widgets/launcher_dialog.dart';
import 'package:flauncher/widgets/settings/remote_battery_settings_page.dart';
import 'package:flauncher/weather_sources.dart';
import 'package:flauncher/weather_text_format.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:flauncher/widgets/weather_glyph.dart';
import 'package:flutter/services.dart';
import 'package:flauncher/providers/apps_service.dart';
import 'package:flauncher/widgets/focus_aware_app_bar.dart';
import 'package:flauncher/widgets/audio_status_widget.dart';
import 'package:flauncher/volume_widget_content.dart';
import 'package:flauncher/providers/settings_service.dart';
import 'package:flauncher/providers/tv_inputs_service.dart';
import 'package:flauncher/providers/notifications_service.dart';
import 'package:flauncher/providers/night_mode_service.dart';
import 'package:flauncher/providers/network_service.dart';
import 'package:flauncher/models/weather_data.dart';
import 'package:flauncher/widgets/home_skeleton.dart';
import 'package:provider/provider.dart';
import 'package:mockito/mockito.dart';
import '../mocks.mocks.dart';

void main() {
  late MockSettingsService mockSettingsService;
  late MockTvInputsService mockTvInputsService;
  late MockNotificationsService mockNotificationsService;
  late MockWeatherService mockWeatherService;

  void setupSettingsDefaults(MockSettingsService service) {
    when(service.accentColorHex).thenReturn(ACCENT_COLOR_PURPLE);
    when(service.panelTooltipsEnabled).thenReturn(false);
    when(service.appKeyClickEnabled).thenReturn(false);
    when(service.homeKeyClickEnabled).thenReturn(false);
    final landscape = ValueNotifier<LandscapeDemoFrame?>(null);
    addTearDown(landscape.dispose);
    when(service.landscapeDemo).thenReturn(landscape);
    when(service.settingsMenuOnRight).thenReturn(false);
    when(service.autoHideAppBarEnabled).thenReturn(false);
    when(service.showNetworkIndicatorInStatusBar).thenReturn(false);
    when(service.showVpnInStatusBar).thenReturn(false);
    when(service.showVolumeInStatusBar).thenReturn(false);
    when(service.showRemoteBatteryInStatusBar).thenReturn(false);
    when(service.showRemoteBatteryPercent).thenReturn(true);
    when(service.remoteBatteryLowColorEnabled).thenReturn(true);
    when(service.remoteBatteryLowThreshold).thenReturn(10);
    when(service.showSystemInStatusBar).thenReturn(false);
    when(service.showNetworkSpeedInStatusBar).thenReturn(false);
    when(service.networkSpeedInterval).thenReturn(3);
    when(service.showDataWidgetInStatusBar).thenReturn(false);
    when(service.showDateInStatusBar).thenReturn(true);
    when(service.showTimeInStatusBar).thenReturn(true);
    when(service.showInputsWidgetInStatusBar).thenReturn(true);
    when(service.showNightModeInStatusBar).thenReturn(false);
    when(service.showSleepTimerInStatusBar).thenReturn(false);
    when(service.showQuickActionsInStatusBar).thenReturn(false);
    when(service.showSystemSettingsInStatusBar).thenReturn(true);
    when(service.showNotificationsWidgetInStatusBar).thenReturn(true);
    when(service.autoHideNotificationsWidget).thenReturn(false);
    when(service.dateFormat).thenReturn(SettingsService.defaultDateFormat);
    when(service.timeFormat).thenReturn(SettingsService.defaultTimeFormat);
    when(service.showWeatherInStatusBar).thenReturn(false);
    when(service.showWeatherWarnings).thenReturn(false);
    when(service.useFahrenheit).thenReturn(false);
    when(service.weatherTextFormat).thenReturn(WeatherTextFormat.standard);
    when(service.informationWeather()).thenReturn(const WeatherDisplayOptions(
      format: WeatherTextFormat.standard, fahrenheit: false, warnings: false,
    ));
  }

  setUp(() {
    mockSettingsService = MockSettingsService();
    mockTvInputsService = MockTvInputsService();
    mockNotificationsService = MockNotificationsService();
    mockWeatherService = MockWeatherService();
    when(mockWeatherService.hideHomeWeather).thenReturn(false);
    when(mockWeatherService.stale).thenReturn(false);
    when(mockWeatherService.initialized).thenReturn(true);

    setupSettingsDefaults(mockSettingsService);

    when(mockTvInputsService.hasInputs).thenReturn(false);
    when(mockTvInputsService.initialized).thenReturn(true);
    when(mockNotificationsService.hasPermission).thenReturn(false);
    when(mockNotificationsService.initialized).thenReturn(true);
    when(mockNotificationsService.notifications).thenReturn([]);
    when(mockWeatherService.hasWeather).thenReturn(false);
    when(mockWeatherService.weatherData).thenReturn(null);
    when(mockWeatherService.updatedAt).thenReturn(null);
    when(mockWeatherService.failure).thenReturn(null);
  });

  Widget createWidgetUnderTest({
    RemotePanelService? remotePanel,
    double height = kToolbarHeight,
  }) {
    return MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(
        appBar: FocusAwareAppBar(remotePanel: remotePanel, height: height),
        body: Container(),
      ),
    );
  }

  testWidgets('a taller panel centers its buttons without scaling them', (tester) async {
    const systemInset = 24.0;
    tester.view.padding = FakeViewPadding(top: systemInset * tester.view.devicePixelRatio);
    addTearDown(tester.view.resetPadding);
    Future<void> pumpPanel(double height) async {
      await tester.pumpWidget(MultiProvider(
        providers: [
          ChangeNotifierProvider<SettingsService>.value(value: mockSettingsService),
          ChangeNotifierProvider<TvInputsService>.value(value: mockTvInputsService),
          ChangeNotifierProvider<NotificationsService>.value(value: mockNotificationsService),
          ChangeNotifierProvider<WeatherService>.value(value: mockWeatherService),
        ],
        child: createWidgetUnderTest(height: height),
      ));
      await tester.pumpAndSettle();
    }

    final panel = find.byKey(const Key('top_panel_visibility'));
    final icon = find.byIcon(Icons.settings_outlined);
    final button = find.ancestor(of: icon, matching: find.byType(TopPanelItem));
    await pumpPanel(kToolbarHeight);
    expect(tester.getSize(panel).height, kToolbarHeight);
    final initialIconSize = tester.getRect(icon).size;
    final initialButtonSize = tester.getRect(button).size;

    await pumpPanel(88);
    expect(tester.getSize(panel).height, 88);
    expect(tester.getRect(icon).size, initialIconSize);
    expect(tester.getRect(button).size, initialButtonSize);
    expect(tester.getCenter(button).dy, closeTo((systemInset + 88) / 2, .01));
    expect(tester.getTopLeft(button).dy, greaterThanOrEqualTo(systemInset));
    expect(tester.getBottomLeft(button).dy, lessThanOrEqualTo(88));
  });

  testWidgets('seasonal shortcut stays round outside the season', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final holiday = NewYearService(prefs, clock: () => DateTime(2026, 11, 30));
    await tester.pumpWidget(MultiProvider(
      providers: [
        ChangeNotifierProvider<NewYearService>(create: (_) => holiday),
        ChangeNotifierProvider<SettingsService>.value(value: mockSettingsService),
        ChangeNotifierProvider<TvInputsService>.value(value: mockTvInputsService),
        ChangeNotifierProvider<NotificationsService>.value(value: mockNotificationsService),
        ChangeNotifierProvider<WeatherService>.value(value: mockWeatherService),
      ],
      child: createWidgetUnderTest(),
    ));
    final tree = find.descendant(of: find.byType(FocusAwareAppBar), matching: find.byType(HolidayToy));
    expect(tree, findsNothing);
    await holiday.setMode(HolidayMode.always);
    await tester.pump();
    expect(tree, findsOneWidget);
    final button = tester.getSize(
      find.ancestor(of: tree, matching: find.byType(TopPanelItem)).first,
    );
    expect(button.width, closeTo(button.height, .01));
    await holiday.setMode(HolidayMode.off);
    await tester.pump();
    expect(tree, findsNothing);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('audio widget content is shared by both panels', (tester) async {
    SharedPreferences.setMockInitialValues({
      'show_volume_in_status_bar': true,
      'show_network_indicator_in_status_bar': false,
    });
    final prefs = await SharedPreferences.getInstance();
    final settings = SettingsService(prefs);
    final panel = RemotePanelService(prefs);
    addTearDown(settings.dispose);
    addTearDown(panel.dispose);
    for (final id in RemotePanelService.ids) {
      await panel.show(id, id == 'audio');
    }
    await settings.setVolumeWidgetContent(VolumeWidgetContent.output);

    for (final remotePanel in [null, panel]) {
      await tester.pumpWidget(
        MultiProvider(
          providers: [
            ChangeNotifierProvider<SettingsService>.value(value: settings),
            ChangeNotifierProvider<TvInputsService>.value(
              value: mockTvInputsService,
            ),
            ChangeNotifierProvider<NotificationsService>.value(
              value: mockNotificationsService,
            ),
            ChangeNotifierProvider<WeatherService>.value(value: mockWeatherService),
          ],
          child: createWidgetUnderTest(remotePanel: remotePanel),
        ),
      );
      final audio = find.byType(AudioStatusWidget);
      expect(
        tester.widget<AudioStatusWidget>(audio).content,
        VolumeWidgetContent.output,
      );
      await settings.setVolumeWidgetContent(VolumeWidgetContent.volume);
      await tester.pump();
      expect(
        tester.widget<AudioStatusWidget>(audio).content,
        VolumeWidgetContent.volume,
      );
      await settings.setVolumeWidgetContent(VolumeWidgetContent.output);
    }
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('charge menu opens with OK and keeps a disconnected choice', (tester) async {
    when(mockSettingsService.showRemoteBatteryInStatusBar).thenReturn(true);
    SharedPreferences.setMockInitialValues({});
    final remotePanel = RemotePanelService(await SharedPreferences.getInstance());
    addTearDown(remotePanel.dispose);
    const channel = MethodChannel('cutelauncher/remote_battery');
    const address = '00:11:22:33:44:55';
    final messenger = tester.binding.defaultBinaryMessenger;
    String? selected;
    var connected = true;
    messenger.setMockMethodCallHandler(channel, (call) async {
      if (call.method == 'selectDevice') {
        selected = call.arguments as String?;
        return true;
      }
      if (call.method != 'snapshot') return null;
      return {
        'devices': [
          if (connected) {'id': 'ur02', 'name': 'UR02 Keyboard', 'address': address},
        ],
        'selectedId': ?selected,
        if (selected != null) 'selectedName': 'UR02 Keyboard',
        if (connected) 'activeId': 'ur02',
        if (connected) 'percent': 42,
        'history': '{"startDay":0,"startLevel":43,"drops":1,"since":6,"points":[[0,43],[6,42]]}',
        'batteryRead': connected ? 'inputDevice' : 'selectedDeviceUnavailable',
      };
    });
    final battery = RemoteBatteryService(channel: channel);
    addTearDown(() {
      battery.dispose();
      messenger.setMockMethodCallHandler(channel, null);
    });
    await tester.pumpWidget(MultiProvider(
      providers: [
        ChangeNotifierProvider<SettingsService>.value(value: mockSettingsService),
        ChangeNotifierProvider<TvInputsService>.value(value: mockTvInputsService),
        ChangeNotifierProvider<NotificationsService>.value(value: mockNotificationsService),
        ChangeNotifierProvider<WeatherService>.value(value: mockWeatherService),
        ChangeNotifierProvider.value(value: battery),
        ChangeNotifierProvider.value(value: remotePanel),
      ],
      child: createWidgetUnderTest(),
    ));
    await tester.pump(const Duration(milliseconds: 200));
    await tester.pump();
    expect(find.text('42%'), findsOneWidget);
    final icon = find.byType(RemoteBatteryWidget);
    final focusNode = tester.widget<RemoteBatteryWidget>(icon).focusNode!;
    focusNode.requestFocus();
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    final menu = find.byType(RemoteBatteryMenu);
    expect(menu, findsOneWidget);
    final batteryLabels = AppLocalizations.of(tester.element(menu))!;
    expect(find.text(batteryLabels.remoteBatteryCurrent(42)), findsOneWidget);
    expect(find.text(batteryLabels.remoteBatteryDrop(1, 6)), findsOneWidget);
    expect(find.descendant(of: menu, matching: find.text(address)), findsWidgets);
    final chooser = find.byType(LauncherAlertDialog);
    expect(chooser, findsNothing);
    expect(find.descendant(of: menu, matching: find.byType(RemoteBatteryDeviceButton)), findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(chooser, findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(selected, 'ur02');
    expect(chooser, findsNothing);
    expect(menu, findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(chooser, findsOneWidget);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    final gear = find.descendant(of: menu, matching: find.byType(MenuHeaderAction));
    final gearFocus = tester.widget<MenuHeaderAction>(gear).focusNode!;
    gearFocus.requestFocus();
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    final settingsPage = find.byType(RemoteBatterySettingsPage);
    expect(settingsPage, findsOneWidget);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(settingsPage, findsNothing);
    expect(gearFocus.hasPrimaryFocus, isTrue);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(menu, findsNothing);
    expect(focusNode.hasPrimaryFocus, isTrue);

    Future<void> deviceChange() async {
      await messenger.handlePlatformMessage(
        channel.name, channel.codec.encodeMethodCall(const MethodCall('changed')), (_) {},
      );
      await tester.pump(const Duration(milliseconds: 200));
      await tester.pump();
    }
    connected = false;
    await deviceChange();
    expect(find.descendant(of: icon, matching: find.byIcon(Icons.close)), findsOneWidget);
    connected = true;
    await deviceChange();
    expect(find.text('42%'), findsOneWidget);
    expect(selected, 'ur02');
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('quick actions are opt in and Back restores the opener', (tester) async {
    await tester.pumpWidget(MultiProvider(
      providers: [
        ChangeNotifierProvider<SettingsService>.value(value: mockSettingsService),
        ChangeNotifierProvider<TvInputsService>.value(value: mockTvInputsService),
        ChangeNotifierProvider<NotificationsService>.value(value: mockNotificationsService),
        ChangeNotifierProvider<WeatherService>.value(value: mockWeatherService),
      ],
      child: createWidgetUnderTest(),
    ));
    final button = find.byKey(const ValueKey('quick_actions_button'));
    expect(button, findsNothing);
    when(mockSettingsService.showQuickActionsInStatusBar).thenReturn(true);
    when(mockSettingsService.quickActions).thenReturn([QuickAction.wallpaper]);
    tester.element(find.byType(FocusAwareAppBar)).markNeedsBuild();
    await tester.pumpAndSettle();
    final opener = tester.widget<TopPanelItem>(button).focusNode!;
    opener.requestFocus();
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(find.byType(QuickActionsMenu), findsOneWidget);
    expect(find.text('Refresh wallpaper'), findsOneWidget);
    expect(find.text('Restart device'), findsNothing);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.byType(QuickActionsMenu), findsNothing);
    expect(opener.hasFocus, isTrue);
  });

  for (final enabled in [true, false]) {
    testWidgets('Home renders weather early and waits for conditional objects: $enabled', (tester) async {
      when(mockSettingsService.showInputsWidgetInStatusBar).thenReturn(enabled);
      when(mockSettingsService.showNotificationsWidgetInStatusBar).thenReturn(enabled);
      when(mockSettingsService.showDataWidgetInStatusBar).thenReturn(enabled);
      when(mockSettingsService.showWeatherInStatusBar).thenReturn(enabled);
      when(mockSettingsService.dataUsagePeriod).thenReturn('daily');
      when(mockTvInputsService.initialized).thenReturn(false);
      when(mockNotificationsService.initialized).thenReturn(false);
      final network = MockNetworkService();
      when(network.trafficRevision).thenReturn(0);
      when(network.hasUsageStatsPermission).thenReturn(false);
      final listeners = <VoidCallback>{};
      when(mockTvInputsService.addListener(any)).thenAnswer((call) {
        listeners.add(call.positionalArguments.single as VoidCallback);
      });
      when(mockNotificationsService.addListener(any)).thenAnswer((call) {
        listeners.add(call.positionalArguments.single as VoidCallback);
      });
      when(mockWeatherService.addListener(any)).thenAnswer((call) {
        listeners.add(call.positionalArguments.single as VoidCallback);
      });
      when(network.addListener(any)).thenAnswer((call) {
        listeners.add(call.positionalArguments.single as VoidCallback);
      });

      final app = MultiProvider(
        providers: [
          ChangeNotifierProvider<SettingsService>.value(value: mockSettingsService),
          ChangeNotifierProvider<TvInputsService>.value(value: mockTvInputsService),
          ChangeNotifierProvider<NotificationsService>.value(value: mockNotificationsService),
          ChangeNotifierProvider<WeatherService>.value(value: mockWeatherService),
          ChangeNotifierProvider<NetworkService>.value(value: network),
        ],
        child: createWidgetUnderTest(),
      );
      await tester.pumpWidget(app);
      expect(find.byKey(const Key('statusbar_clock')), findsOneWidget);
      expect(find.byKey(const Key('statusbar_date')), findsOneWidget);
      expect(find.byIcon(Icons.settings_outlined), findsOneWidget);
      final bell = find.byIcon(Icons.notifications_outlined);
      final inputs = find.byIcon(Icons.tv_outlined);
      final traffic = find.byKey(const ValueKey('traffic_button'));
      for (final object in [bell, inputs, traffic]) {
        expect(object, findsNothing);
      }
      expect(find.byType(WeatherGlyph), enabled ? findsOneWidget : findsNothing);
      verifyNever(network.getDataUsageForPeriod(any));
      expect(find.byType(HomeSkeletonBlock), findsNothing);
      expect(find.text('—'), enabled ? findsOneWidget : findsNothing);

      final bar = tester.state<FocusAwareAppBarState>(find.byType(FocusAwareAppBar));
      bar.dateFocusNode.requestFocus();
      await tester.pump();
      when(mockTvInputsService.hasInputs).thenReturn(true);
      when(mockNotificationsService.initialized).thenReturn(true);
      when(mockNotificationsService.hasPermission).thenReturn(true);
      when(mockNotificationsService.notifications).thenReturn([
        NotificationItem(key: 'one', packageName: 'app', title: 'Title', text: 'Text', isClearable: true),
      ]);
      when(network.hasUsageStatsPermission).thenReturn(true);
      when(network.dailyDataUsage).thenReturn(-1);
      when(network.getDataUsageForPeriod('daily')).thenAnswer((_) async => 1024);
      when(mockWeatherService.weatherData).thenReturn(const WeatherData(currentTemp: 17));
      for (final listener in listeners.toList()) { listener(); }
      await tester.pumpAndSettle();
      final expected = enabled ? findsOneWidget : findsNothing;
      expect(inputs, expected);
      expect(find.byIcon(Icons.notifications_active_outlined), expected);
      expect(find.text('17°C'), expected);
      expect(find.text('Daily: 1.00 KB', findRichText: true), expected);
      expect(bar.dateFocusNode.hasPrimaryFocus, isTrue);
      when(mockWeatherService.hideHomeWeather).thenReturn(true);
      for (final listener in listeners.toList()) { listener(); }
      await tester.pumpAndSettle();
      expect(find.byType(WeatherGlyph), findsNothing);
      expect(find.text('17°C'), findsNothing);
      expect(bar.dateFocusNode.hasPrimaryFocus, isTrue);
    });
  }

  testWidgets('Home reports the centers of both widgets in widget-position mode', (tester) async {
    SharedPreferences.setMockInitialValues({
      'show_volume_in_status_bar': true,
      'show_sleep_timer_in_status_bar': true,
      'show_network_indicator_in_status_bar': false,
      volumeOverlayPositionKey: OverlayPosition.widget.name,
      sleepTimerConfigurationKey: SleepTimerConfiguration(overlayPosition: OverlayPosition.widget).encode(),
    });
    final settings = SettingsService(await SharedPreferences.getInstance());
    addTearDown(settings.dispose);
    final anchors = <String, Map<dynamic, dynamic>>{};
    const channel = MethodChannel('me.efesser.flauncher/method');
    final messenger = tester.binding.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(channel, (call) async {
      if (call.method == 'setOverlayWidgetCenter') {
        final args = call.arguments as Map<dynamic, dynamic>;
        anchors[args['id'] as String] = args;
      }
      return null;
    });
    addTearDown(() => messenger.setMockMethodCallHandler(channel, null));

    await tester.pumpWidget(MultiProvider(providers: [
      ChangeNotifierProvider<SettingsService>.value(value: settings),
      ChangeNotifierProvider<TvInputsService>.value(value: mockTvInputsService),
      ChangeNotifierProvider<NotificationsService>.value(value: mockNotificationsService),
      ChangeNotifierProvider<WeatherService>.value(value: mockWeatherService),
    ], child: createWidgetUnderTest()));
    await tester.pumpAndSettle();
    final timer = find.ancestor(
      of: find.byIcon(Icons.timer_outlined),
      matching: find.byType(TopPanelItem),
    );
    for (final (id, finder) in [
      ('volume', find.byType(AudioStatusWidget)),
      ('sleepTimer', timer),
    ]) {
      final center = tester.getCenter(finder) * tester.view.devicePixelRatio;
      expect(anchors[id], {'id': id, 'x': center.dx.round(), 'y': center.dy.round()});
    }
    await tester.pumpWidget(const SizedBox());
  });

  for (final popup in [false, true]) {
    for (final action in ['weather', 'calendar', 'both', 'none']) {
      testWidgets('legacy action=$action is ignored for time and weather: remote=$popup', (tester) async {
        SharedPreferences.setMockInitialValues({});
        final prefs = await SharedPreferences.getInstance();
        final appearance = AppearanceService(prefs);
        final remote = RemotePanelService(prefs);
        addTearDown(appearance.dispose); addTearDown(remote.dispose);
        await appearance.set('panelCombinedInformation', true);
        await remote.set('combinedInformation', true);
        if (popup) await appearance.set('panelInformationPlacement', 'background');
        await appearance.set('panelInformationAction', action);
        when(mockSettingsService.showDateInStatusBar).thenReturn(false);
        when(mockSettingsService.showWeatherInStatusBar).thenReturn(true);
        when(mockWeatherService.configuration).thenReturn(const WeatherConfiguration());
        when(mockWeatherService.loading).thenReturn(false);
        when(mockWeatherService.stale).thenReturn(false);
        for (final id in RemotePanelService.ids) {
          await remote.show(id, ['time', 'weather'].contains(id));
        }
        await tester.pumpWidget(MultiProvider(providers: [
          ChangeNotifierProvider.value(value: appearance),
          ChangeNotifierProvider<SettingsService>.value(value: mockSettingsService),
          ChangeNotifierProvider<TvInputsService>.value(value: mockTvInputsService),
          ChangeNotifierProvider<NotificationsService>.value(value: mockNotificationsService),
          ChangeNotifierProvider<WeatherService>.value(value: mockWeatherService),
        ], child: MaterialApp(localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(appBar: FocusAwareAppBar(remotePanel: popup ? remote : null)))));
        await tester.pumpAndSettle();
        final item = tester.widget<TopPanelItem>(find.descendant(of: find.byType(CombinedInformation),
          matching: find.byType(TopPanelItem)));
        expect(item.onPressed, isNotNull);
        item.focusNode!.requestFocus(); await tester.pump();
        await tester.sendKeyEvent(LogicalKeyboardKey.enter); await tester.pumpAndSettle();
        expect(find.byType(WeatherForecastMenu), findsOneWidget);
        expect(find.byType(PanelCalendarDialog), findsOneWidget);
        await tester.tap(find.byType(MenuHeaderAction));
        await tester.pumpAndSettle();
        expect(find.byType(InformationSettingsPage), findsOneWidget);
        await appearance.set('panelInformationAction', 'none');
        await tester.binding.handlePopRoute();
        await tester.pumpAndSettle();
        expect(find.byType(WeatherForecastMenu), findsOneWidget);
        expect(find.byType(PanelCalendarDialog), findsOneWidget);
        expect(tester.widget<MenuHeaderAction>(find.byType(MenuHeaderAction)).focusNode!.hasFocus, isTrue);
        await tester.binding.handlePopRoute(); await tester.pumpAndSettle();
        expect(item.focusNode!.hasFocus, isTrue);
        expect(tester.takeException(), isNull);
        await tester.pumpWidget(const SizedBox());
      });
    }
  }


  for (final id in ['time', 'date', 'weather']) {
    testWidgets('singleton $id uses the normal panel surface and opens its widget', (tester) async {
      SharedPreferences.setMockInitialValues({});
      final appearance = AppearanceService(await SharedPreferences.getInstance());
      addTearDown(appearance.dispose);
      await appearance.set('panelCombinedInformation', true);
      await appearance.set('panelInformationPlacements', {
        for (final member in ['time', 'date', 'weather']) member: member == id ? 'panel' : 'background',
      });
      await appearance.set('panelInformationStyle', {
        'inheritBackground': false, 'background': true, 'backgroundColor': 0xffff0000, 'radius': 0,
      });
      when(mockWeatherService.configuration).thenReturn(const WeatherConfiguration());
      when(mockWeatherService.loading).thenReturn(false);
      when(mockWeatherService.stale).thenReturn(false);
      await tester.pumpWidget(MultiProvider(providers: [
        ChangeNotifierProvider.value(value: appearance),
        ChangeNotifierProvider<SettingsService>.value(value: mockSettingsService),
        ChangeNotifierProvider<TvInputsService>.value(value: mockTvInputsService),
        ChangeNotifierProvider<NotificationsService>.value(value: mockNotificationsService),
        ChangeNotifierProvider<WeatherService>.value(value: mockWeatherService),
      ], child: createWidgetUnderTest()));
      await tester.pumpAndSettle();
      expect(find.byType(CombinedInformation), findsNothing);
      final content = id == 'weather' ? find.byType(WeatherGlyph)
          : find.byKey(Key(id == 'time' ? 'statusbar_clock' : 'statusbar_date'));
      final item = tester.widget<TopPanelItem>(find.ancestor(of: content, matching: find.byType(TopPanelItem)));
      expect(item.backgroundColor, isNull);
      expect(item.borderRadius, isNull);
      expect(item.onPressed, isNotNull);
      item.focusNode!.requestFocus();
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pumpAndSettle();
      expect(find.byType(id == 'weather' ? WeatherForecastMenu : PanelCalendarDialog), findsOneWidget);
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(item.focusNode!.hasFocus, isTrue);
      await tester.pumpWidget(const SizedBox());
    });
  }

  testWidgets('separate weather opens forecast with OK and restores its focus', (tester) async {
    when(mockSettingsService.showWeatherInStatusBar).thenReturn(true);
    when(mockWeatherService.configuration).thenReturn(const WeatherConfiguration());
    when(mockWeatherService.loading).thenReturn(false);
    when(mockWeatherService.stale).thenReturn(false);
    await tester.pumpWidget(MultiProvider(providers: [
      ChangeNotifierProvider<SettingsService>.value(value: mockSettingsService),
      ChangeNotifierProvider<TvInputsService>.value(value: mockTvInputsService),
      ChangeNotifierProvider<NotificationsService>.value(value: mockNotificationsService),
      ChangeNotifierProvider<WeatherService>.value(value: mockWeatherService),
    ], child: createWidgetUnderTest()));
    await tester.pumpAndSettle();
    final item = tester.widget<TopPanelItem>(find.ancestor(of: find.byType(WeatherGlyph),
      matching: find.byType(TopPanelItem)));
    item.focusNode!.requestFocus(); await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.enter); await tester.pumpAndSettle();
    expect(find.byType(WeatherForecastMenu), findsOneWidget);
    await tester.binding.handlePopRoute(); await tester.pumpAndSettle();
    expect(item.focusNode!.hasFocus, isTrue);
    await tester.pumpWidget(const SizedBox());
  });

  for (final inputs in [false, true]) {
    testWidgets('menu opens before refresh and Back survives a late response: inputs=$inputs', (tester) async {
      final pending = Completer<void>();
      final timerReply = Completer<Object?>();
      final timer = SleepTimerService();
      when(mockTvInputsService.hasInputs).thenReturn(inputs);
      when(mockTvInputsService.inputs).thenReturn([]);
      when(mockTvInputsService.refreshInputs()).thenAnswer((_) => pending.future);
      when(mockSettingsService.showSleepTimerInStatusBar).thenReturn(!inputs);
      when(mockSettingsService.sleepTimerConfiguration).thenReturn(SleepTimerConfiguration());
      when(mockSettingsService.settingsMenuOnRight).thenReturn(false);
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(SleepTimerService.channel, (_) => timerReply.future);
      addTearDown(() => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(SleepTimerService.channel, null));
      await tester.pumpWidget(MultiProvider(providers: [
        ChangeNotifierProvider<SettingsService>.value(value: mockSettingsService),
        ChangeNotifierProvider<TvInputsService>.value(value: mockTvInputsService),
        ChangeNotifierProvider<NotificationsService>.value(value: mockNotificationsService),
        ChangeNotifierProvider<WeatherService>.value(value: mockWeatherService),
        ChangeNotifierProvider<SleepTimerService>.value(value: timer),
      ], child: createWidgetUnderTest()));
      await tester.pumpAndSettle();
      await tester.tap(find.byIcon(inputs ? Icons.tv_outlined : Icons.timer_outlined));
      await tester.pumpAndSettle();
      final menu = find.byType(inputs ? InputsPanel : SleepTimerMenu);
      expect(menu, findsOneWidget);
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(menu, findsNothing);
      pending.complete();
      timerReply.complete({'remainingMs': 0, 'exactAllowed': true});
      await tester.pumpAndSettle();
      expect(menu, findsNothing);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
      timer.dispose();
    });
  }

  testWidgets('combined information replaces existing slots and switching back restores them', (tester) async {
    SharedPreferences.setMockInitialValues({});
    when(mockSettingsService.showWeatherInStatusBar).thenReturn(true);
    final hidden = ValueNotifier(false);
    addTearDown(hidden.dispose);
    when(mockWeatherService.hideHomeWeather).thenAnswer((_) => hidden.value);
    when(mockWeatherService.addListener(any)).thenAnswer((call) => hidden.addListener(call.positionalArguments.single as VoidCallback));
    when(mockWeatherService.removeListener(any)).thenAnswer((call) => hidden.removeListener(call.positionalArguments.single as VoidCallback));
    final appearance = AppearanceService(await SharedPreferences.getInstance());
    addTearDown(appearance.dispose);
    await appearance.setPanelOrder(['settings', 'date'], ['time', 'weather']);
    await appearance.set('panelCombinedInformation', true);
    await tester.pumpWidget(MultiProvider(providers: [
      ChangeNotifierProvider.value(value: appearance),
      ChangeNotifierProvider<SettingsService>.value(value: mockSettingsService),
      ChangeNotifierProvider<TvInputsService>.value(value: mockTvInputsService),
      ChangeNotifierProvider<NotificationsService>.value(value: mockNotificationsService),
      ChangeNotifierProvider<WeatherService>.value(value: mockWeatherService),
    ], child: createWidgetUnderTest()));
    await tester.pumpAndSettle();
    expect(find.byType(CombinedInformation), findsOneWidget);
    expect(tester.widget<CombinedInformation>(find.byType(CombinedInformation)).showWeather, isTrue);
    hidden.value = true;
    await tester.pumpAndSettle();
    expect(tester.widget<CombinedInformation>(find.byType(CombinedInformation)).showWeather, isFalse);
    expect(find.byKey(const Key('statusbar_date')), findsOneWidget);
    expect(find.byKey(const Key('statusbar_clock')), findsOneWidget);
    hidden.value = false;
    await tester.pumpAndSettle();
    expect(tester.widget<CombinedInformation>(find.byType(CombinedInformation)).showWeather, isTrue);
    expect(appearance.appearance.panelLayout.left, contains('date'));
    await appearance.set('panelInformationPlacement', 'background');
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('statusbar_date')), findsNothing);
    expect(find.byKey(const Key('statusbar_clock')), findsNothing);
    expect(find.byType(CombinedInformation), findsNothing);
    expect(appearance.appearance.panelLayout.left, contains('date'));
    await appearance.set('panelInformationPlacement', 'panel');
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('statusbar_clock')), findsOneWidget);
    final bar = tester.getSize(find.byType(FocusAwareAppBar));
    await appearance.set('panelCombinedInformation', false);
    await tester.pumpAndSettle();
    expect(find.byType(CombinedInformation), findsNothing);
    expect(find.byKey(const Key('statusbar_date')), findsOneWidget);
    expect(find.byKey(const Key('statusbar_clock')), findsOneWidget);
    expect(tester.getSize(find.byType(FocusAwareAppBar)), bar);
    expect(appearance.appearance.panelLayout.left, contains('date'));
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('FocusAwareAppBar renders settings button and date/time widgets', (WidgetTester tester) async {
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider<SettingsService>.value(value: mockSettingsService),
          ChangeNotifierProvider<TvInputsService>.value(value: mockTvInputsService),
          ChangeNotifierProvider<NotificationsService>.value(value: mockNotificationsService),
          ChangeNotifierProvider<WeatherService>.value(value: mockWeatherService),
        ],
        child: createWidgetUnderTest(),
      )
    );

    expect(find.byIcon(Icons.settings_outlined), findsOneWidget);
    expect(find.byKey(const Key('statusbar_date')), findsOneWidget);
    expect(find.byKey(const Key('statusbar_clock')), findsOneWidget);
  });

  testWidgets('moon accent follows the saved option and active state', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final messenger = tester.binding.defaultBinaryMessenger;
    const nightChannel = MethodChannel('cutelauncher/night');
    const tclChannel = MethodChannel('cutelauncher/tcl_blue_light');
    messenger.setMockMethodCallHandler(
      nightChannel,
      (_) async => {'permission': false},
    );
    messenger.setMockMethodCallHandler(
      tclChannel,
      (_) async => {'status': 'unsupported'},
    );
    addTearDown(() {
      messenger.setMockMethodCallHandler(nightChannel, null);
      messenger.setMockMethodCallHandler(tclChannel, null);
    });
    final night = NightModeService(prefs);
    final remote = RemotePanelService(prefs);
    addTearDown(remote.dispose);
    for (final id in RemotePanelService.ids) {
      await remote.show(id, id == 'nightMode');
    }
    when(mockSettingsService.showNightModeInStatusBar).thenReturn(true);

    Future<void> show({RemotePanelService? panel}) => tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider.value(value: night),
          ChangeNotifierProvider<SettingsService>.value(
            value: mockSettingsService,
          ),
          ChangeNotifierProvider<TvInputsService>.value(
            value: mockTvInputsService,
          ),
          ChangeNotifierProvider<NotificationsService>.value(
            value: mockNotificationsService,
          ),
          ChangeNotifierProvider<WeatherService>.value(
            value: mockWeatherService,
          ),
        ],
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(appBar: FocusAwareAppBar(remotePanel: panel)),
        ),
      ),
    );

    final button = find.byKey(const ValueKey('night_mode_button'));
    TopPanelItem item() => tester.widget<TopPanelItem>(button);
    await show();
    await night.configure(night.configuration.copyWith(enabled: true));
    await tester.pumpAndSettle();
    final colors = Theme.of(tester.element(button)).colorScheme;
    expect((item().child as Icon).icon, Icons.nightlight_round);
    expect((item().child as Icon).color, colors.primary);
    expect(item().backgroundColor, isNull);
    final size = tester.getSize(button);

    await night.setPanelFill(false);
    await tester.pumpAndSettle();
    expect(item().backgroundColor, isNull);
    expect((item().child as Icon).color, isNull);
    expect(tester.getSize(button), size);
    expect(prefs.getBool(nightModePanelFillKey), isFalse);

    await show(panel: remote);
    expect(item().backgroundColor, isNull);
    expect((item().child as Icon).color, isNull);
    await night.setPanelFill(true);
    await tester.pumpAndSettle();
    expect((item().child as Icon).color, colors.primary);
    await night.configure(night.configuration.copyWith(enabled: false));
    await tester.pumpAndSettle();
    expect((item().child as Icon).icon, Icons.nightlight_outlined);
    expect((item().child as Icon).color, isNull);
    expect(item().backgroundColor, isNull);
    expect(night.panelFill, isTrue);
    await tester.pumpWidget(const SizedBox.shrink());
    night.dispose();
  });

  testWidgets('system settings button opens Android settings using remote activation', (tester) async {
    final apps = MockAppsService();
    await tester.pumpWidget(MultiProvider(
      providers: [
        ChangeNotifierProvider<AppsService>.value(value: apps),
        ChangeNotifierProvider<SettingsService>.value(value: mockSettingsService),
        ChangeNotifierProvider<TvInputsService>.value(value: mockTvInputsService),
        ChangeNotifierProvider<NotificationsService>.value(value: mockNotificationsService),
        ChangeNotifierProvider<WeatherService>.value(value: mockWeatherService),
      ],
      child: createWidgetUnderTest(),
    ));
    expect(find.byIcon(Icons.android), findsOneWidget);
    final state = tester.state<FocusAwareAppBarState>(find.byType(FocusAwareAppBar));
    state.focusSettings();
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pump();
    expect(state.systemSettingsFocusNode.hasFocus, isTrue);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pump();
    verify(apps.openSettings()).called(1);
  });

  testWidgets('system settings visibility updates without hiding launcher settings', (tester) async {
    await tester.pumpWidget(MultiProvider(
      providers: [
        ChangeNotifierProvider<SettingsService>.value(value: mockSettingsService),
        ChangeNotifierProvider<TvInputsService>.value(value: mockTvInputsService),
        ChangeNotifierProvider<NotificationsService>.value(value: mockNotificationsService),
        ChangeNotifierProvider<WeatherService>.value(value: mockWeatherService),
      ],
      child: createWidgetUnderTest(),
    ));
    expect(find.byIcon(Icons.android), findsOneWidget);
    when(mockSettingsService.showSystemSettingsInStatusBar).thenReturn(false);
    final element = tester.element(find.byType(FocusAwareAppBar));
    element.markNeedsBuild();
    await tester.pump();
    expect(find.byIcon(Icons.android), findsNothing);
    expect(find.byIcon(Icons.settings_outlined), findsOneWidget);
    when(mockSettingsService.showSystemSettingsInStatusBar).thenReturn(true);
    element.markNeedsBuild();
    await tester.pump();
    expect(find.byIcon(Icons.android), findsOneWidget);
  });

  testWidgets('FocusAwareAppBar auto-hide logic', (WidgetTester tester) async {
    when(mockSettingsService.autoHideAppBarEnabled).thenReturn(true);

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider<SettingsService>.value(value: mockSettingsService),
          ChangeNotifierProvider<TvInputsService>.value(value: mockTvInputsService),
          ChangeNotifierProvider<NotificationsService>.value(value: mockNotificationsService),
          ChangeNotifierProvider<WeatherService>.value(value: mockWeatherService),
        ],
        child: createWidgetUnderTest(),
      )
    );

    // Initial state: app bar height should be 0 because auto-hide is true and focused is false
    final animatedContainer = tester.widget<AnimatedContainer>(find.byKey(const Key('top_panel_visibility')));
    expect(animatedContainer.constraints?.maxHeight, 0);

    // Trigger focus to show app bar
    final focusWidget = tester.widget<Focus>(find.descendant(of: find.byType(FocusAwareAppBar), matching: find.byType(Focus)).first);
    focusWidget.onFocusChange?.call(true);

    await tester.pumpAndSettle();

    // After focus: app bar height should be kToolbarHeight
    final animatedContainerFocused = tester.widget<AnimatedContainer>(find.byKey(const Key('top_panel_visibility')));
    expect(animatedContainerFocused.constraints?.maxHeight, kToolbarHeight);
  });

  testWidgets('FocusAwareAppBar renders inputs button based on setting and availability', (WidgetTester tester) async {
    // Case 1: showInputsWidgetInStatusBar is true, and hasInputs is true
    when(mockSettingsService.showInputsWidgetInStatusBar).thenReturn(true);
    when(mockTvInputsService.hasInputs).thenReturn(true);

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider<SettingsService>.value(value: mockSettingsService),
          ChangeNotifierProvider<TvInputsService>.value(value: mockTvInputsService),
          ChangeNotifierProvider<NotificationsService>.value(value: mockNotificationsService),
          ChangeNotifierProvider<WeatherService>.value(value: mockWeatherService),
        ],
        child: createWidgetUnderTest(),
      )
    );

    expect(find.byIcon(Icons.tv_outlined), findsOneWidget);

    // Case 2: showInputsWidgetInStatusBar is false, and hasInputs is true
    await tester.pumpWidget(Container()); // fully unmount previous tree
    await tester.pumpAndSettle();

    final mockSettingsService2 = MockSettingsService();
    setupSettingsDefaults(mockSettingsService2);
    when(mockSettingsService2.showInputsWidgetInStatusBar).thenReturn(false);

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider<SettingsService>.value(value: mockSettingsService2),
          ChangeNotifierProvider<TvInputsService>.value(value: mockTvInputsService),
          ChangeNotifierProvider<NotificationsService>.value(value: mockNotificationsService),
          ChangeNotifierProvider<WeatherService>.value(value: mockWeatherService),
        ],
        child: createWidgetUnderTest(),
      )
    );
    await tester.pumpAndSettle();

    expect(find.byIcon(Icons.tv_outlined), findsNothing);
  });

  testWidgets('FocusAwareAppBar auto-hide notification bell logic', (WidgetTester tester) async {
    // Case 1: autoHideNotificationsWidget is true, notification count is 0
    when(mockSettingsService.autoHideNotificationsWidget).thenReturn(true);
    when(mockNotificationsService.hasPermission).thenReturn(true);
    when(mockNotificationsService.notifications).thenReturn([]);

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider<SettingsService>.value(value: mockSettingsService),
          ChangeNotifierProvider<TvInputsService>.value(value: mockTvInputsService),
          ChangeNotifierProvider<NotificationsService>.value(value: mockNotificationsService),
          ChangeNotifierProvider<WeatherService>.value(value: mockWeatherService),
        ],
        child: createWidgetUnderTest(),
      )
    );
    await tester.pumpAndSettle();

    expect(find.byIcon(Icons.notifications_outlined), findsNothing);
    expect(find.byIcon(Icons.notifications_active_outlined), findsNothing);

    // Case 2: autoHideNotificationsWidget is true, notification count is > 0
    await tester.pumpWidget(Container()); // fully unmount previous tree
    await tester.pumpAndSettle();

    final item = NotificationItem(
      key: '1',
      packageName: 'com.example',
      title: 'Title',
      text: 'Text',
      isClearable: true,
    );
    when(mockNotificationsService.notifications).thenReturn([item]);

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider<SettingsService>.value(value: mockSettingsService),
          ChangeNotifierProvider<TvInputsService>.value(value: mockTvInputsService),
          ChangeNotifierProvider<NotificationsService>.value(value: mockNotificationsService),
          ChangeNotifierProvider<WeatherService>.value(value: mockWeatherService),
        ],
        child: createWidgetUnderTest(),
      )
    );
    await tester.pumpAndSettle();

    expect(find.byIcon(Icons.notifications_active_outlined), findsOneWidget);
  });
}
