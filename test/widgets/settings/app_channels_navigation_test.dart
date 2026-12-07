import 'package:flauncher/l10n/app_localizations.dart';
import 'package:flauncher/models/category.dart';
import 'package:flauncher/providers/appearance_service.dart';
import 'package:flauncher/providers/apps_service.dart';
import 'package:flauncher/providers/launcher_state.dart';
import 'package:flauncher/providers/settings_service.dart';
import 'package:flauncher/providers/watch_next_service.dart';
import 'package:flauncher/widgets/settings/app_channels_appearance_page.dart';
import 'package:flauncher/widgets/rounded_switch_list_tile.dart';
import 'package:flauncher/widgets/settings/continue_watching_apps_page.dart';
import 'package:flauncher/widgets/settings/continue_watching_settings_page.dart';
import 'package:flauncher/widgets/settings/launcher_section_panel_page.dart';
import 'package:flauncher/widgets/settings/launcher_sections_panel_page.dart';
import 'package:flauncher/widgets/settings/settings_panel.dart';
import 'package:flauncher/widgets/settings/settings_page_layout.dart';
import 'package:flauncher/widgets/settings/settings_section.dart';
import 'package:flauncher/widgets/settings/settings_slider_tile.dart';
import 'package:flauncher/widgets/settings/settings_read_only_value.dart';
import 'package:flauncher/widgets/settings/settings_choice_tile.dart';
import 'package:flauncher/widgets/settings/settings_text_tile.dart';
import 'package:flauncher/widgets/settings/watch_next_limits_page.dart';
import 'package:flauncher/widgets/side_panel_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../mocks.dart';
import '../../mocks.mocks.dart';
import '../../support/app_channels.dart';

