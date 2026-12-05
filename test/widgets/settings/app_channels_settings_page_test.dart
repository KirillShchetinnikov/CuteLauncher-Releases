import 'package:flauncher/widgets/settings/app_channels_order_page.dart';
import 'package:flauncher/widgets/settings/focusable_settings_tile.dart';
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flauncher/l10n/app_localizations.dart';
import 'package:flauncher/providers/app_channels_service.dart';
import 'package:flauncher/providers/appearance_service.dart';
import 'package:flauncher/providers/apps_service.dart';
import 'package:flauncher/providers/settings_service.dart';
import 'package:flauncher/widgets/rounded_switch_list_tile.dart';
import 'package:flauncher/widgets/settings/app_channels_settings_page.dart';
import 'package:flauncher/widgets/settings/app_channels_appearance_page.dart';
import 'package:flauncher/widgets/settings/launcher_section_panel_page.dart';
import 'package:flauncher/widgets/settings/settings_choice_dialog.dart';
import 'package:flauncher/widgets/settings/settings_read_only_value.dart';
import 'package:flauncher/widgets/settings/settings_slider_tile.dart';
import 'package:flauncher/widgets/settings/adb_permission_tile.dart';
import 'package:flauncher/feed_format.dart';

import '../../support/app_channels.dart';
import '../../mocks.mocks.dart';

