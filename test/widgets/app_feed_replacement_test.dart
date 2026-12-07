import 'package:flauncher/providers/new_year_service.dart';
import 'package:flauncher/widgets/new_year_decorations.dart';
import 'dart:async';
import 'dart:convert';

import 'package:flauncher/feed_format.dart';
import 'package:flauncher/l10n/app_localizations.dart';
import 'package:flauncher/models/watch_next_program.dart';
import 'package:flauncher/providers/app_channels_service.dart';
import 'package:flauncher/providers/settings_service.dart';
import 'package:flauncher/tile_appearance.dart';
import 'package:flauncher/widgets/app_content_row.dart';
import 'package:flauncher/widgets/category_focus.dart';
import 'package:flauncher/widgets/tile_artwork.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:transparent_image/transparent_image.dart';

import '../support/app_channels.dart';

void main() {
  testWidgets('a small feed card updates its live badge and keeps focus', (
    tester,
  ) async {
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    SharedPreferences.setMockInitialValues({});
    final settings = SettingsService(await SharedPreferences.getInstance());
    await settings.setAppChannelFormat('video.app:1', FeedFormat.portrait);
    await settings.setSelectedAppChannels(['video.app:1']);
    final source = feed(1, count: 1, poster: 'content://art/live');
    final program = (source['programs'] as List).single as Map;
    final channel = FeedChannel()
      ..data = [source]
      ..posterResponse = () async => kTransparentImage;
    final service = AppChannelsService(channel, settings);
    final focus = CategoryFocusController()..configure(['100']);
    addTearDown(settings.dispose);
    addTearDown(channel.events.close);
    addTearDown(service.dispose);
    addTearDown(focus.dispose);
    Future<void> pumpCard() async {
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      await tester.pump();
    }

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider.value(value: settings),
          ChangeNotifierProvider.value(value: service),
        ],
        child: MaterialApp(
          locale: const Locale('ru'),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          home: Scaffold(
            body: CategoryFocus(
              controller: focus,
              child: Consumer<AppChannelsService>(
                builder: (_, feeds, _) {
                  final row = feeds.channels.firstOrNull;
                  if (row == null) return const SizedBox();
                  return AppContentRow(
                    channel: row,
                    programs: row.programs,
                    appearance: const TileAppearance({'size': 64}),
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
    await pumpCard();
    final badge = find.text('В эфире');
    final card = find.byType(ContentPreviewCard);
    final inkWell = find.descendant(of: card, matching: find.byType(InkWell));
    final node = tester.widget<InkWell>(inkWell).focusNode!;
    node.requestFocus();
    await pumpCard();
    expect(badge, findsNothing);
    expect(node.hasPrimaryFocus, isTrue);

    program['isLive'] = true;
    channel.events.add(null);
    await pumpCard();
    expect(badge, findsOneWidget);
    final artwork = tester.getRect(find.byType(Image));
    final label = tester.getRect(badge);
    expect(artwork.contains(label.topLeft), isTrue);
    expect(artwork.contains(label.bottomRight), isTrue);
    expect(label.center.dy, lessThan(artwork.center.dy));
    expect(node.hasPrimaryFocus, isTrue);

    program['isLive'] = false;
    channel.events.add(null);
    await pumpCard();
    expect(badge, findsNothing);
    expect(tester.widget<InkWell>(inkWell).focusNode, same(node));
    expect(node.hasPrimaryFocus, isTrue);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    expect(channel.launches.single, ('video://watch/1/0', 'video.app'));
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('memory saving limits offscreen feed cards and restores them on toggle', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final settings = SettingsService(await SharedPreferences.getInstance());
    final outer = ScrollController();
    final focus = CategoryFocusController();
    addTearDown(settings.dispose);
    addTearDown(outer.dispose);
    addTearDown(focus.dispose);
    await tester.pumpWidget(ChangeNotifierProvider.value(
      value: settings,
      child: MaterialApp(home: SingleChildScrollView(
        controller: outer,
        child: Column(children: [
          const SizedBox(height: 1000),
          CategoryFocus(controller: focus, child: ContentPreviewRow(
            programs: [for (var id = 0; id < 3; id++) WatchNextProgram.fromMap({'id': id})],
            title: 'Feed', style: const TileAppearance(), aspectRatio: 1.5,
            card: (program, _) => SizedBox(key: ValueKey('poster-${program.id}')),
          )),
        ]),
      )),
    ));
    final poster = find.byKey(const ValueKey('poster-1'));
    await tester.pumpAndSettle();
    expect(poster, findsOneWidget);
    await settings.setMemorySaverEnabled(true);
    await tester.pumpAndSettle();
    expect(poster, findsNothing);
    outer.jumpTo(350);
    await tester.pumpAndSettle();
    expect(poster, findsOneWidget);
    outer.jumpTo(0);
    await tester.pumpAndSettle();
    expect(poster, findsNothing);
    await settings.setMemorySaverEnabled(false);
    await tester.pumpAndSettle();
    expect(poster, findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  final newPoster = base64Decode(
    'iVBORw0KGgoAAAANSUhEUgAAAAMAAAACCAIAAAASFvFNAAAAEklEQVR4nGNkaGCAACYozcAAAAk8AITOVm/vAAAAAElFTkSuQmCC',
  );
  for (final replaceId in [true, false]) {
    for (final tileStyle in [false, true]) {
      testWidgets(
        'visible feed commits poster, title and launch together (new ID: $replaceId, app tiles: $tileStyle)',
        (tester) async {
          tester.binding.handleAppLifecycleStateChanged(
            AppLifecycleState.resumed,
          );
          SharedPreferences.setMockInitialValues({});
          final settings = SettingsService(
            await SharedPreferences.getInstance(),
          );
          await settings.setAppChannelFormat(
            'video.app:1',
            FeedFormat.landscape,
          );
          await settings.setSelectedAppChannels(['video.app:1']);
          Map<String, dynamic> catalog(String title, int id) {
            final row = feed(1, count: 1, poster: 'content://art/$title');
            row['programs'][0].addAll({
              'id': id,
              'title': title,
              'intentUri': 'video://$title',
              'reviewRating': title == 'old' ? '3.625' : '4.1',
              'reviewRatingStyle': 0,
              'providerGenre': 'Drama · Mystery',
            });
            return row;
          }

          final channel = FeedChannel()
            ..data = [catalog('old', 1)]
            ..posterResponse = () async => kTransparentImage;
          final service = AppChannelsService(channel, settings);
          final holiday = NewYearService(await SharedPreferences.getInstance(), clock: () => DateTime(2026, 11, 30));
          final focus = CategoryFocusController();
          await tester.pumpWidget(
            MultiProvider(
              providers: [
                ChangeNotifierProvider.value(value: settings),
                ChangeNotifierProvider.value(value: service),
                ChangeNotifierProvider<NewYearService>(create: (_) => holiday),
              ],
              child: MaterialApp(
                home: Scaffold(
                  body: CategoryFocus(
                    controller: focus,
                    child: Consumer<AppChannelsService>(
                      builder: (_, feeds, _) {
                        final row = feeds.channels.firstOrNull;
                        if (row == null) return const SizedBox();
                        focus.configure(
                          row.programs.map((p) => p.id.toString()),
                        );
                        return AppContentRow(
                          channel: row,
                          programs: row.programs,
                          appearance: TileAppearance({
                            'contentAppTileStyle': tileStyle,
                            'labels': 'all',
                          }),
                        );
                      },
                    ),
                  ),
                ),
              ),
            ),
          );
          Future<void> frames() async {
            for (var i = 0; i < 5; i++) {
              await tester.pump();
            }
          }

          Future<void> verifyCard(String title) async {
            expect(find.text(title), findsOneWidget);
            final score = title == 'old' ? '7.3' : '8.2';
            expect(find.text('$score/10 · Drama · Mystery'), findsOneWidget);
            expect(find.byIcon(Icons.movie_outlined), findsNothing);
            final provider = tileStyle
                ? tester.widget<TileArtwork>(find.byType(TileArtwork)).image
                : tester.widget<Image>(find.byType(Image)).image;
            expect(
              (provider as MemoryImage).bytes,
              title == 'old' ? kTransparentImage : newPoster,
            );
            expect(
              tester
                  .widget<InkWell>(find.byType(InkWell))
                  .focusNode!
                  .hasPrimaryFocus,
              isTrue,
            );
            await tester.sendKeyEvent(LogicalKeyboardKey.enter);
            expect(channel.launches.last.$1, 'video://$title');
          }

          await frames();
          final preview = find.byType(ContentPreviewRow);
          expect(
            tester.widget<ContentPreviewRow>(preview).title,
            'Feed 1 · video.app',
          );
          await settings.setAppChannelName('video.app:1', 'My feed');
          await frames();
          expect(
            tester.widget<ContentPreviewRow>(preview).title,
            'My feed · video.app',
          );
          if (replaceId && !tileStyle) {
            Future<void> expectTitle(String title) async {
              await frames();
              expect(tester.widget<ContentPreviewRow>(preview).title, title);
            }

            await settings.setShowAppNameInFeedTitles(false);
            await expectTitle('My feed');
            await settings.setAppNameInFeedTitleOverride('video.app:1', true);
            await expectTitle('My feed · video.app');
            await settings.setAppNameInFeedTitleOverride('video.app:1', false);
            await settings.setShowAppNameInFeedTitles(true);
            await expectTitle('My feed');
            await settings.setAppNameInFeedTitleOverride('video.app:1', null);
            await expectTitle('My feed · video.app');
          }
          tester
              .widget<InkWell>(find.byType(InkWell))
              .focusNode!
              .requestFocus();
          await frames();
          await verifyCard('old');
          if (replaceId && !tileStyle) {
            final requestsBefore = channel.requests.length;
            await settings.setAppFeedRatingFormat(FeedRatingFormat.stars);
            await frames();
            expect(find.text('★ 7.3 · Drama · Mystery'), findsOneWidget);
            await settings.setShowGenreInAppFeeds(false);
            await settings.setAppFeedRatingFormat(FeedRatingFormat.number);
            await frames();
            expect(find.text('7.3'), findsOneWidget);
            expect(channel.requests.length, requestsBefore);
            await settings.setShowGenreInAppFeeds(true);
            await settings.setAppFeedRatingFormat(FeedRatingFormat.outOfTen);
            await frames();
          }
          tester.binding.handleAppLifecycleStateChanged(
            AppLifecycleState.paused,
          );
          final latePoster = Completer<Uint8List?>();
          channel.data = [catalog('superseded', 2)];
          channel.posterResponse = () => latePoster.future;
          tester.binding.handleAppLifecycleStateChanged(
            AppLifecycleState.resumed,
          );
          await frames();
          await verifyCard('old');

          channel.data = [catalog('new', replaceId ? 3 : 1)];
          channel.posterResponse = () async => null;
          await service.refresh();
          await frames();
          latePoster.complete(kTransparentImage);
          await frames();
          await verifyCard('old');
          // A transport success can still contain an undecodable frame.
          channel.posterResponse = () async => Uint8List.fromList([1, 2, 3]);
          await tester.pump(const Duration(seconds: 2));
          await tester.runAsync(
            () => Future<void>.delayed(const Duration(milliseconds: 50)),
          );
          await frames();
          await verifyCard('old');

          channel.posterResponse = () async => newPoster;
          await tester.pump(const Duration(seconds: 4));
          await tester.runAsync(
            () => Future<void>.delayed(const Duration(milliseconds: 50)),
          );
          await frames();
          await verifyCard('new');
          await holiday.setTileStyle(HolidayTileStyle.gift);
          await holiday.setMode(HolidayMode.always);
          await frames();
          expect(tester.widget<HolidayGiftWrap>(find.byType(HolidayGiftWrap)).style, HolidayTileStyle.frost);
          await holiday.setFeedTileStyle(HolidayTileStyle.tinsel);
          await frames();
          expect(find.byType(HolidayTinsel), findsOneWidget);
          for (final wrap in HolidayTileStyle.values.where((style) => style != HolidayTileStyle.tinsel)) {
            await holiday.setFeedTileStyle(wrap);
            await frames();
            expect(tester.widget<HolidayGiftWrap>(find.byType(HolidayGiftWrap)).style, wrap);
            expect(find.byType(HolidayTinsel), findsNothing);
            expect(find.text('new'), findsOneWidget);
            expect(find.text('8.2/10 · Drama · Mystery'), findsOneWidget);
            expect(tester.widget<InkWell>(find.byType(InkWell)).focusNode!.hasPrimaryFocus, isTrue);
          }
          await holiday.toggle(HolidayPart.tinsel, false);
          await frames();
          expect(find.byType(HolidayTinsel), findsNothing);
          expect(find.byType(HolidayGiftWrap), findsNothing);
          expect(find.text('superseded'), findsNothing);
          await tester.pumpWidget(const SizedBox());
          focus.dispose();
          service.dispose();
          settings.dispose();
          await channel.events.close();
        },
      );
    }
  }
}
