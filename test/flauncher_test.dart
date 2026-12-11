import 'package:flauncher/weather_sources.dart';
import 'package:flauncher/diagnostics_store.dart';
import 'package:flauncher/information_formats.dart';
import 'package:flauncher/weather_text_format.dart';
import 'package:flauncher/volume_widget_content.dart';
import 'dart:async';
import 'dart:convert';
import 'dart:ui' as ui;
import 'package:flauncher/models/watch_next_program.dart';
import 'package:flauncher/providers/app_channels_service.dart';
import 'package:flauncher/widgets/app_content_row.dart';
import 'package:flauncher/widgets/reordering_tile_viewport.dart';
import 'package:flauncher/widgets/tile_paint_layer.dart';
import 'package:flauncher/widgets/tile_theme_outline.dart';
import 'support/app_channels.dart';
import 'package:flauncher/widgets/continue_watching_row.dart';
import 'package:flauncher/sleep_timer_configuration.dart';
import 'package:flauncher/adaptive_landscape.dart';
import 'package:flauncher/widgets/settings/appearance_page.dart';
import 'package:flauncher/widgets/wallpaper_background.dart';
import 'package:flauncher/widgets/wallpaper_precipitation.dart';
import 'package:flauncher/local_background_media.dart';
import 'package:flauncher/widgets/video_wallpaper_background.dart';
import 'package:flauncher/providers/video_folder_service.dart';
import 'package:video_player_platform_interface/video_player_platform_interface.dart';
import 'fake_background_video.dart';
import 'package:flauncher/widgets/app_artwork_background.dart';
import 'package:flauncher/providers/remote_panel_service.dart';
import 'package:flauncher/widgets/settings/remote_panel_page.dart';
import 'package:flauncher/widgets/settings/settings_destinations.dart';
import 'package:flauncher/widgets/settings/panel_order_page.dart';
import 'package:flauncher/widgets/side_panel_dialog.dart';
/*
 * FLauncher
 * Copyright (C) 2021  Étienne Fesser
 *
 * This program is free software: you can redistribute it and/or modify
 * it under the terms of the GNU General Public License as published by
 * the Free Software Foundation, either version 3 of the License, or
 * (at your option) any later version.
 *
 * This program is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
 * GNU General Public License for more details.
 *
 * You should have received a copy of the GNU General Public License
 * along with this program.  If not, see <https://www.gnu.org/licenses/>.
 */

import 'package:flauncher/flauncher.dart';
import 'package:flauncher/launcher_defaults.dart';
import 'package:flauncher/flauncher_app.dart';
import 'package:flauncher/widgets/settings/back_button_actions.dart';
import 'package:flauncher/feed_format.dart';
import 'package:flauncher/database.dart';
import 'package:flauncher/providers/update_service.dart';
import 'package:flauncher/gradients.dart';
import 'package:flauncher/providers/apps_service.dart';
import 'package:flauncher/models/category.dart';
import 'package:flauncher/providers/launcher_state.dart';
import 'package:flauncher/providers/network_service.dart';
import 'package:flauncher/providers/night_mode_service.dart';
import 'package:flauncher/providers/settings_service.dart';
import 'package:flauncher/providers/tv_inputs_service.dart';
import 'package:flauncher/providers/wallpaper_service.dart';
import 'package:flauncher/providers/notifications_service.dart';
import 'package:flauncher/providers/watch_next_service.dart';
import 'package:flauncher/providers/weather_service.dart';
import 'package:flauncher/widgets/application_info_panel.dart';
import 'package:flauncher/widgets/home_section.dart';
import 'package:flauncher/section_icons.dart';
import 'package:flauncher/widgets/section_heading_icon.dart';
import 'package:flauncher/widgets/category_focus.dart';

import 'package:flauncher/widgets/app_card.dart';
import 'package:flauncher/widgets/appearance_surface.dart';
import 'package:flauncher/widgets/focus_aware_app_bar.dart';
import 'package:flauncher/widgets/background_information.dart';
import 'package:flauncher/widgets/settings/settings_panel_page.dart';
import 'package:flauncher/widgets/settings/category_appearance_page.dart';
import 'package:flauncher/widgets/settings/app_channels_settings_page.dart';
import 'package:flauncher/widgets/settings/focusable_settings_tile.dart';
import 'package:flauncher/widgets/settings/launcher_section_panel_page.dart';
import 'package:flauncher/widgets/settings/launcher_sections_panel_page.dart';
import 'package:flutter/material.dart';
import 'package:flauncher/providers/new_year_service.dart';
import 'package:flauncher/widgets/new_year_decorations.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flauncher/l10n/app_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:provider/provider.dart';
import 'package:transparent_image/transparent_image.dart';

import 'helpers.dart';
import 'mocks.dart';
import 'mocks.mocks.dart';
import 'package:flauncher/providers/appearance_service.dart';
import 'package:shared_preferences/shared_preferences.dart';