void main() {
  for (final visible in [false, true]) {
    testWidgets(
      'section editor uses Home preview only when visible ($visible)',
      (tester) async {
        SharedPreferences.setMockInitialValues({});
        final prefs = await SharedPreferences.getInstance();
        final settings = SettingsService(prefs);
        final appearance = AppearanceService(prefs);
        final launcher = LauncherState();
        final group = appChannelsGroup(visible: visible);
        final apps = _SectionVisibilityApps([fakeCategory(), group]);
        final watch = MockWatchNextService();
        when(watch.hasPermission).thenReturn(true);
        await settings.setShowContinueWatching(visible);
        await settings.setContinueWatchingOrder(1);
        addTearDown(settings.dispose);
        addTearDown(appearance.dispose);
        addTearDown(launcher.dispose);
        addTearDown(apps.dispose);

        await tester.pumpWidget(
          MultiProvider(
            providers: [
              ChangeNotifierProvider.value(value: settings),
              ChangeNotifierProvider.value(value: appearance),
              ChangeNotifierProvider.value(value: launcher),
              ChangeNotifierProvider<AppsService>.value(value: apps),
              ChangeNotifierProvider<WatchNextService>.value(value: watch),
            ],
            child: const MaterialApp(
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              home: SettingsPanel(
                initialRoute: LauncherSectionsPanelPage.routeName,
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();
        final l = AppLocalizations.of(
          tester.element(find.byType(LauncherSectionsPanelPage)),
        )!;
        final navigator = tester.state<NavigatorState>(
          find.byType(Navigator).last,
        );
        bool? panelOnRight() => tester
            .widget<SidePanelDialog>(find.byType(SidePanelDialog))
            .isRightSide;

        for (final (name, id) in [
          (l.appChannelsTitle, group.id),
          (l.continueWatching, ContinueWatchingSection.sectionId),
        ]) {
          final row = find.text(name);
          await tester.ensureVisible(row);
          Focus.of(tester.element(row)).requestFocus();
          await tester.pumpAndSettle();
          await tester.sendKeyEvent(LogicalKeyboardKey.enter);
          await tester.pumpAndSettle();
          expect(panelOnRight(), visible);
          expect(launcher.sectionPreviewId, visible ? id : null);

          final appearanceRow = find.text(l.categoryAppearance);
          await tester.scrollUntilVisible(appearanceRow, 100);
          await tester.ensureVisible(appearanceRow);
          await tester.pumpAndSettle();
          await tester.tap(appearanceRow);
          await tester.pumpAndSettle();
          expect(find.byType(AppChannelsAppearancePage), findsOneWidget);
          final appearanceList = tester.widget<ListView>(find.descendant(
            of: find.byType(AppChannelsAppearancePage),
            matching: find.byType(ListView),
          ).first);
          final blocks = (appearanceList.childrenDelegate as SliverChildListDelegate).children;
          expect(blocks.whereType<SettingsSection>().map((block) => block.title), [
            l.settingsGroupCards, l.labelsGroup, l.groupAllFeedScrolling, l.settingsGroupLayout,
            l.settingsGroupHeadings, l.surfaceGroup, '',
          ]);
          expect(blocks, everyElement(isA<SettingsSection>()));
          expect(panelOnRight(), visible);
          expect(launcher.sectionPreviewId, visible ? id : null);

          final scrollLabels = find.widgetWithText(
            RoundedSwitchListTile,
            l.scrollContentLabels,
          );
          await tester.scrollUntilVisible(scrollLabels, 100);
          await tester.ensureVisible(scrollLabels);
          Focus.of(tester.element(find.text(l.scrollContentLabels)))
              .requestFocus();
          await tester.pumpAndSettle();
          final enableScrolling = id == group.id;
          expect(
            tester.widget<RoundedSwitchListTile>(scrollLabels).value,
            !enableScrolling,
          );
          final scrollMode = find.widgetWithText(
            SettingsChoiceTile<bool>,
            l.contentLabelScrollMode,
          );
          if (!enableScrolling) {
            await tester.scrollUntilVisible(scrollMode, 100);
            expect(
              tester.widget<SettingsChoiceTile<bool>>(scrollMode).value,
              isFalse,
            );
            await tester.ensureVisible(scrollLabels);
            Focus.of(tester.element(find.text(l.scrollContentLabels)))
                .requestFocus();
            await tester.pumpAndSettle();
          }
          await tester.sendKeyEvent(LogicalKeyboardKey.enter);
          await tester.pumpAndSettle();
          if (enableScrolling) {
            await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
            await tester.pumpAndSettle();
            expect(
              tester.widget<SettingsChoiceTile<bool>>(scrollMode).value,
              isTrue,
            );
            expect(
              Focus.of(tester.element(find.text(l.contentLabelScrollMode)))
                  .hasFocus,
              isTrue,
            );
            await tester.sendKeyEvent(LogicalKeyboardKey.enter);
            await tester.pumpAndSettle();
            await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
            await tester.pumpAndSettle();
            await tester.sendKeyEvent(LogicalKeyboardKey.enter);
            await tester.pumpAndSettle();
            expect(
              tester.widget<SettingsChoiceTile<bool>>(scrollMode).value,
              isFalse,
            );
          } else {
            expect(scrollMode, findsNothing);
          }
          final reloaded = AppearanceService(prefs);
          addTearDown(reloaded.dispose);
          expect(
            reloaded.tilesFor(group.id).scrollContentLabels,
            enableScrolling,
          );
          expect(reloaded.tilesFor(group.id).loopContentLabels, isFalse);
          expect(
            reloaded.tilesFor(ContinueWatchingSection.sectionId).loopContentLabels,
            isFalse,
          );
          expect(
            reloaded
                .tilesFor(ContinueWatchingSection.sectionId)
                .scrollContentLabels,
            enableScrolling,
          );

          await navigator.maybePop();
          await tester.pumpAndSettle();
          final toggle = find.widgetWithText(
            RoundedSwitchListTile,
            l.categoryVisible,
          );
          final isWatchNext = id == ContinueWatchingSection.sectionId;
          if (isWatchNext) await tester.scrollUntilVisible(toggle, -100);
          await tester.ensureVisible(toggle);
          Focus.of(tester.element(find.text(l.categoryVisible))).requestFocus();
          await tester.pumpAndSettle();
          final focus = FocusManager.instance.primaryFocus;
          expect(tester.widget<RoundedSwitchListTile>(toggle).value, visible);
          for (final show in [!visible, visible, if (isWatchNext) !visible]) {
            await tester.sendKeyEvent(LogicalKeyboardKey.enter);
            await tester.pumpAndSettle();
            expect(tester.widget<RoundedSwitchListTile>(toggle).value, show);
            expect(panelOnRight(), show);
            expect(launcher.sectionPreviewId, show ? id : null);
            expect(FocusManager.instance.primaryFocus, same(focus));
          }
          await navigator.maybePop();
          await tester.pumpAndSettle();
          expect(panelOnRight(), isFalse);
          expect(launcher.sectionPreviewId, isNull);
          expect(Focus.of(tester.element(row)).hasFocus, isTrue);
          if (isWatchNext) {
            final hiddenHeading = find.text(l.hiddenCategories);
            expect(
              tester.getTopLeft(row).dy > tester.getTopLeft(hiddenHeading).dy,
              visible,
            );
            final reloadedSettings = SettingsService(prefs);
            addTearDown(reloadedSettings.dispose);
            expect(reloadedSettings.showContinueWatching, !visible);
            expect(reloadedSettings.continueWatchingOrder, 1);
          }
        }
        await tester.pumpWidget(const SizedBox());
      },
    );
  }

  testWidgets('Watch Next editor opens its own submenus and saves card settings', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final settings = SettingsService(prefs);
    addTearDown(settings.dispose);
    await settings.hideWatchNextProgram(7);
    final apps = MockAppsService();
    when(apps.applications).thenReturn([]);
    final watch = MockWatchNextService();
    when(watch.hasPermission).thenReturn(true);
    when(watch.programs).thenReturn([]);
    when(watch.refresh()).thenAnswer((_) async {});
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider.value(value: settings),
          ChangeNotifierProvider<AppsService>.value(value: apps),
          ChangeNotifierProvider<WatchNextService>.value(value: watch),
        ],
        child: const MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: SettingsPanel(
            initialRoute: ContinueWatchingSettingsPage.routeName,
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    final l = AppLocalizations.of(
      tester.element(find.byType(ContinueWatchingSettingsPage)),
    )!;
    expect(find.text(l.continueWatching), findsOneWidget);
    expect(find.byType(SettingsReadOnlyValue), findsNothing);
    expect(find.text(l.categoryAppearance), findsOneWidget);
    expect(find.text(l.feedsAndOrder), findsNothing);
    expect(find.text(l.maximumItems), findsNothing);
    expect(find.text(l.watchNextAccess), findsOneWidget);

    final navigator = tester.state<NavigatorState>(find.byType(Navigator).last);
    expect(
      Focus.of(tester.element(find.text(l.categoryVisible))).hasPrimaryFocus,
      isTrue,
    );
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    for (final (label, page) in [
      (l.appsWithContinueWatching, ContinueWatchingAppsPage),
      (l.watchNextAppLimits, WatchNextLimitsPage),
      (l.appChannelsSectionSettings, ContinueWatchingSectionSettingsPage),
    ]) {
      final opener = find.text(label);
      final focus = Focus.of(tester.element(opener));
      expect(focus.hasPrimaryFocus, isTrue);
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pumpAndSettle();
      expect(find.byType(page), findsOneWidget);
      if (page == ContinueWatchingSectionSettingsPage) {
        expect(find.text(l.memorySettings), findsOneWidget);
        await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
        await tester.pumpAndSettle();
        for (final label in [
          l.playbackProgressBar,
          l.episodeVideoDetails,
          l.restoreHiddenPrograms,
        ]) {
          final control = find.text(label);
          await tester.ensureVisible(control);
          await tester.pumpAndSettle();
          await tester.tap(control);
          await tester.pumpAndSettle();
        }
        final restored = SettingsService(prefs);
        addTearDown(restored.dispose);
        expect(restored.continueWatchingMaxItems, 20);
        expect(restored.continueWatchingShowProgress, isFalse);
        expect(restored.continueWatchingShowDescription, isFalse);
        expect(restored.hiddenWatchNextProgramIds, isEmpty);
        expect(restored.showContinueWatching, isFalse);
        verify(watch.refresh()).called(1);
      }
      await navigator.maybePop();
      await tester.pumpAndSettle();
      expect(focus.hasPrimaryFocus, isTrue);
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pumpAndSettle();
    }
    expect(
      Focus.of(tester.element(find.text(l.categoryAppearance))).hasPrimaryFocus,
      isTrue,
    );
  });

  testWidgets(
    'Watch Next opens the shared feed appearance page from its settings',
    (tester) async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      final appearance = AppearanceService(prefs);
      final settings = SettingsService(prefs);
      final watch = MockWatchNextService();
      final apps = MockAppsService();
      final source = Category(id: 7, name: 'My apps');
      when(apps.categories).thenReturn([appChannelsGroup(), source]);
      when(watch.hasPermission).thenReturn(true);
      addTearDown(appearance.dispose);
      addTearDown(settings.dispose);
      await tester.pumpWidget(
        MultiProvider(
          providers: [
            ChangeNotifierProvider.value(value: appearance),
            ChangeNotifierProvider.value(value: settings),
            ChangeNotifierProvider<AppsService>.value(value: apps),
            ChangeNotifierProvider<WatchNextService>.value(value: watch),
          ],
          child: const MaterialApp(
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: Scaffold(
              body: SettingsPanel(
                initialRoute: ContinueWatchingSettingsPage.routeName,
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      final l = AppLocalizations.of(
        tester.element(find.byType(ContinueWatchingSettingsPage)),
      )!;
      final opener = find.text(l.categoryAppearance);
      await tester.scrollUntilVisible(opener, 100);
      await tester.ensureVisible(opener);
      await tester.pumpAndSettle();
      await tester.tap(opener);
      await tester.pumpAndSettle();
      final page = tester.widget<AppChannelsAppearancePage>(
        find.byType(AppChannelsAppearancePage),
      );
      expect(page.categoryId, ContinueWatchingSection.sectionId);
      expect(
        find.text('${l.categoryAppearance} · ${l.continueWatching}'),
        findsOneWidget,
      );
      final mode = find.widgetWithText(
        SettingsChoiceTile<int>,
        l.contentAppTileStyle,
      );
      final useSourceLabels = find.widgetWithText(
        RoundedSwitchListTile, l.contentUseSourceLabels,
      );
      expect(useSourceLabels, findsNothing);
      expect(
        Focus.of(tester.element(find.text(l.contentAppTileStyle))).hasFocus,
        isTrue,
      );
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pumpAndSettle();
      expect(
        FocusManager.instance.primaryFocus?.context
            ?.findAncestorWidgetOfExactType<SettingsSliderTile>()
            ?.title,
        l.tileSize,
      );
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await tester.pumpAndSettle();
      expect(appearance.tilesFor(page.categoryId).tileSize, 132);
      expect(appearance.appearance.tileSize, 128);
      expect(tester.widget<SettingsChoiceTile<int>>(mode).value, -1);
      await tester.tap(mode);
      await tester.pumpAndSettle();
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.sendKeyEvent(LogicalKeyboardKey.select);
      await tester.pumpAndSettle();
      expect(tester.widget<SettingsChoiceTile<int>>(mode).value, 0);
      expect(find.text(l.tileSize), findsNothing);
      expect(appearance.tilesFor(page.categoryId).tileSize, 128);
      expect(tester.widget<RoundedSwitchListTile>(useSourceLabels).value, isTrue);
      expect(find.text(l.tileLabelPosition), findsNothing);
      await tester.tap(mode);
      await tester.pumpAndSettle();
      await tester.tap(find.text(source.name));
      await tester.pumpAndSettle();
      expect(tester.widget<SettingsChoiceTile<int>>(mode).value, source.id);
      expect(appearance.tilesFor(page.categoryId).contentAppTileSectionId, source.id);
      await tester.tap(useSourceLabels);
      await tester.pumpAndSettle();
      expect(tester.widget<RoundedSwitchListTile>(useSourceLabels).value, isFalse);
      expect(find.text(l.tileLabelPosition), findsOneWidget);
      expect(find.text(l.tileLabelSize), findsOneWidget);
      expect(find.text(l.tileSize), findsNothing);
      await tester
          .state<NavigatorState>(find.byType(Navigator).last)
          .maybePop();
      await tester.pumpAndSettle();
      expect(Focus.of(tester.element(opener)).hasFocus, isTrue);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
    },
  );

  for (final locale in [const Locale('ru'), const Locale('ar')]) {
    testWidgets(
      'feed appearance enters without moving the page and restores its opener ${locale.languageCode}',
      (tester) async {
        tester.view.physicalSize = const Size(960, 540);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);
        SharedPreferences.setMockInitialValues({});
        final prefs = await SharedPreferences.getInstance();
        final appearance = AppearanceService(prefs);
        final settings = SettingsService(prefs);
        await appearance.set('settingsOpacity', .55);
        final group = appChannelsGroup();
        final apps = MockAppsService();
        when(apps.categories).thenReturn([group, fakeCategory()]);
        when(apps.launcherSections).thenReturn(apps.categories);
        await tester.pumpWidget(
          MultiProvider(
            providers: [
              ChangeNotifierProvider.value(value: appearance),
              ChangeNotifierProvider.value(value: settings),
              ChangeNotifierProvider<AppsService>.value(value: apps),
            ],
            child: MaterialApp(
              locale: locale,
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              home: const Scaffold(
                body: SettingsPanel(
                  initialRoute: LauncherSectionPanelPage.routeName,
                ),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();
        final navigator = tester.state<NavigatorState>(
          find.byType(Navigator).last,
        );
        navigator.pushReplacementNamed(
          LauncherSectionPanelPage.routeName,
          arguments: 0,
        );
        await tester.pumpAndSettle();
        final l = AppLocalizations.of(
          tester.element(find.byType(LauncherSectionPanelPage)),
        )!;
        final opener = find.text(l.categoryAppearance);
        expect(find.text(l.appChannelsTitle), findsOneWidget);
        expect(find.byType(SettingsReadOnlyValue), findsNothing);
        expect(find.byType(SettingsTextTile), findsNothing);
        expect(find.byType(SettingsChoiceTile<String>), findsNothing);
        await tester.tap(opener);
        await tester.pump();
        expect(find.byType(AppChannelsAppearancePage), findsOneWidget);
        expect(find.byType(LauncherSectionPanelPage), findsNothing);
        final layout = find.descendant(
          of: find.byType(AppChannelsAppearancePage),
          matching: find.byType(SettingsPageLayout),
        );
        final bounds = tester.getRect(layout);
        final scroll = tester.state<ScrollableState>(
          find.byType(Scrollable).last,
        );
        final initial = scroll.position.pixels;
        for (var frame = 0; frame < 18; frame++) {
          await tester.pump(const Duration(milliseconds: 16));
          expect(tester.getRect(layout), bounds);
          expect(scroll.position.pixels, initial);
          expect(find.byType(AppChannelsAppearancePage), findsOneWidget);
        }
        expect(
          Focus.of(tester.element(find.text(l.contentAppTileStyle))).hasFocus,
          isTrue,
        );
        await navigator.maybePop();
        await tester.pumpAndSettle();
        expect(find.byType(LauncherSectionPanelPage), findsOneWidget);
        expect(Focus.of(tester.element(opener)).hasFocus, isTrue);
        expect(tester.takeException(), isNull);
        await tester.pumpWidget(const SizedBox());
        appearance.dispose();
        settings.dispose();
      },
    );
  }
}

class _SectionVisibilityApps extends ChangeNotifier implements AppsService {
  _SectionVisibilityApps(this.categories);

  @override
  final List<Category> categories;

  @override
  List<LauncherSection> get launcherSections => List.of(categories);

  @override
  Future<bool> setCategoryVisible(int id, bool visible) async {
    categories.singleWhere((category) => category.id == id).visible = visible;
    notifyListeners();
    return true;
  }

  @override
  Future<void> persistSectionsOrder() async {}

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
