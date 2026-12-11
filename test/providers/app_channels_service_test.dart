import 'dart:async';
import 'dart:io';
import 'package:flauncher/poster_disk_cache.dart';
import 'dart:typed_data';

import 'package:fake_async/fake_async.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flauncher/providers/app_channels_service.dart';
import 'package:flauncher/providers/foreground_work.dart';
import 'package:flauncher/providers/settings_service.dart';
import 'package:flauncher/settings_import.dart';
import 'package:flauncher/feed_format.dart';
import 'package:flauncher/models/content_load_state.dart';
import 'package:flauncher/diagnostics_store.dart';

import '../support/app_channels.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late FeedChannel channel;
  late SettingsService settings;
  late SharedPreferences preferences;
  setUp(() async {
    DiagnosticsStore.instance..clear()..startRecording();
    SharedPreferences.setMockInitialValues({});
    preferences = await SharedPreferences.getInstance();
    settings = SettingsService(preferences);
    channel = FeedChannel()..data = [feed(1), feed(2), feed(3, count: 0)];
  });
  tearDown(() async {
    DiagnosticsStore.instance.clear();
    settings.dispose();
    await channel.events.close();
  });

  test('metadata timeout settles without accepting a late response', () {
    fakeAsync((time) {
      final pending = Completer<List<Map<dynamic, dynamic>>>();
      channel.response = () => pending.future;
      final service = AppChannelsService(channel, settings);
      service.refresh();
      expect(service.loadState, ContentLoadState.initial);
      time.elapse(AppChannelsService.metadataTimeout);
      expect(service.loadState, ContentLoadState.error);
      pending.complete([feed(1)]);
      time.flushMicrotasks();
      expect(service.channels, isEmpty);
      channel.response = null;
      service.refresh();
      time.flushMicrotasks();
      expect(service.loadState, ContentLoadState.ready);
      channel.fail = true;
      service.refresh();
      time.flushMicrotasks();
      expect(service.loadState, ContentLoadState.error);
      expect(service.channels, hasLength(3));
      service.dispose();
    });
  });

  test('feed metadata refreshes the second line of the card', () async {
    final source = feed(1, count: 5);
    final programs = (source['programs'] as List).cast<Map>();
    // Build the bridge response with the same optional fields as TvProvider.
    final rows = [for (final row in programs) Map<String, dynamic>.from(row)];
    rows[0].addAll({
      'releaseDate': '2025-03-01',
      'reviewRating': '3.9',
      'reviewRatingStyle': 0,
      'genre': 'SCI_FI',
      'providerGenre': 'Drama',
      'duration': 7200000,
    });
    rows[1].addAll({'description': 'Channel name', 'duration': 754000});
    rows[2].addAll({
      'author': 'Creator',
      'description': 'Video summary',
      'duration': 3701000,
    });
    rows[3].addAll({'description': ' Content 1/3 ', 'duration': -1});
    rows[4].addAll({
      'releaseDate': 'unknown',
      'reviewRating': '95',
      'reviewRatingStyle': 2,
    });
    channel.data = [{...source, 'programs': rows}];
    final service = AppChannelsService(channel, settings);
    addTearDown(service.dispose);
    final ratingFormat = NumberFormat('0.0', 'en');
    await service.refresh();
    final previous = service.channels.single;
    expect(
      previous.programs.map(
        (program) => program.formatFeedSubtitle(ratingFormat),
      ),
      ['2025 · 7.8/10 · Sci fi', '12:34 · Channel name', '1:01:41 · Creator', null, '95%'],
    );

    rows[0]['reviewRating'] = '4.1';
    await service.refresh();
    final updated = service.channels.single;
    expect(
      updated.programs.first.formatFeedSubtitle(ratingFormat),
      '2025 · 8.2/10 · Sci fi',
    );
    expect(updated.programs[1], same(previous.programs[1]));
  });

  test('uses explicit scales and preserves numbers with an unknown scale', () async {
    final cases = <({String owner, String rating, int? style, String? label})>[
      (owner: 'ru.yourok.num', rating: '3.5', style: null, label: '7,0/10'),
      (owner: 'ru.yourok.num', rating: '3.625', style: null, label: '7,3/10'),
      (owner: 'ru.yourok.num', rating: '95', style: 2, label: '95%'),
      (owner: 'video.app', rating: '5', style: 0, label: '10,0/10'),
      (owner: 'video.app', rating: '4,1', style: 0, label: '8,2/10'),
      (
        owner: 'ru.tiardev.kinotrend',
        rating: '3.2',
        style: null,
        label: '6,4/10 · комедия, мультфильм',
      ),
      (owner: 'video.app', rating: '3.5', style: null, label: '3.5'),
      (owner: 'video.app', rating: '7.8', style: null, label: '7.8'),
      (owner: 'video.app', rating: '8.5/10', style: null, label: '8,5/10'),
      (owner: 'video.app', rating: '3,5 / 5', style: null, label: '7,0/10'),
      (owner: 'video.app', rating: '94%', style: null, label: '94%'),
      (owner: 'video.app', rating: '3,1', style: 1, label: '75%'),
      (owner: 'video.app', rating: '0,0', style: 1, label: null),
      (owner: 'video.app', rating: '7.8', style: 0, label: null),
      (owner: 'video.app', rating: '95', style: 1, label: null),
      (owner: 'video.app', rating: '105', style: 2, label: null),
      (owner: 'video.app', rating: 'unknown', style: 0, label: null),
    ];
    channel.data = [
      for (final (index, item) in cases.indexed)
        {
          ...feed(index + 1, count: 1),
          'packageName': item.owner,
          'programs': [
            {
              'id': index + 1,
              'title': 'Movie',
              'reviewRating': item.rating,
              if (item.style != null) 'reviewRatingStyle': item.style,
              if (item.owner == 'ru.tiardev.kinotrend')
                'providerGenre': 'Канада, США  ·  комедия, мультфильм',
            },
          ],
        },
    ];
    final service = AppChannelsService(channel, settings);
    addTearDown(service.dispose);
    await service.refresh();
    final ratingFormat = NumberFormat('0.0', 'ru');
    expect(
      service.channels.map(
        (channel) => channel.programs.single.formatFeedSubtitle(ratingFormat),
      ),
      cases.map((item) => item.label),
    );
  });

  test('NUM rating appears once even when the genre field repeats it', () async {
    final source = feed(1, count: 2);
    final rows = (source['programs'] as List).cast<Map>();
    final row = Map<String, dynamic>.from(rows[0]);
    row.addAll({
      'releaseDate': '2026',
      'reviewRating': '3.85',
      'providerGenre': '7,7 · Ужасы, Триллер · 18+',
    });
    final fromEmulator = {
      ...rows[1],
      'releaseDate': '2026',
      'reviewRating': '3.5805',
      'providerGenre': '7.2 · Thriller · PG-13',
    };
    channel.data = [
      {
        ...source,
        'packageName': 'ru.yourok.num',
        'programs': [row, fromEmulator],
      },
    ];
    final service = AppChannelsService(channel, settings);
    addTearDown(service.dispose);
    await service.refresh();
    final programs = service.channels.single.programs;
    final program = programs.first;
    final ratingFormat = NumberFormat('0.0', 'ru');

    expect(
      program.formatFeedSubtitle(ratingFormat),
      '2026 · 7,7/10 · Ужасы, Триллер · 18+',
    );
    expect(
      program.formatFeedSubtitle(ratingFormat, format: FeedRatingFormat.stars),
      '2026 · ★ 7,7 · Ужасы, Триллер · 18+',
    );
    expect(
      program.formatFeedSubtitle(ratingFormat, format: FeedRatingFormat.number),
      '2026 · 7,7 · Ужасы, Триллер · 18+',
    );
    expect(
      program.formatFeedSubtitle(ratingFormat, showGenre: false),
      '2026 · 7,7/10',
    );
    expect(
      programs[1].formatFeedSubtitle(ratingFormat),
      '2026 · 7,2/10 · Thriller · PG-13',
    );
  });

  test('opt-in, independent feeds, persistence and device-local IDs', () async {
    final service = AppChannelsService(channel, settings);
    addTearDown(service.dispose);
    expect(channel.requests, isEmpty);
    await service.refresh();
    expect(service.channels.map((c) => c.key), [
      'video.app:1',
      'video.app:2',
      'video.app:3',
    ]);
    await settings.setSelectedAppChannels(['video.app:2', 'video.app:1']);
    expect(SettingsService(preferences).selectedAppChannels, [
      'video.app:2',
      'video.app:1',
    ]);
    expect(isDeviceLocalBackupKey('selected_app_channels'), isTrue);
    expect(
      compatibleSettings({
        'selected_app_channels': ['foreign:1'],
      }, {}),
      isEmpty,
    );
    await expectLater(
      settings.setSelectedAppChannels(List.generate(17, (i) => 'video.app:$i')),
      throwsFormatException,
    );
    await expectLater(
      settings.setSelectedAppChannels(['invalid']),
      throwsFormatException,
    );
    expect(settings.selectedAppChannels, ['video.app:2', 'video.app:1']);
  });

  test('reordering selected feeds keeps catalogue and poster requests unchanged', () async {
    final service = AppChannelsService(channel, settings);
    addTearDown(service.dispose);
    await settings.setSelectedAppChannels(['video.app:1', 'video.app:2']);
    await service.refresh();
    final requests = channel.requests.length;
    final original = service.channels.first;
    await settings.setSelectedAppChannels(['video.app:2', 'video.app:1']);
    await Future<void>.delayed(Duration.zero);
    expect(channel.requests.length, requests);
    expect(channel.posters, isEmpty);
    expect(service.channels.first, same(original));
    expect(SettingsService(preferences).selectedAppChannels, ['video.app:2', 'video.app:1']);
  });

  test(
    'unchanged catalogue is silent, errors retain content and recovery works',
    () async {
      final service = AppChannelsService(channel, settings);
      addTearDown(service.dispose);
      await service.refresh();
      var changes = 0;
      service.addListener(() => changes++);
      await service.refresh();
      expect(changes, 0);
      channel.fail = true;
      await service.refresh();
      expect(service.unavailable, isTrue);
      expect(service.channels, hasLength(3));
      expect(changes, 1);
      await service.refresh();
      expect(changes, 1);
      channel.fail = false;
      await service.refresh();
      expect(service.channels, hasLength(3));
      expect(service.unavailable, isFalse);
    },
  );

  test(
    'events and resume preserve unchanged models and cached artwork',
    () async {
      final service = AppChannelsService(channel, settings);
      addTearDown(service.dispose);
      service.openCatalog();
      await service.refresh();
      final original = service.channels.first;
      channel.posterResponse = () async => Uint8List.fromList([1, 2]);
      final poster = await service.poster('content://poster/shared');
      var changes = 0;
      service.addListener(() => changes++);
      channel.events.add(true);
      await service.refresh();
      expect(changes, 0);
      expect(identical(service.channels.first, original), isTrue);
      expect(
        identical(await service.poster('content://poster/shared'), poster),
        isTrue,
      );
      service.didChangeAppLifecycleState(AppLifecycleState.paused);
      service.didChangeAppLifecycleState(AppLifecycleState.resumed);
      await service.refresh();
      expect(changes, 0);
      expect(identical(service.channels.first, original), isTrue);
      expect(
        identical(await service.poster('content://poster/shared'), poster),
        isTrue,
      );
    },
  );

  test('a changed feed reuses unaffected channels and programs', () async {
    final service = AppChannelsService(channel, settings);
    addTearDown(service.dispose);
    await service.refresh();
    final first = service.channels.first;
    final second = service.channels[1];
    channel.data = [feed(1), feed(2), feed(3, count: 0)];
    final programs = channel.data[0]['programs'] as List;
    (programs[1] as Map)['title'] = 'Updated content';
    await service.refresh();
    expect(identical(service.channels[1], second), isTrue);
    expect(
      identical(service.channels.first.programs.first, first.programs.first),
      isTrue,
    );
    expect(service.channels.first.programs[1].title, 'Updated content');
  });

  test(
    'late catalogue and poster responses are discarded after pause and dispose',
    () async {
      final service = AppChannelsService(channel, settings);
      final pending = Completer<List<Map<dynamic, dynamic>>>();
      channel.response = () => pending.future;
      final request = service.refresh();
      service.didChangeAppLifecycleState(AppLifecycleState.paused);
      pending.complete([feed(9)]);
      await request;
      expect(service.channels, isEmpty);
      await service.refresh();
      expect(channel.requests, hasLength(1));
      service.didChangeAppLifecycleState(AppLifecycleState.resumed);
      final image = Completer<Uint8List?>();
      channel.posterResponse = () => image.future;
      final poster = service.poster('content://image/1');
      await Future<void>.delayed(Duration.zero);
      service.dispose();
      image.complete(Uint8List.fromList([1]));
      expect(await poster, isNull);
    },
  );

  test(
    'catalogue updates let queued and running poster requests finish',
    () async {
      final service = AppChannelsService(channel, settings);
      addTearDown(service.dispose);
      service.openCatalog();
      await service.refresh();
      final response = Completer<Uint8List?>();
      channel.posterResponse = () => response.future;
      final posters = [
        for (var i = 0; i < 3; i++) service.poster('content://poster/$i'),
      ];
      await Future<void>.delayed(Duration.zero);
      expect(channel.posters, hasLength(2));
      final queued = DiagnosticsStore.instance.activePosterLoads!.snapshot()['active'] as List;
      expect(queued.map((row) => row['stage']), ['platform', 'platform', 'queue']);
      service.poster('content://poster/0');
      expect((DiagnosticsStore.instance.activePosterLoads!.snapshot()['counts'] as Map)
          ['appChannels.deduplicated'], 1);
      channel.events.add(true);
      await service.refresh(reloadPosters: true);
      final image = Uint8List.fromList([1]);
      response.complete(image);
      expect(await Future.wait(posters), [image, image, image]);
      expect(channel.posters, hasLength(3));
      expect(DiagnosticsStore.instance.activePosterLoads!.snapshot()['active'], isEmpty);
    },
  );

  test('a failed poster uses the published thumbnail', () async {
    final service = AppChannelsService(channel, settings);
    addTearDown(service.dispose);
    channel.data = [feed(1, poster: 'content://poster/1')];
    final programs = channel.data.first['programs'] as List;
    (programs.first as Map)['thumbnailUri'] = 'content://thumbnail/1';
    await service.refresh();
    final program = service.channels.first.programs.first;
    final image = Uint8List.fromList([1]);
    channel.posterResponse = () async =>
        channel.posters.last == program.thumbnailUri ? image : null;
    expect(await service.programPoster(program), image);
    expect(channel.posters, [program.posterArtUri, program.thumbnailUri]);
    final loads = DiagnosticsStore.instance.activePosterLoads!.snapshot()['recent'] as List;
    expect(loads.map((load) => load['variant']), ['primary', 'thumbnail']);
    expect(loads.map((load) => load['outcome']), ['failed', 'loaded']);
    expect(loads.first['packageName'], 'video.app');
    expect(loads.first['stage'], 'platform');
    service.evictPoster(program);
    final decode = (DiagnosticsStore.instance.activePosterLoads!.snapshot()['failures'] as List).last;
    expect(decode['stage'], 'decode');
    expect(decode['reason'], 'decode');
    expect(decode['variant'], 'displayed');
    expect(decode['alternateImageId'], loads.last['imageId']);
  });

  test('disk off keeps RAM hits, including during memory saving', () async {
    final root = await Directory.systemTemp.createTemp('feed-ram-');
    addTearDown(() => root.delete(recursive: true));
    final disk = PosterDiskCache(() async => root);
    final service = AppChannelsService(channel, settings, disk: disk);
    addTearDown(service.dispose);
    await settings.setMemoryLimit(MemoryLimit.feedDisk, 0);
    await settings.setMemorySaverEnabled(true);
    expect(await disk.limitApplied, isTrue);
    expect(disk.enabled, isFalse);
    channel.posterResponse = () async => Uint8List.fromList([1]);
    const uri = 'content://poster/ram';
    expect(await service.poster(uri), [1]);
    expect(await service.poster(uri), [1]);
    expect(channel.posters, [uri]);
    expect(disk.diagnostics['reads'], 0);
    expect(disk.diagnostics['writes'], 0);
    expect(await root.list().isEmpty, isTrue);
  });

  test('a valid poster larger than the cache still reaches the card', () async {
    final service = AppChannelsService(channel, settings);
    addTearDown(service.dispose);
    const uri = 'content://poster/large';
    final image = Uint8List(4 * 1024 * 1024 + 1);
    channel.posterResponse = () async => image;
    expect(await service.poster(uri), same(image));
    expect(service.cachedPoster(uri), isNull);
  });

  test(
    'posters share pending work and cache; launch passes content URI and owner',
    () async {
      final launched = <String>[];
      final service = AppChannelsService(
        channel,
        settings,
        onAppLaunched: (p) async {
          launched.add(p);
        },
      );
      addTearDown(service.dispose);
      channel.posterResponse = () async => Uint8List.fromList([1, 2]);
      await Future.wait([
        service.poster('content://poster/1'),
        service.poster('content://poster/1'),
      ]);
      await service.poster('content://poster/1');
      expect(channel.posters, ['content://poster/1']);
      await service.refresh();
      final program = service.channels.first.programs.first;
      expect(await service.launch(program), isTrue);
      expect(channel.launches.single, ('video://watch/1/0', 'video.app'));
      expect(launched, ['video.app']);
      channel.launchResult = false;
      expect(await service.launch(program), isFalse);
      expect(launched, hasLength(1));
    },
  );

  test(
    'startup, remote input, events and resume share ForegroundWork',
    () async {
      await settings.setSelectedAppChannels(['video.app:1']);
      fakeAsync((time) {
        final work = ForegroundWork(
          now: () => DateTime(2026).add(time.elapsed),
        );
        final service = AppChannelsService(channel, settings, work: work);
        time.flushMicrotasks();
        expect(channel.requests, isEmpty);
        work.homeReady();
        time.elapse(const Duration(milliseconds: 100));
        work.deferForInput();
        time.elapse(const Duration(milliseconds: 300));
        expect(channel.requests, isEmpty);
        time.elapse(const Duration(milliseconds: 100));
        time.flushMicrotasks();
        expect(channel.requests, hasLength(1));
        for (var i = 0; i < 30; i++) {
          channel.events.add(true);
        }
        time.flushMicrotasks();
        time.elapse(const Duration(milliseconds: 400));
        time.flushMicrotasks();
        expect(channel.requests, hasLength(2));
        service.didChangeAppLifecycleState(AppLifecycleState.paused);
        service.didChangeAppLifecycleState(AppLifecycleState.resumed);
        time.elapse(const Duration(seconds: 1));
        expect(channel.requests, hasLength(2));
        service.didChangeAppLifecycleState(AppLifecycleState.paused);
        channel.events.add(true);
        time.elapse(const Duration(seconds: 3));
        time.flushMicrotasks();
        expect(channel.requests, hasLength(2));
        service.didChangeAppLifecycleState(AppLifecycleState.resumed);
        time.elapse(const Duration(milliseconds: 400));
        time.flushMicrotasks();
        expect(channel.requests, hasLength(3));
        service.didChangeAppLifecycleState(AppLifecycleState.paused);
        time.elapse(const Duration(minutes: 2));
        service.didChangeAppLifecycleState(AppLifecycleState.resumed);
        time.elapse(const Duration(seconds: 1));
        expect(channel.requests, hasLength(4));
        service.dispose();
        work.dispose();
      });
    },
  );

  test('a poster finishing after refresh remains eligible for revalidation', () async {
    final service = AppChannelsService(channel, settings);
    addTearDown(service.dispose);
    service.openCatalog();
    final old = Completer<Uint8List?>();
    channel.posterResponse = () => old.future;
    final first = service.poster('content://poster/shared');
    await Future<void>.delayed(Duration.zero);
    channel.events.add(true);
    channel.posterResponse = () async => Uint8List.fromList([2]);
    final second = service.poster('content://poster/shared');
    old.complete(Uint8List.fromList([1]));
    expect(await first, [1]);
    expect(await second, [1]);
    expect(await service.poster('content://poster/shared'), [2]);
    expect(await service.poster('content://poster/shared'), [2]);
    expect(channel.posters, hasLength(2));
  });
}