void main() {
  testWidgets('saved tiles request artwork before the catalog opens and keep their positions', (tester) async {
    SharedPreferences.setMockInitialValues({'tile_appearance': '{"sectionPosition":0.7}'});
    final appearance = AppearanceService(await SharedPreferences.getInstance());
    addTearDown(appearance.dispose);
    final apps = mkAppService();
    when(apps.initialized).thenReturn(false);
    final hidden = fakeCategory(name: 'All apps')..visible = false;
    final group = fakeCategory(name: 'My apps')
      ..applications.addAll([fakeApp(packageName: 'first'), fakeApp(packageName: 'second')]);
    when(apps.launcherSections).thenReturn([hidden, LauncherSpacer(id: 3, height: 480), group]);
    when(apps.applications).thenReturn(group.applications);
    final settings = mkSettingsService();
    final wallpaper = mkWallpaperService();
    await _pumpWidgetWithProviders(tester, wallpaper, apps, settings, appearance: appearance);
    expect(find.byType(WallpaperBackground), findsOneWidget);
    expect(find.byType(FocusAwareAppBar), findsOneWidget);
    expect(find.byType(ContentPreviewRow), findsNothing);
    final cards = find.byType(AppCard);
    expect(cards, findsNWidgets(2));
    verify(apps.getAppBanner('first')).called(1);
    verify(apps.getAppBanner('second')).called(1);
    expect(isAppCardFocused(tester, 'first'), isTrue);
    final positions = [for (var i = 0; i < 2; i++) tester.getTopLeft(cards.at(i))];
    expect(positions.first.dy, greaterThan(720));
    when(apps.initialized).thenReturn(true);
    await _pumpWidgetWithProviders(tester, wallpaper, apps, settings, appearance: appearance);
    expect(find.text('All apps'), findsNothing);
    expect(find.byType(AppCard), findsNWidgets(2));
    for (var i = 0; i < positions.length; i++) {
      expect(tester.getTopLeft(find.byType(AppCard).at(i)), positions[i]);
    }
    verifyNever(apps.getAppBanner('first'));
    verifyNever(apps.getAppBanner('second'));
  });
  testWidgets('a leading saved feed keeps its screen position when the catalog opens', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final settings = SettingsService(await SharedPreferences.getInstance());
    await settings.setSelectedAppChannels(['video.app:1']);
    final channel = FeedChannel()..data = [feed(1)];
    final feeds = AppChannelsService(channel, settings);
    final apps = mkAppService();
    final home = mkSettingsService();
    when(home.selectedAppChannels).thenReturn(settings.selectedAppChannels);
    when(apps.applications).thenReturn([]);
    when(apps.launcherSections).thenReturn([LauncherSpacer(id: 7, height: 260), appChannelsGroup()]);
    when(apps.initialized).thenReturn(false);
    addTearDown(() async { feeds.dispose(); settings.dispose(); await channel.events.close(); });
    await tester.runAsync(feeds.refresh);
    final wallpaper = mkWallpaperService();
    await _pumpWidgetWithProviders(tester, wallpaper, apps, home, feeds: feeds);
    final before = tester.getRect(find.byType(AppContentRow));
    when(apps.initialized).thenReturn(true);
    await _pumpWidgetWithProviders(tester, wallpaper, apps, home, feeds: feeds);
    expect(tester.getRect(find.byType(AppContentRow)), before);
  });

  for (final position in [0, 1, 2]) {
    testWidgets('three loading feeds preserve geometry at position $position', (tester) async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      final feedSettings = SettingsService(prefs);
      await feedSettings.setSelectedAppChannels(['video.app:1', 'video.app:2', 'video.app:3']);
      await feedSettings.setAppChannelFormat('video.app:2', FeedFormat.portrait);
      final channel = FeedChannel();
      final pending = Completer<List<Map<dynamic, dynamic>>>();
      channel.response = () => pending.future;
      final feeds = AppChannelsService(channel, feedSettings);
      addTearDown(() async {
        feeds.dispose(); feedSettings.dispose(); await channel.events.close();
      });
      final apps = mkAppService();
      final first = fakeCategory(name: 'First', order: 0)
        ..applications.add(fakeApp(packageName: 'first'));
      final last = fakeCategory(name: 'Last', order: 2)
        ..applications.add(fakeApp(packageName: 'last'));
      final sections = [first, last]..insert(position, appChannelsGroup());
      when(apps.launcherSections).thenReturn(sections);
      when(apps.applications).thenReturn([...first.applications, ...last.applications]);
      final settings = mkSettingsService();
      when(settings.selectedAppChannels).thenReturn(feedSettings.selectedAppChannels);
      await _pumpWidgetWithProviders(tester, mkWallpaperService(), apps, settings,
        feeds: feeds, initialPump: const Duration(milliseconds: 1200));
      final rows = find.byType(AppContentRow);
      expect(rows, findsNWidgets(3));
      final bounds = [for (var i = 0; i < 3; i++) tester.getRect(rows.at(i))];
      expect(bounds[1].height, greaterThan(bounds[0].height));
      final appY = tester.getTopLeft(find.byType(HomeSection).first).dy;
      pending.complete([feed(1), feed(2), feed(3)]);
      await tester.pumpAndSettle();
      for (var i = 0; i < 3; i++) {
        expect(tester.getRect(rows.at(i)), bounds[i]);
      }
      expect(tester.getTopLeft(find.byType(HomeSection).first).dy, appY);
      expect(channel.requests, hasLength(1));
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
    });
  }

  testWidgets('content tiles use shared dimensions independently of section overrides', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final appearance = AppearanceService(prefs);
    final feedSettings = SettingsService(prefs);
    final channel = FeedChannel()..data = [feed(1, count: 1)];
    final feeds = AppChannelsService(channel, feedSettings);
    await feedSettings.setSelectedAppChannels(['video.app:1']);
    await tester.runAsync(feeds.refresh);
    final group = appChannelsGroup(order: 1);
    final first = fakeCategory(name: 'First', order: 0, type: CategoryType.row)
      ..applications.add(fakeApp(packageName: 'match.first'));
    final all = fakeCategory(name: 'All Apps', order: 2, type: CategoryType.grid)
      ..systemKey = 'all_apps'
      ..applications.add(fakeApp(packageName: 'match.grid'));
    final apps = mkAppService();
    when(apps.launcherSections).thenReturn([first, group, all]);
    when(apps.categories).thenReturn([first, group, all]);
    when(apps.applications).thenReturn([...first.applications, ...all.applications]);
    final settings = mkSettingsService();
    when(settings.selectedAppChannels).thenReturn(feedSettings.selectedAppChannels);
    when(settings.showContinueWatching).thenReturn(true);
    when(settings.continueWatchingOrder).thenReturn(1);
    when(settings.hiddenWatchNextProgramIds).thenReturn([]);
    when(settings.hiddenWatchNextPackages).thenReturn([]);
    when(settings.continueWatchingMaxItems).thenReturn(15);
    when(settings.continueWatchingShowProgress).thenReturn(false);
    when(settings.continueWatchingShowDescription).thenReturn(false);
    final watch = mkWatchNextService();
    when(watch.hasPermission).thenReturn(true);
    when(watch.programs).thenReturn([
      WatchNextProgram.fromMap({'id': 7, 'title': 'Video'}),
    ]);
    await appearance.set('sectionScroll', 'free');
    await appearance.set('size', 64);
    await appearance.setCategory(all.id, 'columns', 5);
    await appearance.setCategoryTile(all.id, 'aspectRatio', 1);
    await appearance.setCategoryTile(all.id, 'sectionPadding', 24);
    await appearance.setCategoryTile(group.id, 'sectionPadding', 64);
    await appearance.setCategoryTile(ContinueWatchingSection.sectionId, 'sectionPadding', 64);
    await appearance.setCategoryTile(group.id, 'size', 160);
    await appearance.setCategoryTile(ContinueWatchingSection.sectionId, 'size', 160);
    await _pumpWidgetWithProviders(
      tester, mkWallpaperService(), apps, settings,
      appearance: appearance, watchNext: watch, feeds: feeds, pixelRatio: 2,
    );
    tester.view.physicalSize = const Size(1920, 2200);
    await tester.pumpAndSettle();

    Size appSize(String package) => tester.getSize(find.descendant(
      of: find.byKey(ValueKey(package)), matching: find.byType(AppearanceSurface),
    ).first);
    final previews = find.descendant(
      of: find.byType(ContentPreviewCard), matching: find.byType(RaisedTile),
    );
    void expectMatching(Size size) {
      expect(previews, findsNWidgets(2));
      for (var index = 0; index < 2; index++) {
        final preview = tester.getSize(previews.at(index));
        expect(preview.width, closeTo(size.width, .01));
        expect(preview.height, closeTo(size.height, .01));
      }
    }
    final initial = appSize('match.first');
    expect(initial.height, closeTo(64, .01));
    final grid = appSize('match.grid');
    expect(grid.width, greaterThan(initial.width));
    expect(grid.aspectRatio, closeTo(1, .001));
    expectMatching(Size(160 * 16 / 9, 160));
    await appearance.setCategoryTile(group.id, 'contentAppTileStyle', true);
    await appearance.setCategoryTile(ContinueWatchingSection.sectionId, 'contentAppTileStyle', true);
    await tester.pumpAndSettle();
    expectMatching(initial);

    await appearance.setCategoryTile(first.id, 'size', 112);
    await appearance.setCategoryTile(first.id, 'aspectRatio', 1);
    await tester.pumpAndSettle();
    expect(appSize('match.first'), const Size(112, 112));
    expectMatching(initial);

    await appearance.setCategory(all.id, 'columns', 7);
    await tester.pumpAndSettle();
    expect(appSize('match.grid').width, lessThan(grid.width));
    expectMatching(initial);

    when(apps.launcherSections).thenReturn([all, group, first]);
    await appearance.set('size', 96);
    await appearance.set('aspectRatio', 4 / 3);
    await tester.pumpAndSettle();
    expectMatching(const Size(128, 96));

    await appearance.setCategoryTile(group.id, 'contentAppTileStyle', all.id);
    await appearance.setCategoryTile(ContinueWatchingSection.sectionId, 'contentAppTileStyle', first.id);
    await tester.pumpAndSettle();
    Size contentSize(Type row) => tester.getSize(find.descendant(
      of: find.byType(row), matching: find.byType(RaisedTile),
    ).first);
    expect(contentSize(AppContentRow), appSize('match.grid'));
    expect(contentSize(ContinueWatchingRow), appSize('match.first'));
    final watchLabel = find.descendant(
      of: find.byType(ContinueWatchingRow), matching: find.text('Video'),
    );
    expect(watchLabel, findsNothing);
    await appearance.setCategoryTile(
      ContinueWatchingSection.sectionId, 'contentUseSourceLabels', false,
    );
    await tester.pumpAndSettle();
    expect(watchLabel, findsOneWidget);
    expect(contentSize(ContinueWatchingRow), appSize('match.first'));
    expect(contentSize(AppContentRow), appSize('match.grid'));

    await appearance.setCategory(all.id, 'columns', 5);
    await appearance.setCategoryTile(first.id, 'size', 144);
    await tester.pumpAndSettle();
    expect(contentSize(AppContentRow), appSize('match.grid'));
    expect(contentSize(ContinueWatchingRow), const Size(144, 144));

    all.visible = false;
    await appearance.inheritField(first.id, 'size');
    await appearance.inheritField(first.id, 'aspectRatio');
    await appearance.set('size', 256);
    await appearance.set('aspectRatio', 16 / 9);
    tester.view.physicalSize = const Size(1000, 2200);
    await tester.pumpAndSettle();
    final narrow = appSize('match.first');
    expect(narrow.width, lessThan(256 * 16 / 9));
    expect(contentSize(AppContentRow).aspectRatio, 1);
    when(apps.categories).thenReturn([group, first]);
    await appearance.setCategoryTile(group.id, 'sectionTitleSize', 32);
    await tester.pumpAndSettle();
    expectMatching(narrow);
    await appearance.setCategoryTile(
      ContinueWatchingSection.sectionId, 'sectionTitles', true,
    );
    await appearance.setCategoryTile(
      ContinueWatchingSection.sectionId, 'sectionIcons', true,
    );
    await tester.pumpAndSettle();
    final watchIcon = find.descendant(
      of: find.byType(ContinueWatchingRow),
      matching: find.byType(SectionHeadingIcon),
    );
    expect(tester.widget<SectionHeadingIcon>(watchIcon).icon, SectionIcon.continueWatching);
    await appearance.setCategoryTitleIcon(ContinueWatchingSection.sectionId, SectionIcon.news);
    await tester.pumpAndSettle();
    expect(tester.widget<SectionHeadingIcon>(watchIcon).icon, SectionIcon.news);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
    feeds.dispose(); feedSettings.dispose(); appearance.dispose(); await channel.events.close();
  });

  for (final outcome in ['content', 'empty', 'denied', 'error', 'filtered', 'moved', 'later']) {
    testWidgets('content rows reserve space during initial loading: $outcome', (tester) async {
      final showsContent = ['content', 'moved', 'later'].contains(outcome);
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      final feedSettings = SettingsService(prefs);
      await feedSettings.setSelectedAppChannels(['video.app:1']);
      await feedSettings.setAppChannelFormat('video.app:1', FeedFormat.portrait);
      final channel = FeedChannel();
      final feedResult = Completer<List<Map<dynamic, dynamic>>>();
      channel.response = () => feedResult.future;
      final feeds = AppChannelsService(channel, feedSettings);

      final watchChannel = MockFLauncherChannel();
      final permission = Completer<bool>();
      final watchEvents = StreamController<dynamic>.broadcast();
      when(watchChannel.checkWatchNextPermission()).thenAnswer((_) => permission.future);
      when(watchChannel.getWatchNextPrograms()).thenAnswer((_) async {
        if (outcome == 'error') throw StateError('Unable to read Watch Next');
        return [
          if (showsContent || outcome == 'filtered') {'id': 1, 'title': 'Watch Next video'},
        ];
      });
      when(watchChannel.addWatchNextChangedListener(any)).thenAnswer(
        (call) => watchEvents.stream.listen(call.positionalArguments[0]),
      );
      final watch = WatchNextService(watchChannel);
      addTearDown(() async {
        if (!watch.isDisposed) watch.dispose();
        feeds.dispose();
        feedSettings.dispose();
        await watchEvents.close();
        await channel.events.close();
      });

      final apps = mkAppService();
      final category = fakeCategory(name: 'Apps', order: 1)
        ..applications.add(fakeApp(packageName: 'app.first'));
      final group = appChannelsGroup(order: 0);
      when(apps.launcherSections).thenReturn([group, category]);
      when(apps.applications).thenReturn(category.applications);
      final settings = mkSettingsService();
      when(settings.showContinueWatching).thenReturn(true);
      when(settings.continueWatchingOrder).thenReturn(outcome == 'later' ? 2 : 0);
      when(settings.continueWatchingMaxItems).thenReturn(15);
      when(settings.hiddenWatchNextProgramIds).thenReturn(outcome == 'filtered' ? ['1'] : []);
      when(settings.hiddenWatchNextPackages).thenReturn([]);
      when(settings.continueWatchingShowProgress).thenReturn(false);
      when(settings.continueWatchingShowDescription).thenReturn(false);
      when(settings.selectedAppChannels).thenReturn(feedSettings.selectedAppChannels);
      await _pumpWidgetWithProviders(
        tester, mkWallpaperService(), apps, settings, feeds: feeds, watchNext: watch,
        initialPump: const Duration(milliseconds: 1200),
      );

      final l = AppLocalizations.of(tester.element(find.byType(FLauncher)))!;
      final rows = find.byType(ContentPreviewRow);
      Finder row(String title) => find.byWidgetPredicate(
        (widget) => widget is ContentPreviewRow && widget.title == title,
      );
      expect(find.text(l.continueWatching), findsOneWidget);
      expect(find.text(l.appChannelsTitle), findsOneWidget);
      expect(rows, findsNWidgets(2));
      expect(find.descendant(of: rows, matching: find.byType(InkWell)), findsNothing);
      // Each loading row retains its focus target; static shapes are painted
      // together and do not need a DecoratedBox for every placeholder.
      expect(find.descendant(of: rows, matching: find.byType(DecoratedBox)), findsNWidgets(2));
      final watchRow = row(l.continueWatching);
      final watchFocus = CategoryFocus.maybeOf(tester.element(watchRow))!;
      expect(watchFocus.hasFocus, outcome != 'later');
      final watchY = tester.getTopLeft(watchRow).dy;
      final appsY = tester.getTopLeft(find.byType(HomeSection)).dy;
      if (outcome == 'later') {
        expect(watchY, greaterThan(appsY));
        expect(CategoryFocus.maybeOf(tester.element(row(l.appChannelsTitle)))!.hasFocus, isTrue);
      } else {
        expect(watchY, lessThan(appsY));
        expect(watchFocus.lastPackage, ContentPreviewRow.loadingFocusKey);
        await tester.sendKeyEvent(LogicalKeyboardKey.enter);
        await tester.pumpAndSettle();
        expect(watchFocus.hasFocus, isTrue);
        verifyNever(watchChannel.launchWatchNextProgram(any));
      }
      if (outcome == 'moved') {
        await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
        await tester.pumpAndSettle();
        await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
        await tester.pumpAndSettle();
        expect(isAppCardFocused(tester, 'app.first'), isTrue);
      }
      final watchSize = tester.getSize(row(l.continueWatching));
      final feedSize = tester.getSize(row(l.appChannelsTitle));

      permission.complete(outcome != 'denied');
      if (outcome == 'denied') {
        feedResult.completeError(StateError('No access to the feed catalogue'));
      } else {
        feedResult.complete([if (showsContent) feed(1, count: 1)]);
      }
      await tester.pumpAndSettle();
      expect(find.text(l.appChannelsTitle), findsNothing);
      if (outcome == 'content') {
        expect(watchFocus.hasFocus, isTrue);
        expect(watchFocus.lastPackage, '1');
      } else if (outcome == 'later') {
        expect(CategoryFocus.maybeOf(tester.element(find.byType(AppContentRow)))!.hasFocus, isTrue);
      } else {
        expect(isAppCardFocused(tester, 'app.first'), isTrue);
      }
      if (showsContent) {
        expect(rows, findsNWidgets(2));
        expect(find.byType(ContentPreviewCard), findsNWidgets(2));
        expect(tester.getSize(row(l.continueWatching)), watchSize);
        expect(tester.getSize(find.descendant(of: find.byType(AppContentRow), matching: rows)), feedSize);
        if (outcome != 'later') expect(find.text('Watch Next video'), findsOneWidget);
        expect(find.text('Content 1/0'), findsOneWidget);
      } else {
        expect(rows, findsNothing);
        expect(find.text(l.continueWatching), findsNothing);
      }
      expect(channel.requests, hasLength(1));
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
      watch.dispose();
    });
  }

  testWidgets('wide feed artwork fills the card when source has letterbox bars', (tester) async {
    final bytes = await tester.runAsync(() async {
      final recorder = ui.PictureRecorder();
      final canvas = ui.Canvas(recorder);
      canvas.drawColor(const Color(0xff000000), ui.BlendMode.src);
      // A 16:9 thumbnail inside a 4:3 bitmap, as shown on the user's TV.
      canvas.drawRect(const Rect.fromLTWH(0, 45, 480, 270),
          Paint()..color = const Color(0xff20a0e0));
      final picture = recorder.endRecording();
      final image = await picture.toImage(480, 360);
      final data = await image.toByteData(format: ui.ImageByteFormat.png);
      image.dispose();
      picture.dispose();
      return data!.buffer.asUint8List();
    });
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final appearance = AppearanceService(prefs);
    await appearance.set('focusPulse', false);
    final feedSettings = SettingsService(prefs);
    final channel = FeedChannel()
      ..data = [feed(1, count: 1, poster: 'content://poster/letterbox')]
      ..posterResponse = () async => bytes;
    final feeds = AppChannelsService(channel, feedSettings);
    await feedSettings.setSelectedAppChannels(['video.app:1']);
    await tester.runAsync(feeds.refresh);
    final apps = mkAppService();
    when(apps.applications).thenReturn([]);
    when(apps.launcherSections).thenReturn([appChannelsGroup()]);
    final settings = mkSettingsService();
    when(settings.selectedAppChannels).thenReturn(feedSettings.selectedAppChannels);
    await _pumpWidgetWithProviders(tester, mkWallpaperService(), apps, settings,
        feeds: feeds, appearance: appearance);
    final artwork = find.descendant(of: find.byType(AppContentRow), matching: find.byType(Image)).first;
    await tester.runAsync(() => precacheImage(tester.widget<Image>(artwork).image, tester.element(artwork)));
    await tester.pump();
    final boundary = tester.renderObject<RenderRepaintBoundary>(
      find.ancestor(of: artwork, matching: find.byType(RepaintBoundary)).first);
    final capture = (await tester.runAsync(() => boundary.toImage()))!;
    final pixels = await tester.runAsync(() => capture.toByteData(format: ui.ImageByteFormat.rawRgba));
    for (final point in [const Offset(.1, .5), const Offset(.9, .5),
        const Offset(.5, .1), const Offset(.5, .9), const Offset(.5, .5)]) {
      final index = ((capture.height * point.dy).floor() * capture.width +
          (capture.width * point.dx).floor()) * 4;
      expect(pixels!.buffer.asUint8List().sublist(index, index + 4), [32, 160, 224, 255],
          reason: 'Artwork must reach each edge without black bars or theme margins');
    }
    capture.dispose();
    expect(channel.posters, ['content://poster/letterbox']);
    await tester.pumpWidget(const SizedBox());
    feeds.dispose(); feedSettings.dispose(); appearance.dispose(); await channel.events.close();
  });
  testWidgets('portrait feeds use one stable geometry and remote navigates between formats', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final appearance = AppearanceService(prefs);
    await appearance.set('focusPulse', false);
    final feedSettings = SettingsService(prefs);
    final data = feed(1, count: 8);
    for (final item in data['programs'] as List) { item['posterAspectRatio'] = 2/3; }
    final channel = FeedChannel()..data = [data, feed(2)];
    final feeds = AppChannelsService(channel, feedSettings);
    await feedSettings.setSelectedAppChannels(['video.app:1', 'video.app:2']);
    await tester.runAsync(feeds.refresh);
    final apps = mkAppService();
    when(apps.applications).thenReturn([]);
    when(apps.launcherSections).thenReturn([appChannelsGroup()]);
    final settings = mkSettingsService();
    when(settings.selectedAppChannels).thenReturn(feedSettings.selectedAppChannels);
    await _pumpWidgetWithProviders(tester, mkWallpaperService(), apps, settings,
        feeds: feeds, appearance: appearance);
    final row = find.byType(AppContentRow).first;
    final cards = find.descendant(of: row, matching: find.byType(InkWell));
    final art = find.descendant(of: cards.first, matching: find.byType(RaisedTile));
    final size = tester.getSize(art);
    expect(size.aspectRatio, closeTo(2/3, .001));
    tester.widget<InkWell>(cards.first).focusNode!.requestFocus();
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pumpAndSettle();
    expect(tester.widget<InkWell>(cards.at(1)).focusNode!.hasFocus, isTrue);
    expect(tester.getSize(art), size);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    final second = find.descendant(of: find.byType(AppContentRow).at(1), matching: find.byType(InkWell));
    expect(second.evaluate().any((e) => (e.widget as InkWell).focusNode!.hasFocus), isTrue);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.pumpAndSettle();
    expect(cards.evaluate().any((e) => (e.widget as InkWell).focusNode!.hasFocus), isTrue);
    final focused = FocusManager.instance.primaryFocus;
    final groupId = appChannelsGroup().id;
    await appearance.set('aspectRatio', 1);
    await appearance.set('size', 96);
    await appearance.setCategoryTile(groupId, 'contentAppTileStyle', true);
    await tester.pumpAndSettle();
    expect(tester.getSize(art), const Size(96, 96));
    expect(FocusManager.instance.primaryFocus, same(focused));
    await appearance.setCategoryTile(groupId, 'contentAppTileStyle', false);
    await tester.pumpAndSettle();
    expect(tester.getSize(art).aspectRatio, closeTo(2/3, .001));
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
    feeds.dispose(); feedSettings.dispose(); appearance.dispose(); await channel.events.close();
  });
  testWidgets('scheduled photos use the Home wallpaper crossfade', (tester) async {
    final settings = mkSettingsService();
    when(settings.backgroundSource).thenReturn('scheduled');
    when(settings.wallpaperPrecipitation).thenReturn(true);
    final wallpaper = mkWallpaperService();
    when(wallpaper.wallpaper).thenReturn(const AssetImage('assets/about-icon.png'));
    final apps = mkAppService();
    when(apps.launcherSections).thenReturn([]);
    await _pumpWidgetWithProviders(tester, wallpaper, apps, settings);
    final transition = find.byType(WallpaperCrossfade);
    expect(tester.widget<WallpaperCrossfade>(transition).animate, isTrue);
    expect(find.byType(WallpaperPrecipitation), findsOneWidget);

    when(settings.memorySaverEnabled).thenReturn(true);
    await _pumpWidgetWithProviders(tester, wallpaper, apps, settings);
    expect(tester.widget<WallpaperCrossfade>(transition).animate, isFalse);
    expect(find.byType(WallpaperPrecipitation), findsNothing);

    when(settings.backgroundSource).thenReturn('picture');
    await _pumpWidgetWithProviders(tester, wallpaper, apps, settings);
    expect(transition, findsNothing);
  });
  testWidgets('mixed folder pauses precipitation on video and resumes on the next photo', (tester) async {
    final previous = VideoPlayerPlatform.instance;
    VideoPlayerPlatform.instance = FakeBackgroundVideo();
    addTearDown(() => VideoPlayerPlatform.instance = previous);
    SharedPreferences.setMockInitialValues({'background_source': mediaFolderSource});
    final settings = SettingsService(await SharedPreferences.getInstance());
    addTearDown(settings.dispose);
    await settings.setWallpaperPrecipitation(true);
    final wallpaper = mkWallpaperService();
    final videoImport = WallpaperVideoImport();
    addTearDown(videoImport.dispose);
    when(wallpaper.videoImport).thenReturn(videoImport);
    final folder = MockVideoFolderService();
    when(folder.failed).thenReturn(false);
    when(folder.changeVideoByInterval).thenReturn(true);
    final apps = mkAppService();
    when(apps.launcherSections).thenReturn([]);
    for (final photo in [true, false, true]) {
      when(folder.clip).thenReturn(VideoFolderClip.fromMap({
        'name': 'item', 'uri': 'content://folder/item', 'modified': 0, 'size': 100, 'image': photo,
      }));
      when(folder.image).thenReturn(photo ? MemoryImage(kTransparentImage) : null);
      await _pumpWidgetWithProviders(tester, wallpaper, apps, settings, mediaFolder: folder);
      expect(find.byType(WallpaperPrecipitation), photo ? findsOneWidget : findsNothing);
      if (!photo) {
        expect(
          tester.widget<VideoWallpaperBackground>(
            find.byType(VideoWallpaperBackground),
          ).onCompleted,
          isNull,
        );
      }
    }
    await tester.pumpWidget(const SizedBox());
  });
  testWidgets('wallpaper information never changes tile viewport or remote navigation', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final appearance = AppearanceService(prefs);
    final remote = RemotePanelService(prefs);
    final apps = mkAppService();
    final category = fakeCategory(name: 'Apps');
    category.applications.add(fakeApp(packageName: 'background.app'));
    when(apps.applications).thenReturn(category.applications);
    when(apps.launcherSections).thenReturn([category]);
    final settings = mkSettingsService();
    when(settings.showTimeInStatusBar).thenReturn(true);
    when(settings.showDateInStatusBar).thenReturn(true);
    when(settings.showWeatherInStatusBar).thenReturn(false);
    when(settings.informationWeather()).thenReturn(const WeatherDisplayOptions(
      format: WeatherTextFormat.standard,
      fahrenheit: false,
      warnings: false,
    ));
    await _pumpWidgetWithProviders(tester, mkWallpaperService(), apps, settings, appearance: appearance, remotePanel: remote);
    getFocusNodeForApp(tester, 'background.app')!.requestFocus();
    await tester.pumpAndSettle();
    final card = find.byWidgetPredicate((w) => w is AppCard && w.application.packageName == 'background.app');
    final before = tester.getRect(card);
    for (final size in [96, 144, 48]) {
      await appearance.set('panelInformationPlacements', {'time': 'background', 'date': 'panel', 'weather': 'hidden'});
      await appearance.set('panelBackgroundInformationSize', size);
      await tester.pumpAndSettle();
      expect(tester.getRect(card), before);
      expect(find.byKey(const Key('background_clock')), findsOneWidget);
      expect(find.byKey(const Key('statusbar_clock')), findsNothing);
      expect(find.byKey(const Key('statusbar_date')), findsOneWidget);
      expect(find.descendant(of: find.byType(BackgroundInformation), matching: find.byType(TextButton)), findsNothing);
    }
    // Switching wallpaper sources relocates the one decorative instance,
    // without inserting a header or changing the tile viewport.
    for (final source in ['landscape', 'picture', 'landscape']) {
      when(settings.backgroundSource).thenReturn(source);
      when(settings.landscape).thenReturn(const LandscapeConfiguration(timeOfDay: false, motion: false));
      await _pumpWidgetWithProviders(tester, mkWallpaperService(), apps, settings, appearance: appearance, remotePanel: remote);
      await tester.pumpAndSettle();
      expect(find.byType(BackgroundInformation), findsOneWidget);
      expect(tester.getRect(card), before);
    }
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.pumpAndSettle();
    expect(isSettingsIconFocused(tester), isTrue);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    expect(isAppCardFocused(tester, 'background.app'), isTrue);
    final previewOwner = Object();
    remote.setSettingsPreview(previewOwner, true);
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('background_clock')), findsOneWidget);
    expect(find.byKey(const Key('statusbar_clock')), findsOneWidget);
    expect(tester.getRect(card), before);
    remote.setSettingsPreview(previewOwner, false);
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('statusbar_clock')), findsNothing);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
    remote.dispose(); appearance.dispose();
  });
  for (final border in ['outline', 'glow']) {
  testWidgets('feed focus pulse does not repaint the shared tile layer or labels: $border', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final appearance = AppearanceService(prefs);
    await appearance.set('focusPulse', false);
    await appearance.set('focusBorderStyle', border);
    final feedSettings = SettingsService(prefs);
    final channel = FeedChannel()..data = [feed(1, count: 5)];
    final feeds = AppChannelsService(channel, feedSettings);
    await feedSettings.setSelectedAppChannels(['video.app:1']);
    await tester.runAsync(feeds.refresh);
    final apps = mkAppService();
    when(apps.applications).thenReturn([]);
    when(apps.launcherSections).thenReturn([appChannelsGroup()]);
    final settings = mkSettingsService();
    when(settings.appHighlightAnimationEnabled).thenReturn(true);
    when(settings.themes).thenReturn('modern');
    when(settings.selectedAppChannels).thenReturn(feedSettings.selectedAppChannels);
    await _pumpWidgetWithProviders(tester, mkWallpaperService(), apps, settings,
        feeds: feeds, appearance: appearance);
    await appearance.set('focusPulse', true);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    final layer = tester.renderObject(find.byType(TilePaintLayer));
    final labels = find.descendant(of: find.byType(AppContentRow), matching: find.byType(RichText))
        .evaluate().map((element) => element.findRenderObject()).toSet();
    var layerPaints = 0, labelPaints = 0, outlinePaints = 0;
    final previous = debugOnProfilePaint;
    debugOnProfilePaint = (object) {
      previous?.call(object);
      if (identical(object, layer)) layerPaints++;
      if (labels.contains(object)) labelPaints++;
      if (object is RenderCustomPaint &&
          (object.painter is TileOutlinePainter || object.painter is TileGlowPainter)) {
        outlinePaints++;
      }
    };
    addTearDown(() => debugOnProfilePaint = previous);
    double opacity() {
      final painter = tester.widget<CustomPaint>(find.byWidgetPredicate((w) => w is CustomPaint &&
          (w.painter is TileOutlinePainter || w.painter is TileGlowPainter))).painter;
      return painter is TileGlowPainter ? painter.color.a : (painter as TileOutlinePainter).color.a;
    }
    final before = opacity();
    for (var i = 0; i < 20; i++) { await tester.pump(const Duration(milliseconds: 16)); }
    expect(opacity(), isNot(before), reason: 'The selected outline must still animate');
    expect(outlinePaints, greaterThan(10), reason: 'The outline repaints without rebuilding');
    expect(layerPaints, 0, reason: 'A pulse must repaint only the selected artwork');
    expect(labelPaints, 0);
    debugOnProfilePaint = previous;
    await tester.pumpWidget(const SizedBox());
    feeds.dispose(); feedSettings.dispose(); appearance.dispose(); await channel.events.close();
  });
  }
  for (final locale in [const Locale('en'), const Locale('ar')]) {
    testWidgets('feed refresh keeps decoded artwork, cards and focus ${locale.languageCode}', (tester) async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      final appearance = AppearanceService(prefs);
      await appearance.set('focusPulse', false);
      final feedSettings = SettingsService(prefs);
      final channel = FeedChannel()
        ..data = [feed(1, poster: 'content://poster/shared')]
        ..posterResponse = () async => kTransparentImage;
      final feeds = AppChannelsService(channel, feedSettings);
      await feedSettings.setSelectedAppChannels(['video.app:1']);
      await tester.runAsync(feeds.refresh);
      final apps = mkAppService();
      when(apps.applications).thenReturn([]);
      when(apps.launcherSections).thenReturn([appChannelsGroup()]);
      final settings = mkSettingsService();
      when(settings.selectedAppChannels).thenReturn(feedSettings.selectedAppChannels);
      await _pumpWidgetWithProviders(tester, mkWallpaperService(), apps, settings,
          feeds: feeds, appearance: appearance, locale: locale);
      final images = find.descendant(of: find.byType(AppContentRow), matching: find.byType(Image));
      Future<void> decoded() async {
        await tester.runAsync(() => precacheImage(tester.widget<Image>(images.first).image, tester.element(images.first)));
        await tester.pump();
      }
      await decoded();
      final image = tester.renderObject<RenderImage>(find.descendant(of: images.first, matching: find.byType(RawImage)));
      final originalImage = image.image;
      expect(originalImage, isNotNull);
      final focus = FocusManager.instance.primaryFocus;
      final scroll = tester.widget<SingleChildScrollView>(find.byType(SingleChildScrollView).first).controller!;
      final offset = scroll.offset;
      final original = feeds.channels.first;
      var notifications = 0;
      feeds.addListener(() => notifications++);
      void stable() {
        expect(find.byType(AppContentRow), findsOneWidget);
        expect(find.byIcon(Icons.movie_outlined), findsNothing);
        expect(FocusManager.instance.primaryFocus, same(focus));
        expect(scroll.offset, closeTo(offset, .01));
      }
      final catalogue = Completer<List<Map<dynamic, dynamic>>>();
      final poster = Completer<Uint8List?>();
      channel.response = () => catalogue.future;
      channel.posterResponse = () => poster.future;
      channel.events.add(true);
      await tester.pump(const Duration(milliseconds: 16));
      stable();
      expect(image.image, same(originalImage));
      catalogue.complete([feed(1, poster: 'content://poster/shared')]);
      for (var i = 0; i < 6; i++) {
        await tester.pump(const Duration(milliseconds: 16));
        stable();
        expect(image.image, same(originalImage));
      }
      expect(feeds.channels.first, same(original));
      expect(notifications, 0);
      poster.complete(Uint8List.fromList(kTransparentImage));
      await tester.pumpAndSettle();
      stable();
      expect(image.image, same(originalImage));
      // The provider can replace bytes at the same URI without changing metadata.
      final replacement = await tester.runAsync(() async {
        final recorder = ui.PictureRecorder();
        Canvas(recorder).drawColor(Colors.red, BlendMode.src);
        final picture = recorder.endRecording();
        final bitmap = await picture.toImage(2, 2);
        final data = await bitmap.toByteData(format: ui.ImageByteFormat.png);
        bitmap.dispose(); picture.dispose();
        return data!.buffer.asUint8List();
      });
      channel.response = null;
      final nextPoster = Completer<Uint8List?>();
      channel.posterResponse = () => nextPoster.future;
      channel.events.add(true);
      await tester.pump(const Duration(milliseconds: 16));
      stable();
      expect(image.image, same(originalImage));
      nextPoster.complete(replacement);
      await tester.pump();
      await tester.pump();
      await decoded();
      await tester.pumpAndSettle();
      stable();
      expect(image.image, isNot(same(originalImage)));
      expect(notifications, 0);
      final updatedImage = image.image;
      channel.fail = true;
      channel.events.add(true);
      await tester.pumpAndSettle();
      stable();
      expect(feeds.unavailable, isTrue);
      expect(image.image, same(updatedImage));
      channel.fail = false;
      channel.posterResponse = () async => null;
      channel.events.add(true);
      await tester.pumpAndSettle();
      stable();
      expect(feeds.unavailable, isFalse);
      expect(image.image, same(updatedImage));
      final differentUri = Completer<Uint8List?>();
      channel.posterResponse = () => differentUri.future;
      channel.data = [feed(1, poster: 'content://poster/shared')];
      final programs = channel.data.first['programs'] as List;
      (programs.first as Map)['title'] = 'Updated title';
      (programs.first as Map)['posterArtUri'] = 'content://poster/replacement';
      await tester.runAsync(feeds.refresh);
      for (var i = 0; i < 4; i++) {
        await tester.pump(const Duration(milliseconds: 16));
        stable();
        expect(image.image, same(updatedImage));
      }
      final updatedTitle = find.text('Updated title');
      expect(updatedTitle, findsNothing);
      expect(feeds.channels.first.programs.last, same(original.programs.last));
      differentUri.complete(kTransparentImage);
      await tester.pump();
      for (var i = 0; i < 20 && updatedTitle.evaluate().isEmpty; i++) {
        await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 10)));
        await tester.pump();
      }
      expect(updatedTitle, findsOneWidget);
      await decoded();
      stable();
      expect(image.image, isNot(same(updatedImage)));
      channel.data = [feed(1, count: 0)];
      await tester.runAsync(feeds.refresh);
      await tester.pumpAndSettle();
      expect(find.byType(AppContentRow), findsNothing);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
      feeds.dispose(); feedSettings.dispose(); appearance.dispose(); await channel.events.close();
    });
  }
  for (final (type, locale) in [
    (CategoryType.row, const Locale('en')),
    (CategoryType.grid, const Locale('ar')),
  ]) {
    testWidgets('section heading follows tile padding in ${type.name} ${locale.languageCode}', (tester) async {
      SharedPreferences.setMockInitialValues({});
      final appearance = AppearanceService(await SharedPreferences.getInstance());
      addTearDown(appearance.dispose);
      await appearance.set('focusPulse', false);
      final section = fakeCategory(name: 'My section', type: type)
        ..applications.add(fakeApp(packageName: 'aligned.app'));
      final apps = mkAppService();
      when(apps.launcherSections).thenReturn([section]);
      await _pumpWidgetWithProviders(tester, mkWallpaperService(), apps,
          mkSettingsService(), appearance: appearance, locale: locale);

      double start(Finder finder) => locale.languageCode == 'ar'
          ? tester.getTopRight(finder).dx
          : tester.getTopLeft(finder).dx;
      final title = find.text('My section');
      expect(tester.widget<Text>(title).style!.fontSize,
          Theme.of(tester.element(title)).textTheme.titleLarge!.fontSize);
      await appearance.set('sectionTitleSize', 30);
      await tester.pumpAndSettle();
      expect(tester.widget<Text>(title).style!.fontSize, 30);
      await appearance.setCategoryTile(section.id, 'sectionTitleSize', 40);
      await appearance.set('sectionTitleSize', 28);
      await tester.pumpAndSettle();
      expect(tester.widget<Text>(title).style!.fontSize, 40);
      final tile = find.byKey(const ValueKey('aligned.app'));
      double titleGap() => tester.getTopLeft(tile).dy - tester.getBottomLeft(title).dy;
      final originalGap = titleGap();
      final originalSize = tester.getSize(tile);
      await appearance.set('sectionTitleGap', 0);
      await tester.pumpAndSettle();
      final minimumGap = titleGap();
      expect(originalGap - minimumGap, greaterThanOrEqualTo(7.99));
      expect(tester.getSize(tile), originalSize);
      await appearance.setCategoryTile(section.id, 'sectionTitleGap', 3);
      await tester.pumpAndSettle();
      expect(titleGap(), closeTo(minimumGap + (originalGap - minimumGap) * 3 / 8, .01));
      final oldTitle = start(title);
      final oldTile = start(tile);
      expect((oldTitle - oldTile).abs(), greaterThan(1));

      await appearance.set('sectionTitleAligned', true);
      await tester.pumpAndSettle();
      expect(start(title), closeTo(start(tile), .01));
      expect(start(tile), closeTo(oldTile, .01));

      await appearance.setCategoryTile(section.id, 'sectionPadding', 24);
      await tester.pumpAndSettle();
      expect(start(title), closeTo(start(tile), .01));
      expect((start(tile) - oldTile).abs(), closeTo(24, .01));

      await appearance.setCategoryTile(section.id, 'sectionTitleAligned', false);
      await tester.pumpAndSettle();
      expect((start(title) - oldTitle).abs(), closeTo(24, .01));
      expect((start(title) - start(tile)).abs(), greaterThan(1));
      expect(tester.takeException(), isNull);
    });
  }

  for (final (type, locale, focusScale, labels) in [
    (CategoryType.row, const Locale('en'), .2, 'none'),
    (CategoryType.grid, const Locale('ar'), .5, 'all'),
  ]) {
    testWidgets('zero title gap matches content rows and keeps glow in ${type.name}', (tester) async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      final appearance = AppearanceService(prefs);
      final settings = SettingsService(prefs);
      final channel = FeedChannel()..data = [feed(1)];
      final feeds = AppChannelsService(channel, settings);
      addTearDown(() async {
        feeds.dispose();
        settings.dispose();
        appearance.dispose();
        await channel.events.close();
      });
      for (final entry in <String, dynamic>{
        'size': 64, 'focusEffect': 'scale', 'focusScale': focusScale,
        'focusBorderStyle': 'glow', 'focusPulse': false,
        'sectionScroll': 'free', 'sectionTitleGap': 0, 'sectionIcons': true,
        'labels': labels, 'labelPosition': 'below',
      }.entries) {
        await appearance.set(entry.key, entry.value);
      }
      await settings.setShowContinueWatching(true);
      await settings.setContinueWatchingOrder(2);
      await settings.setSelectedAppChannels(['video.app:1']);
      await tester.runAsync(feeds.refresh);
      // Leave the caption area clear for sampling the glow below the tile.
      final section = fakeCategory(name: 'Apps', type: type, columnsCount: 0)
        ..applications.add(fakeApp(packageName: 'compact.app', name: ''));
      final apps = mkAppService();
      when(apps.applications).thenReturn(section.applications);
      when(apps.launcherSections).thenReturn([
        section, appChannelsGroup(), LauncherSpacer(id: 90, height: 900),
      ]);
      final watch = mkWatchNextService();
      when(watch.hasPermission).thenReturn(true);
      when(watch.programs).thenReturn([
        WatchNextProgram.fromMap({'id': 1, 'packageName': 'video.app', 'title': 'Continue'}),
      ]);
      await _pumpWidgetWithProviders(tester, mkWallpaperService(), apps, settings,
        appearance: appearance, feeds: feeds, watchNext: watch, locale: locale);

      final card = find.byKey(const ValueKey('compact.app'));
      double gap(Finder row, Finder tile) {
        final icon = find.descendant(of: row, matching: find.byType(SectionHeadingIcon));
        return tester.getTopLeft(tile).dy - tester.getBottomLeft(icon).dy;
      }

      for (final spacing in [56, 0]) {
        await appearance.set('sectionSpacing', spacing);
        await tester.pumpAndSettle();
        final appGap = gap(find.byType(HomeSection), card);
        for (final rowType in [AppContentRow, ContinueWatchingRow]) {
          final row = find.byType(rowType);
          final tile = find.descendant(of: row, matching: find.byType(InkWell)).first;
          expect(appGap, closeTo(gap(row, tile), .01), reason: '$rowType at $spacing');
        }
      }

      final clip = find.descendant(
        of: find.byType(HomeSection), matching: find.byType(ClipRect)).first;
      final outer = find.ancestor(of: card, matching: find.byType(SingleChildScrollView)).last;
      final viewportTop = tester.getTopLeft(outer).dy;
      final scroll = tester.state<ScrollableState>(find.ancestor(
        of: card, matching: find.byType(Scrollable)).last).position;
      getSettingsFocusNode(tester)!.requestFocus();
      await tester.pumpAndSettle();
      scroll.jumpTo(scroll.pixels + tester.getTopLeft(clip).dy - viewportTop);
      await tester.pumpAndSettle();
      expect(tester.getTopLeft(clip).dy, closeTo(viewportTop, .01));

      getFocusNodeForApp(tester, 'compact.app')!.requestFocus();
      await tester.pumpAndSettle();
      final image = tester.renderObject<RenderBox>(find.descendant(
        of: card, matching: find.byType(AppearanceSurface)).first);
      final artwork = Rect.fromPoints(image.localToGlobal(Offset.zero),
        image.localToGlobal(image.size.bottomRight(Offset.zero)));
      final clipper = tester.widget<ClipRect>(clip).clipper!;
      final bounds = tester.getRect(clip);
      final paintBounds = clipper.getClip(bounds.size).shift(bounds.topLeft);
      final glowExtent = TileGlowPainter.extent * (1 + focusScale);
      expect(paintBounds.top, closeTo(artwork.top - glowExtent, .01));
      expect(paintBounds.top, greaterThanOrEqualTo(viewportTop - .01));
      expect(paintBounds.bottom, greaterThanOrEqualTo(artwork.bottom + glowExtent - .01));
      final glow = find.descendant(of: card, matching: find.byWidgetPredicate(
        (widget) => widget is CustomPaint && widget.painter is TileGlowPainter));
      await expectGlowEdges(tester, artwork, tester.renderObject(glow),
        axis: Axis.vertical, distance: 12);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
    });
  }

  testWidgets('feed visibility is independent of the source app tile', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final settings = SettingsService(prefs);
    final appearance = AppearanceService(prefs);
    await appearance.set('focusPulse', false);
    final channel = FeedChannel()..data = [feed(1), feed(2)];
    final feeds = AppChannelsService(channel, settings);
    await settings.setSelectedAppChannels(['video.app:1']);
    await tester.runAsync(feeds.refresh);
    final apps = mkAppService();
    when(apps.applications).thenReturn([fakeApp(packageName: 'video.app')..hidden = true]);
    when(apps.launcherSections).thenReturn([appChannelsGroup()]);

    await _pumpWidgetWithProviders(tester, mkWallpaperService(), apps, settings,
        feeds: feeds, appearance: appearance);
    expect(find.text('Content 1/0'), findsOneWidget);
    expect(find.text('Content 2/0'), findsNothing);

    await settings.setSelectedAppChannels([]);
    await tester.pumpAndSettle();
    expect(find.byType(AppContentRow), findsNothing);

    await tester.pumpWidget(const SizedBox());
    feeds.dispose();
    settings.dispose();
    appearance.dispose();
    await channel.events.close();
  });

  testWidgets('feeds hide the group title and use supported local appearance', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final appearance = AppearanceService(prefs);
    await appearance.set('focusPulse', false);
    await appearance.set('sectionTitles', false);
    await appearance.set('aspectRatio', 1);
    final group = appChannelsGroup()..name = 'My recommendations';
    await appearance.setCategory(group.id, 'layout', 'grid');
    await appearance.setCategory(group.id, 'columns', 6);
    for (final entry in <String, dynamic>{'sectionTitles': true, 'sectionIcons': true,
      'size': 96, 'horizontalGap': 34, 'labelSize': 16, 'labelColor': 0xffffd54f,
      'radius': 20, 'sectionPadding': 24, 'sectionBackground': 0xff123456,
      'sectionOpacity': .35, 'sectionRadius': 32, 'sectionTitleSize': 40}.entries) {
      await appearance.setCategoryTile(group.id, entry.key, entry.value);
    }
    final feedSettings = SettingsService(prefs);
    final channel = FeedChannel()..data = [feed(1, count: 20)];
    final feeds = AppChannelsService(channel, feedSettings);
    await feedSettings.setSelectedAppChannels(['video.app:1']);
    await tester.runAsync(feeds.refresh);
    final apps = mkAppService();
    when(apps.applications).thenReturn([]);
    when(apps.launcherSections).thenReturn([group]);
    final settings = mkSettingsService();
    when(settings.selectedAppChannels).thenReturn(feedSettings.selectedAppChannels);
    await _pumpWidgetWithProviders(tester, mkWallpaperService(), apps, settings,
        feeds: feeds, appearance: appearance);
    expect(find.text('My recommendations'), findsNothing);
    expect(find.text('Feed 1 · video.app'), findsOneWidget);
    expect(tester.widget<Text>(find.text('Feed 1 · video.app')).style!.fontSize, 40);
    final headingIcon = find.byType(SectionHeadingIcon);
    expect(tester.widget<SectionHeadingIcon>(headingIcon).icon, SectionIcon.appFeeds);
    await appearance.setCategoryTitleIcon(group.id, SectionIcon.movies);
    await tester.pumpAndSettle();
    expect(tester.widget<SectionHeadingIcon>(headingIcon).icon, SectionIcon.movies);
    final container = tester.widget<Container>(find.byKey(const ValueKey('app-channels-group')));
    final decoration = container.decoration! as BoxDecoration;
    expect(decoration.color, const Color(0xff123456).withValues(alpha: .35));
    expect(decoration.borderRadius, BorderRadius.circular(32));
    expect(container.clipBehavior, Clip.none);
    expect(container.padding, const EdgeInsets.all(24));
    final viewport = tester.widget<ReorderingTileViewport>(find.descendant(
        of: find.byType(AppContentRow), matching: find.byType(ReorderingTileViewport)));
    expect(viewport.layout.mode, 'row');
    expect(viewport.layout.rows, 1);
    expect(viewport.layout.height, 96);
    expect(viewport.layout.width / viewport.layout.height, closeTo(16 / 9, .001));
    expect(viewport.layout.gapX, 34);
    final caption = tester.widget<Text>(find.text('Content 1/0'));
    expect(caption.style!.fontSize, 16);
    expect(caption.style!.color, const Color(0xffffd54f));
    await appearance.setCategoryTile(group.id, 'sectionTitleAligned', true);
    await tester.pumpAndSettle();
    final firstTile = find.descendant(
      of: find.byType(AppContentRow), matching: find.byType(InkWell)).first;
    expect(tester.getTopLeft(headingIcon).dx,
        closeTo(tester.getTopLeft(firstTile).dx, .01));
    double titleGap() => tester.getTopLeft(firstTile).dy - tester.getBottomLeft(headingIcon).dy;
    final originalGap = titleGap();
    await appearance.setCategoryTile(group.id, 'sectionTitleGap', 0);
    await tester.pumpAndSettle();
    expect(titleGap(), closeTo(originalGap - 8, .01));
    final restored = AppearanceService(prefs);
    expect(restored.tilesFor(group.id).values, appearance.tilesFor(group.id).values);
    restored.dispose();
    await appearance.setCategoryTile(group.id, 'sectionTitles', false);
    await tester.pumpAndSettle();
    expect(find.text('My recommendations'), findsNothing);
    expect(find.text('Feed 1 · video.app'), findsNothing);
    expect(headingIcon, findsNothing);
    expect(find.text('Content 1/0'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
    feeds.dispose(); feedSettings.dispose(); appearance.dispose(); await channel.events.close();
  });
  testWidgets('feed artwork stays above the viewport while focus scale shrinks', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final appearance = AppearanceService(prefs);
    await appearance.set('focusPulse', false);
    await appearance.set('focusScale', .5);
    final feedSettings = SettingsService(prefs);
    final channel = FeedChannel()..data = [feed(1, count: 5)];
    final feeds = AppChannelsService(channel, feedSettings);
    await feedSettings.setSelectedAppChannels(['video.app:1']);
    await tester.runAsync(feeds.refresh);
    final apps = mkAppService();
    when(apps.applications).thenReturn([]);
    when(apps.launcherSections).thenReturn([appChannelsGroup()]);
    final settings = mkSettingsService();
    when(settings.appSelectorTransitionAnimationEnabled).thenReturn(true);
    when(settings.appHighlightAnimationEnabled).thenReturn(true);
    when(settings.selectedAppChannels).thenReturn(feedSettings.selectedAppChannels);
    await _pumpWidgetWithProviders(tester, mkWallpaperService(), apps, settings,
        feeds: feeds, appearance: appearance);
    final cards = find.descendant(of: find.byType(AppContentRow), matching: find.byType(InkWell));
    expect(tester.widget<TileThemeOutline>(find.descendant(
        of: cards.first, matching: find.byType(TileThemeOutline))).pulse, isFalse);
    final oldLayer = find.descendant(of: cards.first, matching: find.byType(RaisedTile));
    tester.widget<InkWell>(cards.at(1)).focusNode!.requestFocus();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 16));
    expect(tester.widget<RaisedTile>(oldLayer).raised, isTrue,
        reason: 'The shrinking image must not jump under the viewport clip');
    expect(tester.widget<RaisedTile>(oldLayer).foreground, isFalse);
    await tester.pumpAndSettle();
    expect(tester.widget<RaisedTile>(oldLayer).raised, isFalse);
    await appearance.set('focusTransition', false);
    await tester.pumpAndSettle();
    final animation = find.descendant(of: cards.at(1), matching: find.byType(AnimatedContainer));
    expect(tester.widget<AnimatedContainer>(animation).duration, Duration.zero);
    await tester.pumpWidget(const SizedBox());
    feeds.dispose(); feedSettings.dispose(); appearance.dispose(); await channel.events.close();
  });
  testWidgets('three visited feeds retain nearby cards when reversing from bottom', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final appearance = AppearanceService(prefs);
    await appearance.set('focusPulse', false);
    await appearance.set('size', 180);
    final feedSettings = SettingsService(prefs);
    final channel = FeedChannel()
      ..data = List.generate(3, (i) => feed(i + 1, count: 20))
      ..posterResponse = () async => kTransparentImage;
    final feeds = AppChannelsService(channel, feedSettings);
    await feedSettings.setSelectedAppChannels(List.generate(3, (i) => 'video.app:${i + 1}'));
    await tester.runAsync(feeds.refresh);
    final apps = mkAppService();
    when(apps.applications).thenReturn([]);
    when(apps.launcherSections).thenReturn([appChannelsGroup()]);
    final settings = mkSettingsService();
    when(settings.selectedAppChannels).thenReturn(feedSettings.selectedAppChannels);
    await _pumpWidgetWithProviders(tester, mkWallpaperService(), apps, settings,
        feeds: feeds, appearance: appearance, pixelRatio: 2);
    for (var i = 0; i < 2; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pumpAndSettle();
    }
    final lastRow = find.byWidgetPredicate((w) => w is AppContentRow && w.channel?.id == 3);
    Set<Element> lastCards() => find.descendant(of: lastRow, matching: find.byType(InkWell)).evaluate().toSet();
    final initial = lastCards();
    expect(initial.length, greaterThan(1));
    for (final key in [LogicalKeyboardKey.arrowUp, LogicalKeyboardKey.arrowUp,
        LogicalKeyboardKey.arrowDown, LogicalKeyboardKey.arrowDown]) {
      await tester.sendKeyEvent(key);
      await tester.pumpAndSettle();
      expect(lastCards(), containsAll(initial),
          reason: 'Returning through three nearby feeds must not remount the warmed row');
    }
    await tester.pumpWidget(const SizedBox());
    feeds.dispose(); feedSettings.dispose(); appearance.dispose(); await channel.events.close();
  });
  for (final anchored in [true, false]) {
    for (final locale in [const Locale('en'), const Locale('ar')]) {
      testWidgets('feed navigation has one vertical scroll owner: $anchored ${locale.languageCode}', (tester) async {
        SharedPreferences.setMockInitialValues({});
        final prefs = await SharedPreferences.getInstance();
        final appearance = AppearanceService(prefs);
        await appearance.set('focusPulse', false);
        await appearance.set('sectionScroll', anchored ? 'anchored' : 'free');
        final feedSettings = SettingsService(prefs);
        final channel = FeedChannel()
          ..data = List.generate(6, (i) => feed(i + 1, count: 20, poster: 'content://poster/${i + 1}'))
          ..posterResponse = () async => kTransparentImage;
        final feeds = AppChannelsService(channel, feedSettings);
        await feedSettings.setSelectedAppChannels(List.generate(6, (i) => 'video.app:${i + 1}'));
        await tester.runAsync(feeds.refresh);
        final apps = mkAppService();
        when(apps.applications).thenReturn([]);
        when(apps.launcherSections).thenReturn([appChannelsGroup()]);
        final settings = mkSettingsService();
        when(settings.selectedAppChannels).thenReturn(feedSettings.selectedAppChannels);
        await _pumpWidgetWithProviders(tester, mkWallpaperService(), apps, settings,
            feeds: feeds, appearance: appearance, locale: locale, pixelRatio: 2);
        final outer = tester.widget<SingleChildScrollView>(find.byType(SingleChildScrollView).first).controller!;
        var starts = 0;
        void onActivity() { if (outer.position.isScrollingNotifier.value) starts++; }
        outer.position.isScrollingNotifier.addListener(onActivity);
        final requests = channel.requests.length;
        final staticArtwork = find.descendant(of: find.byType(AppContentRow), matching: find.byType(ClipRRect))
            .evaluate().map((element) => element.renderObject).toSet();
        var artworkPaints = 0;
        final previousPaintCallback = debugOnProfilePaint;
        debugOnProfilePaint = (renderObject) {
          previousPaintCallback?.call(renderObject);
          if (staticArtwork.contains(renderObject)) artworkPaints++;
        };
        addTearDown(() => debugOnProfilePaint = previousPaintCallback);
        for (final (key, id) in [
          (LogicalKeyboardKey.arrowDown, 2),
          (LogicalKeyboardKey.arrowDown, 3),
          (LogicalKeyboardKey.arrowUp, 2),
          (LogicalKeyboardKey.arrowUp, 1),
        ]) {
          starts = 0;
          final before = outer.offset;
          await tester.sendKeyEvent(key);
          final samples = [before];
          for (var frame = 0; frame < 16; frame++) {
            await tester.pump(const Duration(milliseconds: 16));
            samples.add(outer.offset);
          }
          expect(FocusManager.instance.primaryFocus?.context?.findAncestorWidgetOfExactType<AppContentRow>()?.channel?.id, id);
          expect(starts, lessThanOrEqualTo(1), reason: 'A single focus change must not restart vertical scrolling');
          final direction = (samples.last - before).sign;
          final distance = (samples.last - before).abs();
          if (distance > 1) {
            final firstMovement = samples.firstWhere((p) => (p - before).abs() > .01);
            expect((firstMovement - before).abs(), lessThan(distance * .1),
                reason: 'Vertical reveal must accelerate gently, without a first-frame lurch');
          }
          for (var i = 1; i < samples.length; i++) {
            expect((samples[i] - samples[i - 1]) * direction, greaterThanOrEqualTo(-0.01),
                reason: 'The row must move monotonically toward the new focus');
          }
          expect(outer.position.isScrollingNotifier.value, isFalse);
          final viewport = tester.getRect(find.byType(SingleChildScrollView).first);
          final row = tester.getRect(find.byWidgetPredicate((widget) =>
              widget is AppContentRow && widget.channel?.id == id));
          expect(row.top, greaterThanOrEqualTo(viewport.top - .01));
          expect(row.bottom, lessThanOrEqualTo(viewport.bottom + .01));
        }
        debugOnProfilePaint = previousPaintCallback;
        expect(artworkPaints, 0, reason: 'Scrolling and focus effects must reuse unchanged poster layers');
        // Moving across content must not move the anchored row up/down.
        final before = outer.offset;
        starts = 0;
        final forward = locale.languageCode == 'ar' ? LogicalKeyboardKey.arrowLeft : LogicalKeyboardKey.arrowRight;
        for (var i = 0; i < 12; i++) {
          await tester.sendKeyEvent(forward);
          await tester.pumpAndSettle();
          expect(outer.offset, closeTo(before, 0.01));
        }
        expect(starts, 0);
        // A new direction may arrive before the preceding scroll has finished.
        for (final key in [LogicalKeyboardKey.arrowDown, LogicalKeyboardKey.arrowDown, LogicalKeyboardKey.arrowUp]) {
          await tester.sendKeyEvent(key);
          for (var frame = 0; frame < 3; frame++) {
            await tester.pump(const Duration(milliseconds: 16));
          }
        }
        await tester.pumpAndSettle();
        expect(FocusManager.instance.primaryFocus?.context?.findAncestorWidgetOfExactType<AppContentRow>()?.channel?.id, 2);
        expect(channel.requests.length, requests);
        expect(tester.takeException(), isNull);
        outer.position.isScrollingNotifier.removeListener(onActivity);
        await tester.pumpWidget(const SizedBox());
        feeds.dispose(); feedSettings.dispose(); appearance.dispose(); await channel.events.close();
      });
    }
  }
  testWidgets('feed rows keep compact spacing without moving on focus', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final appearance = AppearanceService(prefs);
    await appearance.set('focusPulse', false);
    await appearance.set('sectionTitles', false);
    await appearance.set('sectionScroll', 'free');
    final feedSettings = SettingsService(prefs);
    final channel = FeedChannel()..data = [feed(1), feed(2)];
    final feeds = AppChannelsService(channel, feedSettings);
    await feedSettings.setSelectedAppChannels(['video.app:1', 'video.app:2']);
    await tester.runAsync(feeds.refresh);
    final apps = mkAppService();
    when(apps.applications).thenReturn([]);
    when(apps.launcherSections).thenReturn([appChannelsGroup()]);
    final settings = mkSettingsService();
    when(settings.selectedAppChannels).thenReturn(feedSettings.selectedAppChannels);
    await _pumpWidgetWithProviders(tester, mkWallpaperService(), apps, settings,
        feeds: feeds, appearance: appearance);
    final rows = find.byType(AppContentRow);
    final first = tester.getRect(rows.first);
    final second = tester.getRect(rows.last);
    // Includes two caption lines, section spacing and focus reserve.
    expect(second.top - first.top - 128, lessThanOrEqualTo(100));
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    expect(tester.getRect(rows.first), first);
    expect(tester.getRect(rows.last), second);
    await appearance.set('focusBorderStyle', 'glow');
    await appearance.set('focusScale', .2);
    final cards = find.byType(ContentPreviewCard);
    double gap() => tester.getTopLeft(cards.last).dy - tester.getBottomLeft(cards.first).dy;
    await appearance.set('sectionSpacing', 32);
    await tester.pumpAndSettle();
    var previous = gap();
    for (var spacing = 28; spacing >= 0; spacing -= 4) {
      await appearance.set('sectionSpacing', spacing);
      await tester.pumpAndSettle();
      expect(gap(), lessThan(previous - .01), reason: 'spacing $spacing');
      previous = gap();
    }
    expect(gap(), greaterThanOrEqualTo(0));
    // The largest preview and scale must still fit a narrow TV window.
    await appearance.set('size', 256);
    await appearance.set('focusScale', .5);
    await appearance.set('focusBorderStyle', 'glow');
    await _pumpWidgetWithProviders(tester, mkWallpaperService(), apps, settings,
        feeds: feeds, appearance: appearance, pixelRatio: 4);
    final firstCard = find.descendant(of: rows.first,
        matching: find.byType(InkWell)).first;
    tester.widget<InkWell>(firstCard).focusNode!.requestFocus();
    await tester.pumpAndSettle();
    final image = tester.renderObject<RenderBox>(find.descendant(of: firstCard,
        matching: find.byType(ClipRRect)).first);
    final painted = Rect.fromPoints(image.localToGlobal(Offset.zero),
        image.localToGlobal(image.size.bottomRight(Offset.zero)));
    final viewport = tester.getRect(find.ancestor(of: firstCard,
        matching: find.byType(SingleChildScrollView)).last);
    expect(painted.left, greaterThanOrEqualTo(viewport.left));
    expect(painted.right, lessThanOrEqualTo(viewport.right));
    expect(painted.left - 24, greaterThanOrEqualTo(viewport.left));
    expect(painted.right + 24, lessThanOrEqualTo(viewport.right));
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
    feeds.dispose(); feedSettings.dispose(); appearance.dispose();
    await channel.events.close();
  });

  for (final (locale, watchNext) in [
    for (final locale in [const Locale('en'), const Locale('ar')])
      for (final watchNext in [false, true]) (locale, watchNext),
  ]) {
    testWidgets('feed arrows keep the focused card visible on every repeat ${locale.languageCode} watchNext=$watchNext', (tester) async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      final appearance = AppearanceService(prefs);
      await appearance.set('size', 160);
      await appearance.set('focusPulse', false);
      final settings = SettingsService(prefs);
      final channel = FeedChannel()..data = [feed(1, count: 12)];
      final feeds = AppChannelsService(channel, settings);
      addTearDown(() async {
        feeds.dispose();
        settings.dispose();
        appearance.dispose();
        await channel.events.close();
      });
      await settings.setSelectedAppChannels(['video.app:1']);
      await tester.runAsync(feeds.refresh);
      final apps = mkAppService();
      when(apps.applications).thenReturn([]);
      when(apps.launcherSections).thenReturn(watchNext ? [] : [appChannelsGroup()]);
      final homeSettings = mkSettingsService();
      when(homeSettings.selectedAppChannels).thenReturn(settings.selectedAppChannels);
      final watch = mkWatchNextService();
      final programs = feeds.channels.first.programs;
      if (watchNext) {
        when(homeSettings.showContinueWatching).thenReturn(true);
        when(homeSettings.hiddenWatchNextProgramIds).thenReturn([]);
        when(homeSettings.hiddenWatchNextPackages).thenReturn([]);
        when(homeSettings.continueWatchingShowProgress).thenReturn(false);
        when(homeSettings.continueWatchingShowDescription).thenReturn(false);
        when(homeSettings.continueWatchingMaxItems).thenReturn(15);
        when(watch.hasPermission).thenReturn(true);
        when(watch.programs).thenReturn(programs);
        for (final program in programs) {
          when(watch.launch(program)).thenAnswer((_) async => true);
        }
      }
      await _pumpWidgetWithProviders(tester, mkWallpaperService(), apps,
          homeSettings, feeds: feeds, watchNext: watch, appearance: appearance, locale: locale,
          pixelRatio: 2);
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pumpAndSettle();

      final row = find.byType(ContentPreviewRow);
      final scroll = tester.state<ScrollableState>(find.descendant(
        of: row,
        matching: find.byType(Scrollable),
      )).position;
      final focus = CategoryFocus.maybeOf(tester.element(row))!;
      final rtl = locale.languageCode == 'ar';
      final forward = rtl ? LogicalKeyboardKey.arrowLeft : LogicalKeyboardKey.arrowRight;
      final backward = rtl ? LogicalKeyboardKey.arrowRight : LogicalKeyboardKey.arrowLeft;
      final viewport = tester.getRect(find.descendant(
        of: row, matching: find.byType(Scrollable),
      ));
      var index = 0;
      var sampledMotion = false;
      for (final (key, presses) in [(forward, 13), (backward, 13), (forward, 9), (backward, 9)]) {
        final step = key == forward ? 1 : -1;
        var edgeSteps = 0;
        for (var press = 0; press < presses; press++) {
          final before = scroll.pixels;
          if (press == 0) {
            await tester.sendKeyDownEvent(key);
          } else {
            await tester.sendKeyRepeatEvent(key);
          }
          index = (index + step).clamp(0, 11);
          await tester.pump(const Duration(milliseconds: 16));
          final id = (100 + index).toString();
          expect(focus.nodeFor(id)?.hasPrimaryFocus, isTrue);
          final card = tester.getRect(find.byWidgetPredicate(
            (w) => w is ContentPreviewCard && w.program.id.toString() == id,
          ));
          expect(card.left, greaterThanOrEqualTo(viewport.left - .01));
          expect(card.right, lessThanOrEqualTo(viewport.right + .01));
          if (!sampledMotion && scroll.isScrollingNotifier.value) {
            final start = scroll.pixels;
            await tester.pump(const Duration(milliseconds: 64));
            expect(scroll.pixels, greaterThan(start));
            expect(scroll.isScrollingNotifier.value, isTrue);
            await tester.sendKeyEvent(LogicalKeyboardKey.select);
            if (watchNext) {
              verify(watch.launch(programs[index])).called(1);
            } else {
              expect(channel.launches.last, ('video://watch/1/$index', 'video.app'));
            }
            sampledMotion = true;
          }
          if ((scroll.pixels - before).abs() > .5) {
            edgeSteps++;
            if (key == LogicalKeyboardKey.arrowRight) {
              expect(card.right, closeTo(viewport.right, .01));
            } else {
              expect(card.left, closeTo(viewport.left, .01));
            }
          }
        }
        expect(edgeSteps, greaterThan(1));
        await tester.sendKeyUpEvent(key);
      }
      expect(sampledMotion, isTrue);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
    });
  }

  for (final locale in [const Locale('en'), const Locale('ar')]) {
    testWidgets('feed glow fits after horizontal scrolling ${locale.languageCode}', (tester) async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      final appearance = AppearanceService(prefs);
      for (final entry in <String, dynamic>{
        'size': 160, 'focusScale': .5, 'focusBorderStyle': 'glow',
        'focusPulse': false, 'sectionScroll': 'free',
      }.entries) { await appearance.set(entry.key, entry.value); }
      final settings = SettingsService(prefs);
      final channel = FeedChannel()..data = [feed(1, count: 6)];
      final feeds = AppChannelsService(channel, settings);
      await settings.setSelectedAppChannels(['video.app:1']);
      await tester.runAsync(feeds.refresh);
      final apps = mkAppService();
      when(apps.applications).thenReturn([]);
      when(apps.launcherSections).thenReturn([appChannelsGroup()]);
      final homeSettings = mkSettingsService();
      when(homeSettings.selectedAppChannels).thenReturn(settings.selectedAppChannels);
      await _pumpWidgetWithProviders(tester, mkWallpaperService(), apps,
          homeSettings, feeds: feeds, appearance: appearance, locale: locale,
          pixelRatio: 2);
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pumpAndSettle();
      for (var i = 0; i < 6; i++) {
        final card = find.descendant(of: find.byType(AppContentRow),
            matching: find.byWidgetPredicate((w) =>
                w is InkWell && w.focusNode?.hasFocus == true));
        final box = tester.renderObject<RenderBox>(find.descendant(
            of: card, matching: find.byType(ClipRRect)).first);
        final painted = Rect.fromPoints(box.localToGlobal(Offset.zero),
            box.localToGlobal(box.size.bottomRight(Offset.zero))).inflate(24);
        final viewport = tester.getRect(find.ancestor(of: card,
            matching: find.byType(SingleChildScrollView)).last);
        expect(painted.left, greaterThanOrEqualTo(viewport.left - .01));
        expect(painted.right, lessThanOrEqualTo(viewport.right + .01));
        if (i < 5) {
          await tester.sendKeyEvent(locale.languageCode == 'ar'
              ? LogicalKeyboardKey.arrowLeft : LogicalKeyboardKey.arrowRight);
          await tester.pumpAndSettle();
        }
      }
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
      feeds.dispose(); settings.dispose(); appearance.dispose();
      await channel.events.close();
    });
  }

  testWidgets('memory saving releases only a paused Home with no open panel', (tester) async {
    const events = MethodChannel('me.efesser.flauncher/event_home');
    const methods = MethodChannel('me.efesser.flauncher/method');
    final messenger = tester.binding.defaultBinaryMessenger;
    final replies = <dynamic>[];
    messenger.setMockMethodCallHandler(events, (_) async => null);
    messenger.setMockMethodCallHandler(methods, (call) async {
      if (call.method == 'releaseHiddenHome') replies.add(call.arguments);
      return null;
    });
    addTearDown(() => messenger.setMockMethodCallHandler(events, null));
    addTearDown(() => messenger.setMockMethodCallHandler(methods, null));
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final settings = SettingsService(prefs);
    final appearance = AppearanceService(prefs);
    addTearDown(settings.dispose);
    addTearDown(appearance.dispose);
    final apps = mkAppService();
    when(apps.launcherSections).thenReturn([]);
    when(apps.isDefaultLauncher()).thenAnswer((_) async => true);
    var busy = true;
    await _pumpWidgetWithProviders(tester, mkWallpaperService(), apps, settings,
      appearance: appearance, useLauncherApp: true, backgroundOperationBusy: () => busy,
      initialPump: Duration.zero);
    Future<void> request() async {
      await messenger.handlePlatformMessage(events.name,
        const StandardMethodCodec().encodeSuccessEnvelope({'releaseHiddenHome': 17}), (_) {});
      await tester.idle();
    }
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
    await request();
    expect(replies, isEmpty);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await settings.setMemorySaverEnabled(true);
    await request();
    expect(replies, isEmpty);
    final navigator = tester.state<NavigatorState>(find.byType(Navigator).first);
    navigator.push(MaterialPageRoute<void>(builder: (_) => const SizedBox()));
    await tester.pump();
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
    await request();
    expect(replies, isEmpty);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    navigator.pop();
    await tester.pumpAndSettle();
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
    final diagnostics = DiagnosticsStore.instance;
    addTearDown(diagnostics.discardRecording);
    diagnostics.startRecording();
    await request();
    diagnostics.finishRecording();
    await request();
    expect(replies, isEmpty);
    diagnostics.discardRecording();
    await request();
    expect(replies.single, {'token': 17, 'busy': true});
    busy = false;
    await request();
    expect(replies.last, {'token': 17, 'busy': false});
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('All applications opens the settings list and Back closes it after details', (tester) async {
    const channel = MethodChannel('cutelauncher/remote_panel');
    final messenger = tester.binding.defaultBinaryMessenger;
    final calls = <String>[];
    messenger.setMockMethodCallHandler(channel, (call) async {
      calls.add(call.method);
      return null;
    });
    addTearDown(() => messenger.setMockMethodCallHandler(channel, null));

    SharedPreferences.setMockInitialValues({});
    final settings = SettingsService(await SharedPreferences.getInstance());
    addTearDown(settings.dispose);
    final app = fakeApp(packageName: 'example.video', name: 'Example Video');
    final allApps = Category(id: 81, name: 'Renamed apps', visible: false)
      ..systemKey = 'all_apps'
      ..applications.add(app);
    final apps = mkAppService() as MockAppsService;
    when(apps.categories).thenReturn([allApps]);
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider<SettingsService>.value(value: settings),
          ChangeNotifierProvider<AppsService>.value(value: apps),
        ],
        child: const FLauncherApp(remotePanel: true, allApps: true),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(FLauncher), findsNothing);
    expect(find.text('All applications'), findsOneWidget);
    expect(find.text(app.name), findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    expect(Focus.of(tester.element(find.text(app.name))).hasPrimaryFocus, isTrue);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(find.byType(ApplicationInfoPanel), findsOneWidget);

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.byType(ApplicationInfoPanel), findsNothing);
    expect(find.text(app.name), findsOneWidget);
    expect(calls, isEmpty);

    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(calls, ['close']);
    expect(allApps.visible, isFalse);
  });

  testWidgets('All applications uses one night filter over another window', (tester) async {
    const nightChannel = MethodChannel('cutelauncher/night');
    const panelEvents = MethodChannel('cutelauncher/night_panel_state');
    const tcl = MethodChannel('cutelauncher/tcl_blue_light');
    final messenger = tester.binding.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(nightChannel, (_) async =>
        {'permission': true, 'visible': true, 'presentationReady': true});
    messenger.setMockMethodCallHandler(panelEvents, (_) async => null);
    messenger.setMockMethodCallHandler(tcl, (_) async => {'status': 'unsupported'});
    addTearDown(() {
      for (final channel in [nightChannel, panelEvents, tcl]) {
        messenger.setMockMethodCallHandler(channel, null);
      }
    });

    SharedPreferences.setMockInitialValues({
      nightModeKey: jsonEncode(const NightModeConfiguration(
        enabled: true, dim: 50, warmth: 0, tclScheduled: false,
      ).toJson()),
    });
    final prefs = await SharedPreferences.getInstance();
    final capture = GlobalKey();
    final apps = mkAppService();
    when(apps.categories).thenReturn([]);
    await tester.pumpWidget(MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => SettingsService(prefs)),
        ChangeNotifierProvider<AppsService>.value(value: apps),
        ChangeNotifierProvider(create: (_) => NightModeService(prefs, remotePanel: true)),
      ],
      child: RepaintBoundary(key: capture, child: const FLauncherApp(remotePanel: true, allApps: true)),
    ));
    await tester.pumpAndSettle();

    // Sample the brightest text pixel before Android composites its own filter.
    Future<int> titleRed() async {
      final rect = tester.getRect(find.text('All applications'));
      final boundary = capture.currentContext!.findRenderObject()! as RenderRepaintBoundary;
      return (await tester.runAsync(() async {
        final image = await boundary.toImage();
        try {
          final bytes = (await image.toByteData(format: ui.ImageByteFormat.rawRgba))!;
          var red = 0;
          for (var y = rect.top.ceil(); y < rect.bottom.floor(); y++) {
            for (var x = rect.left.ceil(); x < rect.right.floor(); x++) {
              final value = bytes.getUint8(4 * (y * image.width + x));
              if (value > red) red = value;
            }
          }
          return red;
        } finally {
          image.dispose();
        }
      }))!;
    }

    Future<void> nativeState({required bool visible, bool excluded = false}) async {
      await messenger.handlePlatformMessage(panelEvents.name,
          const StandardMethodCodec().encodeSuccessEnvelope({
            'visible': visible, 'excluded': excluded, 'presentationReady': true,
          }), (_) {});
      await tester.pumpAndSettle();
    }

    final underSystemFilter = await titleRed();
    await nativeState(visible: false, excluded: true);
    final unfiltered = await titleRed();
    expect(unfiltered, greaterThan(200));
    expect(underSystemFilter, unfiltered);
    await nativeState(visible: false);
    expect(await titleRed(), closeTo(unfiltered / 2, 1));
    await nativeState(visible: true);
    expect(await titleRed(), unfiltered);
    final night = tester.element(find.byType(FLauncherApp)).read<NightModeService>();
    await night.configure(night.configuration.copyWith(enabled: false));
    await nativeState(visible: false);
    expect(await titleRed(), unfiltered);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('Back returns to the first card of the focused feed', (tester) async {
    const homeEvents = MethodChannel('me.efesser.flauncher/event_home');
    final messenger = tester.binding.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(homeEvents, (_) async => null);
    addTearDown(() => messenger.setMockMethodCallHandler(homeEvents, null));
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final appearance = AppearanceService(prefs);
    await appearance.set('focusPulse', false);
    final settings = SettingsService(prefs);
    await settings.setBackButtonAction(BACK_BUTTON_ACTION_FIRST_FEED_CARD);
    await settings.setSelectedAppChannels(['video.app:1', 'video.app:2']);
    final channel = FeedChannel()..data = [feed(1, count: 20), feed(2, count: 20)];
    final feeds = AppChannelsService(channel, settings);
    addTearDown(() async {
      feeds.dispose();
      settings.dispose();
      appearance.dispose();
      await channel.events.close();
    });
    await tester.runAsync(feeds.refresh);
    final apps = mkAppService();
    when(apps.isDefaultLauncher()).thenAnswer((_) async => true);
    when(apps.applications).thenReturn([]);
    when(apps.launcherSections).thenReturn([appChannelsGroup()]);
    await _pumpWidgetWithProviders(tester, mkWallpaperService(), apps, settings,
      feeds: feeds, appearance: appearance, pixelRatio: 2, useLauncherApp: true);

    final secondFeed = find.byWidgetPredicate((w) => w is AppContentRow && w.channel?.id == 2);
    final focus = CategoryFocus.maybeOf(tester.element(secondFeed))!;
    final firstFeed = find.byWidgetPredicate((w) => w is AppContentRow && w.channel?.id == 1);
    final otherFocus = CategoryFocus.maybeOf(tester.element(firstFeed))!;
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    if (!focus.hasFocus) {
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pumpAndSettle();
    }
    expect(focus.hasFocus, isTrue);

    Future<void> scrollFeed() async {
      for (var i = 0; i < 12; i++) {
        await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
        await tester.pumpAndSettle();
      }
      expect(focus.lastPackage, '212');
      expect(focus.scrollController.offset, greaterThan(0));
    }

    await scrollFeed();
    final otherSelection = otherFocus.lastPackage;
    final navigator = Navigator.of(tester.element(find.byType(FLauncher)));
    unawaited(navigator.push<void>(MaterialPageRoute(
      builder: (_) => const Scaffold(body: Text('Nested route')),
    )));
    await tester.pumpAndSettle();
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.text('Nested route'), findsNothing);
    expect(focus.lastPackage, '212');

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(focus.hasFocus, isTrue);
    expect(focus.lastPackage, '200');
    expect(focus.scrollController.offset, 0);
    expect(otherFocus.lastPackage, otherSelection);

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(focus.hasFocus, isTrue);
    expect(focus.lastPackage, '200');

    await scrollFeed();
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(focus.hasFocus, isTrue);
    expect(focus.lastPackage, '200');
    expect(focus.scrollController.offset, 0);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
  });

  for (final (layout, rows) in [
    (CategoryType.row, 1),
    (CategoryType.row, 2),
    (CategoryType.grid, 2),
    (CategoryType.grid, 0),
  ]) {
    testWidgets('Back returns to the first app in the current section: $layout, $rows rows', (tester) async {
      const homeEvents = MethodChannel('me.efesser.flauncher/event_home');
      final messenger = tester.binding.defaultBinaryMessenger;
      messenger.setMockMethodCallHandler(homeEvents, (_) async => null);
      addTearDown(() => messenger.setMockMethodCallHandler(homeEvents, null));
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      final appearance = AppearanceService(prefs);
      final settings = SettingsService(prefs);
      addTearDown(appearance.dispose);
      addTearDown(settings.dispose);
      await appearance.set('focusPulse', false);
      await settings.setBackButtonAction(BACK_BUTTON_ACTION_FIRST_FEED_CARD);
      final other = Category(id: 76, name: 'Other apps', type: CategoryType.row)
        ..applications.add(fakeApp(packageName: 'back.other'));
      final section = Category(
        id: 77, name: 'Current apps', type: layout, columnsCount: 4,
      )..applications.addAll(List.generate(40, (i) => fakeApp(packageName: 'back.$i')));
      final isGrid = layout == CategoryType.grid;
      if (isGrid) {
        await appearance.setCategory(section.id, 'maxRows', rows);
      } else {
        await appearance.setTapeRows(section.id, rows);
      }
      final apps = mkAppService();
      when(apps.isDefaultLauncher()).thenAnswer((_) async => true);
      when(apps.launcherSections).thenReturn([other, section]);
      await _pumpWidgetWithProviders(tester, mkWallpaperService(), apps, settings,
        appearance: appearance, pixelRatio: 2, useLauncherApp: true);

      final viewport = find.descendant(
        of: find.byKey(ValueKey(section.id.toString())),
        matching: find.byType(ReorderingTileViewport),
      );
      final inner = tester.state<ScrollableState>(find.descendant(
        of: viewport, matching: find.byType(Scrollable),
      ).first).position;
      final outer = tester.getRect(find.byType(SingleChildScrollView).first);
      getFocusNodeForApp(tester, 'back.0')!.requestFocus();
      await tester.pumpAndSettle();

      for (final back in <Future<void> Function()>[
        () async { await tester.binding.handlePopRoute(); },
        () async { await tester.sendKeyEvent(LogicalKeyboardKey.escape); },
      ]) {
        for (var i = 0; i < (isGrid ? 6 : 12); i++) {
          await tester.sendKeyEvent(isGrid
              ? LogicalKeyboardKey.arrowDown : LogicalKeyboardKey.arrowRight);
          await tester.pumpAndSettle();
        }
        if (!isGrid && rows > 1) {
          await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
          await tester.pumpAndSettle();
        }
        final selected = isGrid ? 24 : (rows > 1 ? 32 : 12);
        expect(isAppCardFocused(tester, 'back.$selected'), isTrue);
        if (rows != 0) expect(inner.pixels, greaterThan(0));

        await back();
        await tester.pumpAndSettle();
        expect(isAppCardFocused(tester, 'back.0'), isTrue);
        expect(inner.pixels, 0);
        final first = getFocusNodeForApp(tester, 'back.0')!.rect;
        expect(first.top, greaterThanOrEqualTo(outer.top - .1));
        expect(first.bottom, lessThanOrEqualTo(outer.bottom + .1));
      }
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
    });
  }

  testWidgets('Back resets the current card and walks up through each section and feed', (tester) async {
    const homeEvents = MethodChannel('me.efesser.flauncher/event_home');
    final messenger = tester.binding.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(homeEvents, (_) async => null);
    addTearDown(() => messenger.setMockMethodCallHandler(homeEvents, null));
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final appearance = AppearanceService(prefs);
    final settings = SettingsService(prefs);
    final channel = FeedChannel()..data = [feed(1), feed(2, count: 20), feed(3, count: 0)];
    final feeds = AppChannelsService(channel, settings);
    addTearDown(() async {
      feeds.dispose();
      settings.dispose();
      appearance.dispose();
      await channel.events.close();
    });
    await appearance.set('focusPulse', false);
    await appearance.setCategory(75, 'maxRows', 2);
    await settings.setBackButtonAction(BACK_BUTTON_ACTION_SECTION_START_THEN_UP);
    await settings.setSelectedAppChannels(['video.app:2', 'video.app:3', 'video.app:1']);
    await settings.setShowContinueWatching(true);
    await settings.setContinueWatchingOrder(2);
    await tester.runAsync(feeds.refresh);

    final top = Category(id: 71, name: 'Top', type: CategoryType.row)
      ..applications.add(fakeApp(packageName: 'back.top'));
    final hidden = Category(id: 72, name: 'Hidden', visible: false)
      ..applications.add(fakeApp(packageName: 'back.hidden'));
    final empty = Category(id: 73, name: 'Empty');
    final grid = Category(id: 75, name: 'Grid', type: CategoryType.grid, columnsCount: 4)
      ..applications.addAll(List.generate(20, (i) => fakeApp(packageName: 'back.grid.$i')));
    final apps = mkAppService();
    when(apps.isDefaultLauncher()).thenAnswer((_) async => true);
    when(apps.applications).thenReturn([...top.applications, ...grid.applications]);
    when(apps.launcherSections).thenReturn([
      top, appChannelsGroup(), hidden, empty, LauncherSpacer(id: 74, height: 80), grid,
    ]);
    final watch = mkWatchNextService();
    when(watch.hasPermission).thenReturn(true);
    when(watch.programs).thenReturn([
      WatchNextProgram.fromMap({'id': 1, 'packageName': 'video.app', 'title': 'Continue'}),
    ]);
    await _pumpWidgetWithProviders(tester, mkWallpaperService(), apps, settings,
      feeds: feeds, watchNext: watch, appearance: appearance, pixelRatio: 2, useLauncherApp: true);

    CategoryFocusController focusOf(Finder finder) =>
        CategoryFocus.maybeOf(tester.element(finder))!;
    Finder feedRow(int id) =>
        find.byWidgetPredicate((w) => w is AppContentRow && w.channel?.id == id);
    final upperFeed = focusOf(feedRow(2));
    final lowerFeed = focusOf(feedRow(1));
    final watchFocus = focusOf(find.byType(ContinueWatchingRow));
    final gridFocus = focusOf(find.byKey(const ValueKey('75')));

    Future<void> press(LogicalKeyboardKey key) async {
      await tester.sendKeyEvent(key);
      await tester.pumpAndSettle();
    }

    Future<void> back() async {
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
    }

    await press(LogicalKeyboardKey.arrowDown);
    expect(upperFeed.hasFocus, isTrue);
    for (var i = 0; i < 12; i++) {
      await press(LogicalKeyboardKey.arrowRight);
    }
    expect(upperFeed.lastPackage, '212');
    expect(upperFeed.scrollController.offset, greaterThan(0));
    for (var i = 0; i < 4; i++) {
      await press(LogicalKeyboardKey.arrowDown);
    }
    for (var i = 0; i < 3; i++) {
      await press(LogicalKeyboardKey.arrowLeft);
    }
    expect(isAppCardFocused(tester, 'back.grid.0'), isTrue);
    for (var i = 0; i < 4; i++) {
      await press(LogicalKeyboardKey.arrowDown);
    }
    expect(isAppCardFocused(tester, 'back.grid.16'), isTrue);
    final gridViewport = find.descendant(
      of: find.byKey(const ValueKey('75')),
      matching: find.byType(ReorderingTileViewport),
    );
    final gridScroll = tester.state<ScrollableState>(find.descendant(
      of: gridViewport, matching: find.byType(Scrollable),
    ).first).position;
    expect(gridScroll.pixels, greaterThan(0));

    await back();
    expect(gridFocus.hasFocus, isTrue);
    expect(isAppCardFocused(tester, 'back.grid.0'), isTrue);
    expect(gridScroll.pixels, 0);
    await press(LogicalKeyboardKey.escape);
    expect(watchFocus.hasFocus, isTrue);
    expect(watchFocus.lastPackage, '1');
    await back();
    expect(lowerFeed.hasFocus, isTrue);
    expect(lowerFeed.lastPackage, '100');
    await back();
    expect(upperFeed.hasFocus, isTrue);
    expect(upperFeed.lastPackage, '200');
    expect(upperFeed.scrollController.offset, 0);
    await back();
    expect(isAppCardFocused(tester, 'back.top'), isTrue);
    await back();
    expect(isAppCardFocused(tester, 'back.top'), isTrue);
    await press(LogicalKeyboardKey.arrowUp);
    expect(isSettingsIconFocused(tester), isTrue);
    await back();
    expect(isSettingsIconFocused(tester), isTrue);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('each compact spacing step brings default app rows closer', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final appearance = AppearanceService(await SharedPreferences.getInstance());
    for (final key in ['size', 'focusEffect', 'focusScale', 'focusBorderStyle']) {
      await appearance.set(key, LauncherDefaults.appearance[key]);
    }
    await appearance.set('focusPulse', false);
    final apps = mkAppService();
    final top = fakeCategory(name: 'Top', type: CategoryType.row)
      ..applications.add(fakeApp(packageName: 'top.app'));
    final bottom = fakeCategory(name: 'Bottom', type: CategoryType.row)
      ..applications.add(fakeApp(packageName: 'bottom.app'));
    when(apps.applications).thenReturn([...top.applications, ...bottom.applications]);
    when(apps.launcherSections).thenReturn([top, bottom]);
    await _pumpWidgetWithProviders(tester, mkWallpaperService(), apps, mkSettingsService(),
      appearance: appearance);

    double gap() => tester.getTopLeft(find.byKey(const ValueKey('bottom.app'))).dy -
        tester.getBottomLeft(find.byKey(const ValueKey('top.app'))).dy;
    final defaultGap = gap();
    var previous = defaultGap;
    for (var spacing = 52; spacing >= 0; spacing -= 4) {
      await appearance.set('sectionSpacing', spacing);
      await tester.pumpAndSettle();
      expect(gap(), lessThan(previous - .01), reason: 'spacing $spacing');
      previous = gap();
    }
    expect(gap(), closeTo(defaultGap - 56, .001));
    for (final package in ['top.app', 'bottom.app']) {
      getFocusNodeForApp(tester, package)!.requestFocus();
      await tester.pumpAndSettle();
      final card = find.byKey(ValueKey(package));
      final section = find.ancestor(of: card, matching: find.byType(HomeSection));
      final clip = tester.getRect(find.descendant(of: section, matching: find.byType(ClipRect)).first);
      final image = tester.renderObject<RenderBox>(find.descendant(
        of: card, matching: find.byType(AppearanceSurface)).first);
      final artwork = Rect.fromPoints(image.localToGlobal(Offset.zero),
          image.localToGlobal(image.size.bottomRight(Offset.zero)));
      final glowExtent = TileGlowPainter.extent * artwork.height / image.size.height;
      expect(artwork.top - glowExtent, greaterThanOrEqualTo(clip.top - .01));
      expect(artwork.bottom + glowExtent, lessThanOrEqualTo(clip.bottom + .01));
      final glow = find.descendant(of: card, matching: find.byWidgetPredicate(
          (widget) => widget is CustomPaint && widget.painter is TileGlowPainter));
      await expectGlowEdges(tester, artwork, tester.renderObject(glow),
          axis: Axis.vertical);
    }
    await tester.pumpWidget(const SizedBox());
    appearance.dispose();
  });

  testWidgets('all home section backgrounds share the same gap', (tester) async {
    const backgroundColor = Color(0xff123456);
    SharedPreferences.setMockInitialValues({
      'tile_appearance': '{"sectionSpacing":56,"sectionScroll":"free",'
          '"sectionBackground":${backgroundColor.toARGB32()},'
          '"sectionRadius":16,"size":64,"focusPulse":false}',
    });
    final prefs = await SharedPreferences.getInstance();
    final appearance = AppearanceService(prefs);
    final settings = SettingsService(prefs);
    final channel = FeedChannel()..data = [feed(1), feed(2)];
    final feeds = AppChannelsService(channel, settings);
    final watch = mkWatchNextService();
    addTearDown(() async {
      watch.dispose();
      feeds.dispose();
      settings.dispose();
      appearance.dispose();
      await channel.events.close();
    });
    await settings.setSelectedAppChannels(['video.app:1', 'video.app:2']);
    await settings.setShowContinueWatching(true);
    await settings.setContinueWatchingOrder(2);
    when(watch.hasPermission).thenReturn(true);
    when(watch.programs).thenReturn([
      WatchNextProgram.fromMap({'id': 1, 'title': 'Movie'}),
    ]);
    await tester.runAsync(feeds.refresh);
    final apps = mkAppService();
    final sections = [
      for (final (index, name) in ['TV', 'Tools', 'Games'].indexed)
        fakeCategory(name: name, order: index + 1)
          ..applications.add(fakeApp(packageName: 'test.app.$index')),
    ];
    when(apps.applications).thenReturn([
      for (final section in sections) ...section.applications,
    ]);
    when(apps.launcherSections).thenReturn([appChannelsGroup(), ...sections]);
    await _pumpWidgetWithProviders(
      tester, mkWallpaperService(), apps, settings,
      appearance: appearance, feeds: feeds, watchNext: watch, pixelRatio: 2,
    );

    final backgrounds = find.byWidgetPredicate((widget) =>
        widget is DecoratedBox &&
        widget.decoration is BoxDecoration &&
        (widget.decoration as BoxDecoration).color == backgroundColor);
    expect(backgrounds, findsNWidgets(5));
    List<double> backgroundGaps() {
      final bounds = [for (var index = 0; index < 5; index++)
        tester.getRect(backgrounds.at(index))];
      return [for (var index = 1; index < bounds.length; index++)
        bounds[index].top - bounds[index - 1].bottom];
    }

    final feedRows = find.byType(AppContentRow);
    double feedRowPitch() {
      double cardTop(int row) => tester.getTopLeft(find.descendant(
        of: feedRows.at(row), matching: find.byType(ContentPreviewCard),
      ).first).dy;
      return cardTop(1) - cardTop(0);
    }

    expect(backgroundGaps(), everyElement(closeTo(24, .001)));
    final rowPitch = feedRowPitch();
    await appearance.set('sectionSpacing', 80);
    await tester.pumpAndSettle();
    expect(backgroundGaps(), everyElement(closeTo(48, .001)));
    expect(feedRowPitch(), closeTo(rowPitch + 24, .001));
    await appearance.set('sectionSpacing', 32);
    await tester.pumpAndSettle();
    expect(backgroundGaps(), everyElement(closeTo(0, .001)));
    expect(feedRowPitch(), closeTo(rowPitch - 24, .001));
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('compact section spacing brings apps and feeds closer', (tester) async {
    SharedPreferences.setMockInitialValues({
      'tile_appearance': '{"sectionGap":0,"sectionScroll":"free",'
          '"sectionTitles":false,"labels":"none","focusScale":0,"focusPulse":false}',
    });
    final prefs = await SharedPreferences.getInstance();
    final appearance = AppearanceService(prefs);
    final feedSettings = SettingsService(prefs);
    final channel = FeedChannel()..data = [feed(1)];
    final feeds = AppChannelsService(channel, feedSettings);
    await feedSettings.setSelectedAppChannels(['video.app:1']);
    await tester.runAsync(feeds.refresh);
    final apps = mkAppService();
    final top = fakeCategory(name: 'Top', order: 0)
      ..applications.add(fakeApp(packageName: 'top.app'));
    final bottom = fakeCategory(name: 'Bottom', order: 2)
      ..applications.add(fakeApp(packageName: 'bottom.app'));
    when(apps.applications).thenReturn([...top.applications, ...bottom.applications]);
    when(apps.launcherSections).thenReturn([top, appChannelsGroup(), bottom]);
    final settings = mkSettingsService();
    when(settings.selectedAppChannels).thenReturn(feedSettings.selectedAppChannels);
    await _pumpWidgetWithProviders(tester, mkWallpaperService(), apps, settings,
      feeds: feeds, appearance: appearance);

    final upperApp = find.byKey(const ValueKey('top.app'));
    final lowerApp = find.byKey(const ValueKey('bottom.app'));
    final feedCard = find.byType(ContentPreviewCard).first;
    double gapToFeed() =>
        tester.getTopLeft(feedCard).dy - tester.getBottomLeft(upperApp).dy;
    double gapFromFeed() =>
        tester.getTopLeft(lowerApp).dy - tester.getBottomLeft(feedCard).dy;
    final legacyGapToFeed = gapToFeed();
    final legacyGapFromFeed = gapFromFeed();
    await appearance.resetFields(['sectionGap', 'sectionSpacing']);
    await tester.pumpAndSettle();
    expect(gapToFeed(), closeTo(legacyGapToFeed + 24, .001));
    expect(gapFromFeed(), closeTo(legacyGapFromFeed + 24, .001));
    await appearance.set('sectionSpacing', 56);
    await tester.pumpAndSettle();
    expect(gapToFeed(), closeTo(legacyGapToFeed + 24, .001));
    expect(gapFromFeed(), closeTo(legacyGapFromFeed + 24, .001));
    await appearance.set('sectionSpacing', 32);
    await tester.pumpAndSettle();
    expect(gapToFeed(), legacyGapToFeed);
    expect(gapFromFeed(), legacyGapFromFeed);

    await appearance.set('sectionSpacing', 0);
    await tester.pumpAndSettle();
    expect(gapToFeed(), inInclusiveRange(0, legacyGapToFeed - 16));
    expect(gapFromFeed(), inInclusiveRange(0, legacyGapFromFeed - 16));
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    expect(FocusManager.instance.primaryFocus?.context?.findAncestorWidgetOfExactType<AppContentRow>()?.channel?.id, 1);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    expect(isAppCardFocused(tester, 'bottom.app'), isTrue);
    await tester.pumpWidget(const SizedBox());
    feeds.dispose();
    feedSettings.dispose();
    appearance.dispose();
    await channel.events.close();
  });

  testWidgets('feed group moves as one block and Home enters its first feed', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final appearance = AppearanceService(prefs);
    await appearance.set('focusPulse', false);
    final feedSettings = SettingsService(prefs);
    final channel = FeedChannel()..data = [feed(1), feed(2)];
    final feeds = AppChannelsService(channel, feedSettings);
    await feedSettings.setSelectedAppChannels(['video.app:1', 'video.app:2']);
    await tester.runAsync(feeds.refresh);
    final apps = mkAppService();
    final top = fakeCategory(name: 'Top')..applications.add(fakeApp(packageName: 'top.app'));
    final bottom = fakeCategory(name: 'Bottom')..applications.add(fakeApp(packageName: 'bottom.app'));
    final group = appChannelsGroup();
    when(apps.applications).thenReturn([...top.applications, ...bottom.applications]);
    when(apps.launcherSections).thenReturn([top, group, bottom]);
    final settings = mkSettingsService();
    when(settings.selectedAppChannels).thenReturn(feedSettings.selectedAppChannels);
    await _pumpWidgetWithProviders(tester, mkWallpaperService(), apps, settings, feeds: feeds, appearance: appearance);
    final block = find.byKey(const ValueKey('app-channels-group'));
    expect(find.descendant(of: block, matching: find.byType(AppContentRow)), findsNWidgets(2));
    for (final id in [1, 2]) {
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pumpAndSettle();
      expect(FocusManager.instance.primaryFocus?.context?.findAncestorWidgetOfExactType<AppContentRow>()?.channel?.id, id);
    }
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    expect(isAppCardFocused(tester, 'bottom.app'), isTrue);
    when(apps.launcherSections).thenReturn([group, top, bottom]);
    await appearance.set('sectionGap', 26);
    await tester.pumpAndSettle();
    tester.state<FLauncherState>(find.byType(FLauncher)).returnHome();
    await tester.pumpAndSettle();
    expect(FocusManager.instance.primaryFocus?.context?.findAncestorWidgetOfExactType<AppContentRow>()?.channel?.id, 1);
    group.visible = false;
    await appearance.set('sectionGap', 28);
    await tester.pumpAndSettle();
    expect(find.byType(AppContentRow), findsNothing);
    expect(settings.selectedAppChannels, ['video.app:1', 'video.app:2']);
    group.visible = true;
    await appearance.set('sectionGap', 30);
    await tester.pumpAndSettle();
    expect(find.byType(AppContentRow), findsNWidgets(2));
    channel.data = [];
    await tester.runAsync(feeds.refresh);
    await tester.pumpAndSettle();
    expect(block, findsNothing);
    expect(settings.selectedAppChannels, ['video.app:1', 'video.app:2']);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
    feeds.dispose(); feedSettings.dispose(); appearance.dispose(); await channel.events.close();
  });
  for (final mode in ['row', 'rows', 'grid']) {
    for (final locale in [const Locale('en'), const Locale('ar')]) {
      testWidgets('scaled app edges and glow fit $mode ${locale.languageCode}', (tester) async {
        SharedPreferences.setMockInitialValues({});
        final prefs = await SharedPreferences.getInstance();
        final appearance = AppearanceService(prefs);
        for (final entry in <String, dynamic>{
          'focusEffect': 'scale', 'focusScale': .5, 'focusPulse': false,
          'sectionScroll': 'free', 'labels': 'all', 'labelPosition': 'below',
          'backgroundColor': 0xffff0000, 'opacity': 1.0, 'radius': 0,
          'inactiveOpacity': 1.0,
          'focusBorderStyle': 'glow',
        }.entries) { await appearance.set(entry.key, entry.value); }
        final category = fakeCategory(name: 'Apps', type: CategoryType.row)
          ..applications.addAll(List.generate(10, (i) =>
              fakeApp(packageName: 'edge.$i', name: 'App $i')));
        await appearance.setCategory(category.id, 'layout', mode);
        await appearance.setCategory(category.id, 'columns', 3);
        await appearance.setCategory(category.id, 'rows', 2);
        final apps = mkAppService();
        when(apps.applications).thenReturn(category.applications);
        when(apps.launcherSections).thenReturn([category]);
        await _pumpWidgetWithProviders(tester, mkWallpaperService(), apps,
            mkSettingsService(), appearance: appearance, locale: locale);
        final viewport = tester.getRect(find.descendant(
            of: find.byType(HomeSection), matching: find.byType(ClipRect)).first);
        final controller = CategoryFocus.maybeOf(
            tester.element(find.byType(HomeSection)))!;
        for (var index = 0; index < 10; index++) {
          final selection = controller.focusPackage('edge.$index');
          await tester.pumpAndSettle();
          expect(await selection, isTrue);
          await tester.pumpAndSettle();
          final card = find.byWidgetPredicate((w) =>
              w is AppCard && w.application.packageName == 'edge.$index');
          final box = tester.renderObject<RenderBox>(find.descendant(of: card,
              matching: find.byType(AppearanceSurface)).first);
          final painted = Rect.fromPoints(box.localToGlobal(Offset.zero),
              box.localToGlobal(box.size.bottomRight(Offset.zero)));
          expect(painted.left, greaterThanOrEqualTo(viewport.left - .01));
          expect(painted.right, lessThanOrEqualTo(viewport.right + .01));
          // The glow scales together with the artwork, beyond its rectangle.
          const glowExtent = TileGlowPainter.extent * 1.5;
          expect(painted.left - glowExtent, greaterThanOrEqualTo(viewport.left - .01));
          expect(painted.right + glowExtent, lessThanOrEqualTo(viewport.right + .01));
          expect(painted.top - glowExtent, greaterThanOrEqualTo(viewport.top - .01));
          expect(painted.bottom + glowExtent, lessThanOrEqualTo(viewport.bottom + .01));
          final glow = find.descendant(of: card, matching: find.byWidgetPredicate(
              (w) => w is CustomPaint && w.painter is TileGlowPainter));
          expect(glow, findsOneWidget);
          await expectGlowEdges(tester, painted, tester.renderObject(glow));
          Future<void> checkPaintedEdges() async {
            final current = Rect.fromPoints(box.localToGlobal(Offset.zero),
                box.localToGlobal(box.size.bottomRight(Offset.zero)));
            await tester.runAsync(() async {
              final boundary = tester.renderObject<RenderRepaintBoundary>(
                find.ancestor(of: find.byType(FLauncher),
                  matching: find.byType(RepaintBoundary)).first);
              final image = await boundary.toImage();
              final pixels = (await image.toByteData(format: ui.ImageByteFormat.rawRgba))!;
              for (final x in [current.left + 4, current.right - 4]) {
                final point = boundary.globalToLocal(Offset(x, current.center.dy));
                final offset = (point.dy.floor() * image.width + point.dx.floor()) * 4;
                // Neighbour shadows may darken the shrinking card slightly.
                expect(pixels.getUint8(offset), greaterThan(200), reason: 'red edge $index at $point');
                expect(pixels.getUint8(offset + 1), lessThan(30), reason: 'green edge $index at $point');
              }
              image.dispose();
            });
          }
          await checkPaintedEdges();
          getSettingsFocusNode(tester)!.requestFocus();
          await tester.pump();
          await tester.pump(const Duration(milliseconds: 75));
          await checkPaintedEdges();
          await tester.pumpAndSettle();
          expect(tester.widget<RaisedTile>(find.descendant(
              of: card, matching: find.byType(RaisedTile))).raised, isFalse);
        }
        expect(tester.takeException(), isNull);
        await tester.pumpWidget(const SizedBox());
        appearance.dispose();
      });
    }
  }
  for (final target in ['app', 'feed']) {
    for (final locale in [const Locale('en'), const Locale('ar')]) {
      testWidgets('scaled $target artwork stays above its caption ${locale.languageCode}', (tester) async {
        SharedPreferences.setMockInitialValues({});
        final previousTextScale = tester.platformDispatcher.textScaleFactor;
        tester.platformDispatcher.textScaleFactorTestValue = 1.6;
        addTearDown(() => tester.platformDispatcher.textScaleFactorTestValue = previousTextScale);
        final prefs = await SharedPreferences.getInstance();
        final appearance = AppearanceService(prefs);
        for (final entry in <String, dynamic>{
          'labels': 'all', 'labelPosition': 'below', 'focusEffect': 'scale',
          'focusScale': .5, 'focusPulse': false, 'focusTransition': true,
          'sectionScroll': 'free',
        }.entries) { await appearance.set(entry.key, entry.value); }
        final feedSettings = SettingsService(prefs);
        final channel = FeedChannel()..data = [feed(1)];
        final feeds = AppChannelsService(channel, feedSettings);
        await feedSettings.setSelectedAppChannels(['video.app:1']);
        await tester.runAsync(feeds.refresh);
        final apps = mkAppService();
        final category = fakeCategory(name: 'Apps', type: CategoryType.row)
          ..applications.addAll([
            fakeApp(packageName: 'caption.first', name: 'First application'),
            fakeApp(packageName: 'caption.second', name: 'Second application'),
          ]);
        when(apps.applications).thenReturn(category.applications);
        when(apps.launcherSections).thenReturn([category, appChannelsGroup()]);
        final settings = mkSettingsService();
        when(settings.selectedAppChannels).thenReturn(feedSettings.selectedAppChannels);
        await _pumpWidgetWithProviders(tester, mkWallpaperService(), apps, settings,
          appearance: appearance, feeds: feeds, locale: locale);
        final app = find.byWidgetPredicate((w) => w is AppCard && w.application.packageName == 'caption.second');
        final card = target == 'app' ? app : find.descendant(of: find.byType(AppContentRow), matching: find.byType(InkWell)).first;
        final artwork = target == 'app'
            ? find.descendant(of: card, matching: find.byType(AppearanceSurface)).first
            : find.descendant(of: card, matching: find.byType(ClipRRect)).first;
        final caption = find.descendant(of: card,
          matching: find.text(target == 'app' ? 'Second application' : 'Content 1/0')).last;
        final cellSize = tester.getSize(card);
        Rect paintedRect(Finder finder) {
          final box = tester.renderObject<RenderBox>(finder);
          return Rect.fromPoints(box.localToGlobal(Offset.zero),
            box.localToGlobal(box.size.bottomRight(Offset.zero)));
        }
        void checkCaption() {
          expect(paintedRect(artwork).bottom, lessThanOrEqualTo(paintedRect(caption).top - 6));
          expect(tester.getSize(card), cellSize);
          if (target == 'feed') {
            final viewport = tester.getRect(find.ancestor(of: card,
                matching: find.byType(SingleChildScrollView)).last);
            expect(paintedRect(artwork).left, greaterThanOrEqualTo(viewport.left));
            expect(paintedRect(artwork).right, lessThanOrEqualTo(viewport.right));
          }
        }
        await tester.sendKeyEvent(target == 'feed' ? LogicalKeyboardKey.arrowDown
            : locale.languageCode == 'ar' ? LogicalKeyboardKey.arrowLeft : LogicalKeyboardKey.arrowRight);
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 75));
        checkCaption();
        await tester.pumpAndSettle();
        checkCaption();
        expect(paintedRect(artwork).height, greaterThan(128));
        expect(tester.takeException(), isNull);
        await tester.pumpWidget(const SizedBox());
        feeds.dispose(); feedSettings.dispose(); appearance.dispose(); await channel.events.close();
      });
    }
  }
  testWidgets('offscreen app feeds defer artwork until remote navigation reaches them', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final feedSettings = SettingsService(prefs);
    final channel = FeedChannel()..data = List.generate(16,
      (i) => feed(i + 1, count: 20, poster: 'content://poster/${i + 1}'));
    final feeds = AppChannelsService(channel, feedSettings);
    await feedSettings.setSelectedAppChannels(List.generate(16, (i) => 'video.app:${i + 1}'));
    await tester.runAsync(feeds.refresh);
    final apps = mkAppService();
    final category = fakeCategory(name: 'Top')..applications.add(fakeApp(packageName: 'top.app'));
    when(apps.applications).thenReturn(category.applications);
    when(apps.launcherSections).thenReturn([category, appChannelsGroup()]);
    final settings = mkSettingsService();
    when(settings.selectedAppChannels).thenReturn(feedSettings.selectedAppChannels);
    await _pumpWidgetWithProviders(tester, mkWallpaperService(), apps, settings, feeds: feeds);
    expect(channel.posters, isNot(contains('content://poster/16')));
    for (var i = 0; i < 16; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pumpAndSettle();
    }
    expect(FocusManager.instance.primaryFocus?.context?.findAncestorWidgetOfExactType<AppContentRow>()?.channel?.id, 16);
    expect(channel.posters, contains('content://poster/16'));
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
    feeds.dispose(); feedSettings.dispose(); await channel.events.close();
  });
  for (final locale in [const Locale('en'), const Locale('ar')]) {
    testWidgets('app feeds integrate remote focus, launch, Home and empty updates ${locale.languageCode}', (tester) async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      final feedSettings = SettingsService(prefs);
      const lastPoster = 'content://poster/card50';
      final firstFeed = feed(1, count: 55, poster: 'content://missing/poster');
      final programs = (firstFeed['programs'] as List).cast<Map>();
      firstFeed['programs'] = [
        {...programs.first, 'duration': 754000, 'description': 'Channel name'},
        ...programs.skip(1).take(48),
        {...programs[49], 'posterArtUri': lastPoster},
        ...programs.skip(50),
      ];
      final channel = FeedChannel()..data = [firstFeed, feed(2, count: 25), feed(3, count: 0)];
      final feeds = AppChannelsService(channel, feedSettings);
      await feedSettings.setSelectedAppChannels(['video.app:1', 'video.app:2', 'video.app:3']);
      await tester.runAsync(() => feeds.refresh());
      expect(feeds.channels.first.programs, hasLength(50));
      final apps = mkAppService();
      final category = fakeCategory(name: 'Top')..applications.add(fakeApp(packageName: 'top.app'));
      when(apps.applications).thenReturn(category.applications);
      when(apps.launcherSections).thenReturn([category, appChannelsGroup()]);
      final settings = mkSettingsService();
      when(settings.selectedAppChannels).thenReturn(feedSettings.selectedAppChannels);
      when(settings.cardFocusMode).thenReturn(CardFocusMode.remember);
      await _pumpWidgetWithProviders(tester, mkWallpaperService(), apps, settings,
        feeds: feeds, locale: locale);
      expect(find.byType(AppContentRow), findsNWidgets(2));
      Iterable<int> rowLengths() => tester.widgetList<AppContentRow>(find.byType(AppContentRow))
          .map((row) => row.programs.length);
      expect(rowLengths(), [20, 20]);
      final requests = channel.requests.length;
      await feedSettings.setAppChannelCardLimit(50);
      await tester.pumpAndSettle();
      expect(rowLengths(), [50, 25]);
      expect(channel.requests, hasLength(requests));
      final group = find.byKey(const ValueKey('app-channels-group'));
      final l = AppLocalizations.of(tester.element(group))!;
      expect(find.descendant(of: group, matching: find.text(l.appChannelsTitle)), findsNothing);
      expect(find.descendant(of: group, matching: find.textContaining('Feed 1')), findsOneWidget);
      expect(find.descendant(of: group, matching: find.textContaining('Feed 2')), findsOneWidget);
      final subtitle = tester.widget<Text>(find.text('12:34 · Channel name'));
      expect(subtitle.maxLines, 1);
      expect(tester.widget<Text>(find.text('Content 1/0')).maxLines, 1);
      expect(find.byIcon(Icons.movie_outlined), findsWidgets);
      expect(channel.posters, isNot(contains(lastPoster)));
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pumpAndSettle();
      expect(FocusManager.instance.primaryFocus?.context?.findAncestorWidgetOfExactType<AppContentRow>()?.channel?.id, 1);
      final forward = locale.languageCode == 'ar' ? LogicalKeyboardKey.arrowLeft : LogicalKeyboardKey.arrowRight;
      for (var i = 0; i < 52; i++) {
        await tester.sendKeyEvent(forward);
        await tester.pumpAndSettle();
      }
      expect(channel.posters, contains(lastPoster));
      expect(FocusManager.instance.primaryFocus?.context?.findAncestorWidgetOfExactType<AppContentRow>()?.channel?.id, 1);
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pumpAndSettle();
      expect(channel.launches.single, ('video://watch/1/49', 'video.app'));
      tester.state<FLauncherState>(find.byType(FLauncher)).returnHome();
      await tester.pumpAndSettle();
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pumpAndSettle();
      expect(channel.launches.last, ('video://watch/1/49', 'video.app'));
      await feedSettings.setAppChannelCardLimit(20);
      await tester.pumpAndSettle();
      expect(rowLengths(), [20, 20]);
      final currentRow = FocusManager.instance.primaryFocus?.context
          ?.findAncestorWidgetOfExactType<AppContentRow>();
      expect(currentRow?.channel?.id, 1);
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pumpAndSettle();
      expect(channel.launches.last, ('video://watch/1/19', 'video.app'));
      channel.data = [feed(1, count: 0), feed(2), feed(3, count: 0)];
      await tester.runAsync(feeds.refresh);
      await tester.pumpAndSettle();
      expect(find.byType(AppContentRow), findsOneWidget);
      expect(FocusManager.instance.primaryFocus?.context?.findAncestorWidgetOfExactType<AppContentRow>()?.channel?.id, 2);
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
      await tester.pumpAndSettle();
      expect(isAppCardFocused(tester, 'top.app'), isTrue);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
      feeds.dispose(); feedSettings.dispose(); await channel.events.close();
    });
  }
  for (final layout in ['row', 'rows-one', 'row-override', 'rows', 'grid', 'multiple', 'watch']) {
    testWidgets('wheel preserves single tape height only: $layout', (tester) async {
      SharedPreferences.setMockInitialValues({'card_focus_mode': 'first'});
      final appearance = AppearanceService(await SharedPreferences.getInstance());
      await appearance.set('focusPulse', false);
      final apps = mkAppService();
      final category = fakeCategory(name: 'Apps', type: layout == 'row-override' ? CategoryType.grid : CategoryType.row)
        ..applications.addAll(List.generate(30, (i) => fakeApp(packageName: 'tape.$i')));
      final hidden = fakeCategory(name: 'Hidden')..visible = false;
      final feeds = fakeCategory(name: 'App Feeds')..systemKey = 'app_channels';
      final second = fakeCategory(name: 'Second', order: 2)
        ..applications.add(fakeApp(packageName: 'second.app'));
      await appearance.setCategory(category.id, 'layout', switch (layout) {
        'multiple' || 'row-override' || 'watch' => 'row',
        'rows-one' => 'rows',
        _ => layout,
      });
      await appearance.setCategory(category.id, 'rows', layout == 'rows-one' ? 1 : 2);
      final categories = [hidden, category, feeds, if (layout == 'multiple') second];
      when(apps.launcherSections).thenReturn(categories);
      when(apps.categories).thenReturn(categories);
      when(apps.applications).thenReturn(category.applications);
      final settings = mkSettingsService();
      final watch = mkWatchNextService();
      if (layout == 'watch') {
        when(settings.showContinueWatching).thenReturn(true);
        when(settings.hiddenWatchNextProgramIds).thenReturn([]);
        when(settings.hiddenWatchNextPackages).thenReturn([]);
        when(settings.continueWatchingShowProgress).thenReturn(false);
        when(settings.continueWatchingShowDescription).thenReturn(false);
        when(settings.continueWatchingMaxItems).thenReturn(15);
        when(settings.continueWatchingCardSize).thenReturn('normal');
        when(watch.hasPermission).thenReturn(true);
        when(watch.programs).thenReturn([WatchNextProgram.fromMap({'id': 1, 'packageName': 'video.app', 'title': 'Video'})]);
      }
      await _pumpWidgetWithProviders(tester, mkWallpaperService(), apps, settings, appearance: appearance, watchNext: watch);
      final outer = tester.widget<SingleChildScrollView>(find.byType(SingleChildScrollView).first).controller!;
      expect(outer.position.maxScrollExtent, greaterThan(0));
      final section = find.byType(HomeSection).first;
      final before = tester.getTopLeft(section).dy;
      final offset = outer.offset;
      // A wheel over empty space must not shift a lone tape vertically.
      await tester.sendEventToBinding(PointerScrollEvent(
        position: tester.getRect(find.byType(SingleChildScrollView).first).bottomRight - const Offset(10, 10),
        scrollDelta: const Offset(0, 100),
      ));
      await tester.pumpAndSettle();
      if (['row', 'rows-one', 'row-override'].contains(layout)) {
        expect(outer.offset, offset);
        expect(tester.getTopLeft(section).dy, before);
        await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
        await tester.pumpAndSettle();
        expect(isSettingsIconFocused(tester), isTrue);
        await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
        await tester.pumpAndSettle();
        expect(isAppCardFocused(tester, 'tape.0'), isTrue);
        final inner = tester.state<ScrollableState>(find.descendant(of: section, matching: find.byType(Scrollable)).first).position;
        final tile = find.byWidgetPredicate((w) => w is AppCard && w.application.packageName == 'tape.0');
        await tester.sendEventToBinding(PointerScrollEvent(position: tester.getCenter(tile), scrollDelta: const Offset(0, 100)));
        await tester.pumpAndSettle();
        expect(inner.pixels, greaterThan(0));
        inner.jumpTo(inner.maxScrollExtent);
        await tester.pumpAndSettle();
        await tester.sendEventToBinding(PointerScrollEvent(position: tester.getCenter(section), scrollDelta: const Offset(0, 100)));
        await tester.pumpAndSettle();
        expect(outer.offset, offset, reason: 'The tape edge must not hand the wheel to the vertical viewport');
        await tester.sendEventToBinding(PointerScrollEvent(position: tester.getCenter(section), scrollDelta: const Offset(0, -10000)));
        await tester.pumpAndSettle();
        expect(outer.offset, offset);
        expect(tester.getTopLeft(section).dy, before);
        // Changing the effective layout must immediately restore vertical input.
        await appearance.setCategory(category.id, 'layout', 'grid');
        await tester.pumpAndSettle();
        final gridOffset = outer.offset;
        await tester.sendEventToBinding(PointerScrollEvent(
          position: tester.getRect(find.byType(SingleChildScrollView).first).bottomRight - const Offset(10, 10),
          scrollDelta: const Offset(0, 100),
        ));
        await tester.pumpAndSettle();
        expect(outer.offset, greaterThan(gridOffset));
      } else {
        expect(outer.offset, greaterThan(offset));
      }
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
      appearance.dispose();
    });
  }
  for (final layout in ['row', 'rows', 'grid']) {
    testWidgets('mouse wheel scrolls non-TV $layout over its selected icon', (
      tester,
    ) async {
      SharedPreferences.setMockInitialValues({'card_focus_mode': 'first'});
      final prefs = await SharedPreferences.getInstance();
      final appearance = AppearanceService(prefs);
      await appearance.set('focusPulse', false);
      final apps = mkAppService();
      final category = fakeCategory(name: 'other_apps')
        ..applications.addAll(
          List.generate(
            30,
            (i) => fakeApp(packageName: 'other.$i', sideloaded: true),
          ),
        );
      for (final app in category.applications) {
        when(apps.getAppBanner(app.packageName))
            .thenAnswer((_) async => Uint8List(0));
      }
      await appearance.setCategory(category.id, 'layout', layout);
      await appearance.setCategory(category.id, 'maxRows', 2);
      when(apps.launcherSections).thenReturn([category]);
      when(apps.categories).thenReturn([category]);
      await _pumpWidgetWithProviders(
        tester,
        mkWallpaperService(),
        apps,
        mkSettingsService(),
        appearance: appearance,
      );
      final tile = find.byWidgetPredicate(
        (w) => w is AppCard && w.application.packageName == 'other.0',
      );
      final scrollable = find
          .descendant(
            of: find.byType(HomeSection),
            matching: find.byType(Scrollable),
          )
          .first;
      final position = tester.state<ScrollableState>(scrollable).position;
      expect(position.maxScrollExtent, greaterThan(0));
      await tester.tap(tile, kind: PointerDeviceKind.mouse);
      await tester.pumpAndSettle();
      verify(apps.launchApp(category.applications.first)).called(1);
      await tester.sendEventToBinding(
        PointerScrollEvent(
          position: tester.getCenter(tile),
          scrollDelta: const Offset(0, 100),
        ),
      );
      await tester.pumpAndSettle();
      expect(position.pixels, greaterThan(0));
      final nextIndex = layout == 'grid' ? 8 : 2;
      final next = find.byWidgetPredicate(
        (w) => w is AppCard && w.application.packageName == 'other.$nextIndex',
      );
      await tester.tap(next, kind: PointerDeviceKind.mouse);
      await tester.pumpAndSettle();
      verify(apps.launchApp(category.applications[nextIndex])).called(1);
      await tester.pumpWidget(const SizedBox());
      appearance.dispose();
    });
  }
  testWidgets('mouse scrolls to non-TV apps and launches their icons', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({'card_focus_mode': 'first'});
    final prefs = await SharedPreferences.getInstance();
    final appearance = AppearanceService(prefs);
    await appearance.set('focusPulse', false);
    final apps = mkAppService();
    final tv = fakeCategory(name: 'tv_apps')
      ..applications.addAll(
        List.generate(36, (i) => fakeApp(packageName: 'tv.$i')),
      );
    final other = fakeCategory(name: 'other_apps', order: 1)
      ..applications.addAll(
        List.generate(
          30,
          (i) => fakeApp(packageName: 'other.$i', sideloaded: true),
        ),
      );
    when(apps.launcherSections).thenReturn([tv, other]);
    when(apps.categories).thenReturn([tv, other]);
    await _pumpWidgetWithProviders(
      tester,
      mkWallpaperService(),
      apps,
      mkSettingsService(),
      appearance: appearance,
    );
    final pointer = Offset(600, 400);
    for (var i = 0; i < 15; i++) {
      await tester.sendEventToBinding(
        PointerScrollEvent(
          position: pointer,
          scrollDelta: const Offset(0, 160),
        ),
      );
      await tester.pumpAndSettle();
    }
    final tile = find.byWidgetPredicate(
      (w) => w is AppCard && w.application.packageName == 'other.29',
    );
    expect(tile.hitTestable(), findsOneWidget);
    await tester.tap(tile, kind: PointerDeviceKind.mouse);
    await tester.pumpAndSettle();
    verify(apps.launchApp(other.applications.last)).called(1);
    await tester.pumpWidget(const SizedBox());
    appearance.dispose();
  });
  testWidgets('app artwork follows focused cards in the real launcher and preserves wallpaper', (tester) async {
    SharedPreferences.setMockInitialValues({'background_source': 'app', 'card_focus_mode': 'first'});
    final prefs = await SharedPreferences.getInstance();
    final appearance = AppearanceService(prefs);
    await appearance.set('focusPulse', false);
    final settings = SettingsService(prefs);
    final apps = mkAppService();
    final category = fakeCategory(type: CategoryType.row)
      ..applications.addAll([fakeApp(packageName: 'art.first'), fakeApp(packageName: 'art.second')]);
    when(apps.launcherSections).thenReturn([category]);
    when(apps.categories).thenReturn([category]);
    await _pumpWidgetWithProviders(tester, mkWallpaperService(), apps, settings, appearance: appearance);
    expect(find.byType(AppArtworkBackground), findsOneWidget);
    getFocusNodeForApp(tester, 'art.first')!.requestFocus();
    await tester.pumpAndSettle();
    expect(appearance.focusedAppImage.value, isNotNull);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pumpAndSettle();
    expect(isAppCardFocused(tester, 'art.second'), isTrue);
    final state = tester.state<FLauncherState>(find.byType(FLauncher));
    state.returnHome();
    await tester.pumpAndSettle();
    expect(isAppCardFocused(tester, 'art.first'), isTrue);
    await settings.setBackgroundSource('picture');
    await tester.pumpAndSettle();
    expect(find.byType(AppArtworkBackground), findsNothing);
    expect(find.byType(WallpaperBackground), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
    settings.dispose(); appearance.dispose();
  });
  for (final onRight in [false, true]) {
    testWidgets('remote settings preview survives nested pages and closes: right=$onRight', (tester) async {
      SharedPreferences.setMockInitialValues({
        'auto_hide_app_bar': true,
        'settings_menu_on_right': onRight,
        'show_time_in_status_bar': false,
        'show_date_in_status_bar': false,
      });
      final prefs = await SharedPreferences.getInstance();
      final panel = RemotePanelService(prefs);
      final appearance = AppearanceService(prefs);
      final settings = SettingsService(prefs);
      await appearance.set('panelHeight', 88);
      for (final id in RemotePanelService.ids) {
        if (!['settings', 'time'].contains(id)) await panel.show(id, false);
      }
      await panel.set('inheritAppearance', false);
      await panel.setAppearance('panelColor', 0xff123456);
      await panel.setAppearance('panelOpacity', .4);
      final apps = mkAppService();
      when(apps.launcherSections).thenReturn([]);
      await _pumpWidgetWithProviders(tester, mkWallpaperService(), apps, settings,
        appearance: appearance, remotePanel: panel, pixelRatio: 2,
        locale: Locale(onRight ? 'en' : 'ru'));
      final bar = find.byType(FocusAwareAppBar);
      final state = tester.state<FocusAwareAppBarState>(bar);
      state.focusSettings();
      await tester.pumpAndSettle();
      final toolbar = find.byKey(const Key('top_panel_visibility'));
      expect(tester.getSize(toolbar).height, 88);
      await tester.tap(find.byIcon(Icons.settings_outlined).first);
      await tester.pumpAndSettle();
      final root = tester.element(find.byType(SettingsPanelPage));
      final l = AppLocalizations.of(root)!;
      await tester.tap(find.text(l.widgetsAndPanels));
      await tester.pumpAndSettle();
      expect(find.byType(WidgetsAndPanelsPage), findsOneWidget);
      await tester.tap(find.text(l.topPanel));
      await tester.pumpAndSettle();
      final side = find.byType(SidePanelDialog);
      expect(tester.widget<SidePanelDialog>(side).topInset, 88);
      await appearance.set('panelHeight', 92);
      await tester.pumpAndSettle();
      expect(tester.getSize(toolbar).height, 92);
      expect(tester.widget<SidePanelDialog>(side).topInset, 92);
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      await tester.tap(find.text(l.remotePanel));
      await tester.pumpAndSettle();
      expect(panel.previewActive, isTrue);
      expect(tester.widget<FocusAwareAppBar>(bar).remotePanel, same(panel));
      expect(tester.getSize(find.byKey(const Key('top_panel_visibility'))).height, kToolbarHeight);
      void expectClearToolbar() {
        final side = find.byType(SidePanelDialog);
        expect(tester.widget<SidePanelDialog>(side).topInset, kToolbarHeight);
        final navigator = find.descendant(of: side, matching: find.byType(Navigator));
        final rect = tester.getRect(navigator);
        expect(rect.top, greaterThanOrEqualTo(kToolbarHeight));
        expect(rect.bottom, lessThanOrEqualTo(540));
      }
      expectClearToolbar();
      var appBar = tester.widget<AppBar>(find.descendant(of: bar, matching: find.byType(AppBar)));
      expect((appBar.flexibleSpace! as ColoredBox).color,
          const Color(0xff123456).withValues(alpha: .4));
      await panel.setAppearance('panelOpacity', .7);
      await tester.pumpAndSettle();
      appBar = tester.widget<AppBar>(find.descendant(of: bar, matching: find.byType(AppBar)));
      expect((appBar.flexibleSpace! as ColoredBox).color,
          const Color(0xff123456).withValues(alpha: .7));
      await tester.tap(find.text(l.appearanceSettings));
      await tester.pumpAndSettle();
      expect(find.byType(AppearancePage), findsOneWidget);
      expect(panel.previewActive, isTrue);
      expectClearToolbar();
      await tester.tap(find.text(l.remotePanelInheritAppearance));
      await tester.pumpAndSettle();
      expect(panel.inheritAppearance, isTrue);
      appBar = tester.widget<AppBar>(find.descendant(of: bar, matching: find.byType(AppBar)));
      expect((appBar.flexibleSpace! as ColoredBox).color.a, 0);
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(find.byType(RemotePanelPage), findsOneWidget);
      expect(panel.previewActive, isTrue);
      await tester.tap(find.text(l.topPanelObjects));
      await tester.pumpAndSettle();
      expect(find.byType(RemotePanelObjectsPage), findsOneWidget);
      expect(panel.previewActive, isTrue);
      expectClearToolbar();
      await tester.scrollUntilVisible(
        find.byKey(const ValueKey('time')),
        150,
        scrollable: find.descendant(
          of: find.byType(RemotePanelObjectsPage),
          matching: find.byType(Scrollable),
        ),
      );
      expect(find.byType(PanelOrderPage), findsOneWidget);
      await tester.tap(find.descendant(of: find.byKey(const ValueKey('time')), matching: find.byType(Text)).first);
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('statusbar_clock')), findsNothing);
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(find.byType(RemotePanelPage), findsOneWidget);
      expect(panel.previewActive, isTrue);
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(panel.previewActive, isFalse);
      expect(tester.widget<FocusAwareAppBar>(bar).remotePanel, isNull);
      await tester.tap(find.text(l.remotePanel));
      await tester.pumpAndSettle();
      expect(panel.previewActive, isTrue);
      Navigator.of(tester.element(find.byType(RemotePanelPage)), rootNavigator: true).pop();
      await tester.pumpAndSettle();
      expect(panel.previewActive, isFalse);
      expect(tester.widget<FocusAwareAppBar>(bar).remotePanel, isNull);
      expect(prefs.getString(RemotePanelService.preferenceKey), isNot(contains('preview')));
      await tester.pumpWidget(const SizedBox());
      settings.dispose(); appearance.dispose(); panel.dispose();
    });
  }
  for (final mode in ['row', 'rows', 'grid']) {
    testWidgets('RTL $mode mirrors tiles, navigation and movement', (tester) async {
      SharedPreferences.setMockInitialValues({});
      final appearance = AppearanceService(await SharedPreferences.getInstance());
      final apps = mkAppService();
      final top = fakeCategory(type: mode == 'grid' ? CategoryType.grid : CategoryType.row, columnsCount: 4)
        ..applications.addAll(List.generate(16, (i) => fakeApp(packageName: 'rtl.top.$i')));
      final bottom = fakeCategory(order: 1, type: mode == 'grid' ? CategoryType.grid : CategoryType.row, columnsCount: 4)
        ..applications.addAll(List.generate(16, (i) => fakeApp(packageName: 'rtl.bottom.$i')));
      if (mode != 'grid') {
        await appearance.setTapeRows(top.id, mode == 'rows' ? 2 : 1);
        await appearance.setTapeRows(bottom.id, mode == 'rows' ? 2 : 1);
      }
      when(apps.launcherSections).thenReturn([top, bottom]);
      await _pumpWidgetWithProviders(tester, mkWallpaperService(), apps, mkSettingsService(),
          appearance: appearance, locale: const Locale('ar'));
      Finder card(String id) => find.byWidgetPredicate((w) => w is AppCard && w.application.packageName == id);
      expect(tester.getCenter(card('rtl.top.0')).dx,
          greaterThan(tester.getCenter(card('rtl.top.1')).dx));
      expect(tester.getRect(card('rtl.top.0')).right, lessThanOrEqualTo(1920));
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
      await tester.pumpAndSettle();
      expect(isAppCardFocused(tester, 'rtl.top.1'), isTrue);
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pumpAndSettle();
      expect(isAppCardFocused(tester, mode == 'row' ? 'rtl.bottom.1' : mode == 'rows' ? 'rtl.top.9' : 'rtl.top.5'), isTrue);
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
      await tester.pumpAndSettle();
      expect(isAppCardFocused(tester, 'rtl.top.1'), isTrue);
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await tester.pumpAndSettle();
      expect(isAppCardFocused(tester, 'rtl.top.0'), isTrue);
      tester.widget<AppCard>(card('rtl.top.0')).onMove(AxisDirection.left);
      verify(apps.reorderApplication(top, 0, 1)).called(1);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
      appearance.dispose();
    });
  }
  for (final rows in [1, 2]) {
    testWidgets('down from settings restores the scrolled tape app: $rows rows', (tester) async {
      SharedPreferences.setMockInitialValues({});
      final appearance = AppearanceService(await SharedPreferences.getInstance());
      final apps = mkAppService();
      final tape = fakeCategory(type: CategoryType.row)
        ..applications.addAll(List.generate(rows * 14, (i) => fakeApp(packageName: 'top.return.$i')));
      await appearance.setTapeRows(tape.id, rows);
      when(apps.launcherSections).thenReturn([tape]);
      await _pumpWidgetWithProviders(tester, mkWallpaperService(), apps, mkSettingsService(), appearance: appearance);
      for (var i = 0; i < 10; i++) {
        await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
        await tester.pumpAndSettle();
      }
      expect(isAppCardFocused(tester, 'top.return.10'), isTrue);
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
      await tester.pumpAndSettle();
      expect(getSettingsFocusNode(tester)!.hasFocus, isTrue);
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pumpAndSettle();
      expect(isAppCardFocused(tester, 'top.return.10'), isTrue);
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await tester.pumpAndSettle();
      expect(isAppCardFocused(tester, 'top.return.11'), isTrue);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
      appearance.dispose();
    });
  }
  testWidgets('Home resets the tape navigation column to its current first card', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final appearance = AppearanceService(prefs);
    final settings = SettingsService(prefs);
    await settings.setCardFocusMode(CardFocusMode.first);
    await settings.setAppHighlightAnimationEnabled(false);
    await settings.setAppKeyClickEnabled(false);
    final apps = mkAppService();
    final tape = fakeCategory(type: CategoryType.row)
      ..applications.addAll(List.generate(20, (i) => fakeApp(packageName: 'home.column.$i')));
    await appearance.setTapeRows(tape.id, 2);
    when(apps.launcherSections).thenReturn([tape]);
    await _pumpWidgetWithProviders(tester, mkWallpaperService(), apps, settings, appearance: appearance);
    for (var i = 0; i < 9; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await tester.pumpAndSettle();
    }
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    expect(isAppCardFocused(tester, 'home.column.19'), isTrue);
    tester.state<FLauncherState>(find.byType(FLauncher)).returnHome();
    await tester.pumpAndSettle();
    expect(isAppCardFocused(tester, 'home.column.0'), isTrue);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    expect(isAppCardFocused(tester, 'home.column.10'), isTrue);
    await tester.pumpWidget(const SizedBox());
    appearance.dispose(); settings.dispose();
  });
  for (final type in [CategoryType.row, CategoryType.grid]) {
    testWidgets('sort mode changes reorder focused tiles immediately: $type', (tester) async {
      SharedPreferences.setMockInitialValues({});
      final appearance = AppearanceService(await SharedPreferences.getInstance());
      final apps = mkAppService();
      final a = fakeApp(packageName: 'sort.a', name: 'A');
      final b = fakeApp(packageName: 'sort.b', name: 'B');
      final c = fakeApp(packageName: 'sort.c', name: 'C');
      final category = fakeCategory(sort: CategorySort.manual, type: type)
        ..applications.addAll([c, b, a]);
      when(apps.launcherSections).thenReturn([category]);
      await _pumpWidgetWithProviders(tester, mkWallpaperService(), apps, mkSettingsService(), appearance: appearance);
      getFocusNodeForApp(tester, 'sort.b')!.requestFocus();
      await tester.pumpAndSettle();
      List<String> order() => tester.widgetList<AppCard>(find.byType(AppCard))
          .map((card) => card.application.packageName).toList();
      for (final sort in [CategorySort.alphabetical, CategorySort.manual, CategorySort.mostUsed, CategorySort.alphabetical]) {
        category.sort = sort;
        final expected = sort == CategorySort.alphabetical ? [a, b, c] : [c, b, a];
        category.applications..clear()..addAll(expected);
        await appearance.set('animateReordering', true);
        await tester.pumpAndSettle();
        expect(order(), expected.map((app) => app.packageName).toList());
        expect(isAppCardFocused(tester, 'sort.b'), isTrue);
      }
      await tester.pumpWidget(const SizedBox());
      appearance.dispose();
    });
  }
  testWidgets('active section stays opaque in top bar and settings; other sections stay dim', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final appearance = AppearanceService(await SharedPreferences.getInstance());
    await appearance.set('inactiveOpacity', .2);
    await appearance.set('sectionBackground', 0xff123456);
    await appearance.set('sectionOpacity', .35);
    await appearance.set('sectionRadius', 32);
    final apps = mkAppService();
    final top = fakeCategory(name: 'Top')..applications.add(fakeApp(packageName: 'opacity.top'));
    final bottom = fakeCategory(name: 'Bottom')..applications.add(fakeApp(packageName: 'opacity.bottom'));
    when(apps.launcherSections).thenReturn([top, bottom]);
    await _pumpWidgetWithProviders(tester, mkWallpaperService(), apps, mkSettingsService(), appearance: appearance);
    double opacity(String name) => tester.widget<AnimatedOpacity>(find.descendant(
      of: find.byWidgetPredicate((w) => w is HomeSection && w.category.name == name),
      matching: find.byType(AnimatedOpacity)).first).opacity;
    final background = tester.widget<Container>(find.descendant(
      of: find.byType(HomeSection).first,
      matching: find.byWidgetPredicate((w) => w is Container && w.decoration is BoxDecoration),
    ).first);
    expect((background.decoration! as BoxDecoration).color,
        const Color(0xff123456).withValues(alpha: .35));
    expect((background.decoration! as BoxDecoration).borderRadius, BorderRadius.circular(32));
    expect(background.clipBehavior, Clip.none);
    for (final entry in [('Top', 'opacity.top', 'Bottom'), ('Bottom', 'opacity.bottom', 'Top')]) {
      getFocusNodeForApp(tester, entry.$2)!.requestFocus();
      await tester.pumpAndSettle();
      expect(opacity(entry.$1), 1);
      expect(opacity(entry.$3), .2);
      final settingsNode = getSettingsFocusNode(tester)!;
      settingsNode.requestFocus();
      await tester.pumpAndSettle();
      expect(opacity(entry.$1), 1);
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pumpAndSettle();
      expect(find.byType(SettingsPanelPage), findsOneWidget);
      expect(opacity(entry.$1), 1);
      expect(opacity(entry.$3), .2);
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(opacity(entry.$1), 1);
    }
    await tester.pumpWidget(const SizedBox());
    appearance.dispose();
  });

  testWidgets('inactive opacity follows sections and optionally individual feeds', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final appearance = AppearanceService(prefs);
    await appearance.set('inactiveOpacity', .2);
    final feedSettings = SettingsService(prefs);
    await feedSettings.setSelectedAppChannels(['video.app:1', 'video.app:2']);
    final channel = FeedChannel()..data = [feed(1), feed(2)];
    final feeds = AppChannelsService(channel, feedSettings);
    addTearDown(() async {
      appearance.dispose();
      feeds.dispose();
      feedSettings.dispose();
      await channel.events.close();
    });
    await tester.runAsync(feeds.refresh);

    final apps = mkAppService();
    final category = fakeCategory(name: 'Apps', order: 0)
      ..applications.add(fakeApp(packageName: 'opacity.app'));
    when(apps.launcherSections).thenReturn([category, appChannelsGroup()]);
    when(apps.applications).thenReturn(category.applications);
    final settings = mkSettingsService();
    when(settings.selectedAppChannels).thenReturn(feedSettings.selectedAppChannels);
    when(settings.showContinueWatching).thenReturn(true);
    when(settings.continueWatchingOrder).thenReturn(2);
    when(settings.continueWatchingMaxItems).thenReturn(15);
    when(settings.hiddenWatchNextProgramIds).thenReturn([]);
    when(settings.hiddenWatchNextPackages).thenReturn([]);
    when(settings.continueWatchingShowProgress).thenReturn(false);
    when(settings.continueWatchingShowDescription).thenReturn(false);
    final watch = MockWatchNextService();
    when(watch.hasPermission).thenReturn(true);
    when(watch.programs).thenReturn([
      WatchNextProgram.fromMap({'id': 1, 'title': 'Watch Next video'}),
    ]);
    await _pumpWidgetWithProviders(
      tester, mkWallpaperService(), apps, settings,
      appearance: appearance, feeds: feeds, watchNext: watch,
    );

    final group = find.byKey(const ValueKey('app-channels-group'));
    final watchRow = find.byType(ContinueWatchingRow);
    List<double> opacities(Finder finder) => tester.widgetList<Widget>(
      find.ancestor(of: finder, matching: find.byWidgetPredicate(
        (widget) => widget is AnimatedOpacity ||
            widget is Opacity && widget.child is RepaintBoundary &&
                (widget.child as RepaintBoundary).child is CategoryFocus,
      )),
    ).map((widget) => widget is Opacity
        ? widget.opacity : (widget as AnimatedOpacity).opacity).toList();
    void expectOpacities(double feeds, double watch) {
      expect(opacities(group), [feeds]);
      expect(opacities(watchRow), [watch]);
    }
    Finder row(int index) => find.byType(AppContentRow).at(index);
    void expectRowOpacities(double first, double second) {
      expect(opacities(row(0)).first, first);
      expect(opacities(row(1)).first, second);
      expect(opacities(row(0)), hasLength(2));
      expect(opacities(row(1)), hasLength(2));
    }

    expect(isAppCardFocused(tester, 'opacity.app'), isTrue);
    expectOpacities(.2, .2);
    for (var index = 0; index < 2; index++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pumpAndSettle();
      expect(CategoryFocus.maybeOf(tester.element(row(index)))!.hasFocus, isTrue);
      expectOpacities(1, .2);
      expect(opacities(row(index)), [1]);
    }
    await appearance.set('sectionFadeInactiveFeeds', true);
    await tester.pumpAndSettle();
    expect(CategoryFocus.maybeOf(tester.element(row(1)))!.hasFocus, isTrue);
    expectRowOpacities(.2, 1);
    getSettingsFocusNode(tester)!.requestFocus();
    await tester.pumpAndSettle();
    expectRowOpacities(.2, 1);

    final groupId = appChannelsGroup().id;
    final state = tester.element(find.byType(FLauncher)).read<LauncherState>();
    final previewOwner = Object();
    state.setSectionPreview(previewOwner, groupId);
    await tester.pumpAndSettle();
    expect(opacities(row(0)), [1]);
    expect(opacities(row(1)), [1]);
    state.setSectionPreview(previewOwner, null);
    await tester.pumpAndSettle();
    expectRowOpacities(.2, 1);

    await CategoryFocus.maybeOf(tester.element(row(1)))!.focusFirst();
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.pumpAndSettle();
    expect(CategoryFocus.maybeOf(tester.element(row(0)))!.hasFocus, isTrue);
    expectRowOpacities(1, .2);
    await appearance.set('inactiveOpacity', 0);
    await tester.pumpAndSettle();
    expectRowOpacities(1, 0);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    expect(CategoryFocus.maybeOf(tester.element(row(1)))!.hasFocus, isTrue);
    expectRowOpacities(0, 1);
    await appearance.set('inactiveOpacity', .2);
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    expect(CategoryFocus.maybeOf(tester.element(watchRow))!.hasFocus, isTrue);
    expectOpacities(.2, 1);
    expectRowOpacities(1, 1);

    getSettingsFocusNode(tester)!.requestFocus();
    await tester.pumpAndSettle();
    expectOpacities(.2, 1);
    await appearance.set('inactiveOpacity', 0);
    await tester.pumpAndSettle();
    expectOpacities(0, 1);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('editing app feeds reveals the first row at the section anchor', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final appearance = AppearanceService(prefs);
    final settings = SettingsService(prefs);
    final channel = FeedChannel()..data = [for (var i = 1; i <= 6; i++) feed(i)];
    await settings.setSelectedAppChannels([for (var i = 1; i <= 6; i++) 'video.app:$i']);
    final feeds = AppChannelsService(channel, settings);
    addTearDown(() async {
      feeds.dispose();
      await channel.events.close();
      settings.dispose();
      appearance.dispose();
    });
    await tester.runAsync(feeds.refresh);
    final apps = mkAppService();
    final top = fakeCategory()..applications.add(fakeApp());
    final group = appChannelsGroup();
    when(apps.launcherSections).thenReturn([top, LauncherSpacer(id: -10, height: 1400), group]);
    when(apps.categories).thenReturn([top, group]);
    when(apps.persistSectionsOrder()).thenAnswer((_) async {});
    final homeSettings = mkSettingsService();
    when(homeSettings.selectedAppChannels).thenReturn(settings.selectedAppChannels);
    when(homeSettings.appChannelsOrder).thenReturn(settings.appChannelsOrder);
    when(homeSettings.appChannelFormat('video.app:6')).thenReturn(FeedFormat.auto);
    await _pumpWidgetWithProviders(tester, mkWallpaperService(), apps, homeSettings,
        appearance: appearance, feeds: feeds);
    final row = find.byType(AppContentRow).first;
    final original = tester.getTopLeft(row);
    expect(original.dy, greaterThan(1080));
    final viewport = Scrollable.of(tester.element(row));
    final viewTop = tester.getTopLeft(find.byWidget(viewport.widget)).dy;
    await tester.tap(find.byIcon(Icons.settings_outlined));
    await tester.pumpAndSettle();
    Navigator.of(tester.element(find.byType(SettingsPanelPage)))
        .pushNamed(LauncherSectionsPanelPage.routeName);
    await tester.pumpAndSettle();
    final list = find.byType(LauncherSectionsPanelPage);
    final l = AppLocalizations.of(tester.element(list))!;
    await tester.tap(find.descendant(of: list, matching: find.text(l.appChannelsTitle)));
    await tester.pumpAndSettle();
    final anchor = viewTop + viewport.position.viewportDimension * appearance.appearance.sectionPosition;
    expect(tester.getTopLeft(row).dy, closeTo(anchor, 1));
    expect(tester.getBottomRight(row).dy, lessThanOrEqualTo(1080));
    final editor = find.byType(LauncherSectionPanelPage);
    expect(FocusManager.instance.primaryFocus?.context
        ?.findAncestorWidgetOfExactType<LauncherSectionPanelPage>(), isNotNull);
    final navigator = Navigator.of(tester.element(editor));
    await tester.tap(find.descendant(of: editor, matching: find.text(l.feedsAndOrder)));
    await tester.pumpAndSettle();
    final lastFeed = find.byKey(const ValueKey('video.app:6'));
    await tester.ensureVisible(lastFeed);
    await tester.tap(lastFeed);
    await tester.pumpAndSettle();
    expect(find.byType(AppChannelEditorPage), findsOneWidget);
    expect(tester.getTopLeft(find.byType(AppContentRow).last).dy, closeTo(anchor, 1));
    navigator.pop();
    await tester.pumpAndSettle();
    expect(tester.getTopLeft(row).dy, closeTo(anchor, 1));
    navigator.pop();
    await tester.pumpAndSettle();
    navigator.pop();
    await tester.pumpAndSettle();
    expect(tester.getTopLeft(row), original);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('section editing moves left settings to the right and restores Home and focus', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final appearance = AppearanceService(await SharedPreferences.getInstance());
    await appearance.set('inactiveOpacity', .2);
    final apps = mkAppService();
    final top = fakeCategory(name: 'Top')
      ..applications.add(fakeApp(packageName: 'preview.top'));
    final bottom = fakeCategory(name: 'Bottom')
      ..applications.add(fakeApp(packageName: 'preview.bottom'));
    final hidden = fakeCategory(name: 'Hidden')..visible = false;
    when(apps.launcherSections).thenReturn([
      top, LauncherSpacer(id: -10, height: 1200), bottom, hidden,
    ]);
    when(apps.categories).thenReturn([top, bottom, hidden]);
    when(apps.persistSectionsOrder()).thenAnswer((_) async {});
    await _pumpWidgetWithProviders(tester, mkWallpaperService(), apps,
      mkSettingsService(), appearance: appearance);

    final card = find.byWidgetPredicate((w) =>
        w is AppCard && w.application.packageName == 'preview.bottom');
    final topCard = find.byWidgetPredicate((w) =>
        w is AppCard && w.application.packageName == 'preview.top');
    final bottomSection = find.byWidgetPredicate((w) =>
        w is HomeSection && w.category.id == bottom.id);
    final original = tester.getTopLeft(topCard);
    expect(tester.getTopLeft(bottomSection).dy, greaterThan(1080));
    // Neighboring cards may be prepared offscreen before the preview scroll.
    expect(tester.getTopLeft(card).dy, greaterThan(1080));
    getSettingsFocusNode(tester)!.requestFocus();
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    Navigator.of(tester.element(find.byType(SettingsPanelPage)))
        .pushNamed(LauncherSectionsPanelPage.routeName);
    await tester.pumpAndSettle();

    final list = find.byType(LauncherSectionsPanelPage);
    bool? panelOnRight() => tester.widget<SidePanelDialog>(find.byType(SidePanelDialog)).isRightSide;
    expect(panelOnRight(), isFalse);
    final bottomTile = find.ancestor(
      of: find.descendant(of: list, matching: find.text('Bottom')),
      matching: find.byType(FocusableSettingsTile),
    );
    final bottomTileNode = tester.widget<FocusableSettingsTile>(bottomTile).focusNode!;
    bottomTileNode.requestFocus();
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    final editor = find.byType(LauncherSectionPanelPage);
    final editorContext = tester.element(editor);
    final l = AppLocalizations.of(editorContext)!;
    expect(panelOnRight(), isTrue);
    expect(tester.getBottomRight(card).dy, lessThanOrEqualTo(1080));
    final previewX = tester.getTopLeft(card).dx;
    expect(previewX, closeTo(original.dx, .01));
    expect(isAppCardFocused(tester, 'preview.bottom'), isFalse);

    final appearanceTile = find.descendant(of: editor, matching: find.text(l.categoryAppearance));
    await tester.ensureVisible(appearanceTile);
    await tester.tap(appearanceTile);
    await tester.pumpAndSettle();
    expect(find.byType(CategoryAppearancePage), findsOneWidget);
    expect(panelOnRight(), isTrue);
    expect(FocusManager.instance.primaryFocus?.context
        ?.findAncestorWidgetOfExactType<CategoryAppearancePage>(), isNotNull);
    await appearance.setCategoryTile(bottom.id, 'sectionPadding', 48);
    await tester.pumpAndSettle();
    expect(tester.getBottomRight(card).dy, lessThanOrEqualTo(1080));
    expect(tester.getTopLeft(card).dx, greaterThan(previewX));

    final navigator = Navigator.of(editorContext);
    navigator.pop();
    await tester.pumpAndSettle();
    navigator.pop();
    await tester.pumpAndSettle();
    expect(panelOnRight(), isFalse);
    expect(tester.getTopLeft(topCard), original);
    expect(bottomTileNode.hasPrimaryFocus, isTrue);
    expect(tester.getTopLeft(card).dy, greaterThan(1080));
    await tester.tap(find.descendant(of: list, matching: find.text('Hidden')));
    await tester.pumpAndSettle();
    expect(panelOnRight(), isFalse);
    expect(tester.getTopLeft(topCard), original);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(isSettingsIconFocused(tester), isTrue);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    expect(isAppCardFocused(tester, 'preview.top'), isTrue);

    await tester.pumpWidget(const SizedBox());
    appearance.dispose();
  });
  testWidgets('closing section settings restores a distant card after layout changes above it', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final appearance = AppearanceService(await SharedPreferences.getInstance());
    final apps = mkAppService();
    final top = fakeCategory(name: 'Top')
      ..applications.add(fakeApp(packageName: 'preview.top'));
    final bottom = fakeCategory(name: 'Bottom')
      ..applications.add(fakeApp(packageName: 'preview.bottom'));
    when(apps.launcherSections).thenReturn([
      top, LauncherSpacer(id: -10, height: 2400), bottom,
    ]);
    when(apps.persistSectionsOrder()).thenAnswer((_) async {});
    await _pumpWidgetWithProviders(tester, mkWallpaperService(), apps,
      mkSettingsService(), appearance: appearance);

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    expect(isAppCardFocused(tester, 'preview.bottom'), isTrue);
    final bottomCard = find.byWidgetPredicate((w) =>
        w is AppCard && w.application.packageName == 'preview.bottom');
    final original = tester.getTopLeft(bottomCard);

    await tester.tap(find.byIcon(Icons.settings_outlined));
    await tester.pumpAndSettle();
    Navigator.of(tester.element(find.byType(SettingsPanelPage)))
        .pushNamed(LauncherSectionsPanelPage.routeName);
    await tester.pumpAndSettle();
    await tester.tap(find.descendant(
      of: find.byType(LauncherSectionsPanelPage), matching: find.text('Top'),
    ));
    await tester.pumpAndSettle();
    expect(tester.getTopLeft(bottomCard).dy, greaterThan(1080));
    await appearance.setCategoryTile(top.id, 'sectionPadding', 64);
    await tester.pumpAndSettle();

    Navigator.of(tester.element(find.byType(LauncherSectionPanelPage)),
      rootNavigator: true).pop();
    await tester.pumpAndSettle();
    expect(tester.getTopLeft(bottomCard), original);
    expect(isAppCardFocused(tester, 'preview.bottom'), isTrue);

    await tester.pumpWidget(const SizedBox());
    appearance.dispose();
  });
  for (final titles in [true, false]) {
    testWidgets('selected name stays in header without moving bottom grid, titles=$titles', (tester) async {
      SharedPreferences.setMockInitialValues({});
      final appearance = AppearanceService(await SharedPreferences.getInstance());
      await appearance.set('sectionTitles', titles);
      await appearance.set('sectionPosition', 1);
      await appearance.set('focusEffect', 'border');
      final apps = mkAppService();
      final category = fakeCategory(name: 'Мои приложения', type: CategoryType.grid, columnsCount: 4);
      category.applications.addAll(List.generate(8, (i) => fakeApp(
        packageName: 'header.$i', name: i == 0 ? 'Первое' : 'Очень длинное название выбранного приложения $i',
      )));
      when(apps.launcherSections).thenReturn([category]);
      await _pumpWidgetWithProviders(tester, mkWallpaperService(), apps,
        mkSettingsService(), appearance: appearance);
      getFocusNodeForApp(tester, 'header.0')!.requestFocus();
      await tester.pumpAndSettle();
      final before = getFocusNodeForApp(tester, 'header.0')!.rect;
      await appearance.set('labels', 'selected');
      await tester.pumpAndSettle();
      final label = find.byKey(ValueKey(('selected-app-label', category.id)));
      expect(tester.widget<Text>(label).data, 'Первое');
      expect(tester.getRect(label).bottom, lessThan(getFocusNodeForApp(tester, 'header.0')!.rect.top));
      if (titles) {
        expect(getFocusNodeForApp(tester, 'header.0')!.rect, before);
        expect((tester.getCenter(label).dy - tester.getCenter(find.text('Мои приложения')).dy).abs(), lessThan(1));
      } else {
        expect(find.text('Мои приложения'), findsNothing);
      }
      final cell = getFocusNodeForApp(tester, 'header.1')!.rect;
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await tester.pumpAndSettle();
      expect(tester.widget<Text>(label).data, 'Очень длинное название выбранного приложения 1');
      expect(getFocusNodeForApp(tester, 'header.1')!.rect, cell);
      expect(isAppCardFocused(tester, 'header.1'), isTrue);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
      appearance.dispose();
    });
  }
  for (final type in [CategoryType.row, CategoryType.grid]) {
    testWidgets('Up reaches settings even when an update is available: $type', (tester) async {
      SharedPreferences.setMockInitialValues({automaticUpdatesKey: true,
        updateCheckTimeKey: DateTime.now().millisecondsSinceEpoch});
      final updates = UpdateService(await SharedPreferences.getInstance(),
        environment: () async => {'play': false, 'version': '1.0.0',
          'versionCode': 1, 'abis': ['armeabi-v7a']});
      updates.release = AppRelease('v1.0.0+2', Uri.parse('https://github.com/update.apk'), 3, null);
      final apps = mkAppService();
      final category = fakeCategory(type: type)..applications.add(fakeApp(packageName: 'notice.app'));
      when(apps.launcherSections).thenReturn([category]);
      await _pumpWidgetWithProviders(tester, mkWallpaperService(), apps, mkSettingsService(), updates: updates);
      getFocusNodeForApp(tester, 'notice.app')!.requestFocus();
      await tester.pumpAndSettle();
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
      await tester.pumpAndSettle();
      expect(isSettingsIconFocused(tester), isTrue);
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pumpAndSettle();
      expect(isAppCardFocused(tester, 'notice.app'), isTrue);
      await updates.setNotificationsEnabled(false);
      await tester.pumpAndSettle();
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
      await tester.pumpAndSettle();
      expect(isSettingsIconFocused(tester), isTrue);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox.shrink());
      updates.dispose();
    });
  }
  for (final labels in ['none', 'selected', 'all']) {
    testWidgets('outline shadow toggle preserves grid cell bounds with labels=$labels', (tester) async {
      SharedPreferences.setMockInitialValues({});
      final appearance = AppearanceService(await SharedPreferences.getInstance());
      await appearance.set('labels', labels);
      await appearance.set('focusEffect', 'border');
      final service = mkAppService();
      final category = fakeCategory(type: CategoryType.grid, columnsCount: 4);
      category.applications.addAll(List.generate(8, (i) => fakeApp(packageName: 'shadow.$i')));
      when(service.launcherSections).thenReturn([category]);
      await _pumpWidgetWithProviders(tester, mkWallpaperService(), service,
        mkSettingsService(), appearance: appearance);
      await tester.pumpAndSettle();
      final before = [for (var i = 0; i < 8; i++) getFocusNodeForApp(tester, 'shadow.$i')!.rect];
      await appearance.set('focusShadow', true);
      await tester.pumpAndSettle();
      expect([for (var i = 0; i < 8; i++) getFocusNodeForApp(tester, 'shadow.$i')!.rect], before);
      await appearance.set('focusShadow', false);
      await tester.pumpAndSettle();
      expect([for (var i = 0; i < 8; i++) getFocusNodeForApp(tester, 'shadow.$i')!.rect], before);
      await tester.pumpWidget(const SizedBox());
      appearance.dispose();
    });
  }
  for (final scrollMode in ['anchored', 'free']) {
    for (final shape in [
      {'aspectRatio': 1.0, 'radius': 100, 'size': 128, 'labels': 'none'},
      {'aspectRatio': 1.0, 'radius': 0, 'size': 64, 'labels': 'all'},
      {'aspectRatio': .5, 'radius': 50, 'size': 256, 'labels': 'all'},
      {'aspectRatio': 16 / 9, 'radius': 16, 'size': 256, 'labels': 'selected'},
      {'aspectRatio': 21 / 9, 'radius': 100, 'size': 64, 'labels': 'all'},
    ]) {
      testWidgets('three complete grid rows move together: $scrollMode $shape', (tester) async {
        SharedPreferences.setMockInitialValues({});
        final appearance = AppearanceService(await SharedPreferences.getInstance());
        addTearDown(appearance.dispose);
        await appearance.set('sectionScroll', scrollMode);
        for (final entry in shape.entries) { await appearance.set(entry.key, entry.value); }
        await appearance.set('horizontalGap', 8);
        await appearance.set('verticalGap', 8);
        await appearance.set('focusPulse', false);
        final apps = mkAppService();
        final grid = Category(id: 77, name: 'Three-row grid', type: CategoryType.grid, columnsCount: 6)
          ..applications.addAll(List.generate(14, (i) => fakeApp(packageName: 'whole.$i')));
        when(apps.launcherSections).thenReturn([grid]);
        when(apps.categories).thenReturn([grid]);
        await appearance.setCategory(77, 'maxRows', 3);
        await _pumpWidgetWithProviders(tester, mkWallpaperService(), apps, mkSettingsService(), appearance: appearance, pixelRatio: 2);
        getFocusNodeForApp(tester, 'whole.0')!.requestFocus();
        await tester.pumpAndSettle();
        final viewport = find.byType(ReorderingTileViewport);
        final layout = tester.widget<ReorderingTileViewport>(viewport).layout;
        expect(tester.getSize(viewport).height, closeTo(3 * layout.stepY - layout.gapY, .01));
        final inner = tester.state<ScrollableState>(find.descendant(of: viewport, matching: find.byType(Scrollable)).first).position;
        expect(inner.maxScrollExtent, closeTo(0, .01));
        final title = find.text('Three-row grid');
        final first = getFocusNodeForApp(tester, 'whole.0')!.rect;
        final heading = tester.getRect(title);
        for (final index in [6, 12]) {
          await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
          await tester.pumpAndSettle();
          expect(isAppCardFocused(tester, 'whole.$index'), isTrue);
          final tile = getFocusNodeForApp(tester, 'whole.$index')!.rect;
          final outer = tester.getRect(find.byType(SingleChildScrollView).first);
          // A single tile taller than the screen cannot fit, but its bottom is revealed.
          expect(tile.bottom, lessThanOrEqualTo(outer.bottom + .1));
        }
        expect(heading.top - tester.getRect(title).top,
          closeTo(first.top - getFocusNodeForApp(tester, 'whole.0')!.rect.top, .1));
        expect(inner.pixels, 0);
        for (final index in [6, 0]) {
          await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
          await tester.pumpAndSettle();
          expect(isAppCardFocused(tester, 'whole.$index'), isTrue);
        }
        if (scrollMode == 'anchored') expect(tester.getRect(title).top, closeTo(heading.top, .1));
        expect(tester.takeException(), isNull);
        await tester.pumpWidget(const SizedBox());
      });
    }
  }

  testWidgets('changing grid geometry reveals the selected row inside its new window', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final appearance = AppearanceService(await SharedPreferences.getInstance());
    addTearDown(appearance.dispose);
    final apps = mkAppService();
    final grid = Category(id: 77, name: 'Changing grid', type: CategoryType.grid, columnsCount: 6)
      ..applications.addAll(List.generate(30, (i) => fakeApp(packageName: 'resize.$i')));
    when(apps.launcherSections).thenReturn([grid]);
    await appearance.set('focusPulse', false);
    await appearance.setCategory(77, 'maxRows', 3);
    await _pumpWidgetWithProviders(tester, mkWallpaperService(), apps, mkSettingsService(), appearance: appearance, pixelRatio: 2);
    getFocusNodeForApp(tester, 'resize.0')!.requestFocus();
    await tester.pumpAndSettle();
    for (var i = 0; i < 2; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pumpAndSettle();
    }
    for (final limit in [1, 2, 3, 0]) {
      await appearance.setCategory(77, 'maxRows', limit);
      await tester.pumpAndSettle();
      expect(isAppCardFocused(tester, 'resize.12'), isTrue);
      final viewport = tester.getRect(find.byType(ReorderingTileViewport));
      final tile = getFocusNodeForApp(tester, 'resize.12')!.rect;
      expect(tile.top, greaterThanOrEqualTo(viewport.top - .1));
      expect(tile.bottom, lessThanOrEqualTo(viewport.bottom + .1));
    }
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('limited category grid keeps every row reachable by remote', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final appearance = AppearanceService(await SharedPreferences.getInstance());
    final service = mkAppService();
    final category = Category(id: 77, name: 'Applications', type: CategoryType.grid, columnsCount: 6);
    category.applications.addAll(List.generate(30, (i) => fakeApp(packageName: 'limited.$i')));
    when(service.launcherSections).thenReturn([category]);
    await appearance.setCategory(77, 'maxRows', 2);
    await appearance.setCategory(77, 'padding', 16);
    await appearance.setCategory(77, 'background', 0x8011141B);
    await _pumpWidgetWithProviders(tester, mkWallpaperService(), service, mkSettingsService(), appearance: appearance);
    final viewport = find.byType(ReorderingTileViewport);
    final layout = tester.widget<ReorderingTileViewport>(viewport).layout;
    expect(tester.getSize(viewport).height, closeTo(2 * layout.stepY - layout.gapY, .01));
    final inner = tester.state<ScrollableState>(find.descendant(of: viewport, matching: find.byType(Scrollable)).first).position;
    expect(inner.maxScrollExtent, greaterThan(0));
    getFocusNodeForApp(tester, 'limited.0')!.requestFocus();
    await tester.pumpAndSettle();
    for (var row = 1; row < 5; row++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pumpAndSettle();
      expect(getFocusNodeForApp(tester, 'limited.${row * 6}')!.hasFocus, isTrue);
    }
    expect(inner.pixels, greaterThan(0));
    for (var row = 3; row >= 0; row--) {
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
      await tester.pumpAndSettle();
      expect(getFocusNodeForApp(tester, 'limited.${row * 6}')!.hasFocus, isTrue);
    }
    expect(inner.pixels, 0);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
    appearance.dispose();
  });

  testWidgets('each size step changes grid tiles; fixed columns win over global size', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final appearance = AppearanceService(await SharedPreferences.getInstance());
    final apps = mkAppService();
    final category = fakeCategory(columnsCount: 6)
      ..applications.addAll(List.generate(30, (i) => fakeApp(packageName: 'size.$i')));
    when(apps.launcherSections).thenReturn([category]);
    await appearance.setCategory(category.id, 'layout', 'auto');
    await appearance.set('size', 128);
    await _pumpWidgetWithProviders(tester, mkWallpaperService(), apps, mkSettingsService(), appearance: appearance, pixelRatio: 2);
    final tile = find.byKey(const Key('size.0'));
    final before = tester.getSize(tile);
    await appearance.set('size', 136);
    await tester.pumpAndSettle();
    expect(tester.getSize(tile).width - before.width, closeTo(8 * 16 / 9, 0.01));
    await appearance.setCategory(category.id, 'layout', 'columns');
    await tester.pumpAndSettle();
    final fixed = tester.getSize(tile);
    await appearance.set('size', 160);
    await tester.pumpAndSettle();
    expect(tester.getSize(tile), fixed);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    expect(isAppCardFocused(tester, 'size.6'), isTrue);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox()); appearance.dispose();
  });

  testWidgets('multiple rows scroll together, preserve order and never wrap', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final appearance = AppearanceService(await SharedPreferences.getInstance());
    final apps = mkAppService();
    final category = fakeCategory()..applications.addAll(List.generate(23, (i) => fakeApp(packageName: 'rows.$i')));
    when(apps.launcherSections).thenReturn([category]);
    await appearance.setCategory(category.id, 'layout', 'rows');
    await appearance.setCategory(category.id, 'rows', 2);
    await appearance.setCategory(category.id, 'columns', 4);
    await _pumpWidgetWithProviders(tester, mkWallpaperService(), apps, mkSettingsService(), appearance: appearance, pixelRatio: 2);
    final start = tester.getTopLeft(find.byKey(const Key('rows.12'))).dx;
    for(var i=1;i<=6;i++) { await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight); await tester.pumpAndSettle(); }
    expect(isAppCardFocused(tester, 'rows.6'), isTrue);
    expect(tester.getTopLeft(find.byKey(const Key('rows.16'))).dx,
        closeTo(tester.getTopLeft(find.byKey(const Key('rows.4'))).dx, .1));
    expect(tester.getTopLeft(find.byKey(const Key('rows.16'))).dx, lessThan(start + 4 * 250));
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown); await tester.pumpAndSettle();
    expect(isAppCardFocused(tester, 'rows.18'), isTrue);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp); await tester.pumpAndSettle();
    expect(isAppCardFocused(tester, 'rows.6'), isTrue);
    for(var i=0;i<20;i++) { await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight); await tester.pumpAndSettle(); }
    expect(isAppCardFocused(tester, 'rows.11'), isTrue);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox()); appearance.dispose();
  });

  for (final spacerHeight in [10, 250]) {
    testWidgets('first tile preserves full top spacer and category title: $spacerHeight', (tester) async {
      final apps = mkAppService();
      final category = fakeCategory(name: 'All apps')
        ..applications.addAll(List.generate(60, (i) => fakeApp(packageName: 'spacer.$i')));
      when(apps.launcherSections).thenReturn([
        LauncherSpacer(id: 9999, height: spacerHeight), category,
      ]);
      SharedPreferences.setMockInitialValues({});
      final appearance = AppearanceService(await SharedPreferences.getInstance());
      await appearance.set('sectionScroll', 'free');
      addTearDown(appearance.dispose);
      await _pumpWidgetWithProviders(tester, mkWallpaperService(), apps, mkSettingsService(), appearance: appearance, pixelRatio: 2);
      getFocusNodeForApp(tester, 'spacer.0')!.requestFocus(); await tester.pumpAndSettle();
      final scroll = tester.widget<SingleChildScrollView>(find.byType(SingleChildScrollView).first).controller!;
      expect(scroll.offset, 0);
      final title = tester.getRect(find.text('All apps'));
      final spacer = tester.getRect(find.byKey(const Key('9999')));
      expect(spacer.height, spacerHeight);
      expect(title.top, greaterThanOrEqualTo(spacer.bottom));
      expect(title.top, greaterThan(0));
      final panelBottom = tester.getBottomLeft(find.byType(FocusAwareAppBar)).dy;
      final viewport = find.byType(SingleChildScrollView).first;
      expect(spacer.top - panelBottom, 24,
          reason: 'The initial gap below the panel must be preserved');
      expect(tester.getTopLeft(viewport).dy, panelBottom,
          reason: 'Content must clip at the panel edge, without a fixed gap');
      scroll.jumpTo(24);
      await tester.pumpAndSettle();
      expect(tester.getRect(find.text('All apps')).top, closeTo(title.top - 24, .01));
      expect(tester.getRect(find.byKey(const Key('9999'))).top, panelBottom);
      expect(tester.getTopLeft(viewport).dy, panelBottom);
      expect(isAppCardFocused(tester, 'spacer.0'), isTrue);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
    });
  }

  testWidgets('anchored sections keep position at both ends; free mode preserves selection', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final appearance = AppearanceService(await SharedPreferences.getInstance());
    final apps = mkAppService();
    final first = fakeCategory(type: CategoryType.row)..applications.add(fakeApp(packageName: 'anchor.first'));
    final last = fakeCategory(type: CategoryType.row)..applications.add(fakeApp(packageName: 'anchor.last'));
    when(apps.launcherSections).thenReturn([first,last]);
    await _pumpWidgetWithProviders(tester, mkWallpaperService(), apps, mkSettingsService(), appearance: appearance);
    final y = tester.getTopLeft(find.byKey(const Key('anchor.first'))).dy;
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown); await tester.pumpAndSettle();
    expect(isAppCardFocused(tester, 'anchor.last'), isTrue);
    expect(tester.getTopLeft(find.byKey(const Key('anchor.last'))).dy, closeTo(y, 1));
    await appearance.set('sectionScroll', 'free'); await tester.pumpAndSettle();
    expect(isAppCardFocused(tester, 'anchor.last'), isTrue);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox()); appearance.dispose();
  });

  for (final mode in ['anchored', 'free']) {
    testWidgets('empty section uses the home scroll motion in $mode mode', (tester) async {
      SharedPreferences.setMockInitialValues({});
      final appearance = AppearanceService(await SharedPreferences.getInstance());
      addTearDown(appearance.dispose);
      await appearance.set('sectionScroll', mode);
      await appearance.set('focusPulse', false);
      final apps = mkAppService();
      final first = fakeCategory(type: CategoryType.row)
        ..applications.add(fakeApp(packageName: 'before.empty'));
      final empty = fakeCategory(name: 'Empty section');
      final last = fakeCategory(type: CategoryType.row)
        ..applications.add(fakeApp(packageName: 'after.empty'));
      when(apps.launcherSections).thenReturn([
        first,
        LauncherSpacer(id: 801, height: 560),
        empty,
        LauncherSpacer(id: 802, height: 560),
        last,
      ]);
      await _pumpWidgetWithProviders(
        tester, mkWallpaperService(), apps, mkSettingsService(),
        appearance: appearance, pixelRatio: 2,
      );
      final viewport = find.byType(SingleChildScrollView).first;
      final scroll = tester.widget<SingleChildScrollView>(viewport).controller!;
      final tile = find.ancestor(
        of: find.text('This section is empty. Press OK to manage sections.'),
        matching: find.byType(InkWell),
      );
      for (final (category, key, direction) in [
        (first, LogicalKeyboardKey.arrowDown, 1),
        (last, LogicalKeyboardKey.arrowUp, -1),
      ]) {
        final package = category.applications.single.packageName;
        final from = find.byWidgetPredicate(
          (widget) => widget is HomeSection && widget.category == category,
        );
        final focus = CategoryFocus.maybeOf(tester.element(from))!;
        unawaited(focus.focusPackage(package));
        await tester.pumpAndSettle();
        expect(isAppCardFocused(tester, package), isTrue);
        final start = scroll.offset;
        await tester.sendKeyEvent(key);
        // The focus frame queues the reveal; the next frame starts its ticker.
        await tester.pump();
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 80));
        final middle = scroll.offset;
        expect(scroll.position.isScrollingNotifier.value, isTrue);
        await tester.pumpAndSettle();
        expect((middle - start) * direction, greaterThan(0));
        expect((scroll.offset - middle) * direction, greaterThan(0));
        expect(tester.widget<InkWell>(tile).focusNode!.hasPrimaryFocus, isTrue);
        final view = tester.getRect(viewport);
        final card = tester.getRect(tile);
        expect(card.top, greaterThanOrEqualTo(view.top));
        expect(card.bottom, lessThanOrEqualTo(view.bottom));
      }
      await tester.pumpWidget(const SizedBox());
    });
  }

  testWidgets('grid remembers desired column and leaves only at the data edge', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final appearance = AppearanceService(await SharedPreferences.getInstance());
    addTearDown(appearance.dispose);
    final apps = mkAppService();
    final grid = fakeCategory()..applications.addAll(List.generate(10, (i) => fakeApp(packageName: 'edge.$i')));
    final row = fakeCategory(type: CategoryType.row)..applications.addAll(List.generate(10, (i) => fakeApp(packageName: 'next.$i')));
    when(apps.launcherSections).thenReturn([grid, row]);
    await appearance.setCategory(grid.id, 'layout', 'grid');
    await appearance.setCategory(grid.id, 'columns', 4);
    await appearance.setCategory(grid.id, 'maxRows', 2);
    await appearance.setCategory(row.id, 'columns', 4);
    await _pumpWidgetWithProviders(tester, mkWallpaperService(), apps, mkSettingsService(), appearance: appearance, pixelRatio: 2);
    Future<void> key(LogicalKeyboardKey key) async { await tester.sendKeyEvent(key); await tester.pumpAndSettle(); }
    for (var i = 0; i < 3; i++) { await key(LogicalKeyboardKey.arrowRight); }
    await key(LogicalKeyboardKey.arrowDown); expect(isAppCardFocused(tester, 'edge.7'), isTrue);
    await key(LogicalKeyboardKey.arrowDown); expect(isAppCardFocused(tester, 'edge.9'), isTrue);
    await key(LogicalKeyboardKey.arrowUp); expect(isAppCardFocused(tester, 'edge.7'), isTrue);
    await key(LogicalKeyboardKey.arrowDown);
    await key(LogicalKeyboardKey.arrowDown); expect(isAppCardFocused(tester, 'next.1'), isTrue);
    await key(LogicalKeyboardKey.arrowUp); expect(isAppCardFocused(tester, 'edge.9'), isTrue);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
  });

  for (final smooth in [true, false]) {
    testWidgets('limited grid scrolls with the selected tile in view smooth=$smooth', (tester) async {
      SharedPreferences.setMockInitialValues({});
      final appearance = AppearanceService(await SharedPreferences.getInstance());
      addTearDown(appearance.dispose);
      await appearance.set('smoothSectionScroll', smooth);
      await appearance.set('smoothRowScroll', !smooth);
      await appearance.set('focusPulse', false);
      final apps = mkAppService();
      final grid = Category(id: 77, name: 'Grid', type: CategoryType.grid, columnsCount: 4)
        ..applications.addAll(List.generate(40, (i) => fakeApp(packageName: 'limited.$i')));
      await appearance.setCategory(grid.id, 'maxRows', 2);
      when(apps.launcherSections).thenReturn([grid]);
      await _pumpWidgetWithProviders(tester, mkWallpaperService(), apps,
          mkSettingsService(), appearance: appearance, pixelRatio: 2);
      final inner = find.descendant(of: find.byType(HomeSection), matching: find.byType(Scrollable));
      final position = tester.state<ScrollableState>(inner).position;
      var row = 0;
      for (final delta in [1, 1, 1, 1, 1, 1, -1, -1, -1, -1]) {
        row += delta;
        final before = position.pixels;
        await tester.sendKeyEvent(delta > 0 ? LogicalKeyboardKey.arrowDown : LogicalKeyboardKey.arrowUp);
        if (smooth) expect(position.pixels, before);
        await tester.pump(const Duration(milliseconds: 32));
        final package = 'limited.${row * 4}';
        expect(isAppCardFocused(tester, package), isTrue);
        final rect = tester.getRect(find.byKey(ValueKey(package)));
        final viewport = tester.getRect(inner);
        expect(rect.top, greaterThanOrEqualTo(viewport.top - .01));
        expect(rect.bottom, lessThanOrEqualTo(viewport.bottom + .01));
        if (row == 3 && delta > 0) expect(position.isScrollingNotifier.value, smooth);
      }
      await tester.sendKeyEvent(LogicalKeyboardKey.select);
      await tester.pump(const Duration(milliseconds: 650));
      await tester.pumpAndSettle();
      verify(apps.launchApp(grid.applications[8])).called(1);
      await tester.pumpWidget(const SizedBox());
    });
  }

  for (final (smooth, rtl) in [(true, false), (true, true), (false, false)]) {
    testWidgets('ordinary app row keeps focus during scrolling smooth=$smooth rtl=$rtl', (tester) async {
      SharedPreferences.setMockInitialValues({});
      final appearance = AppearanceService(await SharedPreferences.getInstance());
      addTearDown(appearance.dispose);
      await appearance.set('smoothRowScroll', smooth);
      await appearance.set('rowScrollSpeed', .5);
      final apps = mkAppService();
      final category = fakeCategory(type: CategoryType.row)..applications.addAll(
          List.generate(12, (i) => fakeApp(packageName: 'scroll.$i')));
      when(apps.launcherSections).thenReturn([category]);
      await appearance.setCategory(category.id, 'columns', 3);
      await _pumpWidgetWithProviders(tester, mkWallpaperService(), apps,
          mkSettingsService(), appearance: appearance, pixelRatio: 2,
          locale: Locale(rtl ? 'ar' : 'en'));
      final row = find.descendant(of: find.byType(HomeSection), matching: find.byType(Scrollable));
      final position = tester.state<ScrollableState>(row).position;
      final viewport = tester.getRect(row);
      final forward = rtl ? LogicalKeyboardKey.arrowLeft : LogicalKeyboardKey.arrowRight;
      final backward = rtl ? LogicalKeyboardKey.arrowRight : LogicalKeyboardKey.arrowLeft;
      final keys = [...List.filled(9, forward), ...List.filled(7, backward)];
      var index = 0;
      var sampledMotion = false;
      for (final key in keys) {
        index += key == forward ? 1 : -1;
        await tester.sendKeyEvent(key);
        await tester.pump(const Duration(milliseconds: 16));
        expect(isAppCardFocused(tester, 'scroll.$index'), isTrue);
        final card = tester.getRect(find.byKey(ValueKey('scroll.$index')));
        expect(card.left, greaterThanOrEqualTo(viewport.left - .01));
        expect(card.right, lessThanOrEqualTo(viewport.right + .01));
        if (!smooth) expect(position.isScrollingNotifier.value, isFalse);
        if (!sampledMotion && position.isScrollingNotifier.value) {
          final before = position.pixels;
          await tester.pump(const Duration(milliseconds: 64));
          expect(position.pixels, greaterThan(before));
          expect(position.isScrollingNotifier.value, isTrue);
          await tester.sendKeyEvent(LogicalKeyboardKey.select);
          await tester.pump(const Duration(milliseconds: 150));
          verify(apps.launchApp(category.applications[index])).called(1);
          sampledMotion = true;
        }
      }
      expect(sampledMotion, smooth);
      await tester.pump(const Duration(milliseconds: 500));
      await tester.pumpWidget(const SizedBox());
    });
  }

  testWidgets('rapid arrows, relayout and removal preserve a single meaningful selection', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final appearance = AppearanceService(await SharedPreferences.getInstance());
    addTearDown(appearance.dispose);
    final apps = mkAppService();
    final category = fakeCategory(type: CategoryType.row)
      ..applications.addAll(List.generate(24, (i) => fakeApp(packageName: 'rapid.$i')));
    when(apps.launcherSections).thenReturn([category]);
    await appearance.setCategory(category.id, 'columns', 4);
    await _pumpWidgetWithProviders(tester, mkWallpaperService(), apps, mkSettingsService(), appearance: appearance, pixelRatio: 2);
    for (var i = 0; i < 6; i++) { await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight); }
    await tester.pumpAndSettle();
    expect(isAppCardFocused(tester, 'rapid.6'), isTrue);
    for (final mode in ['rows', 'grid', 'row']) {
      await appearance.setCategory(category.id, 'layout', mode);
      await tester.pumpAndSettle();
      expect(isAppCardFocused(tester, 'rapid.6'), isTrue);
      final packages = tester.widgetList<AppCard>(find.byType(AppCard)).map((c) => c.application.packageName).toList();
      expect(packages.toSet().length, packages.length);
    }
    category.applications.removeWhere((a) => a.packageName == 'rapid.6');
    await appearance.set('horizontalGap', 18);
    await tester.pumpAndSettle();
    expect(isAppCardFocused(tester, 'rapid.7'), isTrue);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    getSettingsFocusNode(tester)!.requestFocus();
    await tester.pumpAndSettle();
    expect(isSettingsIconFocused(tester), isTrue);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
  });

  for (final sort in [CategorySort.mostUsed, CategorySort.lastUsed]) {
    for (final type in [CategoryType.row, CategoryType.grid]) {
      testWidgets('usage order refreshes immediately with section focused: $sort $type', (tester) async {
        SharedPreferences.setMockInitialValues({});
        tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
        final apps = mkAppService();
        final appearance = AppearanceService(await SharedPreferences.getInstance());
        final category = fakeCategory(sort: sort, type: type)
          ..applications.addAll([
            fakeApp(packageName: 'usage.a'),
            fakeApp(packageName: 'usage.b'),
            ...List.generate(38, (i) => fakeApp(packageName: 'usage.extra.$i')),
          ]);
        when(apps.launcherSections).thenReturn([category]);
        await _pumpWidgetWithProviders(tester, mkWallpaperService(), apps, mkSettingsService(), appearance: appearance);
        getFocusNodeForApp(tester, 'usage.b')!.requestFocus();
        await tester.pumpAndSettle();
        List<String> order() => tester.widgetList<AppCard>(find.byType(AppCard))
            .map((card) => card.application.packageName).toList();
        final launched = category.applications[1];
        when(apps.launchApp(launched)).thenAnswer((_) async {
          launched.launchCount++;
          category.applications.remove(launched);
          category.applications.add(launched);
          // A provider notification rebuilds the section after recording usage.
          await appearance.set('animateReordering', true);
          return true;
        });
        await tester.sendKeyEvent(LogicalKeyboardKey.enter);
        await tester.pumpAndSettle();
        verify(apps.launchApp(launched)).called(1);
        expect(launched.launchCount, 1);
        expect(order().last, 'usage.b');
        expect(isAppCardFocused(tester, 'usage.b'), isTrue);
        tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
        tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
        tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
        await tester.pumpAndSettle();
        expect(order().last, 'usage.b');
        expect(isAppCardFocused(tester, 'usage.b'), isTrue);
        await tester.pump(const Duration(milliseconds: 500));
        await tester.pumpWidget(const SizedBox());
        appearance.dispose();
      });
    }
  }

  setUpAll(() async {
    final binding = TestWidgetsFlutterBinding.ensureInitialized();
    binding.platformDispatcher.views.single.physicalSize = Size(1280, 720);
    binding.platformDispatcher.views.single.devicePixelRatio = 1.0;
    // Scale-down the font size because the font 'Ahem' used when running tests is much wider than Roboto
    binding.platformDispatcher.textScaleFactorTestValue = 0.8;
  });

  testWidgets("Home page shows categories with apps", (tester) async {
    final appsService = mkAppService();
    final favoritesCategory = fakeCategory(name: "Favorites", order: 0, type: CategoryType.row);
    final applicationsCategory = fakeCategory(name: "Applications", order: 1);
    favoritesCategory.applications.add(fakeApp(
      packageName: "me.efesser.flauncher.1",
      name: "FLauncher 1",
      version: "1.0.0",
    ));
    applicationsCategory.applications.add(fakeApp(
      packageName: "me.efesser.flauncher.2",
      name: "FLauncher 2",
      version: "2.0.0",
    ));
    when(appsService.launcherSections).thenReturn([
      favoritesCategory,
      applicationsCategory,
    ]);

    await _pumpWidgetWith(tester, appsService);

    expect(find.text("Applications"), findsOneWidget);
    expect(find.text("Favorites"), findsOneWidget);
    expect(find.byType(HomeSection), findsNWidgets(2));
    expect(find.byKey(Key("me.efesser.flauncher.2")), findsOneWidget);

    expect(find.byKey(Key("me.efesser.flauncher.1")), findsOneWidget);

    // This was changed by how the the image is made, I don't know what it now should be
    //expect(tester.widget(find.byKey(Key("background"))), isA<Container>());

  });

  testWidgets('section icons use defaults and overrides and follow their visibility', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final appearance = AppearanceService(await SharedPreferences.getInstance());
    addTearDown(appearance.dispose);
    await appearance.set('sectionTitles', true);
    await appearance.set('sectionIcons', true);
    final apps = mkAppService();
    final favorites = Category(id: 1, name: 'Favorites', systemKey: 'favorites')
      ..applications.add(fakeApp(packageName: 'favorite.app'));
    final all = Category(id: 2, name: 'All Apps', systemKey: 'all_apps')
      ..applications.add(fakeApp(packageName: 'all.app'));
    final custom = Category(id: 3, name: 'My section')
      ..applications.add(fakeApp(packageName: 'custom.app'));
    when(apps.launcherSections).thenReturn([favorites, all, custom]);
    await _pumpWidgetWithProviders(tester, mkWallpaperService(), apps,
        mkSettingsService(), appearance: appearance);
    List<SectionIcon> icons() => tester.widgetList<SectionHeadingIcon>(
      find.byType(SectionHeadingIcon),
    ).map((heading) => heading.icon).toList();
    expect(icons(), [SectionIcon.favorites, SectionIcon.allApps, SectionIcon.folder]);
    await appearance.setCategoryTitleIcon(1, SectionIcon.games);
    await appearance.setCategoryTitleIcon(3, SectionIcon.weather);
    await tester.pumpAndSettle();
    expect(icons(), [SectionIcon.games, SectionIcon.allApps, SectionIcon.weather]);
    await appearance.set('sectionIcons', false);
    await tester.pumpAndSettle();
    expect(icons(), isEmpty);
    expect(find.text('My section'), findsOneWidget);
    await appearance.set('sectionIcons', true);
    await appearance.setCategoryTile(3, 'sectionTitles', false);
    await tester.pumpAndSettle();
    expect(icons(), [SectionIcon.games, SectionIcon.allApps]);
    expect(find.text('My section'), findsNothing);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('one early arrow moves on the saved layout and keeps its target', (tester) async {
    final apps = mkAppService() as MockAppsService;
    final listeners = <VoidCallback>{};
    when(apps.addListener(any)).thenAnswer((call) {
      listeners.add(call.positionalArguments.single as VoidCallback);
    });
    final row = fakeCategory(type: CategoryType.row)..applications.addAll([
      fakeApp(packageName: 'early.first'), fakeApp(packageName: 'early.second'),
    ]);
    when(apps.initialized).thenReturn(false);
    when(apps.launcherSections).thenReturn([row]);
    final settings = mkSettingsService();
    when(settings.cardFocusMode).thenReturn(CardFocusMode.first);
    await _pumpWidgetWithProviders(tester, mkWallpaperService(), apps, settings);
    expect(isAppCardFocused(tester, 'early.first'), isTrue);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pumpAndSettle();
    expect(isAppCardFocused(tester, 'early.second'), isTrue);
    when(apps.initialized).thenReturn(true);
    for (final listener in listeners.toList()) { listener(); }
    await tester.pumpAndSettle();
    expect(isAppCardFocused(tester, 'early.second'), isTrue);
  });

  for (final type in CategoryType.values) {
    testWidgets('startup focuses first usable category: $type', (tester) async {
      final strategy = FocusManager.instance.highlightStrategy;
      FocusManager.instance.highlightStrategy = FocusHighlightStrategy.alwaysTouch;
      addTearDown(() => FocusManager.instance.highlightStrategy = strategy);
      final apps = mkAppService();
      final hidden = fakeCategory(type: type)..visible = false;
      final first = fakeCategory(type: type)..applications.add(fakeApp(packageName: 'startup.first'));
      when(apps.launcherSections).thenReturn([hidden, first]);
      final settings = mkSettingsService();
      when(settings.cardFocusMode).thenReturn(CardFocusMode.first);
      await _pumpWidgetWithProviders(tester, mkWallpaperService(), apps, settings);
      expect(isAppCardFocused(tester, 'startup.first'), isTrue);
      final surface = find.descendant(
        of: find.byWidgetPredicate((widget) => widget is AppCard &&
            widget.application.packageName == 'startup.first'),
        matching: find.byType(AppearanceSurface),
      );
      expect(tester.widget<AppearanceSurface>(surface).focused, isTrue);
      expect(tester.takeException(), isNull);
    });
  }

  for (final type in CategoryType.values) {
    for (final custom in [false, true]) {
      testWidgets('hidden app remains visible and focusable in manual section: $type, custom=$custom', (tester) async {
        SharedPreferences.setMockInitialValues({});
        final db = FLauncherDatabase.inMemory();
        final channel = MockFLauncherChannel();
        when(channel.getApplications()).thenAnswer((_) async => [
          {'packageName': 'manual.hidden', 'name': 'Hidden candidate', 'version': '1', 'sideloaded': false},
          {'packageName': 'manual.other', 'name': 'Other', 'version': '1', 'sideloaded': false},
        ]);
        when(channel.addAppsChangedListener(any)).thenReturn(null);
        when(channel.getApplicationIcon(any)).thenAnswer((_) async => kTransparentImage);
        when(channel.getApplicationBanner(any)).thenAnswer((_) async => kTransparentImage);
        late AppsService apps;
        late Category manual;
        try {
          await tester.runAsync(() async {
            apps = AppsService(channel, db);
            for (var i = 0; i < 200 && !apps.initialized; i++) {
              await Future<void>.delayed(const Duration(milliseconds: 5));
            }
            expect(apps.initialized, isTrue);
            final id = custom ? await apps.addCategory('Custom')
                : apps.categories.firstWhere((category) => category.systemKey == 'favorites').id;
            manual = apps.categories.firstWhere((category) => category.id == id);
            await apps.setCategoryType(manual, type);
            manual = apps.categories.firstWhere((category) => category.id == id);
            await apps.addToCategory(apps.getApp('manual.hidden')!, manual);
            await apps.addToCategory(apps.getApp('manual.other')!, manual);
            for (final category in apps.categories.where((category) => category.id != manual.id)) {
              await apps.setCategoryVisible(category.id, false);
            }
          });
          final settings = mkSettingsService();
          when(settings.cardFocusMode).thenReturn(CardFocusMode.first);
          await _pumpWidgetWithProviders(tester, mkWallpaperService(), apps, settings);
          expect(isAppCardFocused(tester, 'manual.hidden'), isTrue);
          await tester.runAsync(() => apps.hideApplication(apps.getApp('manual.hidden')!));
          await tester.pumpAndSettle();
          expect(find.byKey(const Key('manual.hidden')), findsOneWidget);
          expect(isAppCardFocused(tester, 'manual.hidden'), isTrue);
          expect(apps.categories.where((category) => category.isAutomatic).every((category) =>
              category.applications.every((app) => app.packageName != 'manual.hidden')), isTrue);
          await tester.runAsync(() => apps.removeFromCategory(apps.getApp('manual.other')!, manual));
          await tester.pumpAndSettle();
          await tester.runAsync(apps.refreshState);
          await tester.pumpAndSettle();
          tester.state<FLauncherState>(find.byType(FLauncher)).returnHome();
          await tester.pumpAndSettle();
          expect(isAppCardFocused(tester, 'manual.hidden'), isTrue);
          await tester.runAsync(() => apps.addToCategory(apps.getApp('manual.other')!, manual));
          await tester.pumpAndSettle();
          await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
          await tester.pumpAndSettle();
          expect(isAppCardFocused(tester, 'manual.other'), isTrue);
          await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
          await tester.pumpAndSettle();
          expect(isAppCardFocused(tester, 'manual.hidden'), isTrue);
          await tester.runAsync(() => apps.removeFromCategory(apps.getApp('manual.hidden')!, manual));
          await tester.pumpAndSettle();
          expect(find.byKey(const Key('manual.hidden')), findsNothing);
          expect(isAppCardFocused(tester, 'manual.other'), isTrue);
          await tester.runAsync(() => apps.showApplication(apps.getApp('manual.hidden')!));
          await tester.pumpAndSettle();
          expect(find.byKey(const Key('manual.hidden')), findsNothing);
        } finally {
          await tester.pumpWidget(const SizedBox());
          await tester.runAsync(() async { apps.dispose(); await db.close(); });
        }
      });
    }
  }

  for (final remember in [false,true]) {
    for (final type in CategoryType.values) {
    testWidgets('section entry uses nearest edge card despite legacy memory: $remember, $type', (tester) async {
      SharedPreferences.setMockInitialValues({});
      final appearance = AppearanceService(await SharedPreferences.getInstance());
      await appearance.preferences.setString('tile_appearance', '{"rememberSection":$remember}');
      final apps=mkAppService();
      final top=fakeCategory(type: CategoryType.row)..applications.add(fakeApp(packageName:'memory.top'));
      final bottom=fakeCategory(type: type)..applications.addAll(List.generate(10,(i)=>fakeApp(packageName:'memory.$i')));
      when(apps.launcherSections).thenReturn([top,bottom]);
      await _pumpWidgetWithProviders(tester,mkWallpaperService(),apps,mkSettingsService(),appearance:appearance);
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown); await tester.pumpAndSettle();
      for(var i=0;i<3;i++) { await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight); await tester.pumpAndSettle(); }
      expect(isAppCardFocused(tester,'memory.3'),isTrue);
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
      await tester.idle();
      expect(isAppCardFocused(tester,'memory.top'),isTrue,
          reason: 'Returning to a mounted section must not wait for a frame');
      await tester.pumpAndSettle();
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.idle();
      expect(isAppCardFocused(tester,'memory.0'),isTrue,
          reason: 'Entering a mounted section must not wait for a frame');
      await tester.pumpAndSettle();
      expect(isAppCardFocused(tester,'memory.0'),isTrue);
      await tester.pumpWidget(const SizedBox());appearance.dispose();
    });
    }
  }

  for (final type in CategoryType.values) {
    for (final mode in CardFocusMode.values) {
      testWidgets('Home restores selected section in $type, mode=$mode', (tester) async {
        SharedPreferences.setMockInitialValues({});
        final settings = SettingsService(await SharedPreferences.getInstance());
        await settings.setCardFocusMode(mode);
        await settings.setAppKeyClickEnabled(false);
        await settings.setAppHighlightAnimationEnabled(false);
        final apps = mkAppService();
        final top = fakeCategory(type: type)..applications.add(fakeApp(packageName: 'return.top'));
        final bottom = fakeCategory(type: type)..applications.addAll(List.generate(24, (i) => fakeApp(packageName: 'return.$i')));
        when(apps.launcherSections).thenReturn([top, bottom]);
        await _pumpWidgetWithProviders(tester, mkWallpaperService(), apps, settings);
        getFocusNodeForApp(tester, 'return.1')!.requestFocus();
        await tester.pumpAndSettle();
        if (type == CategoryType.row) {
          for (var i = 0; i < 9; i++) {
            await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
            await tester.pumpAndSettle();
          }
        } else {
          getFocusNodeForApp(tester, 'return.10')!.requestFocus();
          await tester.pumpAndSettle();
        }
        expect(isAppCardFocused(tester, 'return.10'), isTrue);
        tester.state<FocusAwareAppBarState>(find.byType(FocusAwareAppBar)).focusSettings();
        await tester.pumpAndSettle();
        tester.state<FLauncherState>(find.byType(FLauncher)).returnHome();
        await tester.pumpAndSettle();
        if (mode == CardFocusMode.settings) {
          expect(isSettingsIconFocused(tester), isTrue);
        } else {
          expect(isAppCardFocused(tester, mode == CardFocusMode.remember ? 'return.10' : 'return.top'), isTrue);
          bottom.visible = false;
          settings.reload();
          await tester.pumpAndSettle();
          tester.state<FLauncherState>(find.byType(FLauncher)).returnHome();
          await tester.pumpAndSettle();
          expect(isAppCardFocused(tester, 'return.top'), isTrue);
        }
        expect(tester.takeException(), isNull);
        await tester.pumpWidget(const SizedBox());
        settings.dispose();
      });
    }
  }

  testWidgets('repeated Home keeps visible holiday motion and still focuses settings', (tester) async {
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    SharedPreferences.setMockInitialValues({});
    final holiday = NewYearService(await SharedPreferences.getInstance(), clock: () => DateTime(2026, 12, 24));
    // Let the startup helper settle before starting the continuous Home ticker.
    await holiday.toggle(HolidayPart.animation, false);
    final apps = mkAppService();
    final category = fakeCategory(name: 'Apps');
    category.applications.add(fakeApp(packageName: 'holiday.home'));
    when(apps.launcherSections).thenReturn([category]);
    final settings = mkSettingsService();
    when(settings.cardFocusMode).thenReturn(CardFocusMode.settings);
    await _pumpWidgetWithProviders(tester, mkWallpaperService(), apps, settings, holiday: holiday);
    await holiday.toggle(HolidayPart.animation, true);
    await tester.pump();
    getFocusNodeForApp(tester, 'holiday.home')!.requestFocus();
    await tester.pump(const Duration(milliseconds: 150));
    final toys = find.descendant(of: find.byType(HolidayHomeLayer),
        matching: find.byType(ValueListenableBuilder<double>));
    final frame = tester.widget<ValueListenableBuilder<double>>(toys.first).valueListenable;
    final before = frame.value;
    expect(before, greaterThan(0));
    // Android can briefly take input focus to deliver another HOME intent.
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    expect(frame.value, before);
    tester.state<FLauncherState>(find.byType(FLauncher)).returnHome();
    await tester.pump(const Duration(milliseconds: 200));
    expect(frame.value, greaterThan(before));
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pump();
    expect(tester.widget<ValueListenableBuilder<double>>(toys.first).valueListenable, same(frame));
    expect(isSettingsIconFocused(tester), isTrue);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
    final paused = frame.value;
    expect(paused, greaterThan(0));
    await tester.pump(const Duration(seconds: 1));
    expect(frame.value, paused);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pump();
    expect(frame.value, paused);
    await tester.pump(const Duration(milliseconds: 100));
    expect(frame.value - paused, closeTo(.1, .001));
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('returnHome restores launcher and focuses settings', (tester) async {
    final appsService = mkAppService();
    when(appsService.launcherSections).thenReturn([fakeCategory(name: 'Applications')]);
    await _pumpWidgetWith(tester, appsService);
    final state = tester.state<FLauncherState>(find.byType(FLauncher));
    final launcher = Provider.of<LauncherState>(tester.element(find.byType(FLauncher)), listen: false);
    launcher.toggleLauncherVisibility();
    await tester.pumpAndSettle();
    expect(launcher.launcherVisible, isFalse);
    state.returnHome();
    await tester.pumpAndSettle();
    expect(launcher.launcherVisible, isTrue);
    expect(isSettingsIconFocused(tester), isTrue);
  });

  testWidgets('returnHome keeps the list at the top when a large tile loses focus', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final appearance = AppearanceService(await SharedPreferences.getInstance());
    await appearance.set('size', 256);
    await appearance.set('aspectRatio', 1);
    final service = mkAppService();
    final category = fakeCategory(name: 'Applications', type: CategoryType.grid, columnsCount: 6);
    category.applications.addAll(List.generate(60, (i) => fakeApp(packageName: 'home.$i')));
    when(service.launcherSections).thenReturn([category]);
    final settings = mkSettingsService();
    when(settings.cardFocusMode).thenReturn(CardFocusMode.settings);
    await _pumpWidgetWithProviders(tester, mkWallpaperService(), service, settings, appearance: appearance, pixelRatio: 2);
    getFocusNodeForApp(tester, 'home.8')!.requestFocus();
    await tester.pumpAndSettle();
    final scroll = tester.widget<SingleChildScrollView>(find.byType(SingleChildScrollView).first).controller!;
    scroll.jumpTo(300);
    await tester.pump();
    tester.state<FLauncherState>(find.byType(FLauncher)).returnHome();
    await tester.pump();
    await tester.pumpAndSettle();
    expect(isSettingsIconFocused(tester), isTrue);
    expect(scroll.offset, 0);
    await tester.pumpWidget(const SizedBox());
    appearance.dispose();
  });

  testWidgets('compact square tiles with large labels fit TV grid and remote follows effective columns', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final appearance = AppearanceService(await SharedPreferences.getInstance());
    await appearance.set('labels', 'all');
    await appearance.set('size', 64);
    await appearance.set('aspectRatio', 1);
    await appearance.set('labelSize', 20);
    await appearance.set('horizontalGap', 48);
    await appearance.set('focusEffect', 'border');
    final service = mkAppService();
    final category = fakeCategory(name: 'Приложения с длинными названиями', type: CategoryType.grid, columnsCount: 6);
    await appearance.setCategory(category.id, 'layout', 'auto');
    category.applications.addAll(List.generate(24, (i) => fakeApp(packageName: 'geometry.$i', name: 'Очень длинное русское название приложения $i')));
    when(service.launcherSections).thenReturn([category]);
    final settings = mkSettingsService();
    when(settings.appHighlightAnimationEnabled).thenReturn(false);
    await _pumpWidgetWithProviders(tester, mkWallpaperService(), service, settings, appearance: appearance, pixelRatio: 2);
    getFocusNodeForApp(tester, 'geometry.0')!.requestFocus();
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    expect(isAppCardFocused(tester, 'geometry.8'), isTrue);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
    appearance.dispose();
  });

  for (final gap in ['empty', 'spacer', 'only empty above']) {
    testWidgets('Watch Next vertical navigation with $gap', (tester) async {
      final apps = mkAppService();
      final top = fakeCategory(name: 'All Apps', order: 0);
      top.applications.add(fakeApp(packageName: 'top.app'));
      final bottom = fakeCategory(name: 'Bottom', order: 2);
      bottom.applications.add(fakeApp(packageName: 'bottom.app'));
      when(apps.applications).thenReturn([...top.applications, ...bottom.applications]);
      when(apps.launcherSections).thenReturn([
        if (gap != 'only empty above') top,
        if (gap == 'spacer') LauncherSpacer(id: 777, height: 120)
        else fakeCategory(name: 'Empty', order: 1),
        bottom,
      ]);
      final settings = mkSettingsService();
      when(settings.showContinueWatching).thenReturn(true);
      when(settings.continueWatchingOrder).thenReturn(gap == 'only empty above' ? 1 : 2);
      when(settings.continueWatchingMaxItems).thenReturn(15);
      when(settings.continueWatchingCardSize).thenReturn('normal');
      when(settings.hiddenWatchNextProgramIds).thenReturn([]);
      when(settings.hiddenWatchNextPackages).thenReturn([]);
      when(settings.continueWatchingShowProgress).thenReturn(false);
      when(settings.continueWatchingShowDescription).thenReturn(false);
      final watch = MockWatchNextService();
      when(watch.hasPermission).thenReturn(true);
      when(watch.programs).thenReturn([
        WatchNextProgram.fromMap({'id': 1, 'packageName': 'video.app', 'title': 'Video 1'}),
        WatchNextProgram.fromMap({'id': 2, 'packageName': 'video.app', 'title': 'Video 2'}),
      ]);
      await _pumpWidgetWithProviders(tester, mkWallpaperService(), apps, settings, watchNext: watch);
      FocusNode cardNode(int index) => tester.widget<InkWell>(find.descendant(
        of: find.byType(WatchNextCard).at(index), matching: find.byType(InkWell)).first).focusNode!;
      cardNode(0).requestFocus();
      await tester.pumpAndSettle();
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await tester.pumpAndSettle();
      expect(cardNode(1).hasFocus, isTrue);
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
      await tester.pumpAndSettle();
      if (gap == 'spacer') {
        expect(isAppCardFocused(tester, 'top.app'), isTrue);
      } else {
        final emptyTile = tester.widget<InkWell>(find.ancestor(
          of: find.text('This section is empty. Press OK to manage sections.'),
          matching: find.byType(InkWell),
        ));
        expect(emptyTile.focusNode!.hasPrimaryFocus, isTrue);
        await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
        await tester.pumpAndSettle();
        if (gap == 'only empty above') {
          expect(isSettingsIconFocused(tester), isTrue);
        } else {
          expect(isAppCardFocused(tester, 'top.app'), isTrue);
        }
        await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
        await tester.pumpAndSettle();
        expect(emptyTile.focusNode!.hasPrimaryFocus, isTrue);
        await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
        await tester.pumpAndSettle();
        expect(cardNode(0).hasFocus, isTrue);
      }
      cardNode(0).requestFocus();
      await tester.pumpAndSettle();
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pumpAndSettle();
      expect(isAppCardFocused(tester, 'bottom.app'), isTrue);
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
      await tester.pumpAndSettle();
      expect(cardNode(0).hasFocus, isTrue);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets("Home page shows category empty-state", (tester) async {
    final appsService = mkAppService();
    final applicationsCategory = fakeCategory(name: "Applications", order: 0, type: CategoryType.grid);
    final favoritesCategory = fakeCategory(name: "Favorites", order: 1, type: CategoryType.row);
    when(appsService.launcherSections).thenReturn([
      applicationsCategory,
      favoritesCategory,
    ]);

    await _pumpWidgetWith(tester, appsService);

    expect(find.text("Applications"), findsOneWidget);
    expect(find.text("Favorites"), findsOneWidget);

    expect(find.byType(HomeSection), findsNWidgets(2));
    expect(find.text("This section is empty. Press OK to manage sections."), findsNWidgets(2));
  });

  testWidgets("Home page displays background image", (tester) async {
    final appsService = mkAppService();
    when(appsService.launcherSections).thenReturn([]);

    await _pumpWidgetWith(tester, appsService);

    expect(find.byType(Image), findsOneWidget);
  });

  testWidgets("Home page displays background gradient", (tester) async {
    final appsService = mkAppService();
    when(appsService.launcherSections).thenReturn([]);

    await _pumpWidgetWithProviders(tester, mkWallpaperService(false), appsService, mkSettingsService());

    expect(tester.widget<WallpaperBackground>(find.byType(WallpaperBackground)).image, isNull);
  });

  testWidgets("Pressing select on settings icon opens SettingsPanel", (tester) async {
    final appsService = mkAppService();
    when(appsService.launcherSections).thenReturn([
      fakeCategory(name: "Favorites", order: 0),
      fakeCategory(name: "Applications", order: 1),
    ]);
    await _pumpWidgetWith(tester, appsService);

    final settingsNode = getSettingsFocusNode(tester);
    settingsNode!.requestFocus();
    await tester.pump();

    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();

    expect(find.byType(SettingsPanelPage), findsOneWidget);
  });

  testWidgets("Pressing select on app opens ApplicationInfoPanel", (tester) async {
    final appsService = mkAppService();
    final app = fakeApp(
      packageName: "me.efesser.flauncher",
      name: "FLauncher",
      version: "1.0.0",
    );
    final fav = fakeCategory(name: "Favorites", order: 0);
    final apps = fakeCategory(name: "Applications", order: 1);
    apps.applications.add(app);
    when(appsService.launcherSections).thenReturn([
      fav,
      apps,
    ]);
    await _pumpWidgetWith(tester, appsService);

    final inkWellFinder = find.descendant(
      of: find.byKey(Key("me.efesser.flauncher")),
      matching: find.byType(InkWell),
    );
    final FocusNode focusNode = tester.widget<InkWell>(inkWellFinder).focusNode!;
    focusNode.requestFocus();
    await tester.pump();

    await tester.sendKeyEvent(LogicalKeyboardKey.select);
    await tester.pump(const Duration(milliseconds: 150));
    await tester.pump(const Duration(milliseconds: 500));

    verify(appsService.launchApp(app));
  });

  testWidgets("Long pressing on app opens ApplicationInfoPanel", (tester) async {
    const startupChannel = MethodChannel('cutelauncher/auto_launch');
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(startupChannel,
      (_) async => {'apps': [], 'outcomes': {}});
    addTearDown(() => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(startupChannel, null));
    final appsService = mkAppService();
    final applicationsCategory = fakeCategory(name: "Applications", order: 1);
    applicationsCategory.applications.add(fakeApp(
      packageName: "me.efesser.flauncher",
      name: "FLauncher",
      version: "1.0.0",
    ));
    when(appsService.launcherSections).thenReturn([
      fakeCategory(name: "Favorites", order: 0),
      applicationsCategory,
    ]);
    when(appsService.categories).thenReturn([applicationsCategory]);
    await _pumpWidgetWith(tester, appsService);

    await tester.longPress(find.byKey(Key("me.efesser.flauncher")));
    await tester.pump();

    expect(find.byType(ApplicationInfoPanel), findsOneWidget);
  });

  Future<void> tapAppReorder(WidgetTester tester) async {
    final reorder = find.text("Reorder");
    await tester.scrollUntilVisible(
      reorder,
      180,
      scrollable: find.descendant(
        of: find.byType(ApplicationInfoPanel),
        matching: find.byType(Scrollable),
      ).first,
    );
    await tester.tap(reorder);
    await tester.pumpAndSettle();
  }

  testWidgets("AppCard moves in grid", (tester) async {
    final appsService = mkAppService();
    final applicationsCategory = fakeCategory(name: "Applications", order: 1, type: CategoryType.grid);
    applicationsCategory.applications.add(fakeApp(
      packageName: "me.efesser.flauncher",
      name: "FLauncher",
      version: "1.0.0",
    ));
    applicationsCategory.applications.add(fakeApp(
      packageName: "me.efesser.flauncher.2",
      name: "FLauncher 2",
      version: "1.0.0",
    ));
    when(appsService.launcherSections).thenReturn([
      fakeCategory(name: "Favorites", order: 0),
      applicationsCategory,
    ]);
    when(appsService.categories).thenReturn([applicationsCategory]);
    await _pumpWidgetWith(tester, appsService);

    await tester.longPress(find.byKey(Key("me.efesser.flauncher")));
    await tester.pumpAndSettle();
    await tapAppReorder(tester);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pump();
    verify(appsService.reorderApplication(applicationsCategory, 0, 1));
    await tester.sendKeyEvent(LogicalKeyboardKey.select);
    await tester.pump();
    verify(appsService.saveApplicationOrderInCategory(applicationsCategory));
  });

  testWidgets("AppCard reorder cancels on Back button", (tester) async {
    final appsService = mkAppService();
    final applicationsCategory = fakeCategory(name: "Applications", order: 1, type: CategoryType.grid);
    applicationsCategory.applications.add(fakeApp(
      packageName: "me.efesser.flauncher",
      name: "FLauncher",
      version: "1.0.0",
    ));
    applicationsCategory.applications.add(fakeApp(
      packageName: "me.efesser.flauncher.2",
      name: "FLauncher 2",
      version: "1.0.0",
    ));
    when(appsService.launcherSections).thenReturn([
      fakeCategory(name: "Favorites", order: 0),
      applicationsCategory,
    ]);
    when(appsService.categories).thenReturn([applicationsCategory]);
    await _pumpWidgetWith(tester, appsService);

    await tester.longPress(find.byKey(Key("me.efesser.flauncher")));
    await tester.pumpAndSettle();
    await tapAppReorder(tester);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pump();
    verify(appsService.reorderApplication(applicationsCategory, 0, 1));
    await tester.sendKeyEvent(LogicalKeyboardKey.gameButtonB);
    await tester.pump();
    verify(appsService.cancelReorderApplication(applicationsCategory));
  });

  testWidgets("AppCard moves in row", (tester) async {
    final appsService = mkAppService();
    final applicationsCategory = fakeCategory(name: "Applications", order: 1, type: CategoryType.row);
    applicationsCategory.applications.add(fakeApp(
      packageName: "me.efesser.flauncher",
      name: "FLauncher",
      version: "1.0.0",
    ));
    applicationsCategory.applications.add(fakeApp(
      packageName: "me.efesser.flauncher.2",
      name: "FLauncher 2",
      version: "1.0.0",
    ));
    when(appsService.launcherSections).thenReturn([
      fakeCategory(name: "Favorites", order: 0),
      applicationsCategory,
    ]);
    when(appsService.categories).thenReturn([applicationsCategory]);
    await _pumpWidgetWith(tester, appsService);

    await tester.longPress(find.byKey(Key("me.efesser.flauncher")));
    await tester.pumpAndSettle();
    await tapAppReorder(tester);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pump();
    verify(appsService.reorderApplication(applicationsCategory, 0, 1));
    await tester.sendKeyEvent(LogicalKeyboardKey.select);
    await tester.pump();
    verify(appsService.saveApplicationOrderInCategory(applicationsCategory));
  });

  testWidgets("Moving down does not skip row", (tester) async {
    // given
    final appsService = mkAppService();

    /*
     * we are creating 3 rows like the following:
     * ▭ ▭ ▭
     * ▭ ▭
     * ▭ ▭ ▭
     */
    final tvCat = fakeCategory(name: "tv", order: 0);
    tvCat.applications.addAll([
      fakeApp(
        packageName: "me.efesser.tv1",
        name: "tv 1",
        version: "1.0.0",
      ),
      fakeApp(
        packageName: "me.efesser.tv2",
        name: "tv 2",
        version: "1.0.0",
      ),
      fakeApp(
        packageName: "me.efesser.tv3",
        name: "tv 3",
        version: "1.0.0",
      ),
    ]);
    final musicCat = fakeCategory(name: "music", order: 1);
    musicCat.applications.addAll([
      fakeApp(
        packageName: "me.efesser.music1",
        name: "music 1",
        version: "1.0.0",
      ),
      fakeApp(
        packageName: "me.efesser.music2",
        name: "music 2",
        version: "1.0.0",
      ),
    ]);
    final gamesCat = fakeCategory(name: "games", order: 2);
    gamesCat.applications.addAll([
      fakeApp(
        packageName: "me.efesser.game1",
        name: "game 1",
        version: "1.0.0",
      ),
      fakeApp(
        packageName: "me.efesser.game2",
        name: "game 2",
        version: "1.0.0",
      ),
      fakeApp(
        packageName: "me.efesser.game3",
        name: "game 3",
        version: "1.0.0",
      ),
    ]);
    when(appsService.launcherSections).thenReturn([
      tvCat,
      musicCat,
      gamesCat,
    ]);

    await _pumpWidgetWith(tester, appsService);
    // when
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pump();

    // then
    Element? tv1 = findAppCardByPackageName(tester, "me.efesser.tv1");
    expect(tv1, isNotNull);
    Element? music2 = findAppCardByPackageName(tester, "me.efesser.music2");
    expect(music2, isNotNull);
    expect(isAppCardFocused(tester, "me.efesser.tv1"), isFalse);
    expect(isAppCardFocused(tester, "me.efesser.music2"), isTrue); // first-card mode still visits each row

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pump();
    Element? game2 = findAppCardByPackageName(tester, "me.efesser.game2");
    expect(game2, isNotNull);
    expect(isAppCardFocused(tester, "me.efesser.tv1"), isFalse);
    expect(isAppCardFocused(tester, "me.efesser.music2"), isFalse);
    expect(isAppCardFocused(tester, "me.efesser.game2"), isTrue);

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.pump();
    expect(isAppCardFocused(tester, "me.efesser.tv1"), isFalse);
    expect(isAppCardFocused(tester, "me.efesser.music2"), isTrue);
    expect(isAppCardFocused(tester, "me.efesser.game2"), isFalse);
  });

  testWidgets("Moving left or right stays on the same row", (tester) async {
    // given
    final appsService = mkAppService();

    /*
     * we are creating 2 rows like the following:
     * ▭ ▭
     * ▭ ▭ ▭ ▭ ▭
     */
    final tvCat = fakeCategory(name: "tv", order: 0);
    tvCat.applications.addAll([
      fakeApp(
        packageName: "me.efesser.tv1",
        name: "tv 1",
        version: "1.0.0",
      ),
      fakeApp(
        packageName: "me.efesser.tv2",
        name: "tv 2",
        version: "1.0.0",
      ),
    ]);
    final musicCat = fakeCategory(name: "music", order: 1, columnsCount: 5);
    musicCat.applications.addAll([
      fakeApp(
        packageName: "me.efesser.music1",
        name: "music 1",
        version: "1.0.0",
      ),
      fakeApp(
        packageName: "me.efesser.music2",
        name: "music 2",
        version: "1.0.0",
      ),
      fakeApp(
        packageName: "me.efesser.music3",
        name: "music 3",
        version: "1.0.0",
      ),
      fakeApp(
        packageName: "me.efesser.music4",
        name: "music 4",
        version: "1.0.0",
      ),
      fakeApp(
        packageName: "me.efesser.music5",
        name: "music 5",
        version: "1.0.0",
      ),
    ]);
    when(appsService.launcherSections).thenReturn([
      tvCat,
      musicCat,
    ]);

    await _pumpWidgetWith(tester, appsService);

    // then
    Element? tv1 = findAppCardByPackageName(tester, "me.efesser.tv1");
    expect(tv1, isNotNull);
    expect(isAppCardFocused(tester, "me.efesser.tv1"), isTrue);

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pump();
    Element? music1 = findAppCardByPackageName(tester, "me.efesser.music1");
    expect(music1, isNotNull);
    expect(isAppCardFocused(tester, "me.efesser.tv1"), isFalse);
    expect(isAppCardFocused(tester, "me.efesser.music1"), isTrue);

    // check right direction
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pump();
    Element? music2 = findAppCardByPackageName(tester, "me.efesser.music2");
    expect(music2, isNotNull);
    expect(isAppCardFocused(tester, "me.efesser.tv1"), isFalse);
    expect(isAppCardFocused(tester, "me.efesser.music1"), isFalse);
    expect(isAppCardFocused(tester, "me.efesser.music2"), isTrue);

    // check if right on the last app stays on the same app
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pump();
    Element? music5 = findAppCardByPackageName(tester, "me.efesser.music5");
    expect(music5, isNotNull);
    expect(isAppCardFocused(tester, "me.efesser.music5"), isTrue);

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.pump();
    Element? tv2 = findAppCardByPackageName(tester, "me.efesser.tv2");
    expect(tv2, isNotNull);
    expect(isAppCardFocused(tester, "me.efesser.tv2"), isTrue);

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pump();
    expect(isAppCardFocused(tester, "me.efesser.music2"), isTrue);

    // check left direction
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
    await tester.pump();
    expect(isAppCardFocused(tester, "me.efesser.music1"), isTrue);

    // check if going left on the first app stays on the same app
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
    await tester.pump();
    expect(isAppCardFocused(tester, "me.efesser.music1"), isTrue);
  });

  testWidgets("Moving right or up can go the settings icon", (tester) async {
    // given
    final appsService = mkAppService();

    /*
     * we are creating 2 rows like the following:
     * ▭ ▭
     * ▭ ▭ ▭
     */
    final tvCat = fakeCategory(name: "tv", order: 0);
    tvCat.applications.addAll([
      fakeApp(
        packageName: "me.efesser.tv1",
        name: "tv 1",
        version: "1.0.0",
      ),
      fakeApp(
        packageName: "me.efesser.tv2",
        name: "tv 2",
        version: "1.0.0",
      ),
    ]);
    final musicCat = fakeCategory(name: "music", order: 1);
    musicCat.applications.addAll([
      fakeApp(
        packageName: "me.efesser.music1",
        name: "music 1",
        version: "1.0.0",
      ),
      fakeApp(
        packageName: "me.efesser.music2",
        name: "music 2",
        version: "1.0.0",
      ),
      fakeApp(
        packageName: "me.efesser.music3",
        name: "music 3",
        version: "1.0.0",
      ),
    ]);
    when(appsService.launcherSections).thenReturn([
      tvCat,
      musicCat,
    ]);

    await _pumpWidgetWith(tester, appsService);

    // then
    Element? tv1 = findAppCardByPackageName(tester, "me.efesser.tv1");
    expect(tv1, isNotNull);
    expect(isAppCardFocused(tester, "me.efesser.tv1"), isTrue);

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.pump();


    Element? settingsIcon = findSettingsIcon(tester);
    expect(settingsIcon, isNotNull);
    expect(isAppCardFocused(tester, "me.efesser.tv1"), isFalse);
    expect(isSettingsIconFocused(tester), isTrue);

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pump();
    expect(isSettingsIconFocused(tester), isFalse);
    expect(isAppCardFocused(tester, "me.efesser.tv1"), isTrue);

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.pump();
    expect(isSettingsIconFocused(tester), isTrue);

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pump();
    expect(isAppCardFocused(tester, "me.efesser.tv2"), isTrue);

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.pump();
    expect(isSettingsIconFocused(tester), isTrue);
  });
}

SettingsService mkSettingsService() {
  final settingsService = MockSettingsService();
  when(settingsService.appChannelName(any)).thenReturn(null);
  when(settingsService.appNameInFeedTitleOverride(any)).thenReturn(null);
  when(settingsService.showAppNameInFeedTitles).thenReturn(true);
  when(settingsService.showGenreInAppFeeds).thenReturn(true);
  when(settingsService.appFeedRatingFormat).thenReturn(FeedRatingFormat.outOfTen);
  when(settingsService.appIconPack).thenReturn(null);
  when(settingsService.storedApplicationInfoConfiguration).thenReturn(null);
  when(settingsService.screenshotScene).thenReturn(null);
  when(settingsService.panelTooltipsEnabled).thenReturn(false);
  when(settingsService.sleepTimerConfiguration).thenReturn(SleepTimerConfiguration());
  final demo = ValueNotifier<LandscapeDemoFrame?>(null);
  addTearDown(demo.dispose);
  when(settingsService.landscapeDemo).thenReturn(demo);
  when(settingsService.appKeyClickEnabled).thenReturn(false);
  when(settingsService.homeKeyClickEnabled).thenReturn(false);
  when(settingsService.showSleepTimerInStatusBar).thenReturn(false);
  when(settingsService.showQuickActionsInStatusBar).thenReturn(false);
  when(settingsService.showNightModeInStatusBar).thenReturn(false);
  when(settingsService.settingsMenuOnRight).thenReturn(false);
  when(settingsService.backgroundSource).thenReturn('picture');
  when(settingsService.wallpaperFit).thenReturn('cover');
  when(settingsService.wallpaperBrightness).thenReturn(1);
  when(settingsService.wallpaperSaturation).thenReturn(1);
  when(settingsService.wallpaperDimming).thenReturn(1);
  when(settingsService.wallpaperPrecipitation).thenReturn(false);
  when(settingsService.memorySaverEnabled).thenReturn(false);
  when(settingsService.memoryLimit(MemoryLimit.preload)).thenAnswer((_) =>
      settingsService.memorySaverEnabled ? MemoryLimit.preload.economy : MemoryLimit.preload.normal);
  when(settingsService.watchNextAppLimits).thenReturn({});
  when(settingsService.rememberCategoryFocus).thenReturn(false);
  when(settingsService.cardFocusMode).thenReturn(CardFocusMode.first);
  when(settingsService.dateFormat).thenReturn(SettingsService.defaultDateFormat);
  when(settingsService.timeFormat).thenReturn(SettingsService.defaultTimeFormat);
  when(settingsService.appHighlightAnimationEnabled).thenReturn(false);
  when(settingsService.showCategoryTitles).thenReturn(true);
  when(settingsService.autoHideAppBarEnabled).thenReturn(false);
  when(settingsService.showInputsWidgetInStatusBar).thenReturn(true);
  when(settingsService.showSystemSettingsInStatusBar).thenReturn(true);
  when(settingsService.showNetworkIndicatorInStatusBar).thenReturn(true);
  when(settingsService.showVolumeInStatusBar).thenReturn(false);
  when(settingsService.volumeWidgetContent).thenReturn(VolumeWidgetContent.both);
  when(settingsService.showRemoteBatteryInStatusBar).thenReturn(false);
  when(settingsService.showSystemInStatusBar).thenReturn(false);
  when(settingsService.showNetworkSpeedInStatusBar).thenReturn(false);
  when(settingsService.networkSpeedInterval).thenReturn(3);
  when(settingsService.showDataWidgetInStatusBar).thenReturn(true);
  when(settingsService.showDateInStatusBar).thenReturn(true);
  when(settingsService.showTimeInStatusBar).thenReturn(true);
  when(settingsService.accentColorHex).thenReturn('00ff00');
  when(settingsService.showAppNamesBelowIcons).thenReturn(true);
  when(settingsService.themes).thenReturn('classic');
  when(settingsService.screensaverClockStyle).thenReturn('classic');
  when(settingsService.hideHighlightOutlineOnHomescreen).thenReturn(false);
  when(settingsService.appSelectorTransitionAnimationEnabled).thenReturn(true);
  when(settingsService.showContinueWatching).thenReturn(false);
  when(settingsService.continueWatchingOrder).thenReturn(0);
  when(settingsService.showNotificationsWidgetInStatusBar).thenReturn(true);
  when(settingsService.autoHideNotificationsWidget).thenReturn(false);
  when(settingsService.showVpnInStatusBar).thenReturn(false);
  when(settingsService.showWeatherInStatusBar).thenReturn(false);
  when(settingsService.showWeatherWarnings).thenReturn(false);
  when(settingsService.useFahrenheit).thenReturn(false);
  when(settingsService.weatherTextFormat).thenReturn(WeatherTextFormat.standard);
  return settingsService;
}

WallpaperService mkWallpaperService([bool wallpaper = true]) {
  final wallpaperService = MockWallpaperService();
  when(wallpaperService.video).thenReturn(null);
  when(wallpaperService.gradient).thenReturn(FLauncherGradients.greatWhale);
  when(wallpaperService.wallpaper).thenReturn(wallpaper ? Image.asset('assets/icon.png').image : null);
  when(wallpaperService.version).thenReturn(0);
  return wallpaperService;
}

TvInputsService mkTvInputsService() {
  final tvInputsService = MockTvInputsService();
  when(tvInputsService.hasInputs).thenReturn(false);
  when(tvInputsService.initialized).thenReturn(true);
  return tvInputsService;
}

NotificationsService mkNotificationsService() {
  final notificationsService = MockNotificationsService();
  when(notificationsService.getNotificationCount(any)).thenReturn(0);
  when(notificationsService.hasPermission).thenReturn(false);
  when(notificationsService.initialized).thenReturn(true);
  when(notificationsService.notifications).thenReturn([]);
  return notificationsService;
}

WatchNextService mkWatchNextService() {
  final watchNextService = MockWatchNextService();
  when(watchNextService.programs).thenReturn([]);
  return watchNextService;
}

WeatherService mkWeatherService() {
  final weatherService = MockWeatherService();
  when(weatherService.hideHomeWeather).thenReturn(false);
  when(weatherService.initialized).thenReturn(true);
  when(weatherService.loading).thenReturn(false);
  when(weatherService.stale).thenReturn(false);
  when(weatherService.configuration).thenReturn(const WeatherConfiguration());
  when(weatherService.hasWeather).thenReturn(false);
  when(weatherService.weatherData).thenReturn(null);
  when(weatherService.isBreezyInstalled).thenReturn(false);
  return weatherService;
}

AppsService mkAppService() {
  final appsService = MockAppsService();
  when(appsService.getApp(any)).thenReturn(null);
  when(appsService.imageRevisionFor(any)).thenReturn((0, 0));
  when(appsService.isTileHidden(any)).thenReturn(false);
    when(appsService.launchApp(any)).thenAnswer((_) async => true);
  when(appsService.initialized).thenReturn(true);
  when(appsService.getAppBanner(any)).thenAnswer((_) async => kTransparentImage);
  when(appsService.getAppIcon(any)).thenAnswer((_) async => kTransparentImage);
  when(appsService.pendingReorderFocusPackage).thenReturn(null);
  when(appsService.hasCustomBanner(any)).thenAnswer((_) async => false);
  when(appsService.isAppInFavorites(any)).thenReturn(false);
  return appsService;
}


Future<void> _pumpWidgetWith(
  WidgetTester tester,
  AppsService appsService,
  ) async {
  return _pumpWidgetWithProviders(tester, mkWallpaperService(), appsService, mkSettingsService());
}

Future<void> _pumpWidgetWithProviders(
  WidgetTester tester,
  WallpaperService wallpaperService,
  AppsService appsService,
  SettingsService settingsService,
  {NewYearService? holiday, AppearanceService? appearance, UpdateService? updates, RemotePanelService? remotePanel, WatchNextService? watchNext, AppChannelsService? feeds, VideoFolderService? mediaFolder, double pixelRatio = 1, Locale? locale, bool useLauncherApp = false, bool Function()? backgroundOperationBusy, Duration initialPump = const Duration(seconds: 30)}) async {
  tester.view.physicalSize = const Size(1920, 1080);
  tester.view.devicePixelRatio = pixelRatio;
  final network = MockNetworkService();
  when(network.trafficRevision).thenReturn(0);
  when(network.networkType).thenReturn(NetworkType.Unknown);
  when(network.cellularNetworkType).thenReturn(CellularNetworkType.Unknown);
  when(network.wirelessNetworkSignalLevel).thenReturn(0);
  when(network.hasInternetAccess).thenReturn(false);
  when(network.vpnActive).thenReturn(false);
  when(network.dailyDataUsage).thenReturn(0);
  when(network.hasUsageStatsPermission).thenReturn(false);
  await tester.pumpWidget(
    MultiProvider(
      providers: [
        if (holiday != null) ChangeNotifierProvider(create: (_) => holiday),
        if (feeds != null) ChangeNotifierProvider<AppChannelsService>.value(value: feeds),
        if (remotePanel != null) ChangeNotifierProvider.value(value: remotePanel),
        if (updates != null) ChangeNotifierProvider<UpdateService>.value(value: updates),
        if (appearance != null) ChangeNotifierProvider<AppearanceService>.value(value: appearance),
        ChangeNotifierProvider<WallpaperService>.value(value: wallpaperService),
        if (mediaFolder != null) ChangeNotifierProvider<VideoFolderService>.value(value: mediaFolder),
        ChangeNotifierProvider<AppsService>.value(value: appsService),
        ChangeNotifierProvider<SettingsService>.value(value: settingsService),
        ChangeNotifierProvider<TvInputsService>.value(value: mkTvInputsService()),
        ChangeNotifierProvider<NotificationsService>.value(value: mkNotificationsService()),
        ChangeNotifierProvider<WatchNextService>.value(value: watchNext ?? mkWatchNextService()),
        ChangeNotifierProvider<WeatherService>.value(value: mkWeatherService()),
        ChangeNotifierProvider(create: (_) => LauncherState()),
        ChangeNotifierProvider<NetworkService>(create: (_) => network),
      ],
      builder: (_, _) => useLauncherApp ? FLauncherApp(backgroundOperationBusy: backgroundOperationBusy) : MaterialApp(
        locale: locale,
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        home: FLauncher(),
      ),
    ),
  );
  await tester.pump(initialPump, EnginePhase.sendSemanticsUpdate);
  // Image decoding runs outside the fake test clock. Wait before interacting
  // with the home screen, which is now revealed only after decoding completes.
  await tester.runAsync(() async => Future<void>.delayed(const Duration(milliseconds: 50)));
  await tester.pumpAndSettle();
}

FocusNode? getFocusNodeForApp(WidgetTester tester, String packageName) {
  final appCardFinder = find.byWidgetPredicate((widget) =>
    widget is AppCard && widget.application.packageName == packageName
  );
  if (appCardFinder.evaluate().isEmpty) return null;
  final inkWellFinder = find.descendant(
    of: appCardFinder,
    matching: find.byType(InkWell),
  );
  if (inkWellFinder.evaluate().isEmpty) return null;
  final inkWell = tester.widget<InkWell>(inkWellFinder);
  return inkWell.focusNode;
}

FocusNode? getSettingsFocusNode(WidgetTester tester) {
  try {
    final appBarState = tester.state<FocusAwareAppBarState>(find.byType(FocusAwareAppBar));
    return appBarState.settingsFocusNode;
  } catch (e) {
    return null;
  }
}

bool isAppCardFocused(WidgetTester tester, String packageName) {
  final focusNode = getFocusNodeForApp(tester, packageName);
  return focusNode?.hasFocus ?? false;
}

bool isSettingsIconFocused(WidgetTester tester) {
  final focusNode = getSettingsFocusNode(tester);
  return focusNode?.hasFocus ?? false;
}

Future<void> expectGlowEdges(
    WidgetTester tester, Rect artwork, RenderCustomPaint glow,
    {Axis axis = Axis.horizontal, double distance = 8}) async {
  final boundary = tester.renderObject<RenderRepaintBoundary>(find.ancestor(
      of: find.byType(FLauncher), matching: find.byType(RepaintBoundary)).first);
  final points = (axis == Axis.horizontal
      ? [artwork.centerLeft - Offset(distance, 0), artwork.centerRight + Offset(distance, 0)]
      : [artwork.topCenter - Offset(0, distance), artwork.bottomCenter + Offset(0, distance)])
      .map(boundary.globalToLocal).toList();

  Future<List<int>> sampleBrightness() async {
    return (await tester.runAsync(() async {
      final image = await boundary.toImage();
      try {
        final pixels = (await image.toByteData(format: ui.ImageByteFormat.rawRgba))!;
        return points.map((point) {
          final offset = (point.dy.floor() * image.width + point.dx.floor()) * 4;
          return pixels.getUint8(offset + 1) + pixels.getUint8(offset + 2);
        }).toList();
      } finally {
        image.dispose();
      }
    }))!;
  }

  // Keep the scroll offset and neighboring tiles fixed while sampling the
  // contribution of the glow at each edge.
  final withGlow = await sampleBrightness();
  final painter = glow.painter;
  glow.painter = null;
  try {
    await tester.pump();
    final withoutGlow = await sampleBrightness();
    for (var i = 0; i < points.length; i++) {
      expect(withGlow[i], isNot(withoutGlow[i]), reason: 'glow at ${points[i]}');
    }
  } finally {
    glow.painter = painter;
    await tester.pump();
  }
}
