import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flauncher/l10n/app_localizations.dart';
import 'package:flauncher/providers/appearance_service.dart';
import 'package:flauncher/providers/settings_service.dart';
import 'package:flauncher/providers/apps_service.dart';
import 'package:mockito/mockito.dart';
import '../../mocks.mocks.dart';
import 'package:flauncher/widgets/apps_grid.dart';
import 'package:flauncher/widgets/settings/interface_settings_page.dart';
import 'package:flauncher/widgets/settings/application_info_settings_page.dart';
import 'package:flauncher/widgets/settings/settings_panel_page.dart';
import 'package:flauncher/widgets/settings/general_settings_page.dart';
import 'package:flauncher/widgets/settings/settings_style_page.dart';
import 'package:flauncher/widgets/settings/category_appearance_page.dart';
import 'package:flauncher/widgets/settings/focusable_settings_tile.dart';
import 'package:flauncher/widgets/settings/section_style_page.dart';
import 'package:flauncher/widgets/settings/appearance_page.dart';
import 'package:flauncher/widgets/settings/home_style_setting.dart';
import 'package:flauncher/widgets/rounded_switch_list_tile.dart';
import 'package:flauncher/widgets/settings/wallpaper_panel_page.dart';
import 'package:flauncher/widgets/settings/color_palette_dialog.dart';
import 'package:flauncher/widgets/settings/reset_style_tile.dart';
import 'package:flauncher/widgets/settings/settings_value_stepper.dart';
import 'package:flauncher/widgets/settings/settings_slider_tile.dart';


