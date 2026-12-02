import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flauncher/category_appearance.dart';
import 'package:flauncher/l10n/app_localizations.dart';
import 'package:flauncher/models/category.dart';
import 'package:flauncher/providers/appearance_service.dart';
import 'package:flauncher/section_icons.dart';
import 'package:flauncher/settings_import.dart';
import 'package:flauncher/tile_appearance.dart';
import 'package:flauncher/widgets/settings/section_style_page.dart';
import 'package:flauncher/widgets/settings/focusable_settings_tile.dart';
import 'package:flauncher/widgets/settings/settings_choice_dialog.dart';
import 'package:flauncher/widgets/settings/settings_value_stepper.dart';
import 'package:flauncher/widgets/section_heading_icon.dart';

void main() {
  test('heading icons have distinct defaults and round-trip through appearance import', () async {
    expect({
      for (final key in Category.systemKeys)
        SectionIcon.forCategory(Category(name: 'Renamed', systemKey: key)),
      SectionIcon.continueWatching,
    }, SectionIcon.values.take(6).toSet());
    expect(SectionIcon.values.skip(6), hasLength(16));
    expect(SectionIcon.forCategory(Category(name: 'Music')), SectionIcon.music);
    expect(SectionIcon.forCategory(Category(name: 'My apps')), SectionIcon.folder);

    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final service = AppearanceService(prefs);
    addTearDown(service.dispose);
    const watchNext = ContinueWatchingSection.sectionId;
    await service.setCategoryTitleIcon(1, SectionIcon.photos);
    await service.setCategoryTitleIcon(watchNext, SectionIcon.weather);
    await service.setCategoryTile(1, 'sectionIcons', false);
    await service.resetCategoryLayout(1, grid: false);
    expect(service.category(1).titleIcon, SectionIcon.photos);
    expect(service.category(2).titleIcon, isNull);
    final firstChoice = prefs.getString(categoryAppearanceKey);
    await service.setCategoryTitleIcon(1, null);
    final result = compatibleSettings({
      categoryAppearanceKey: prefs.getString(categoryAppearanceKey),
    }, {categoryAppearanceKey: firstChoice});
    final decoded = CategoryAppearance.decode(result[categoryAppearanceKey]);
    expect(CategoryAppearance(decoded['1']).titleIcon, isNull);
    expect(CategoryAppearance(decoded['$watchNext']).titleIcon, SectionIcon.weather);
    expect(CategoryAppearance.validValues({'titleIcon': 'unknown'}), isEmpty);
    expect(CategoryAppearance.validValues({'titleIcon': 12}), isEmpty);
  });

  testWidgets('heading icon picker shows 22 glyphs and saves with the remote', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final service = AppearanceService(await SharedPreferences.getInstance());
    addTearDown(service.dispose);
    await tester.pumpWidget(ChangeNotifierProvider.value(
      value: service,
      child: MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const Scaffold(body: SectionStylePage(categoryId: 1)),
      ),
    ));
    final title = find.widgetWithText(FocusableSettingsTile, 'Section heading icon');
    await tester.scrollUntilVisible(title.hitTestable(), 160);
    await tester.pumpAndSettle();
    await tester.tap(title);
    await tester.pumpAndSettle();
    final dialog = find.byType(SettingsChoiceDialog<SectionIcon?>);
    expect(find.descendant(of: dialog, matching: find.byType(SectionHeadingIcon)), findsNWidgets(23));
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(service.category(1).titleIcon, SectionIcon.allApps);
    expect(dialog, findsNothing);
    expect(Focus.of(tester.element(find.text('Section heading icon'))).hasFocus, isTrue);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(service.category(1).titleIcon, isNull);

    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    for (final _ in SectionIcon.values) {
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pumpAndSettle();
    }
    expect(Focus.of(tester.element(find.text('Podcasts'))).hasFocus, isTrue);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(service.category(1).titleIcon, SectionIcon.podcasts);
    expect(dialog, findsNothing);

    await service.set('sectionTitles', false);
    await tester.pumpAndSettle();
    expect(tester.widget<FocusableSettingsTile>(title).enabled, isFalse);
  });

  test('section title size validates, inherits, persists and imports', () async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final service = AppearanceService(prefs);
    addTearDown(service.dispose);
    expect(service.appearance.sectionTitleSize, 24);
    for (final size in [12, 40]) {
      expect(TileAppearance.validValues({'sectionTitleSize': size}),
          {'sectionTitleSize': size});
    }
    for (final size in [11, 41, double.nan, double.infinity, '24', null]) {
      expect(TileAppearance.validValues({'sectionTitleSize': size}), isEmpty);
      expect(CategoryAppearance.validValues({'tiles': {'sectionTitleSize': size}})['tiles'], isEmpty);
    }
    await service.set('sectionTitleSize', 28);
    await service.setCategoryTile(1, 'sectionTitleSize', 36);
    expect(service.category(1).tiles, {'sectionTitleSize': 36});
    await service.set('sectionTitleSize', 30);
    expect(service.tilesFor(1).sectionTitleSize, 36);
    expect(service.tilesFor(2).sectionTitleSize, 30);
    final imported = compatibleSettings({
      tileAppearanceKey: prefs.getString(tileAppearanceKey),
      categoryAppearanceKey: prefs.getString(categoryAppearanceKey),
    }, {});
    expect(TileAppearance.decode(imported[tileAppearanceKey]).sectionTitleSize, 30);
    expect(CategoryAppearance.decode(imported[categoryAppearanceKey])['1']['tiles'],
        {'sectionTitleSize': 36});
    final restored = AppearanceService(prefs);
    expect(restored.tilesFor(1).sectionTitleSize, 36);
    restored.dispose();
    await service.setCategoryTile(1, 'sectionTitleSize', 30);
    expect(service.category(1).tiles.containsKey('sectionTitleSize'), isFalse);
    await service.set('sectionTitleSize', 32);
    expect(service.tilesFor(1).sectionTitleSize, 32);
    await service.setCategoryTile(1, 'sectionTitleSize', 40);
    await service.resetFields(['sectionTitleSize'], categoryId: 1);
    expect(service.tilesFor(1).sectionTitleSize, 32);
    await service.resetFields(['sectionTitleSize']);
    expect(service.tilesFor(1).sectionTitleSize, 24);
  });

  for (final categoryId in <int?>[null, 1]) {
    testWidgets('section title size changes with remote and disables when hidden: $categoryId', (tester) async {
      SharedPreferences.setMockInitialValues({});
      final service = AppearanceService(await SharedPreferences.getInstance());
      addTearDown(service.dispose);
      if (categoryId == null) {
        await service.set('sectionTitleSize', 15.5);
      } else {
        await service.setCategoryTile(categoryId, 'sectionTitleSize', 15.5);
      }
      await tester.pumpWidget(ChangeNotifierProvider.value(value: service,
        child: MaterialApp(locale: const Locale('ru'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(body: SizedBox(width: 380,
            child: SectionStylePage(categoryId: categoryId))))));
      await tester.pumpAndSettle();
      final title = find.text('Размер заголовка раздела');
      final gap = find.text('Отступ под заголовком');
      await tester.ensureVisible(gap);
      Focus.of(tester.element(gap)).requestFocus();
      await tester.pumpAndSettle();
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await tester.pumpAndSettle();
      TileAppearance style() => categoryId == null ? service.appearance : service.tilesFor(categoryId);
      expect(style().sectionTitleGap, 8);
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
      await tester.pumpAndSettle();
      expect(style().sectionTitleGap, 7);
      expect(TileAppearance.validValues({'sectionTitleGap': 9}), isEmpty);
      expect(TileAppearance.validValues({'sectionTitleGap': -1}), isEmpty);
      await tester.ensureVisible(title);
      Focus.of(tester.element(title)).requestFocus();
      await tester.pumpAndSettle();
      final titleRow = find.ancestor(
        of: title,
        matching: find.byType(SettingsValueStepper),
      );
      Finder headingValue(String value) =>
          find.descendant(of: titleRow, matching: find.text(value));
      expect(headingValue('15.5'), findsOneWidget);
      await tester.sendKeyDownEvent(LogicalKeyboardKey.arrowRight);
      await tester.pump();
      expect(headingValue('16'), findsOneWidget);
      expect(style().sectionTitleSize, 15.5);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.arrowRight);
      await tester.pumpAndSettle();
      expect(style().sectionTitleSize, 16);
      expect(headingValue('16'), findsOneWidget);
      if (categoryId != null) {
        expect(service.appearance.sectionTitleSize, 24);
        await service.setCategoryTile(categoryId, 'sectionTitles', false);
      } else {
        await service.set('sectionTitles', false);
      }
      await tester.pumpAndSettle();
      expect(tester.widget<SettingsValueStepper>(find.byWidgetPredicate(
        (w) => w is SettingsValueStepper && w.title == 'Размер заголовка раздела')).enabled, isFalse);
      expect(tester.widget<SettingsValueStepper>(find.byWidgetPredicate(
        (w) => w is SettingsValueStepper && w.title == 'Отступ под заголовком')).enabled, isFalse);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
    });
  }

  test('section background validates, imports and preserves independent overrides', () async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final service = AppearanceService(prefs);
    addTearDown(service.dispose);
    await service.set('sectionBackground', 0x80123456);
    await service.set('sectionOpacity', .5);
    await service.set('sectionRadius', 24);
    await service.setCategoryTile(1, 'sectionRadius', 64);
    expect(service.category(1).tiles, {'sectionRadius': 64});
    expect(service.tilesFor(1).sectionOpacity, .5);
    expect(service.tilesFor(2).sectionRadius, 24);
    final imported = compatibleSettings({
      tileAppearanceKey: prefs.getString(tileAppearanceKey),
      categoryAppearanceKey: prefs.getString(categoryAppearanceKey),
    }, {});
    final global = TileAppearance.decode(imported[tileAppearanceKey]);
    expect(global.sectionRadius, 24);
    expect(global.sectionDecoration().color!.a, closeTo(128 / 255 * .5, .001));
    expect(CategoryAppearance.decode(imported[categoryAppearanceKey])['1']['tiles'],
        {'sectionRadius': 64});
    for (final value in [-1, 65, double.nan, double.infinity, '24']) {
      expect(TileAppearance.validValues({'sectionRadius': value}), isEmpty);
    }
    for (final value in [-.1, 1.1, double.nan, double.infinity, '0.5']) {
      expect(TileAppearance.validValues({'sectionOpacity': value}), isEmpty);
    }
    await service.resetFields(['sectionOpacity', 'sectionRadius'], categoryId: 1);
    expect(service.tilesFor(1).sectionRadius, 24);
    expect(service.appearance.values['sectionBackground'], 0x80123456);
    expect(const TileAppearance().sectionOpacity, 1);
    expect(const TileAppearance().sectionRadius, 0);
    expect(const TileAppearance().sectionDecoration(fallbackColor: Color(0x80123456)).color,
        const Color(0x80123456));
    expect(const TileAppearance({'sectionBackground': 0, 'sectionOpacity': .5})
        .sectionDecoration().color!.a, 0);
  });

  test('category styles persist independently, import validates fields and reset clears them', () async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final service = AppearanceService(prefs);
    await service.setCategory(1, 'padding', 32);
    await service.setCategory(1, 'maxRows', 2);
    await service.setCategory(1, 'background', 0x807c4dff);
    await service.setCategory(2, 'padding', 8);
    await service.setCategory(2, 'maxRows', -1);
    final restored = AppearanceService(prefs);
    expect(restored.category(1).maxRows, 2);
    expect(restored.category(1).background!.toARGB32(), 0x807c4dff);
    expect(restored.category(2).padding, 8);
    expect(restored.category(2).maxRows, 0);
    final current = prefs.getString(categoryAppearanceKey)!;
    final imported = compatibleSettings({categoryAppearanceKey: jsonEncode({
      '1': {'padding': -1, 'maxRows': 0}, 'bad': {'padding': 10},
    })}, {categoryAppearanceKey: current});
    final values = CategoryAppearance.decode(imported[categoryAppearanceKey]);
    expect(values['1']['padding'], 32);
    expect(values['1']['maxRows'], 0);
    expect(values.containsKey('bad'), isFalse);
    expect(compatibleSettings({categoryAppearanceKey: 'invalid'}, {}), isEmpty);
    await service.reset();
    expect(service.category(1).padding, 0);
    expect(service.category(1).maxRows, 2);
    service.dispose(); restored.dispose();
  });
  testWidgets('category editor saves with remote and wraps long Russian labels', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final service = AppearanceService(await SharedPreferences.getInstance());
    await tester.pumpWidget(ChangeNotifierProvider.value(value: service,
      child: const MaterialApp(locale: Locale('ru'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: SizedBox(width: 380, child: SectionStylePage(categoryId: 1))))));
    await tester.pumpAndSettle();
    final l = AppLocalizations.of(tester.element(find.byType(SectionStylePage)))!;
    final padding = find.text(l.categoryPadding);
    await tester.ensureVisible(padding);
    Focus.of(tester.element(padding)).requestFocus();
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pumpAndSettle();
    expect(service.tilesFor(1).number('sectionPadding'), 4);
    final alignment = find.text('Выровнять заголовки по плиткам');
    await tester.ensureVisible(alignment);
    Focus.of(tester.element(alignment)).requestFocus();
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(service.tilesFor(1).sectionTitleAligned, isTrue);
    expect(service.tilesFor(2).sectionTitleAligned, isFalse);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
    service.dispose();
  });
}
