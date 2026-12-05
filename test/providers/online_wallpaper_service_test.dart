import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flauncher/providers/online_wallpaper_service.dart';
import 'package:flauncher/settings_import.dart';
import 'package:flauncher/providers/settings_service.dart';
import 'package:flauncher/providers/new_year_service.dart';
import 'package:flauncher/bing_wallpaper.dart';
import 'package:flauncher/reddit_wallpaper.dart';
import 'package:flauncher/wallhaven_wallpaper.dart';
import 'package:flauncher/apod_wallpaper.dart';
import 'package:flauncher/aerial_wallpaper.dart';
import 'package:flauncher/local_background_media.dart';
import 'package:flauncher/online_wallpaper_failure.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final image = base64Decode('iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mP8/x8AAwMCAO+aF8UAAAAASUVORK5CYII=');
  late Directory root;
  late SharedPreferences preferences;
  setUp(() async {
    root = await Directory.systemTemp.createTemp('cute-online-test-');
    SharedPreferences.setMockInitialValues({});
    preferences = await SharedPreferences.getInstance();
  });
  tearDown(() async { await root.delete(recursive: true); });
  Future<void> initialized(OnlineWallpaperService service) async {
    while (!service.initialized) { await Future<void>.delayed(Duration.zero); }
  }
  test('seasonal wallpapers opt in separately, rotate, freeze, restore and stop on departure', () async {
    final settings = SettingsService(preferences);
    final decorations = NewYearService(preferences);
    addTearDown(settings.dispose);
    addTearDown(decorations.dispose);
    var now = DateTime(2026, 12, 24);
    var calls = 0;
    var offline = false;
    final normal = OnlineWallpaperService(preferences, directory: () async => root,
        download: (_) async => image);
    addTearDown(normal.dispose);
    await initialized(normal);
    await settings.setBackgroundSource('online');
    await normal.configure(const OnlineWallpaperConfiguration(enabled: true, url: 'https://example.com/plain.png'));
    await normal.setFrozen(true);
    final regularCache = preferences.getString(onlineWallpaperCacheKey);

    NewYearWallpaperService create() => NewYearWallpaperService(preferences, settings,
        directory: () async => root, clock: () => now, download: (_) async => image,
        wallhavenLookup: (theme, previous) async {
          expect(theme, 'christmas');
          if (offline) throw const SocketException('offline');
          calls++;
          return WallhavenWallpaper(Uri.parse('https://w.wallhaven.cc/full/ab/wallhaven-ab000$calls.jpg'), 'Wallhaven $calls');
        });
    var holiday = create();
    await initialized(holiday);
    await decorations.setMode(HolidayMode.always);
    expect(settings.backgroundSource, 'online');
    expect(calls, 0);
    await settings.selectWallpaperSource(newYearWallpaperSource, normal);
    while (holiday.loading) { await Future<void>.delayed(Duration.zero); }
    expect(calls, 1);
    expect(holiday.configuration.intervalHours, 24);
    expect(holiday.frozen, isFalse);
    await decorations.setMode(HolidayMode.off);
    expect(settings.backgroundSource, newYearWallpaperSource);
    now = now.add(const Duration(hours: 23));
    await holiday.refresh();
    expect(calls, 1);
    now = now.add(const Duration(hours: 1));
    await holiday.refresh();
    expect(calls, 2);
    await holiday.configure(holiday.configuration.copyWith(intervalHours: 6));
    await holiday.setFrozen(true);
    now = now.add(const Duration(days: 1));
    await holiday.refresh();
    expect(calls, 2);
    await holiday.refresh(force: true);
    expect(calls, 3);
    expect(holiday.frozen, isTrue);
    holiday.dispose();
    offline = true;
    holiday = create();
    addTearDown(holiday.dispose);
    await initialized(holiday);
    expect(holiday.frozen, isTrue);
    expect(holiday.configuration.intervalHours, 6);
    expect(holiday.hasCurrentWallpaper, isTrue);
    expect(holiday.copyright, 'Wallhaven 3');
    await holiday.refresh(force: true);
    expect(holiday.failed, isTrue);
    expect(holiday.hasCurrentWallpaper, isTrue);
    expect(holiday.frozen, isTrue);
    offline = false;
    expect(settings.wallpaperSourceBeforeNewYear, 'online');
    await settings.selectWallpaperSource(settings.wallpaperSourceBeforeNewYear, normal);
    expect(holiday.configuration.enabled, isFalse);
    expect(normal.frozen, isTrue);
    expect(normal.configuration.url, 'https://example.com/plain.png');
    expect(preferences.getString(onlineWallpaperCacheKey), regularCache);
    await holiday.refresh(force: true);
    expect(calls, 3);
    final restored = compatibleSettings({
      'background_source': newYearWallpaperSource, newYearWallpaperIntervalKey: 6,
      newYearWallpaperCacheKey: 'private cache',
    }, {});
    expect(restored, {'background_source': newYearWallpaperSource, newYearWallpaperIntervalKey: 6});
  });

  test('each previous wallpaper source survives restarting with seasonal wallpapers', () async {
    final settings = SettingsService(preferences);
    addTearDown(settings.dispose);
    for (final source in ['gradient', 'picture', 'scheduled', 'online', 'slideshow', 'app',
      'landscape', 'videoFolder', 'mediaFolder']) {
      await settings.setBackgroundSource(source);
      await settings.setBackgroundSource(newYearWallpaperSource);
      await settings.setBackgroundSource(newYearWallpaperSource);
      final reopened = SettingsService(preferences);
      expect(reopened.wallpaperSourceBeforeNewYear, source);
      await reopened.setBackgroundSource(reopened.wallpaperSourceBeforeNewYear);
      expect(reopened.backgroundSource, source);
      expect(reopened.timeBasedWallpaperEnabled, source == 'scheduled');
      reopened.dispose();
    }
  });

  test('legacy seasonal installations fall back to the default landscape', () async {
    await preferences.setString('background_source', newYearWallpaperSource);
    final settings = SettingsService(preferences);
    addTearDown(settings.dispose);
    expect(settings.wallpaperSourceBeforeNewYear, 'landscape');
    await preferences.setString(wallpaperSourceBeforeNewYearKey, newYearWallpaperSource);
    expect(settings.wallpaperSourceBeforeNewYear, 'landscape');
    expect(compatibleSettings({wallpaperSourceBeforeNewYearKey: newYearWallpaperSource}, {}), isEmpty);
  });

  test('leaving the seasonal source discards a pending Wallhaven lookup', () async {
    final settings = SettingsService(preferences);
    final lookup = Completer<WallhavenWallpaper>();
    final started = Completer<void>();
    var downloads = 0;
    final service = NewYearWallpaperService(preferences, settings,
      directory: () async => root,
      wallhavenLookup: (_, _) { started.complete(); return lookup.future; },
      download: (_) async { downloads++; return image; });
    addTearDown(settings.dispose);
    addTearDown(service.dispose);
    await initialized(service);
    await settings.setBackgroundSource(newYearWallpaperSource);
    await started.future;
    await settings.setBackgroundSource('gradient');
    lookup.complete(WallhavenWallpaper(Uri.parse('https://w.wallhaven.cc/full/ab/wallhaven-ab0001.jpg'), 'Wallhaven'));
    while (service.loading) { await Future<void>.delayed(Duration.zero); }
    expect(service.hasCurrentWallpaper, isFalse);
    expect(downloads, 0);
    expect(preferences.getString(newYearWallpaperCacheKey), isNull);
  });

  test('Aerial parses playable SDR variants and skips the current clip', () {
    final clips = aerialVideos({'assets': [
      {'url-1080-H264': 'https://example.com/old.mov'},
      {'url-1080-SDR': 'https://example.com/clip.mp4', 'title': 'Fisk Train'},
      {'url-4K-SDR': 'https://example.com/4k.mp4'},
      {'url-1080-SDR': 'http://example.com/insecure.mp4'},
    ]}, 'amazon', 'https://example.com/old.mov');
    expect(clips.single.uri.path, '/clip.mp4');
    expect(clips.single.credit, 'Amazon · Fisk Train');
  });

  test('a previously frozen Jetson clip cannot be restored from shuffle', () async {
    final oldClip = File('${root.path}/online-wallpaper.video0');
    await oldClip.writeAsBytes([1]);
    await preferences.setString(onlineWallpaperCacheKey, jsonEncode({
      'url': 'aerial:all', 'imageUrl': 'https://example.com/old.mov',
      'videoSlot': 0, 'bytes': 1, 'frozen': true, 'copyright': 'Jetson Creative · Miami',
    }));
    final service = OnlineWallpaperService(preferences, directory: () async => root);
    addTearDown(service.dispose);
    await initialized(service);
    expect(service.frozen, isFalse);
    expect(await oldClip.exists(), isFalse);
    expect(validAerialCollection('jetson'), isFalse);
  });

  test('Aerial keeps validated video across failed replacement, freeze and restart', () async {
    var count = 0;
    var reject = false;
    final service = OnlineWallpaperService(preferences, directory: () async => root,
      aerialLookup: (collection, previous) async {
        expect(collection, 'robin');
        return [(uri: Uri.parse('https://example.com/${++count}.m4v'), credit: 'Robin Fourcade')];
      },
      videoDownload: (_, file, _) async { await file.writeAsBytes([count]); },
      validateVideo: (_) async {
        if (reject) throw const BackgroundMediaException(BackgroundMediaFailure.videoCodec);
      },
      download: (_) async => image,
    );
    await initialized(service);
    const config = OnlineWallpaperConfiguration(enabled: true, source: 'aerial', aerialCollection: 'robin', intervalHours: 6);
    expect(validOnlineWallpaperConfiguration(config.encode()), isTrue);
    expect(OnlineWallpaperConfiguration.decode(config.encode()).aerialCollection, 'robin');
    await service.configure(config);
    expect(service.wallpaper, isNull);
    expect(await service.video!.readAsBytes(), [1]);
    await service.setFrozen(true);
    await service.refresh();
    expect(count, 1);
    reject = true;
    await service.refresh(force: true);
    expect(service.failure?.reason, WallpaperFailureReason.invalidVideo);
    expect(await service.video!.readAsBytes(), [1]);
    expect(await root.list().length, 1);
    reject = false;
    await service.refresh(force: true);
    expect(await service.video!.readAsBytes(), [3]);
    expect(await root.list().length, 1);
    expect(service.frozen, isTrue);
    service.dispose();
    final restored = OnlineWallpaperService(preferences, directory: () async => root,
      aerialLookup: (_, _) => throw StateError('offline'), download: (_) async => image);
    addTearDown(restored.dispose);
    await initialized(restored);
    expect(restored.frozen, isTrue);
    expect(await restored.video!.readAsBytes(), [3]);
    await restored.configure(const OnlineWallpaperConfiguration(enabled: true, url: 'https://example.com/test.png'));
    await restored.refresh(force: true);
    expect(restored.video, isNull);
    expect(restored.wallpaper, isNotNull);
    expect(await root.list().length, 1);
  });

  test('changing collection discards a late video download and loads the new choice', () async {
    final started = Completer<void>();
    final proceed = Completer<void>();
    final service = OnlineWallpaperService(preferences, directory: () async => root,
      aerialLookup: (id, _) async => [(uri: Uri.parse('https://example.com/$id.mp4'), credit: id)],
      videoDownload: (uri, file, _) async {
        if (uri.path == '/amazon.mp4') {
          started.complete();
          await proceed.future;
        }
        await file.writeAsString(uri.path);
      },
      validateVideo: (_) async {},
    );
    addTearDown(service.dispose);
    await initialized(service);
    const config = OnlineWallpaperConfiguration(enabled: true, source: 'aerial', aerialCollection: 'amazon');
    final first = service.configure(config);
    await started.future;
    await service.configure(config.copyWith(aerialCollection: 'robin'));
    proceed.complete();
    await first;
    expect(service.copyright, 'robin');
    expect(await service.video!.readAsString(), '/robin.mp4');
    expect(await root.list().length, 1);
  });

  test('Aerial reconnects to the same clip and commits only the successful download', () async {
    final clients = <HttpClient>[];
    var lookups = 0;
    final service = OnlineWallpaperService(preferences, directory: () async => root,
      aerialLookup: (_, _) async {
        if (++lookups == 1) throw const WallpaperException(WallpaperFailureReason.http, httpStatus: 503);
        return [(uri: Uri.parse('https://example.com/clip.mp4'), credit: 'Amazon')];
      },
      videoDownload: (uri, candidate, client) async {
        clients.add(client);
        expect(uri.path, '/clip.mp4');
        if (clients.length == 1) {
          await candidate.writeAsBytes([1, 2, 3]);
          throw const HttpException('Incomplete body');
        }
        await candidate.writeAsBytes([42]);
      },
      validateVideo: (_) async {},
    );
    addTearDown(service.dispose);
    await initialized(service);
    await service.configure(const OnlineWallpaperConfiguration(enabled: true, source: 'aerial', aerialCollection: 'amazon'));
    expect(lookups, 2);
    expect(clients.toSet(), hasLength(2));
    expect(await service.video!.readAsBytes(), [42]);
    expect(service.failed, isFalse);
    expect(aerialCollections.keys.toSet(), {'amazon', 'apple', 'robin'});
  });

  test('shuffle reconnects before trying the next collection when a host is offline', () async {
    final attempts = <String>[];
    final service = OnlineWallpaperService(preferences, directory: () async => root,
      aerialLookup: (id, _) async {
        attempts.add(id);
        if (attempts.toSet().length < aerialCollections.length) throw const SocketException('offline');
        return [(uri: Uri.parse('https://example.com/large.mp4'), credit: id),
          (uri: Uri.parse('https://example.com/ok.mp4'), credit: id)];
      },
      videoDownload: (uri, file, _) async {
        if (uri.path == '/large.mp4') throw const WallpaperException(WallpaperFailureReason.tooLarge);
        await file.writeAsBytes([42]);
      },
      validateVideo: (_) async {},
    );
    addTearDown(service.dispose);
    await initialized(service);
    await service.configure(const OnlineWallpaperConfiguration(enabled: true, source: 'aerial'));
    expect(attempts.toSet(), aerialCollections.keys.toSet());
    expect(attempts, [attempts[0], attempts[0], attempts[2], attempts[2], attempts[4]]);
    expect(await service.video!.readAsBytes(), [42]);
  });

  test('Aerial cancels a pending retry on pause and leaves a 404 for manual refresh', () async {
    final firstAttempt = Completer<void>();
    var calls = 0;
    final service = OnlineWallpaperService(preferences, directory: () async => root,
      aerialLookup: (_, _) async {
        calls++;
        if (!firstAttempt.isCompleted) {
          firstAttempt.complete();
          throw const SocketException('Disconnected');
        }
        throw const WallpaperException(WallpaperFailureReason.http, httpStatus: 404);
      });
    addTearDown(service.dispose);
    await initialized(service);
    final refresh = service.configure(const OnlineWallpaperConfiguration(enabled: true, source: 'aerial', aerialCollection: 'apple'));
    await firstAttempt.future;
    service.didChangeAppLifecycleState(AppLifecycleState.paused);
    await refresh;
    expect(calls, 1);
    expect(service.failed, isFalse);
    service.didChangeAppLifecycleState(AppLifecycleState.resumed);
    while (service.loading) { await Future<void>.delayed(Duration.zero); }
    expect(calls, 2);
    expect(service.failure?.httpStatus, 404);
  });

  test('APOD checks hourly, reuses unchanged image, keeps offline cache and restores it', () async {
    var now = DateTime.utc(2026, 11, 4);
    var lookups = 0, downloads = 0;
    var offline = false;
    final current = ApodWallpaper(Uri.parse('https://assets.science.nasa.gov/day.jpg'),
        'NASA APOD · Author · 2026-11-04', '2026-11-04');
    final service = OnlineWallpaperService(preferences, directory: () async => root,
      clock: () => now, apodLookup: () async {
        lookups++;
        if (offline) throw const SocketException('offline');
        return current;
      }, download: (_) async { downloads++; return image; });
    await initialized(service);
    await service.configure(const OnlineWallpaperConfiguration(enabled: true, source: 'apod'));
    expect(downloads, 1);
    await service.refresh();
    expect(lookups, 1);
    now = now.add(const Duration(hours: 1));
    await service.refresh();
    expect(lookups, 2);
    expect(downloads, 1);
    expect(service.version, 1);
    await service.refresh(force: true);
    expect(downloads, 2);
    final metadata = preferences.getString(onlineWallpaperCacheKey);
    offline = true;
    now = now.add(const Duration(hours: 1));
    await service.refresh();
    expect(service.failed, isTrue);
    expect(service.wallpaper, isNotNull);
    expect(service.copyright, contains('Author'));
    expect(downloads, 2);
    expect(preferences.getString(onlineWallpaperCacheKey), metadata);
    service.dispose();
    final restored = OnlineWallpaperService(preferences, directory: () async => root,
      clock: () => now, apodLookup: () async => throw const SocketException('offline'));
    addTearDown(restored.dispose);
    await initialized(restored);
    expect(restored.configuration.source, 'apod');
    expect(restored.wallpaper, isNotNull);
    expect(restored.copyright, current.credit);
  });
  test('APOD pending metadata is ignored in background and after changing source', () async {
    for (final background in [true, false]) {
      final pending = Completer<ApodWallpaper>();
      var downloads = 0;
      final service = OnlineWallpaperService(preferences, directory: () async => root,
        apodLookup: () => pending.future,
        download: (_) async { downloads++; return image; });
      await initialized(service);
      final task = service.configure(const OnlineWallpaperConfiguration(enabled: true, source: 'apod'));
      await Future<void>.delayed(Duration.zero);
      if (background) {
        service.didChangeAppLifecycleState(AppLifecycleState.paused);
      } else {
        await service.configure(const OnlineWallpaperConfiguration(source: 'url'));
      }
      pending.complete(ApodWallpaper(Uri.parse('https://assets.science.nasa.gov/day.jpg'), 'Old', '2026-11-04'));
      await task;
      expect(downloads, 0);
      expect(service.version, 0);
      service.dispose();
      await preferences.clear();
    }
  });
  test('Wallhaven rotates, respects interval, keeps cache offline and restores it', () async {
    var now = DateTime.utc(2026, 11, 1);
    var calls = 0;
    var offline = false;
    final themes = <String>[];
    final previous = <String?>[];
    final service = OnlineWallpaperService(preferences, directory: () async => root, clock: () => now,
      wallhavenLookup: (theme, last) async {
        calls++;
        themes.add(theme); previous.add(last);
        if (offline) throw const SocketException('offline');
        return WallhavenWallpaper(Uri.parse('https://w.wallhaven.cc/full/ab/wallhaven-ab000$calls.jpg'), 'Credit $calls');
      }, download: (_) async => image);
    await initialized(service);
    await service.configure(const OnlineWallpaperConfiguration(enabled: true, source: 'wallhaven', wallhavenTheme: 'nature', intervalHours: 6));
    expect(calls, 1);
    expect(service.copyright, 'Credit 1');
    await service.refresh();
    expect(calls, 1);
    now = now.add(const Duration(hours: 6));
    await service.refresh();
    expect(calls, 2);
    expect(previous.last, endsWith('ab0001.jpg'));
    final goodCache = preferences.getString(onlineWallpaperCacheKey);
    final goodBytes = await File('${root.path}/online-wallpaper').readAsBytes();
    offline = true;
    await service.refresh(force: true);
    expect(service.failed, isTrue);
    expect(service.wallpaper, isNotNull);
    expect(preferences.getString(onlineWallpaperCacheKey), goodCache);
    expect(await File('${root.path}/online-wallpaper').readAsBytes(), goodBytes);
    offline = false;
    await service.configure(service.configuration.copyWith(wallhavenTheme: 'city'));
    expect(themes.last, 'city');
    expect(service.failed, isFalse);
    service.dispose();
    final restored = OnlineWallpaperService(preferences, directory: () async => root, clock: () => now,
      wallhavenLookup: (_, _) async => throw StateError('fresh cache must avoid lookup'));
    addTearDown(restored.dispose);
    await initialized(restored);
    expect(restored.configuration.wallhavenTheme, 'city');
    expect(restored.configuration.intervalHours, 6);
    expect(restored.wallpaper, isNotNull);
    expect(restored.failed, isFalse);
    expect(restored.copyright, 'Credit 4');
  });
  test('Wallhaven rejects repeated images and corrupt downloads without replacing cache', () async {
    var corrupt = false;
    var id = 1;
    final service = OnlineWallpaperService(preferences, directory: () async => root,
      wallhavenLookup: (_, _) async => WallhavenWallpaper(Uri.parse('https://w.wallhaven.cc/full/ab/wallhaven-ab000$id.jpg'), 'Credit'),
      download: (_) async => corrupt ? Uint8List.fromList([1, 2, 3]) : image);
    addTearDown(service.dispose);
    await initialized(service);
    await service.configure(const OnlineWallpaperConfiguration(enabled: true, source: 'wallhaven'));
    final cache = preferences.getString(onlineWallpaperCacheKey);
    final version = service.version;
    await service.refresh(force: true);
    expect(service.failed, isTrue);
    expect(service.version, version);
    id = 2; corrupt = true;
    await service.refresh(force: true);
    expect(service.failed, isTrue);
    expect(service.version, version);
    expect(service.wallpaper, isNotNull);
    expect(preferences.getString(onlineWallpaperCacheKey), cache);
    corrupt = false;
    await service.refresh(force: true);
    expect(service.failed, isFalse);
    expect(service.version, version + 1);
  });
  test('Wallhaven theme change discards pending lookup and downloads the latest theme', () async {
    final pending = Completer<WallhavenWallpaper>();
    final themes = <String>[];
    final urls = <String>[];
    final service = OnlineWallpaperService(preferences, directory: () async => root,
      wallhavenLookup: (theme, _) async {
        themes.add(theme);
        if (theme == 'nature') return pending.future;
        return WallhavenWallpaper(Uri.parse('https://w.wallhaven.cc/full/ab/wallhaven-ab0002.jpg'), 'City');
      }, download: (uri) async { urls.add(uri.toString()); return image; });
    addTearDown(service.dispose);
    await initialized(service);
    final old = service.configure(const OnlineWallpaperConfiguration(enabled: true, source: 'wallhaven', wallhavenTheme: 'nature'));
    await Future<void>.delayed(Duration.zero);
    await service.configure(service.configuration.copyWith(wallhavenTheme: 'city'));
    pending.complete(WallhavenWallpaper(Uri.parse('https://w.wallhaven.cc/full/ab/wallhaven-ab0001.jpg'), 'Nature'));
    await old;
    expect(themes, ['nature', 'city']);
    expect(urls, ['https://w.wallhaven.cc/full/ab/wallhaven-ab0002.jpg']);
    expect(service.copyright, 'City');
    expect(service.configuration.wallhavenTheme, 'city');
  });
  test('Wallhaven ignores lookup completing in background and retries on resume', () async {
    final pending = Completer<WallhavenWallpaper>();
    var calls = 0, downloads = 0;
    final service = OnlineWallpaperService(preferences, directory: () async => root,
      wallhavenLookup: (_, _) async {
        calls++;
        return calls == 1 ? pending.future : WallhavenWallpaper(Uri.parse('https://w.wallhaven.cc/full/ab/wallhaven-ab0002.jpg'), 'New');
      }, download: (_) async { downloads++; return image; });
    addTearDown(service.dispose);
    await initialized(service);
    final task = service.configure(const OnlineWallpaperConfiguration(enabled: true, source: 'wallhaven'));
    await Future<void>.delayed(Duration.zero);
    service.didChangeAppLifecycleState(AppLifecycleState.paused);
    pending.complete(WallhavenWallpaper(Uri.parse('https://w.wallhaven.cc/full/ab/wallhaven-ab0001.jpg'), 'Old'));
    await task;
    expect(downloads, 0);
    service.didChangeAppLifecycleState(AppLifecycleState.resumed);
    while (service.loading) { await Future<void>.delayed(Duration.zero); }
    expect(calls, 2);
    expect(downloads, 1);
  });
  test('creation in background defers saved wallpaper download until resume', () async {
    const config = OnlineWallpaperConfiguration(enabled: true, url: 'https://example.com/day.jpg');
    await preferences.setString(onlineWallpaperKey, config.encode());
    var attempts = 0;
    final binding = TestWidgetsFlutterBinding.instance;
    binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
    final service = OnlineWallpaperService(preferences, directory: () async => root,
      download: (_) async { attempts++; return image; });
    try {
      await initialized(service);
      expect(attempts, 0);
      binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      while (service.loading) { await Future<void>.delayed(Duration.zero); }
      expect(attempts, 1);
      expect(service.wallpaper, isNotNull);
    } finally {
      service.dispose();
      binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    }
  });
  for (final stage in ['lookup', 'download']) {
    test('background invalidates a pending $stage and resume retries immediately', () async {
      final lookup = Completer<BingWallpaper>();
      final bytes = Completer<Uint8List>();
      var lookups = 0, downloads = 0;
      final now = DateTime.utc(2026, 10, 30);
      final fresh = BingWallpaper(Uri.parse('https://example.com/fresh.png'), 'Fresh', now.add(const Duration(days: 1)));
      final service = OnlineWallpaperService(preferences, directory: () async => root, clock: () => now,
        bingLookup: () async => ++lookups == 1 && stage == 'lookup' ? lookup.future : fresh,
        download: (_) async => ++downloads == 1 && stage == 'download' ? bytes.future : image);
      addTearDown(service.dispose);
      await initialized(service);
      final task = service.configure(const OnlineWallpaperConfiguration(enabled: true, source: 'bing'));
      await Future<void>.delayed(Duration.zero);
      expect(service.loading, isTrue);
      service.didChangeAppLifecycleState(AppLifecycleState.paused);
      if (stage == 'lookup') {
        lookup.complete(fresh);
      } else {
        bytes.complete(image);
      }
      await task;
      expect(downloads, stage == 'lookup' ? 0 : 1);
      expect(service.version, 0);
      expect(service.updatedAt, isNull);
      expect(preferences.getString(onlineWallpaperCacheKey), isNull);
      expect(await File('${root.path}/online-wallpaper').exists(), isFalse);
      service.didChangeAppLifecycleState(AppLifecycleState.resumed);
      while (service.loading) { await Future<void>.delayed(Duration.zero); }
      expect(lookups, 2);
      expect(service.version, 1);
      expect(service.wallpaper, isNotNull);
      expect(service.failed, isFalse);
    });
  }
  test('Reddit remains unavailable for saved settings, import and direct configuration', () async {
    const draft = OnlineWallpaperConfiguration(enabled: true, source: 'reddit',
      intervalHours: 1, redditTheme: 'nature', redditResolution: '4k');
    await preferences.setString(onlineWallpaperKey, draft.encode());
    await File('${root.path}/online-wallpaper').writeAsBytes(image);
    await preferences.setString(onlineWallpaperCacheKey, jsonEncode({
      'url': draft.identity, 'updatedAt': DateTime.now().toIso8601String(),
      'imageUrl': 'https://i.redd.it/last.jpg', 'copyright': 'Reddit artist',
    }));
    var redditCalls = 0;
    final service = OnlineWallpaperService(preferences, directory: () async => root,
      bingLookup: () async => throw const SocketException('offline'),
      download: (_) async { throw StateError('no image should be downloaded'); },
      redditLookup: (_, _, _) async { redditCalls++; throw StateError('Reddit must stay disabled'); });
    addTearDown(service.dispose);
    await initialized(service);
    expect(service.configuration.source, 'bing');
    expect(service.wallpaper, isNull);
    expect(service.copyright, isEmpty);
    await service.configure(draft);
    await service.refresh(force: true);
    service.didChangeAppLifecycleState(AppLifecycleState.paused);
    service.didChangeAppLifecycleState(AppLifecycleState.resumed);
    expect(service.configuration.source, 'bing');
    expect(OnlineWallpaperConfiguration.decode(preferences.getString(onlineWallpaperKey)).source, 'bing');
    final imported = compatibleSettings({onlineWallpaperKey: draft.encode()}, {});
    expect(OnlineWallpaperConfiguration.decode(imported[onlineWallpaperKey] as String).source, 'bing');
    expect(redditCalls, 0);
    await expectLater(fetchRedditWallpaper('all', 'fullHd', null), throwsStateError);
  });
  test('enabled HTTPS draft persists without downloads and preserves the last successful wallpaper', () async {
    var attempts = 0;
    final service = OnlineWallpaperService(preferences, directory: () async => root,
      download: (_) async { attempts++; return image; });
    addTearDown(service.dispose);
    await initialized(service);
    await service.configure(const OnlineWallpaperConfiguration(enabled: true, url: 'https://example.com/a.png'));
    expect(attempts, 1);
    final lastWallpaper = service.wallpaper;
    await service.configure(const OnlineWallpaperConfiguration(enabled: true, source: 'url'));
    await service.refresh();
    expect(attempts, 1);
    expect(service.failed, false);
    expect(service.wallpaper, lastWallpaper);
    final saved = preferences.getString(onlineWallpaperKey)!;
    expect(validOnlineWallpaperConfiguration(saved), true);
    final restored = OnlineWallpaperConfiguration.decode(saved);
    expect(restored.enabled, true);
    expect(restored.source, 'url');
    expect(restored.url, isEmpty);
    expect(compatibleSettings({onlineWallpaperKey: saved}, {})[onlineWallpaperKey], saved);
    await service.configure(const OnlineWallpaperConfiguration(enabled: true, url: 'https://example.com/b.png'));
    expect(attempts, 2);
  });

  test('Bing day change preserves the last success offline and refreshes after resume', () async {
    var now = DateTime.utc(2026, 10, 6, 12);
    var day = 1, attempts = 0;
    var offline = false;
    final secondImage = base64Decode('iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mNk+A8AAQUBAScY42YAAAAASUVORK5CYII=');
    final service = OnlineWallpaperService(preferences, directory: () async => root, clock: () => now,
      bingLookup: () async => BingWallpaper(Uri.parse('https://www.bing.com/day$day.jpg'), 'Day $day', now.add(const Duration(days: 1))),
      download: (_) async { attempts++; if (offline) throw const SocketException('offline'); return day == 1 ? image : secondImage; });
    addTearDown(service.dispose);
    await initialized(service);
    await service.configure(const OnlineWallpaperConfiguration(enabled: true, source: 'bing'));
    final file = File('${root.path}/online-wallpaper');
    final savedMetadata = preferences.getString(onlineWallpaperCacheKey);
    final savedVersion = service.version;
    day = 2; offline = true; now = now.add(const Duration(days: 1, minutes: 1));
    await service.refresh();
    expect(service.failed, isTrue);
    expect(service.wallpaper, isNotNull);
    expect(service.version, savedVersion);
    expect(service.copyright, 'Day 1');
    expect(await file.readAsBytes(), image);
    expect(preferences.getString(onlineWallpaperCacheKey), savedMetadata);
    offline = false;
    await service.refresh();
    expect(attempts, 2); // Five-minute throttle still applies to a failed attempt.
    service.didChangeAppLifecycleState(AppLifecycleState.paused);
    now = now.add(const Duration(minutes: 5));
    await service.refresh();
    expect(attempts, 2);
    service.didChangeAppLifecycleState(AppLifecycleState.resumed);
    while (service.loading) { await Future<void>.delayed(Duration.zero); }
    expect(service.failed, isFalse);
    expect(service.copyright, 'Day 2');
    expect(await file.readAsBytes(), secondImage);
    expect(service.version, savedVersion + 1);
    expect(attempts, 3);
    expect(File('${file.path}.tmp').existsSync(), isFalse);
  });
  test('legacy intervals normalize to one hour, including expired Bing metadata', () async {
    expect(const OnlineWallpaperConfiguration(intervalHours: 24).intervalHours, 1);
    expect(OnlineWallpaperConfiguration.decode('{"enabled":false,"url":"","intervalHours":6}').intervalHours, 1);
    var lookups = 0;
    final service = OnlineWallpaperService(preferences, directory: () async => root,
      download: (_) async => image, bingLookup: () async {
        lookups++;
        return BingWallpaper(Uri.parse('https://example.com/day.jpg'), '', DateTime.now().subtract(const Duration(hours: 1)));
      });
    await initialized(service);
    await service.configure(const OnlineWallpaperConfiguration(enabled: true, source: 'bing'));
    await service.refresh();
    expect(lookups, 1);
    service.dispose();
  });
  for (final source in ['bing', 'url']) {
    test('forced $source refresh downloads immediately and retries offline without throttling', () async {
      var attempts = 0;
      var offline = false;
      final now = DateTime.utc(2026, 10, 19);
      final service = OnlineWallpaperService(preferences, directory: () async => root, clock: () => now,
        bingLookup: () async => BingWallpaper(Uri.parse('https://example.com/same.png'), 'Credit', now.add(const Duration(days: 1))),
        download: (_) async { attempts++; if (offline) throw const SocketException('offline'); return image; });
      addTearDown(service.dispose);
      await initialized(service);
      await service.configure(OnlineWallpaperConfiguration(enabled: true, source: source, url: 'https://example.com/same.png'));
      expect(attempts, 1);
      await service.refresh(force: true);
      expect(attempts, 2);
      expect(service.version, 2);
      offline = true;
      final metadata = preferences.getString(onlineWallpaperCacheKey);
      await service.refresh(force: true);
      expect(attempts, 3);
      expect(service.failed, isTrue);
      expect(service.wallpaper, isNotNull);
      expect(service.version, 2);
      expect(preferences.getString(onlineWallpaperCacheKey), metadata);
      offline = false;
      await service.refresh(force: true);
      expect(attempts, 4);
      expect(service.failed, isFalse);
      expect(service.version, 3);
    });
  }
  test('automatic HTTPS refresh becomes due after one hour and respects foreground', () async {
    var now = DateTime.utc(2026, 10, 19);
    var attempts = 0;
    final service = OnlineWallpaperService(preferences, directory: () async => root, clock: () => now,
      download: (_) async { attempts++; return image; });
    addTearDown(service.dispose);
    await initialized(service);
    await service.configure(const OnlineWallpaperConfiguration(enabled: true, url: 'https://example.com/same.png'));
    now = now.add(const Duration(minutes: 59));
    await service.refresh();
    expect(attempts, 1);
    now = now.add(const Duration(minutes: 1));
    await service.refresh();
    expect(attempts, 2);
    service.didChangeAppLifecycleState(AppLifecycleState.paused);
    now = now.add(const Duration(hours: 1));
    await service.refresh();
    expect(attempts, 2);
    service.didChangeAppLifecycleState(AppLifecycleState.resumed);
    while (service.loading) { await Future<void>.delayed(Duration.zero); }
    expect(attempts, 3);
  });
  test('freezing stops an in-flight rotation and survives restart until a full new interval elapses', () async {
    var now = DateTime.utc(2026, 11, 30);
    var downloads = 0;
    final pending = Completer<Uint8List>();
    OnlineWallpaperService create() => OnlineWallpaperService(
      preferences,
      directory: () async => root,
      clock: () => now,
      download: (_) async => ++downloads == 2 ? pending.future : image,
    );
    var service = create();
    addTearDown(() => service.dispose());
    await initialized(service);
    await service.configure(const OnlineWallpaperConfiguration(
      enabled: true, url: 'https://example.com/image.png',
    ));
    final metadata = jsonDecode(preferences.getString(onlineWallpaperCacheKey)!) as Map;
    now = now.add(const Duration(hours: 1));
    final rotation = service.refresh();
    expect(downloads, 2);
    await service.setFrozen(true);
    pending.complete(Uint8List.fromList([0]));
    await rotation;
    expect(service.version, 1);
    expect(service.failed, isFalse);
    expect(jsonDecode(preferences.getString(onlineWallpaperCacheKey)!),
        {...metadata, 'frozen': true});

    service.dispose();
    now = now.add(const Duration(days: 2));
    service = create();
    await initialized(service);
    expect(service.frozen, isTrue);
    expect(service.wallpaper, isNotNull);
    service.didChangeAppLifecycleState(AppLifecycleState.paused);
    service.didChangeAppLifecycleState(AppLifecycleState.resumed);
    await service.refresh();
    expect(downloads, 2);

    await service.setFrozen(false);
    expect(service.frozen, isFalse);
    expect(downloads, 2);
    service.dispose();
    now = now.add(const Duration(minutes: 59));
    service = create();
    await initialized(service);
    expect(service.frozen, isFalse);
    expect(downloads, 2);
    now = now.add(const Duration(minutes: 1));
    await service.refresh();
    expect(downloads, 3);
  });
  test('disabled service makes no requests and validates HTTPS sources on import', () async {
    var calls = 0;
    final service = OnlineWallpaperService(preferences, directory: () async => root, download: (_) async { calls++; return image; });
    await initialized(service);
    expect(calls, 0);
    expect(compatibleSettings({onlineWallpaperKey: '{"enabled":true,"url":"http://example.com/a.jpg","intervalHours":24}', onlineWallpaperCacheKey: '{}'}, {}), isEmpty);
    expect(const OnlineWallpaperConfiguration(url: 'https://user:pass@example.com/a.jpg').validUrl, isFalse);
    service.dispose();
  });
  test('valid image persists, survives offline restart, and disabling releases the displayed image', () async {
    final service = OnlineWallpaperService(preferences, directory: () async => root, download: (_) async => image);
    await initialized(service);
    const config = OnlineWallpaperConfiguration(enabled: true, url: 'https://example.com/day.jpg');
    await service.configure(config);
    expect(service.wallpaper, isNotNull);
    expect(await File('${root.path}/online-wallpaper').readAsBytes(), image);
    service.dispose();
    await preferences.setString(onlineWallpaperCacheKey, jsonEncode({'url': config.url, 'updatedAt': DateTime.now().subtract(const Duration(days: 2)).toIso8601String()}));
    final offline = OnlineWallpaperService(preferences, directory: () async => root, download: (_) async => throw const SocketException('offline'));
    await initialized(offline);
    expect(offline.failed, isTrue);
    expect(offline.wallpaper, isNotNull);
    await offline.configure(OnlineWallpaperConfiguration(url: config.url));
    expect(offline.wallpaper, isNull);
    expect(await File('${root.path}/online-wallpaper').exists(), isTrue);
    offline.dispose();
  });
  test('damaged download retains cached file and repeated refresh does not retry immediately', () async {
    var calls = 0;
    var bytes = image;
    final service = OnlineWallpaperService(preferences, directory: () async => root, download: (_) async { calls++; return bytes; });
    await initialized(service);
    await service.configure(const OnlineWallpaperConfiguration(enabled: true, url: 'https://example.com/first.jpg'));
    bytes = Uint8List.fromList([0, 1, 2]);
    await service.configure(const OnlineWallpaperConfiguration(enabled: true, url: 'https://example.com/broken.jpg'));
    expect(service.failed, isTrue);
    expect(service.wallpaper, isNotNull);
    expect(await File('${root.path}/online-wallpaper').readAsBytes(), image);
    await service.refresh();
    expect(calls, 2);
    service.dispose();
  });
  test('late download after disabling never replaces wallpaper and background refresh makes no requests', () async {
    final pending = Completer<Uint8List>();
    final service = OnlineWallpaperService(preferences, directory: () async => root, download: (_) => pending.future);
    await initialized(service);
    final download = service.configure(const OnlineWallpaperConfiguration(enabled: true, url: 'https://example.com/day.jpg'));
    await Future<void>.delayed(Duration.zero);
    await service.configure(const OnlineWallpaperConfiguration());
    pending.complete(image);
    await download;
    expect(service.wallpaper, isNull);
    expect(await File('${root.path}/online-wallpaper').exists(), isFalse);
    service.didChangeAppLifecycleState(AppLifecycleState.paused);
    await service.configure(const OnlineWallpaperConfiguration(enabled: true, url: 'https://example.com/day.jpg'));
    expect(service.wallpaper, isNull);
    service.dispose();
  });
  test('expired Bing metadata refreshes copyright without downloading the same image again', () async {
    var downloads = 0;
    final uri = Uri.parse('https://www.bing.com/th?id=Example_1920x1080.jpg');
    Future<BingWallpaper> lookup() async => BingWallpaper(uri, '© Example', DateTime.now().add(const Duration(days: 1)));
    final service = OnlineWallpaperService(preferences, directory: () async => root, bingLookup: lookup,
      download: (_) async { downloads++; return image; });
    await initialized(service);
    await service.configure(const OnlineWallpaperConfiguration(enabled: true, source: 'bing'));
    expect(downloads, 1);
    expect(service.copyright, '© Example');
    service.dispose();
    final cache = jsonDecode(preferences.getString(onlineWallpaperCacheKey)!) as Map;
    cache['expiresAt'] = DateTime.now().subtract(const Duration(minutes: 1)).toIso8601String();
    cache['updatedAt'] = DateTime.now().subtract(const Duration(hours: 24)).toIso8601String();
    await preferences.setString(onlineWallpaperCacheKey, jsonEncode(cache));
    var metadataRequests = 0;
    final restored = OnlineWallpaperService(preferences, directory: () async => root,
      bingLookup: () async { metadataRequests++; return lookup(); }, download: (_) async { downloads++; return image; });
    await initialized(restored);
    expect(metadataRequests, 1);
    expect(downloads, 1);
    expect(restored.wallpaper, isNotNull);
    restored.dispose();
  });
}