void main() {
  test('fixed rows distribute every app evenly without empty rows', () {
    expect(balancedRowCounts(23, 3), [8, 8, 7]);
    expect(balancedRowCounts(2, 10), [1, 1]);
    expect(balancedRowCounts(0, 3), isEmpty);
    expect(balancedRowCounts(12, 3), [4, 4, 4]);
  });

  late AppearanceService appearance;
  late SettingsService settings;
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    appearance = AppearanceService(prefs);
    settings = SettingsService(prefs);
  });
  tearDown(() {
    appearance.dispose();
    settings.dispose();
  });
  Future<void> pump(WidgetTester tester, Widget page) async {
    tester.view.physicalSize = const Size(800, 1800);
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider.value(value: appearance),
          ChangeNotifierProvider.value(value: settings),
        ],
        child: MaterialApp(
          locale: const Locale('ru'),
          routes: {SettingsStylePage.routeName: (_) => const SettingsStylePage(), WallpaperPanelPage.routeName: (_) => const Scaffold(body: Text('wallpaper destination'))},
          builder: (_, child) => Material(child: child),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(body: page),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets(
    'top panel follows home in root menu; click sounds end home menu',
    (tester) async {
      await pump(tester, const SettingsPanelPage());
      expect(
        tester.getTopLeft(find.text('Виджеты и панели')).dy,
        greaterThan(tester.getTopLeft(find.text('Главный экран')).dy),
      );
      expect(
        tester.getTopLeft(find.text('Виджеты и панели')).dy,
        lessThan(tester.getTopLeft(find.text('Настройки лаунчера')).dy),
      );
      await pump(tester, const InterfaceSettingsPage());
      expect(find.text('Виджеты и панели'), findsNothing);
      final l = AppLocalizations.of(
        tester.element(find.byType(InterfaceSettingsPage)),
      )!;
      expect(find.text(l.settingsMenuPosition), findsNothing);
      expect(find.byType(FocusableSettingsTile), findsNWidgets(7));
      expect(find.text(l.sectionsAndOrder), findsOneWidget);
      await tester.tap(find.text(l.applicationInfoSettings));
      await tester.pumpAndSettle();
      expect(find.byType(ApplicationInfoSettingsPage), findsOneWidget);
      Navigator.of(tester.element(find.byType(ApplicationInfoSettingsPage))).pop();
      await tester.pumpAndSettle();
      expect(find.text(l.appChannelsTitle), findsNothing);
      await tester.tap(find.text(l.background));
      await tester.pumpAndSettle();
      expect(find.text('wallpaper destination'), findsOneWidget);
      Navigator.of(tester.element(find.text('wallpaper destination'))).pop();
      await tester.pumpAndSettle();
      expect(find.text(l.tilesAndLabels), findsOneWidget);
      expect(find.text(l.highlightAndAnimation), findsOneWidget);
      await tester.tap(find.text(l.homeSectionStyle));
      await tester.pumpAndSettle();
      expect(find.byType(SectionStylePage), findsOneWidget);
      expect(find.text(l.homeScrollMode), findsOneWidget);
      expect(find.text(l.homeSectionPosition), findsOneWidget);
      Navigator.of(tester.element(find.byType(SectionStylePage)) ).pop();
      await tester.pumpAndSettle();
      await tester.tap(find.text(l.homeParameters));
      await tester.pumpAndSettle();
      expect(find.byType(HomeParametersPage), findsOneWidget);
      expect(find.text(l.homeScrollMode), findsNothing);
      expect(tester.getTopLeft(find.text(l.appKeyClick)).dy,
          greaterThan(tester.getTopLeft(find.text(l.backButtonAction)).dy));
      expect(settings.homeKeyClickEnabled, isFalse);
      expect(settings.appKeyClickEnabled, isFalse);
      await tester.tap(find.text(l.appKeyClick));
      await tester.pumpAndSettle();
      expect(settings.homeKeyClickEnabled, isTrue);
      expect(settings.appKeyClickEnabled, isFalse);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
    },
  );

  testWidgets('choosing an installed icon pack persists its package', (tester) async {
    final apps = MockAppsService();
    when(apps.categories).thenReturn([]);
    when(apps.getApp('org.example.icons')).thenReturn(null);
    when(apps.getIconPacks()).thenAnswer((_) async => {'org.example.icons': 'Example Icons'});
    await pump(tester, ChangeNotifierProvider<AppsService>.value(
      value: apps, child: const AppearancePage()));
    final picker = find.text('Набор значков приложений');
    await tester.scrollUntilVisible(picker, 160);
    Focus.of(tester.element(picker)).requestFocus();
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Example Icons'));
    await tester.pumpAndSettle();
    expect(settings.appIconPack, 'org.example.icons');
    await settings.resetAppearanceSection('tiles');
    expect(settings.appIconPack, isNull);
  });

  testWidgets('settings side lives in appearance style and remains editable', (
    tester,
  ) async {
    await pump(tester, const GeneralSettingsPage());
    expect(find.text('Оформление'), findsNothing);
    expect(find.text('Стиль уведомлений'), findsOneWidget);
    expect(find.text('Сбросить оформление'), findsOneWidget);
    expect(find.text('Стиль настроек'), findsOneWidget);
    expect(find.text('Фон'), findsNothing);
    await tester.tap(find.text('Стиль настроек'));
    await tester.pumpAndSettle();
    expect(find.byType(SettingsStylePage), findsOneWidget);
    final l = AppLocalizations.of(
      tester.element(find.byType(SettingsStylePage)),
    )!;
    expect(find.text(l.appKeyClick), findsOneWidget);
    await tester.tap(find.text(l.appKeyClick));
    await tester.pumpAndSettle();
    expect(settings.appKeyClickEnabled, isTrue);
    expect(settings.homeKeyClickEnabled, isFalse);
    await tester.tap(find.text(l.settingsMenuPosition));
    await tester.pumpAndSettle();
    await tester.tap(find.text(l.settingsMenuRight));
    await tester.pumpAndSettle();
    expect(settings.settingsMenuOnRight, isTrue);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('local tile controls change only the selected category', (
    tester,
  ) async {
    await pump(tester, const CategoryAppearancePage(categoryId: 1));
    final l = AppLocalizations.of(
      tester.element(find.byType(CategoryAppearancePage)),
    )!;
    await tester.tap(find.text(l.tilesAndLabels));
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pumpAndSettle();
    expect(appearance.tilesFor(1).tileSize, 136);
    expect(appearance.tilesFor(2).tileSize, 128);
    expect(find.text(l.tileVerticalGap), findsOneWidget);
    await tester.scrollUntilVisible(find.text(l.homeLabelMode), 200,
        scrollable: find.byType(Scrollable).last);
    expect(find.text(l.homeLabelMode), findsOneWidget);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
  });
  testWidgets('section spacing slider reaches a denser nonnegative minimum', (tester) async {
    await appearance.set('sectionGap', 0);
    await pump(tester, const SectionStylePage());
    final l = AppLocalizations.of(tester.element(find.byType(SectionStylePage)))!;
    final title = find.text(l.homeSectionGap);
    final slider = find.ancestor(of: title, matching: find.byType(SettingsSliderTile));
    expect(tester.widget<SettingsSliderTile>(slider).value, 32);
    expect(tester.widget<SettingsSliderTile>(slider).options.first, 0);
    await tester.ensureVisible(slider);
    Focus.of(tester.element(title)).requestFocus();
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
    await tester.pumpAndSettle();
    expect(appearance.appearance.sectionSpacing, 28);
    expect(appearance.appearance.sectionGap, 0);
  });

  testWidgets('section background palette saves, cancels and clears locally', (tester) async {
    for (final id in <int?>[null, 1]) {
      await pump(tester, SectionStylePage(categoryId: id));
      final l = AppLocalizations.of(tester.element(find.byType(SectionStylePage)))!;
      expect(find.text(l.categoryPadding), id == null ? findsNothing : findsOneWidget);
      if (id == null) {
        await tester.scrollUntilVisible(find.text(l.homeSectionGap), -150);
        final position = tester.state<ScrollableState>(find.byType(Scrollable).first).position;
        final gapY = tester.getTopLeft(find.text(l.homeSectionGap)).dy + position.pixels;
        await tester.scrollUntilVisible(find.byType(ResetStyleTile), 150);
        expect(gapY, lessThan(tester.getTopLeft(find.byType(ResetStyleTile)).dy + position.pixels));
      }
      Future<void> open() async {
        final row = find.text(l.categoryBackground);
        await tester.scrollUntilVisible(row, id == null ? -150 : 150);
        await tester.ensureVisible(row);
        await tester.pumpAndSettle();
        await tester.tap(row);
        await tester.pumpAndSettle();
      }
      await open();
      expect(find.byType(ColorPaletteDialog), findsOneWidget);
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pumpAndSettle();
      final style = id == null ? appearance.appearance : appearance.tilesFor(id);
      expect(style.values['sectionBackground'], appearancePalette[1]);
      if (id != null) expect(appearance.tilesFor(2).values['sectionBackground'], 0);
      await open();
      Navigator.of(tester.element(find.byType(ColorPaletteDialog))).pop();
      await tester.pumpAndSettle();
      expect((id == null ? appearance.appearance : appearance.tilesFor(id)).values['sectionBackground'], appearancePalette[1]);
      await open();
      await tester.tap(find.text(l.categoryTransparent));
      await tester.pumpAndSettle();
      expect((id == null ? appearance.appearance : appearance.tilesFor(id)).values['sectionBackground'], 0);
      await tester.pumpWidget(const SizedBox());
    }
  });

  testWidgets('section background sliders save, inherit and preserve color', (tester) async {
    for (final id in <int?>[null, 1]) {
      await pump(tester, SectionStylePage(categoryId: id));
      final l = AppLocalizations.of(tester.element(find.byType(SectionStylePage)))!;
      Finder slider(String title) => find.byWidgetPredicate(
        (w) => w is SettingsSliderTile && w.title == title);
      await tester.scrollUntilVisible(slider(l.styleTransparency), 160);
      await tester.pumpAndSettle();
      expect(tester.widget<SettingsSliderTile>(slider(l.styleTransparency)).enabled, isFalse);
      expect(tester.widget<SettingsSliderTile>(slider(l.tileCornerRadius)).enabled, isFalse);
      if (id == null) {
        await appearance.set('sectionBackground', 0xff123456);
      } else {
        await appearance.setCategoryTile(id, 'sectionBackground', 0xff123456);
      }
      await tester.pumpAndSettle();
      for (final title in [l.styleTransparency, l.tileCornerRadius]) {
        final control = slider(title);
        expect(tester.widget<SettingsSliderTile>(control).enabled, isTrue);
        await tester.ensureVisible(control);
        Focus.of(tester.element(find.descendant(of: control, matching: find.byType(Text)).first)).requestFocus();
        await tester.pumpAndSettle();
        await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
        await tester.pumpAndSettle();
        final focus = FocusManager.instance.primaryFocus;
        await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
        await tester.pumpAndSettle();
        expect(FocusManager.instance.primaryFocus, isNot(same(focus)));
      }
      final style = id == null ? appearance.appearance : appearance.tilesFor(id);
      expect(style.sectionOpacity, .99);
      expect(style.sectionRadius, 1);
      expect(style.values['sectionBackground'], 0xff123456);
      if (id != null) {
        expect(appearance.tilesFor(2).sectionOpacity, 1);
        expect(appearance.tilesFor(2).sectionRadius, 0);
      }
      await appearance.resetFields(['sectionBackground'], categoryId: id);
      await tester.pumpAndSettle();
      expect(tester.widget<SettingsSliderTile>(slider(l.styleTransparency)).enabled, isFalse);
      expect((id == null ? appearance.appearance : appearance.tilesFor(id)).sectionOpacity, .99);
      await appearance.resetFields(['sectionOpacity', 'sectionRadius'], categoryId: id);
      expect((id == null ? appearance.appearance : appearance.tilesFor(id)).sectionOpacity, 1);
      expect((id == null ? appearance.appearance : appearance.tilesFor(id)).sectionRadius, 0);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
    }
  });

  testWidgets('tile and inactive section transparency increases to 100%', (tester) async {
    await appearance.set('opacity', .25);
    await appearance.set('inactiveOpacity', .1);

    Future<void> makeTransparent(String title, String previousValue) async {
      final row = find.widgetWithText(FocusableSettingsTile, title);
      await tester.scrollUntilVisible(row, 300);
      expect(find.descendant(of: row, matching: find.text(previousValue)), findsOneWidget);
      Focus.of(tester.element(find.text(title))).requestFocus();
      await tester.pumpAndSettle();
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await tester.pumpAndSettle();
      expect(find.descendant(of: row, matching: find.text('100%')), findsOneWidget);
    }

    await pump(tester, const AppearancePage());
    await makeTransparent('Прозрачность фона', '75%');
    expect(appearance.appearance.opacity, 0);

    await tester.pumpWidget(const SizedBox());
    await pump(tester, const SectionStylePage());
    await makeTransparent('Прозрачность неактивных разделов', '90%');
    expect(appearance.appearance.number('inactiveOpacity'), 0);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('inactive feed transparency is global, persists and resets', (
    tester,
  ) async {
    const title = 'Применять прозрачность и к неактивным лентам';
    final toggle = find.widgetWithText(RoundedSwitchListTile, title);
    await pump(tester, const SectionStylePage());
    await tester.scrollUntilVisible(toggle, 160);
    await tester.pumpAndSettle();
    expect(tester.widget<RoundedSwitchListTile>(toggle).value, isFalse);
    await tester.tap(find.text(title));
    await tester.pumpAndSettle();
    final reloaded = AppearanceService(await SharedPreferences.getInstance());
    addTearDown(reloaded.dispose);
    expect(reloaded.appearance.sectionFadeInactiveFeeds, isTrue);

    await tester.widget<ResetStyleTile>(find.byType(ResetStyleTile)).onReset();
    await tester.pumpAndSettle();
    expect(tester.widget<RoundedSwitchListTile>(toggle).value, isFalse);
    expect(reloaded.appearance.sectionFadeInactiveFeeds, isFalse);
    await tester.pumpWidget(const SizedBox());
    await pump(tester, const SectionStylePage(categoryId: 1));
    expect(toggle, findsNothing);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('section controls share one layout and appearance reset', (tester) async {
    await appearance.set('sectionTitles', true);
    await appearance.set('sectionBackground', 0xff112233);
    await appearance.setCategoryTile(1, 'sectionTitles', false);
    await appearance.setCategoryTile(1, 'sectionIcons', true);
    await appearance.setCategoryTile(1, 'sectionPadding', 16);
    await appearance.setCategoryTile(1, 'sectionBackground', 0xffabcdef);
    await appearance.setCategoryTile(1, 'size', 144);
    await appearance.setCategoryTile(2, 'size', 160);
    await appearance.setCategory(1, 'columns', 4);
    await pump(tester, const CategoryAppearancePage(categoryId: 1));
    final l = AppLocalizations.of(tester.element(find.byType(CategoryAppearancePage)))!;
    final list = tester.widget<ListView>(find.byType(ListView));
    final children = (list.childrenDelegate as SliverChildListDelegate).children;
    expect(children.whereType<ResetStyleTile>(), hasLength(1));
    expect((children.last as ResetStyleTile).title, l.homeResetLayout);
    expect(find.text(l.homeSectionStyle), findsNothing);
    expect(find.text(l.homeResetSection), findsNothing);
    await tester.scrollUntilVisible(find.text(l.homeSectionIcons), 100);
    expect(tester.widget<RoundedSwitchListTile>(find.widgetWithText(RoundedSwitchListTile, l.homeSectionIcons)).enabled, isFalse);
    await tester.scrollUntilVisible(find.text(l.homeResetLayout), 100);
    await tester.tap(find.text(l.homeResetLayout));
    await tester.pumpAndSettle();
    await tester.tap(find.text(MaterialLocalizations.of(tester.element(find.byType(CategoryAppearancePage))).cancelButtonLabel));
    await tester.pumpAndSettle();
    expect(appearance.tilesFor(1).tileSize, 144);
    expect(appearance.category(1).columns, 4);
    await tester.tap(find.text(l.homeResetLayout));
    await tester.pumpAndSettle();
    await tester.tap(find.text(l.homeResetLayout).last);
    await tester.pumpAndSettle();
    expect(appearance.category(1).layout, 'row');
    expect(appearance.category(1).columns, 0);
    expect(appearance.tilesFor(1).sectionTitles, isTrue);
    expect(appearance.tilesFor(1).values['sectionBackground'], 0xff112233);
    expect(appearance.tilesFor(1).number('sectionPadding'), isNull);
    expect(appearance.tilesFor(1).tileSize, 128);
    expect(appearance.tilesFor(2).tileSize, 160);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('tile source updates immediately without losing remote focus', (tester) async {
    await appearance.set('size', 144);
    await appearance.setCategoryTile(1, 'sectionPadding', 16);
    await appearance.setCategory(1, 'columns', 0);
    await pump(tester, const AppearancePage(categoryId: 1));
    final l = AppLocalizations.of(tester.element(find.byType(AppearancePage)))!;
    final size = find.byWidgetPredicate((w) => w is HomeStyleSetting && w.field == 'size');
    Finder marker() => find.descendant(of: size, matching: find.byIcon(Icons.link));
    expect(marker(), findsOneWidget);
    expect(find.text(l.homeInherited), findsOneWidget);
    expect(find.text(l.homeOwnReset), findsNothing); // The shared button is below the viewport.
    final focus = FocusManager.instance.primaryFocus;
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
    await tester.pumpAndSettle();
    expect(appearance.tilesFor(1).tileSize, 136);
    expect(marker(), findsNothing);
    expect(FocusManager.instance.primaryFocus, same(focus));
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pumpAndSettle();
    expect(marker(), findsOneWidget);
    expect(FocusManager.instance.primaryFocus, same(focus));
    await appearance.set('size', 192);
    await tester.pumpAndSettle();
    expect(tester.widget<SettingsValueStepper>(find.descendant(of: size, matching: find.byType(SettingsValueStepper))).value, 192);
    await appearance.setCategoryTile(1, 'size', 160);
    await appearance.setCategoryTile(1, 'labels', 'all');
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(find.text(l.homeOwnReset), 200);
      await tester.ensureVisible(find.text(l.homeOwnReset));
      await tester.pumpAndSettle();
    expect(find.byType(ResetStyleTile), findsOneWidget);
    expect(find.text(l.resetStyleSection), findsNothing);
    await tester.tap(find.text(l.homeOwnReset));
    await tester.pumpAndSettle();
    await tester.tap(find.text(l.homeOwnReset).last);
    await tester.pumpAndSettle();
    expect(appearance.tilesFor(1).tileSize, 192);
    expect(appearance.tilesFor(1).labels, 'none');
    expect(appearance.tilesFor(1).number('sectionPadding'), 16);
    expect(appearance.category(1).columns, 0);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('tape offers row count while layout has only tape and grid', (tester) async {
    await pump(tester, const CategoryAppearancePage(categoryId: 1));
    final l = AppLocalizations.of(tester.element(find.byType(CategoryAppearancePage)))!;
    final rowCount = find.widgetWithText(SettingsValueStepper, l.tileRowCount);
    expect(tester.widget<SettingsValueStepper>(rowCount).value, 1);
    await tester.tap(find.text(l.layout));
    await tester.pumpAndSettle();
    expect(find.text(l.homeLayoutRows), findsNothing);
    expect(find.text(l.homeLayoutRow), findsWidgets);
    expect(find.text(l.homeLayoutGrid), findsOneWidget);
    Navigator.of(tester.element(find.text(l.homeLayoutGrid))).pop();
    await tester.pumpAndSettle();
    Focus.of(tester.element(find.text(l.tileRowCount))).requestFocus();
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pumpAndSettle();
    expect(appearance.category(1).rows, 2);
    expect(appearance.category(1).layout, 'rows');
    expect(tester.widget<SettingsValueStepper>(rowCount).value, 2);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
    await tester.pumpAndSettle();
    expect(appearance.category(1).layout, 'row');
    expect(tester.widget<SettingsValueStepper>(rowCount).value, 1);
    await appearance.setCategory(1, 'layout', 'rows');
    await appearance.setCategory(1, 'rows', 3);
    await tester.pumpAndSettle();
    expect(find.text(l.homeLayoutRow), findsOneWidget);
    expect(tester.widget<SettingsValueStepper>(rowCount).value, 3);
    await appearance.setCategory(1, 'layout', 'grid');
    await tester.pumpAndSettle();
    expect(find.text(l.tileRowCount), findsNothing);
    expect(find.text(l.categoryMaxRows), findsOneWidget);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('card count uses arrows from Auto to 12 without a dialog', (tester) async {
    await pump(tester, const CategoryAppearancePage(categoryId: 1));
    final l = AppLocalizations.of(tester.element(find.byType(CategoryAppearancePage)))!;
    final stepper = find.widgetWithText(SettingsValueStepper, l.homeCardCount);
    expect(tester.widget<SettingsValueStepper>(stepper).useSlider, isFalse);
    expect(find.descendant(of: stepper, matching: find.byIcon(Icons.chevron_left)), findsOneWidget);
    expect(find.descendant(of: stepper, matching: find.byIcon(Icons.chevron_right)), findsOneWidget);
    Focus.of(tester.element(find.text(l.homeCardCount))).requestFocus();
    await tester.pumpAndSettle();
    for (var i = 1; i <= 12; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await tester.pumpAndSettle();
      expect(appearance.category(1).columns, i);
      expect(find.byType(AlertDialog), findsNothing);
    }
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pumpAndSettle();
    expect(appearance.category(1).columns, 12);
    for (var i = 0; i < 13; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
      await tester.pumpAndSettle();
    }
    expect(appearance.category(1).columns, 0);
    expect(tester.widget<SettingsValueStepper>(stepper).label(0), startsWith(l.homeAuto));
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
  });

}
