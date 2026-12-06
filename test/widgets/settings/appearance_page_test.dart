import 'package:flauncher/widgets/settings/settings_percentage_slider.dart';
import 'package:flauncher/providers/remote_panel_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flauncher/l10n/app_localizations.dart';
import 'package:flauncher/providers/appearance_service.dart';
import 'package:flauncher/providers/settings_service.dart';
import 'package:flauncher/widgets/settings/appearance_page.dart';
import 'package:flauncher/widgets/settings/reset_style_tile.dart';
import 'package:flauncher/widgets/settings/settings_value_stepper.dart';

void main() {
  testWidgets('label size keeps the same number format before and after saving', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final appearance = AppearanceService(prefs);
    final settings = SettingsService(prefs);
    addTearDown(appearance.dispose);
    addTearDown(settings.dispose);
    await appearance.set('labels', 'all');
    await appearance.set('labelSize', 12.0);
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider.value(value: appearance),
          ChangeNotifierProvider.value(value: settings),
        ],
        child: MaterialApp(
          locale: const Locale('ru'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const Scaffold(body: AppearancePage()),
        ),
      ),
    );
    await tester.pumpAndSettle();
    final title = find.text('Размер подписи');
    await tester.scrollUntilVisible(title, 200);
    await tester.ensureVisible(title);
    Focus.of(tester.element(title)).requestFocus();
    await tester.pumpAndSettle();
    final row = find.ancestor(
      of: title,
      matching: find.byType(SettingsValueStepper),
    );
    Finder shown(String value) =>
        find.descendant(of: row, matching: find.text(value));

    expect(shown('12'), findsOneWidget);
    await tester.sendKeyDownEvent(LogicalKeyboardKey.arrowRight);
    await tester.pump();
    expect(shown('14'), findsOneWidget);
    expect(appearance.appearance.labelSize, 12.0);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.arrowRight);
    await tester.pumpAndSettle();
    expect(shown('14'), findsOneWidget);
    expect(appearance.appearance.labelSize, 14.0);
  });

  for (final categoryId in [null, 1]) {
    testWidgets('separate image modes inherit and reset in narrow Russian settings (category: $categoryId)', (tester) async {
      SharedPreferences.setMockInitialValues({'settings_menu_on_right': true});
      final prefs = await SharedPreferences.getInstance();
      final appearance = AppearanceService(prefs);
      final settings = SettingsService(prefs);
      addTearDown(appearance.dispose);
      addTearDown(settings.dispose);
      await tester.pumpWidget(MultiProvider(providers: [
        ChangeNotifierProvider.value(value: appearance),
        ChangeNotifierProvider.value(value: settings),
      ], child: MaterialApp(locale: const Locale('ru'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(1.5)), child: child!),
        home: Scaffold(body: SizedBox(width: 350, child: AppearancePage(categoryId: categoryId))))));
      await tester.pumpAndSettle();
      final l = AppLocalizations.of(tester.element(find.byType(AppearancePage)))!;
      final toggle = find.text('Приложения с баннером');
      await tester.scrollUntilVisible(toggle, 160);
      await tester.ensureVisible(toggle);
      await tester.pumpAndSettle();
      // Explanations remain collapsed even with large text in a narrow panel.
      expect(find.text(l.tileImageModeHelp), findsNothing);
      expect(find.text(l.tileImageCover), findsOneWidget);
      await tester.tap(toggle.first);
      await tester.pumpAndSettle();
      await tester.tap(find.descendant(of: find.byType(AlertDialog), matching: find.text(l.tileImageContain)));
      await tester.pumpAndSettle();
      expect(categoryId == null ? appearance.appearance.bannerImageMode.name : appearance.tilesFor(categoryId).bannerImageMode.name, 'contain');
      if (categoryId != null) {
        expect(appearance.appearance.bannerImageMode.name, 'cover');
        expect(appearance.category(categoryId).tiles['bannerImageMode'], 'contain');
      }
      // Editing the icon mode leaves the banner mode independent.
      final iconChoice = find.text(l.tileIconImageMode);
      await tester.ensureVisible(iconChoice);
      await tester.tap(iconChoice);
      await tester.pumpAndSettle();
      expect(find.descendant(of: find.byType(AlertDialog), matching: find.text(l.tileImageIcon)), findsNothing);
      await tester.tap(find.descendant(of: find.byType(AlertDialog), matching: find.text(l.tileImageEdgeColor)));
      await tester.pumpAndSettle();
      final current = categoryId == null ? appearance.appearance : appearance.tilesFor(categoryId);
      expect(current.iconImageMode.name, 'edgeColor');
      expect(find.text(l.scrollContentLabels), findsNothing);
      expect(current.bannerImageMode.name, 'contain');
      // Reset includes both image fields, while preserving other scopes.
      await tester.scrollUntilVisible(find.byType(ResetStyleTile), 400);
      await tester.pumpAndSettle();
      await tester.widget<ResetStyleTile>(find.byType(ResetStyleTile)).onReset();
      await tester.pumpAndSettle();
      expect(categoryId == null ? appearance.appearance.bannerImageMode.name : appearance.tilesFor(categoryId).bannerImageMode.name, 'cover');
      if (categoryId != null) expect(appearance.category(categoryId).tiles.containsKey('bannerImageMode'), isFalse);
      expect((categoryId == null ? appearance.appearance : appearance.tilesFor(categoryId)).iconImageMode.name, 'contain');
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
    });
  }

  testWidgets('panel height uses the original minimum, persists and resets', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final appearance = AppearanceService(prefs);
    final settings = SettingsService(prefs);
    addTearDown(appearance.dispose);
    addTearDown(settings.dispose);
    await tester.pumpWidget(MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: appearance),
        ChangeNotifierProvider.value(value: settings),
      ],
      child: const MaterialApp(
        locale: Locale('ru'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: AppearancePage(section: 'panel')),
      ),
    ));
    await tester.pumpAndSettle();
    final title = find.text('Высота панели');
    await tester.scrollUntilVisible(title, 200);
    await tester.ensureVisible(title);
    Focus.of(tester.element(title)).requestFocus();
    await tester.pumpAndSettle();
    expect(appearance.appearance.panelHeight, kToolbarHeight);
    final textSize = appearance.appearance.panelTextSize;
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pumpAndSettle();
    final restored = AppearanceService(prefs);
    addTearDown(restored.dispose);
    expect(restored.appearance.panelHeight, 60);
    expect(restored.appearance.panelTextSize, textSize);

    final l = AppLocalizations.of(tester.element(find.byType(AppearancePage)))!;
    final reset = find.text(l.resetStyleSection);
    await tester.scrollUntilVisible(reset, 200);
    await tester.ensureVisible(reset);
    await tester.tap(reset);
    await tester.pumpAndSettle();
    await tester.tap(reset.last);
    await tester.pumpAndSettle();
    expect(appearance.appearance.panelHeight, kToolbarHeight);
  });

  testWidgets('remote appearance inherits, edits independently and resets', (tester) async {
    tester.view.physicalSize = const Size(1280, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final panel = RemotePanelService(prefs);
    final appearance = AppearanceService(prefs);
    final settings = SettingsService(prefs);
    await tester.pumpWidget(MultiProvider(providers: [
      ChangeNotifierProvider.value(value: panel),
      ChangeNotifierProvider.value(value: appearance),
      ChangeNotifierProvider.value(value: settings),
    ], child: MaterialApp(locale: const Locale('ru'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: const Scaffold(body: AppearancePage(section: 'panel', remotePanel: true)))));
    await tester.pumpAndSettle();
    final l = AppLocalizations.of(tester.element(find.byType(AppearancePage)))!;
    expect(find.text(l.panelBackground), findsNothing);
    await tester.tap(find.text(l.remotePanelInheritAppearance));
    await tester.pumpAndSettle();
    expect(panel.inheritAppearance, isFalse);
    expect(find.text(l.panelBackground), findsNWidgets(2));
    expect(find.text(l.autoHideTopPanel), findsNothing);
    expect(find.text(l.panelBlur), findsNothing);
    expect(find.text(l.panelHeight), findsNothing);
    final slider = tester.widget<SettingsPercentageSlider>(find.byKey(const Key('panel-transparency')));
    slider.onChanged(.25);
    await tester.pumpAndSettle();
    expect(panel.ownAppearance.number('panelOpacity'), .75);
    expect(appearance.appearance.number('panelOpacity'), isNull);
    await tester.tap(find.text(l.remotePanelInheritAppearance));
    await tester.pumpAndSettle();
    expect(find.text(l.panelBackground), findsNothing);
    await tester.tap(find.text(l.remotePanelInheritAppearance));
    await tester.pumpAndSettle();
    expect(panel.ownAppearance.number('panelOpacity'), .75);
    await tester.scrollUntilVisible(find.text(l.resetStyleSection), 200);
    await tester.pumpAndSettle();
    await tester.tap(find.text(l.resetStyleSection));
    await tester.pumpAndSettle();
    await tester.tap(find.text(l.resetStyleSection).last);
    await tester.pumpAndSettle();
    expect(panel.inheritAppearance, isTrue);
    expect(panel.ownAppearance.values, isEmpty);
    expect(find.text(l.panelBackground), findsNothing);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
    panel.dispose(); appearance.dispose(); settings.dispose();
  });
  testWidgets('scroll switches keep their own speed directly below them', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final appearance = AppearanceService(prefs);
    final settings = SettingsService(prefs);
    addTearDown(appearance.dispose);
    addTearDown(settings.dispose);
    await tester.pumpWidget(MultiProvider(providers: [
      ChangeNotifierProvider.value(value: appearance),
      ChangeNotifierProvider.value(value: settings),
    ], child: MaterialApp(locale: const Locale('ru'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const Scaffold(body: AppearancePage(section: 'focus')))));
    await tester.pumpAndSettle();
    final l = AppLocalizations.of(tester.element(find.byType(AppearancePage)))!;
    final labels = [l.smoothRowScroll, l.rowScrollSpeed, l.smoothSectionScroll, l.sectionScrollSpeed];
    await tester.scrollUntilVisible(find.text(l.rowScrollSpeed), 180);
    await tester.pumpAndSettle();
    final seen = tester.widgetList<Text>(find.byType(Text)).map((w) => w.data)
        .where(labels.contains).toList();
    expect(seen, labels);
    SettingsValueStepper stepper(String title) => tester.widget(
        find.byWidgetPredicate((w) => w is SettingsValueStepper && w.title == title));
    for (final title in [l.rowScrollSpeed, l.sectionScrollSpeed]) {
      expect(stepper(title).value, 1);
      expect(stepper(title).options.map(stepper(title).label), ['×0,5', '×1', '×1,5', '×2']);
    }
    await stepper(l.rowScrollSpeed).onChanged(.5);
    await stepper(l.sectionScrollSpeed).onChanged(2.0);
    final toggle = find.text(l.smoothRowScroll);
    await tester.ensureVisible(toggle);
    await tester.pumpAndSettle();
    await tester.tap(toggle);
    await tester.pumpAndSettle();
    expect(stepper(l.rowScrollSpeed).enabled, isFalse);
    expect(stepper(l.sectionScrollSpeed).enabled, isTrue);
    final restored = AppearanceService(prefs);
    addTearDown(restored.dispose);
    expect(restored.appearance.smoothRowScroll, isFalse);
    expect(restored.appearance.smoothSectionScroll, isTrue);
    expect(restored.appearance.rowScrollSpeed, .5);
    expect(restored.appearance.sectionScrollSpeed, 2);
  });

  testWidgets('reordering animation switch persists and applies to all sections', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final appearance = AppearanceService(prefs);
    final settings = SettingsService(prefs);
    await tester.pumpWidget(MultiProvider(providers: [
      ChangeNotifierProvider.value(value: appearance),
      ChangeNotifierProvider.value(value: settings),
    ], child: MaterialApp(locale: const Locale('en'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: const Scaffold(body: AppearancePage(section: 'focus')))));
    expect(appearance.appearance.animateReordering, isTrue);
    final toggle = find.text('Animate tile reordering');
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(toggle, 150);
    await tester.pumpAndSettle();
    await tester.ensureVisible(toggle);
    await tester.pumpAndSettle();
    expect(toggle.hitTestable(), findsOneWidget);
    await tester.tap(toggle.first);
    await tester.pumpAndSettle();
    expect(AppearanceService(prefs).appearance.animateReordering, isFalse);
    expect(appearance.tilesFor(1).animateReordering, isFalse);
    await appearance.setCategoryTile(1, 'animateReordering', true);
    expect(appearance.tilesFor(1).animateReordering, isFalse);
    expect(appearance.tilesFor(2).animateReordering, isFalse);
    await appearance.inheritField(1, 'animateReordering');
    expect(appearance.tilesFor(1).animateReordering, isFalse);
    await appearance.resetFields(['animateReordering']);
    expect(appearance.appearance.animateReordering, isTrue);
    await tester.pumpWidget(const SizedBox());
    await tester.pump();
    appearance.dispose(); settings.dispose();
  });
  testWidgets('remote changes numeric values without a dialog or preview within a TV side panel', (tester) async {
    tester.view.physicalSize = const Size(700, 1080);
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    SharedPreferences.setMockInitialValues({'show_app_names_below_icons': true});
    final prefs = await SharedPreferences.getInstance();
    final appearance = AppearanceService(prefs);
    final settings = SettingsService(prefs);
    await tester.pumpWidget(MultiProvider(providers: [
      ChangeNotifierProvider.value(value: appearance), ChangeNotifierProvider.value(value: settings),
    ], child: MaterialApp(locale: const Locale('ru'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: const Scaffold(body: AppearancePage()))));
    await tester.pumpAndSettle();
    expect(find.text('Пример приложения'), findsNothing);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pumpAndSettle();
    expect(appearance.appearance.tileSize, 136);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
    await tester.pumpAndSettle();
    expect(appearance.appearance.tileSize, 128);
    expect(find.byType(AlertDialog), findsNothing);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
    await tester.pumpAndSettle();
    expect(appearance.appearance.aspectRatio, 4 / 3);
    final labels = AppLocalizations.of(tester.element(find.byType(AppearancePage)))!;
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    expect(Focus.of(tester.element(find.text(labels.tileCornerRadius))).hasFocus, isTrue);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pumpAndSettle();
    expect(appearance.appearance.number('radius'), 0);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
    await tester.pumpAndSettle();
    expect(appearance.appearance.number('radius'), isNull);
    expect(find.byType(AlertDialog), findsNothing);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pumpAndSettle();
    expect(appearance.appearance.horizontalGap, 18);
    await appearance.set('horizontalGap', 48);
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pumpAndSettle();
    expect(appearance.appearance.horizontalGap, 48);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
    await tester.pumpAndSettle();
    expect(appearance.appearance.horizontalGap, 46);
    final toggle = find.text('Приложения с баннером');
    // Geometry and its help precede the dedicated image group.
    for (var keyPress = 0; keyPress < 8; keyPress++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pumpAndSettle();
      if (toggle.evaluate().isNotEmpty && Focus.of(tester.element(toggle.first)).hasFocus) break;
    }
    expect(Focus.of(tester.element(toggle.first)).hasFocus, isTrue);
    final focus = FocusManager.instance.primaryFocus;
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(find.byType(AlertDialog), findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(AppearanceService(prefs).appearance.bannerImageMode.name, 'edgeColor');
    expect(FocusManager.instance.primaryFocus, focus);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    final iconChoice = find.text('Приложения без баннера');
    expect(Focus.of(tester.element(iconChoice)).hasFocus, isTrue);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(find.descendant(of: find.byType(AlertDialog), matching: find.text(labels.tileImageIcon)), findsNothing);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(appearance.appearance.iconImageMode.name, 'cover');
    expect(appearance.appearance.bannerImageMode.name, 'edgeColor');
    // The global tile editor includes help and the installed icon pack picker.
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    expect(Focus.of(tester.element(find.text(labels.appIconPack))).hasFocus, isTrue);

    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
    appearance.dispose(); settings.dispose();
  });
}
