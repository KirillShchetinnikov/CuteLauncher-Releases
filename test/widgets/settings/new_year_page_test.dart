import 'dart:io';
import 'package:flauncher/l10n/app_localizations.dart';
import 'package:flauncher/providers/online_wallpaper_service.dart';
import 'package:flauncher/widgets/settings/focusable_settings_tile.dart';
import 'package:flauncher/widgets/settings/online_wallpaper_page.dart';
import 'package:flauncher/widgets/settings/reset_style_tile.dart';
import 'package:flauncher/widgets/settings/settings_choice_tile.dart';
import 'package:flauncher/widgets/settings/wallpaper_panel_page.dart';
import 'package:flauncher/providers/new_year_service.dart';
import 'package:flauncher/providers/settings_service.dart';
import 'package:flauncher/widgets/new_year_decorations.dart';
import 'package:flauncher/widgets/settings/new_year_page.dart';
import 'package:flauncher/widgets/settings/settings_choice_dialog.dart';
import 'package:flauncher/widgets/settings/settings_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  Future<void> openPage(WidgetTester tester, NewYearService holiday) async {
    final prefs = await SharedPreferences.getInstance();
    await tester.pumpWidget(MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => holiday),
        ChangeNotifierProvider(create: (_) => SettingsService(prefs)),
      ],
      child: const MaterialApp(
        locale: Locale('ru'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: NewYearPage()),
      ),
    ));
    await tester.pumpAndSettle();
  }

  testWidgets('reset is last, supports cancellation and keeps the preview active', (tester) async {
    SharedPreferences.setMockInitialValues({
      'background_source': 'gradient',
      'new_year_appearance_v1': '{"mode":"off","gifts":true}',
    });
    final prefs = await SharedPreferences.getInstance();
    final holiday = NewYearService(prefs, clock: () => DateTime(2026, 7), forceAlwaysOn: true);
    await openPage(tester, holiday);
    final mode = tester.widget<SettingsChoiceTile<HolidayMode>>(find.byType(SettingsChoiceTile<HolidayMode>));
    expect(mode.enabled, isFalse);
    expect(mode.value, HolidayMode.always);
    expect(holiday.active, isTrue);
    expect(prefs.getString('new_year_appearance_v1'), contains('"mode":"off"'));

    final reset = find.byType(ResetStyleTile);
    await tester.scrollUntilVisible(reset, 300, scrollable: find.byType(Scrollable).first);
    await tester.ensureVisible(reset);
    Future<void> openReset() async {
      await tester.tap(reset);
      await tester.pumpAndSettle();
    }
    await openReset();
    await tester.sendKeyEvent(LogicalKeyboardKey.enter); // Cancel has initial focus.
    await tester.pumpAndSettle();
    expect(holiday.enabled(HolidayPart.gifts), isTrue);
    await openReset();
    await tester.tap(find.text('Сбросить настройки этого раздела').last);
    await tester.pumpAndSettle();
    expect(holiday.enabled(HolidayPart.gifts), isFalse);
    expect(holiday.active, isTrue);
    expect(prefs.getString('background_source'), 'gradient');
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('only the seasonal button reveals the source and its settings', (tester) async {
    await tester.binding.setSurfaceSize(const Size(960, 1600));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    SharedPreferences.setMockInitialValues({'background_source': 'gradient'});
    final prefs = await SharedPreferences.getInstance();
    final settings = SettingsService(prefs);
    final decorations = NewYearService(prefs);
    final root = (await tester.runAsync(() => Directory.systemTemp.createTemp('cl-holiday-ui-')))!;
    final online = OnlineWallpaperService(prefs, directory: () async => root);
    final holiday = NewYearWallpaperService(prefs, settings, directory: () async => root,
        wallhavenLookup: (_, _) async => throw const SocketException('offline'));
    await tester.runAsync(() async {
      while (!online.initialized || !holiday.initialized) { await Future<void>.delayed(Duration.zero); }
    });
    final navigator = GlobalKey<NavigatorState>();
    await tester.pumpWidget(MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => settings, lazy: false),
        ChangeNotifierProvider(create: (_) => decorations, lazy: false),
        ChangeNotifierProvider(create: (_) => online, lazy: false),
        ChangeNotifierProvider(create: (_) => holiday, lazy: false),
      ],
      child: MaterialApp(navigatorKey: navigator, locale: const Locale('ru'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales, home: const Scaffold(body: NewYearPage())),
    ));
    addTearDown(() async {
      await tester.pumpWidget(const SizedBox());
      await tester.runAsync(() => root.delete(recursive: true));
    });
    await tester.pumpAndSettle();
    final l = AppLocalizations.of(tester.element(find.byType(NewYearPage)))!;
    final link = find.widgetWithText(FocusableSettingsTile, l.newYearWallpaperSettings);
    expect(tester.widget<FocusableSettingsTile>(link).enabled, isFalse);
    await decorations.setMode(HolidayMode.always);
    await tester.pumpAndSettle();
    expect(settings.backgroundSource, 'gradient');
    await tester.tap(find.text(l.enableNewYearWallpaper));
    await tester.pumpAndSettle();
    expect(settings.backgroundSource, newYearWallpaperSource);
    expect(tester.widget<FocusableSettingsTile>(link).enabled, isTrue);
    expect(find.text(l.enableNewYearWallpaper), findsNothing);
    final disable = find.text(l.disableNewYearWallpaper);
    expect(Focus.of(tester.element(disable)).hasFocus, isTrue);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(settings.backgroundSource, 'gradient');
    expect(tester.widget<FocusableSettingsTile>(link).enabled, isFalse);
    expect(Focus.of(tester.element(find.text(l.enableNewYearWallpaper))).hasFocus, isTrue);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(settings.backgroundSource, newYearWallpaperSource);
    await tester.tap(link);
    await tester.pumpAndSettle();
    expect(find.byType(OnlineWallpaperPage), findsOneWidget);
    expect(find.text(l.onlineWallpaperInterval), findsOneWidget);
    expect(find.text(l.onlineWallpaperSource), findsNothing);
    expect(find.text(l.wallpaperRefresh), findsOneWidget);
    expect(find.text(l.wallpaperFreeze), findsOneWidget);
    expect(find.text(l.wallpaperDownload), findsOneWidget);
    navigator.currentState!.pop();
    await tester.pumpAndSettle();
    navigator.currentState!.push(MaterialPageRoute<void>(builder: (_) => const Scaffold(body: WallpaperPanelPage())));
    await tester.pumpAndSettle();
    final picker = find.widgetWithText(SettingsChoiceTile<String>, l.backgroundSource);
    expect(tester.widget<SettingsChoiceTile<String>>(picker).options, contains(newYearWallpaperSource));
    await tester.tap(picker);
    await tester.pumpAndSettle();
    await tester.tap(find.text(l.gradient).last);
    await tester.pumpAndSettle();
    expect(settings.backgroundSource, 'gradient');
    expect(tester.widget<SettingsChoiceTile<String>>(picker).options, isNot(contains(newYearWallpaperSource)));
    navigator.currentState!.pop();
    await tester.pumpAndSettle();
    expect(tester.widget<FocusableSettingsTile>(link).enabled, isFalse);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('holiday controls are grouped on one page and dependent rows collapse', (tester) async {
    await tester.binding.setSurfaceSize(const Size(960, 2400));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    SharedPreferences.setMockInitialValues({});
    final holiday = NewYearService(await SharedPreferences.getInstance());
    await openPage(tester, holiday);
    final headings = tester.widgetList<SettingsSection>(find.byType(SettingsSection));
    expect(headings.map((s) => s.title), [
      'Новый год', 'Рабочий стол', 'Виджеты и гирлянда', 'Плитки и разделы', 'Панели настроек',
    ]);
    Finder inSection(String heading, String label) => find.descendant(
      of: find.widgetWithText(SettingsSection, heading),
      matching: find.text(label),
    );
    final groups = {
      'Рабочий стол': ['Анимация украшений', 'Включить новогодние обои',
        'Настройки новогодних обоев', 'Еловые ветки', 'Ёлочные игрушки',
        'Набор слева', 'Набор справа', 'Подарки на рабочем столе', 'Снег на обычных обоях'],
      'Виджеты и гирлянда': ['Украшение виджетов', 'Цвет виджетов', 'Гирлянда', 'Расположение гирлянды'],
      'Плитки и разделы': ['Украшение плиток', 'Плитки приложений', 'Ленты приложений', 'Ленты названий разделов', 'Цвет лент'],
    };
    for (final entry in groups.entries) {
      final positions = entry.value.map((label) => tester.getCenter(inSection(entry.key, label)).dy).toList();
      expect(positions, orderedEquals([...positions]..sort()));
    }
    for (final part in [HolidayPart.toys, HolidayPart.widgets, HolidayPart.garland, HolidayPart.tinsel]) {
      await holiday.toggle(part, false);
    }
    await tester.pumpAndSettle();
    for (final label in ['Набор слева', 'Набор справа', 'Цвет виджетов', 'Расположение гирлянды',
      'Плитки приложений', 'Ленты приложений']) {
      expect(find.text(label), findsNothing);
    }
    expect(inSection('Плитки и разделы', 'Ленты названий разделов'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('remote selects the ribbon color independently of the toolbar', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final holiday = NewYearService(prefs);
    await holiday.setWidgetColor(HolidayWidgetColor.blue);
    await openPage(tester, holiday);
    final tile = find.text('Цвет лент');
    await tester.scrollUntilVisible(tile, 250);
    await tester.pumpAndSettle();
    await tester.tap(tile);
    await tester.pumpAndSettle();
    final dialog = tester.widget<SettingsChoiceDialog<HolidayWidgetColor>>(
      find.byType(SettingsChoiceDialog<HolidayWidgetColor>),
    );
    expect(dialog.value, HolidayWidgetColor.green);
    expect(dialog.options, [HolidayWidgetColor.red, HolidayWidgetColor.green, HolidayWidgetColor.blue]);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(holiday.ribbonColor, HolidayWidgetColor.red);
    expect(holiday.widgetColor, HolidayWidgetColor.blue);
    await holiday.toggle(HolidayPart.ribbon, false);
    await tester.pumpAndSettle();
    expect(tile, findsNothing);
    final reopened = NewYearService(prefs);
    expect(reopened.ribbonColor, HolidayWidgetColor.red);
    reopened.dispose();
    await holiday.toggle(HolidayPart.ribbon, true);
    await tester.pumpAndSettle();
    expect(find.text('Красный'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('all three ribbon colors keep the border and title dimensions', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final holiday = NewYearService(await SharedPreferences.getInstance());
    await holiday.setMode(HolidayMode.always);
    await tester.pumpWidget(ChangeNotifierProvider(
      create: (_) => holiday,
      child: const MaterialApp(home: Center(child: HolidayRibbon(child: Text('Видео')))),
    ));
    final ribbon = find.byType(HolidayRibbon);
    final size = tester.getSize(ribbon);
    final shades = <Color>{};
    Border? border;
    for (final tone in HolidayWidgetColor.values) {
      await holiday.setRibbonColor(tone);
      await tester.pump();
      final box = tester.widget<DecoratedBox>(find.descendant(of: ribbon, matching: find.byType(DecoratedBox)));
      final decoration = box.decoration as BoxDecoration;
      final gradient = decoration.gradient! as LinearGradient;
      if (tone == HolidayWidgetColor.red) expect(gradient.colors.first, const Color(0xff9b4252));
      shades.add(gradient.colors.first);
      border ??= decoration.border as Border;
      expect(decoration.border, border);
      expect(tester.getSize(ribbon), size);
    }
    expect(shades, hasLength(3));
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('remote can choose the sixth set independently for each side', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final holiday = NewYearService(await SharedPreferences.getInstance());
    await openPage(tester, holiday);
    for (final right in [false, true]) {
      final tile = find.text(right ? 'Набор справа' : 'Набор слева');
      await tester.ensureVisible(tile);
      await tester.pumpAndSettle();
      await tester.tap(tile);
      await tester.pumpAndSettle();
      final dialog = find.byType(SettingsChoiceDialog<OrnamentSet>);
      expect(dialog, findsOneWidget);
      final toys = tester.widgetList<HolidayToy>(
        find.descendant(of: dialog, matching: find.byType(HolidayToy)),
      );
      for (final set in OrnamentSet.collections) {
        expect(toys.where((t) => t.set == set).map((t) => t.slot), [0, 1, 2, 3]);
      }
      // The current selection is Cycle, immediately below the sixth set.
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
      await tester.pumpAndSettle();
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pumpAndSettle();
      expect(dialog, findsNothing);
      expect(holiday.choice(right), OrnamentSet.sky);
      if (!right) expect(holiday.choice(true), OrnamentSet.cycle);
    }
    await tester.pumpWidget(const SizedBox());
  });
}