void main() {
  testWidgets('feed card limit uses one remote slider and persists', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final settings = SettingsService(prefs);
    final channel = FeedChannel();
    final service = AppChannelsService(channel, settings);
    final appearance = AppearanceService(prefs);
    final apps = MockAppsService();
    final group = appChannelsGroup();
    when(apps.categories).thenReturn([group]);
    when(apps.launcherSections).thenReturn([group]);
    addTearDown(() async {
      service.dispose();
      appearance.dispose();
      settings.dispose();
      await channel.events.close();
    });
    await tester.pumpWidget(MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: settings),
        ChangeNotifierProvider.value(value: service),
        ChangeNotifierProvider.value(value: appearance),
        ChangeNotifierProvider<AppsService>.value(value: apps),
      ],
      child: MaterialApp(
        locale: const Locale('en'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: (context, child) => Material(child: child),
        home: const Scaffold(body: LauncherSectionPanelPage(sectionIndex: 0)),
        routes: {
          AppChannelsOrderPage.routeName: (_) => const AppChannelsOrderPage(),
        },
      ),
    ));
    await tester.pumpAndSettle();
    final l = AppLocalizations.of(tester.element(find.byType(LauncherSectionPanelPage)))!;
    expect(find.text(l.appChannelsTitle), findsOneWidget);
    expect(find.byType(SettingsReadOnlyValue), findsNothing);
    expect(
      tester.widgetList<FocusableSettingsTile>(
        find.descendant(
          of: find.byType(LauncherSectionPanelPage),
          matching: find.byType(FocusableSettingsTile),
        ),
      )
          .where((tile) => tile.onPressed != null)
          .map((tile) => (tile.title as Text).data),
      [l.feedsAndOrder, l.appChannelsSectionSettings, l.categoryAppearance],
    );
    expect(Focus.of(tester.element(find.text(l.feedsAndOrder))).hasPrimaryFocus, isTrue);
    expect(channel.requests, isEmpty);
    final sectionSettings = find.text(l.appChannelsSectionSettings);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    expect(Focus.of(tester.element(sectionSettings)).hasPrimaryFocus, isTrue);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    final slider = find.byType(SettingsSliderTile);
    expect(tester.widget<SettingsSliderTile>(slider).value, 20);
    await tester.ensureVisible(slider);
    final focus = Focus.of(tester.element(find.text('Maximum Items')));
    focus.requestFocus();
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
    await tester.pumpAndSettle();
    expect(settings.appChannelCardLimit, 20);

    await tester.sendKeyDownEvent(LogicalKeyboardKey.arrowRight);
    await tester.pumpAndSettle();
    for (var repeat = 0; repeat < 32; repeat++) {
      await tester.sendKeyRepeatEvent(LogicalKeyboardKey.arrowRight);
      await tester.pumpAndSettle();
    }
    await tester.sendKeyUpEvent(LogicalKeyboardKey.arrowRight);
    expect(focus.hasPrimaryFocus, isTrue);
    expect(tester.widget<SettingsSliderTile>(slider).value, 50);
    final restored = SettingsService(prefs);
    addTearDown(restored.dispose);
    expect(restored.appChannelCardLimit, 50);

    final appName = find.widgetWithText(
      RoundedSwitchListTile,
      l.feedAppNameInTitle,
    );
    expect(tester.widget<RoundedSwitchListTile>(appName).value, isTrue);
    await tester.ensureVisible(appName);
    await tester.tap(appName);
    await tester.pumpAndSettle();
    expect(tester.widget<RoundedSwitchListTile>(appName).value, isFalse);
    await prefs.reload();
    expect(restored.showAppNameInFeedTitles, isFalse);

    final genre = find.widgetWithText(RoundedSwitchListTile, l.appFeedShowGenre);
    await tester.ensureVisible(genre);
    expect(tester.widget<RoundedSwitchListTile>(genre).value, isTrue);
    await tester.tap(genre);
    await tester.pumpAndSettle();
    expect(tester.widget<RoundedSwitchListTile>(genre).value, isFalse);
    expect(restored.showGenreInAppFeeds, isFalse);

    final format = find.text(l.appFeedRatingFormat);
    await tester.ensureVisible(format);
    expect(find.text('7.4/10'), findsOneWidget);
    final formatFocus = Focus.of(tester.element(format));
    formatFocus.requestFocus();
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    await tester.tap(find.text('★ 7.4'));
    await tester.pumpAndSettle();
    expect(find.text('★ 7.4'), findsOneWidget);
    expect(formatFocus.hasPrimaryFocus, isTrue);
    expect(restored.appFeedRatingFormat, FeedRatingFormat.stars);

    final memoryLink = find.text(l.memorySettings);
    await tester.ensureVisible(memoryLink);
    await tester.tap(memoryLink);
    await tester.pumpAndSettle();
    final ramLimit = find.text('Poster cache in RAM');
    await tester.ensureVisible(ramLimit);
    await tester.tap(ramLimit);
    await tester.pumpAndSettle();
    await tester.tap(find.text('128 MiB'));
    await tester.pumpAndSettle();
    expect(settings.posterCacheLimit(PosterCacheSection.appChannels, disk: false), 128);
    expect(settings.posterCacheLimit(PosterCacheSection.watchNext, disk: false), 4);
    expect(settings.posterCacheLimit(PosterCacheSection.appChannels, disk: true), 32);

    await settings.setMemorySaverEnabled(true);
    await tester.pumpAndSettle();
    expect(find.text('1 MiB'), findsOneWidget);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(restored.posterCacheLimit(PosterCacheSection.appChannels, disk: false), 128);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(Focus.of(tester.element(sectionSettings)).hasPrimaryFocus, isTrue);
    final appearanceRow = find.text(l.categoryAppearance);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    expect(Focus.of(tester.element(appearanceRow)).hasPrimaryFocus, isTrue);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(tester.widget<AppChannelsAppearancePage>(find.byType(AppChannelsAppearancePage)).categoryId, group.id);
    expect(channel.requests, isEmpty);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(Focus.of(tester.element(appearanceRow)).hasPrimaryFocus, isTrue);
    channel.data = [feed(1)];
    await tester.tap(find.text(l.feedsAndOrder));
    await tester.pumpAndSettle();
    expect(find.text('Feed 1'), findsOneWidget);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    channel.data = [feed(2)];
    await tester.tap(find.text(l.feedsAndOrder));
    await tester.pumpAndSettle();
    expect(find.text('Feed 2'), findsOneWidget);
    expect(find.text('Feed 1'), findsNothing);
    expect(channel.requests, hasLength(2));
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('format choice persists and returns focus to its feed control', (tester) async {
    SharedPreferences.setMockInitialValues({'selected_app_channels': ['video.app:1']});
    final prefs = await SharedPreferences.getInstance();
    final settings = SettingsService(prefs);
    final channel = FeedChannel()..data = [feed(1)];
    final service = AppChannelsService(channel, settings);
    await tester.pumpWidget(MultiProvider(providers: [
      ChangeNotifierProvider<SettingsService>.value(value: settings),
      ChangeNotifierProvider.value(value: service),
    ], child: MaterialApp(
      locale: const Locale('en'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: const Scaffold(body: AppChannelEditorPage(channelKey: 'video.app:1')),
    )));
    await tester.pumpAndSettle();
    expect(find.text('Show feed'), findsOneWidget);
    expect(find.text('Show category'), findsNothing);
    final control = find.byKey(const ValueKey('format:video.app:1'));
    await tester.ensureVisible(control);
    await tester.tap(control);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Portrait'));
    await tester.pumpAndSettle();
    expect(settings.appChannelFormat('video.app:1'), FeedFormat.portrait);
    expect(SettingsService(prefs).appChannelFormat('video.app:1'), FeedFormat.portrait);
    expect(find.text('Portrait'), findsOneWidget);

    final appName = find.text('App name in feed title');
    final appNameDialog = find.byType(SettingsChoiceDialog<bool?>);
    expect(find.text('Use global settings'), findsOneWidget);
    Future<void> selectAppName(String label) async {
      await tester.ensureVisible(appName);
      await tester.tap(appName);
      await tester.pumpAndSettle();
      await tester.tap(
        find.descendant(of: appNameDialog, matching: find.text(label)),
      );
      await tester.pumpAndSettle();
      expect(appNameDialog, findsNothing);
      expect(Focus.of(tester.element(appName)).hasPrimaryFocus, isTrue);
    }

    await selectAppName('Hide');
    await prefs.reload();
    final restored = SettingsService(prefs);
    addTearDown(restored.dispose);
    expect(restored.appNameInFeedTitleOverride('video.app:1'), isFalse);
    expect(restored.appNameInFeedTitleOverride('video.app:2'), isNull);
    await selectAppName('Show');
    expect(restored.appNameInFeedTitleOverride('video.app:1'), isTrue);
    await selectAppName('Use global settings');
    expect(restored.appNameInFeedTitleOverride('video.app:1'), isNull);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
    service.dispose(); settings.dispose(); await channel.events.close();
  });
  testWidgets(
    'access error offers permission and ADB instead of an empty catalogue',
    (tester) async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      final settings = SettingsService(prefs);
      final channel = FeedChannel()
        ..data = [feed(1)]
        ..fail = true;
      final service = AppChannelsService(channel, settings);
      final appearance = AppearanceService(prefs);
      const platform = MethodChannel('me.efesser.flauncher/method');
      const adb = MethodChannel('cutelauncher/adb');
      final messenger =
          TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
      messenger.setMockMethodCallHandler(platform, (call) async {
        if (call.method == 'requestAppChannelsPermission') {
          channel.fail = false;
          return true;
        }
        if (call.method == 'checkAppChannelsPermission') return !channel.fail;
        return null;
      });
      messenger.setMockMethodCallHandler(adb, (_) async => null);
      await tester.pumpWidget(
        MultiProvider(
          providers: [
            ChangeNotifierProvider.value(value: settings),
            ChangeNotifierProvider.value(value: service),
            ChangeNotifierProvider.value(value: appearance),
          ],
          child: MaterialApp(
            locale: const Locale('ru'),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: const Scaffold(body: AppChannelsOrderPage()),
          ),
        ),
      );
      await tester.pumpAndSettle();
      final l = AppLocalizations.of(
        tester.element(find.byType(AppChannelsOrderPage)),
      )!;
      expect(find.text(l.appChannelsUnavailable), findsOneWidget);
      expect(find.text(l.appChannelsEmpty), findsNothing);
      expect(find.byType(AdbPermissionTile), findsOneWidget);
      expect(find.text(l.watchNextAccess), findsNothing);
      final permission = find.text(l.appChannelsAccess);
      await tester.ensureVisible(permission);
      await tester.tap(permission);
      await tester.pumpAndSettle();
      expect(find.byType(RoundedSwitchListTile), findsNothing);
      expect(find.text(l.appChannelsUnavailable), findsNothing);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
      service.dispose();
      appearance.dispose();
      settings.dispose();
      await channel.events.close();
      messenger.setMockMethodCallHandler(platform, null);
      messenger.setMockMethodCallHandler(adb, null);
    },
  );

  for (final (locale, count) in [('ru', 2), ('ar', 2), ('ru', 30), ('ar', 30)]) {
    testWidgets('feed list opens editor and restores focus after selection: $locale $count', (tester) async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      final settings = SettingsService(prefs);
      final channel = FeedChannel()
        ..data = [for (var id = 1; id <= count; id++) feed(id)];
      final service = AppChannelsService(channel, settings);
      addTearDown(() async { service.dispose(); settings.dispose(); await channel.events.close(); });
      await tester.pumpWidget(MultiProvider(providers: [
        ChangeNotifierProvider.value(value: settings), ChangeNotifierProvider.value(value: service),
      ], child: MaterialApp(
        locale: Locale(locale), localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: (context, child) => MediaQuery(data: MediaQuery.of(context).copyWith(textScaler: const TextScaler.linear(1.5)), child: Material(child: child!)),
        home: const Scaffold(body: AppChannelsOrderPage()),
      )));
      await tester.pumpAndSettle();
      final key = 'video.app:$count';
      final row = find.byKey(ValueKey(key));
      await tester.scrollUntilVisible(row, 240);
      await tester.pumpAndSettle();
      final node = tester.widget<FocusableSettingsTile>(row).focusNode!;
      node.requestFocus();
      await tester.pumpAndSettle();

      Future<void> toggleAndReturn({required bool visible}) async {
        await tester.sendKeyEvent(LogicalKeyboardKey.enter);
        await tester.pumpAndSettle();
        expect(find.byType(RoundedSwitchListTile), findsOneWidget);
        await tester.sendKeyEvent(LogicalKeyboardKey.enter);
        await tester.pumpAndSettle();
        expect(settings.selectedAppChannels, visible ? [key] : isEmpty);
        await tester.binding.handlePopRoute();
        await tester.pumpAndSettle();
        expect(find.byType(RoundedSwitchListTile), findsNothing);
        expect(node.hasPrimaryFocus, isTrue);
        expect(row.hitTestable(), findsOneWidget);
      }

      await toggleAndReturn(visible: true);
      await toggleAndReturn(visible: false);
      await toggleAndReturn(visible: true);
      channel.data = [feed(1)];
      await service.refresh();
      await tester.pumpAndSettle();
      expect(row, findsOneWidget);
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pumpAndSettle();
      await tester.tap(row);
      await tester.pumpAndSettle();
      expect(settings.selectedAppChannels, isEmpty);
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(row, findsNothing);
      final remaining = find.byKey(const ValueKey('video.app:1'));
      expect(
        tester.widget<FocusableSettingsTile>(remaining).focusNode!.hasPrimaryFocus,
        isTrue,
      );
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
    });
  }

  testWidgets('only selected unavailable feeds stay in the list', (tester) async {
    SharedPreferences.setMockInitialValues({
      'app_channels_order': ['video.app:1', '', 'video.app:3', 'missing.app:4'],
    });
    final settings = SettingsService(await SharedPreferences.getInstance());
    final channel = FeedChannel()
      ..data = [feed(1)..['hidden'] = true, feed(2), feed(3)..['hidden'] = true];
    final service = AppChannelsService(channel, settings);
    addTearDown(() async { service.dispose(); settings.dispose(); await channel.events.close(); });
    await tester.pumpWidget(MultiProvider(providers: [
      ChangeNotifierProvider.value(value: settings), ChangeNotifierProvider.value(value: service),
    ], child: MaterialApp(localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales, home: const Scaffold(body: AppChannelsOrderPage()))));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('video.app:1')), findsOneWidget);
    expect(find.byKey(const ValueKey('video.app:2')), findsOneWidget);
    expect(find.byKey(const ValueKey('video.app:3')), findsNothing);
    expect(find.byKey(const ValueKey('missing.app:4')), findsNothing);
    expect(find.textContaining('Unavailable feed'), findsOneWidget);
    expect(settings.selectedAppChannels, ['video.app:1']);
    channel.data = [feed(1), feed(2), feed(3)];
    await service.refresh();
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('video.app:3')), findsOneWidget);
    expect(find.textContaining('Unavailable feed'), findsNothing);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('feed pencil opens a prefilled editor and saves a local name', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final settings = SettingsService(prefs);
    final channel = FeedChannel()..data = [feed(1), feed(2)];
    final service = AppChannelsService(channel, settings);
    addTearDown(() async {
      service.dispose();
      settings.dispose();
      await channel.events.close();
    });
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider.value(value: settings),
          ChangeNotifierProvider.value(value: service),
        ],
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          builder: (_, child) => Material(child: child!),
          home: const Scaffold(body: AppChannelsOrderPage()),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    final field = find.byType(EditableText);
    expect(tester.widget<EditableText>(field).controller.text, 'Feed 1');
    expect(tester.widget<EditableText>(field).focusNode.hasPrimaryFocus, isTrue);
    await tester.enterText(field, '   ');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pumpAndSettle();
    expect(field, findsOneWidget);
    await tester.enterText(field, '  Weekend = films  ');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pumpAndSettle();
    expect(find.text('Weekend = films'), findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(tester.widget<EditableText>(field).controller.text, 'Weekend = films');
    await tester.enterText(field, 'Discarded');
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.text('Weekend = films'), findsOneWidget);
    expect(find.text('Feed 2'), findsOneWidget);
    await prefs.reload();
    final restored = SettingsService(prefs);
    addTearDown(restored.dispose);
    expect(restored.appChannelName('video.app:1'), 'Weekend = films');
    expect(restored.appChannelName('video.app:2'), isNull);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
  });

  for (final pointer in [false, true]) {
    testWidgets('editor keeps focus and rejects a duplicate pending save: pointer=$pointer', (tester) async {
      SharedPreferences.setMockInitialValues({});
      final settings = _DelayedSettingsService(await SharedPreferences.getInstance());
      final channel = FeedChannel()..data = [feed(1)];
      final service = AppChannelsService(channel, settings);
      addTearDown(() async { service.dispose(); settings.dispose(); await channel.events.close(); });
      await tester.pumpWidget(MultiProvider(providers: [
        ChangeNotifierProvider<SettingsService>.value(value: settings), ChangeNotifierProvider.value(value: service),
      ], child: MaterialApp(localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const Scaffold(body: AppChannelEditorPage(channelKey: 'video.app:1')))));
      await tester.pumpAndSettle();
      final row = find.byKey(const ValueKey('video.app:1'));
      final focus = FocusManager.instance.primaryFocus;
      if (pointer) { await tester.tap(row); } else { await tester.sendKeyEvent(LogicalKeyboardKey.enter); }
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      expect(settings.saveCalls, 1);
      expect(FocusManager.instance.primaryFocus, focus);
      settings.saveGate.complete();
      await tester.pumpAndSettle();
      expect(settings.selectedAppChannels, ['video.app:1']);
      expect(focus?.hasFocus, isTrue);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
    });
  }
}
class _DelayedSettingsService extends SettingsService {
  final saveGate = Completer<void>();
  int saveCalls = 0;
  _DelayedSettingsService(super.preferences);

  @override
  Future<void> setSelectedAppChannels(List<String> keys) async {
    saveCalls++;
    await saveGate.future;
    await super.setSelectedAppChannels(keys);
  }
}
