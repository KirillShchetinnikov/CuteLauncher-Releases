import 'dart:io';
import 'package:flauncher/poster_disk_cache.dart';
import 'package:transparent_image/transparent_image.dart';
import 'package:flauncher/providers/memory_resources.dart';
import 'package:flauncher/providers/settings_service.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test('secondary engine keeps its small image budget after profile changes', () async {
    SharedPreferences.setMockInitialValues({});
    final settings = SettingsService(await SharedPreferences.getInstance());
    final resources = MemoryResources(settings: settings, secondaryEngine: true);
    for (final economy in [false, true, false]) {
      await settings.setMemorySaverEnabled(economy);
      expect(PaintingBinding.instance.imageCache.maximumSizeBytes, 8 * 1024 * 1024);
      expect(PaintingBinding.instance.imageCache.maximumSize, 20);
    }
    resources.dispose();
    settings.dispose();
  });
  test('manual limits survive restart and economy, and only local limits reset', () async {
    SharedPreferences.setMockInitialValues({'poster_cache_feeds_ram': 128, 'poster_cache_watch_next_disk': 128, 'other': 'keep'});
    final prefs = await SharedPreferences.getInstance();
    final settings = SettingsService(prefs);
    final resources = MemoryResources(settings: settings);
    addTearDown(settings.dispose);
    addTearDown(resources.dispose);
    var clears = 0;
    resources.register(Object(), clear: () => clears++, stats: () => const MemoryCacheStats(0, 0));
    await settings.setMemoryLimit(MemoryLimit.decodedApps, 32);
    expect(PaintingBinding.instance.imageCache.maximumSizeBytes, 62 * 1024 * 1024);
    expect(clears, 0);
    await settings.setClearCachesOnBackground(true);
    resources.didChangeAppLifecycleState(AppLifecycleState.hidden);
    resources.didChangeAppLifecycleState(AppLifecycleState.paused);
    expect(clears, 1);
    await settings.setMemorySaverEnabled(true);
    await settings.setMemoryLimit(MemoryLimit.feedRam, 4);
    await settings.resetMemoryLimits();
    final restarted = SettingsService(prefs);
    addTearDown(restarted.dispose);
    for (final limit in MemoryLimit.values) {
      expect(restarted.memoryLimit(limit), limit == MemoryLimit.watchDisk ? 128 : limit.economy);
    }
    await restarted.setMemorySaverEnabled(false);
    expect(restarted.memoryLimit(MemoryLimit.feedRam), 128);
    expect(restarted.memoryLimit(MemoryLimit.watchDisk), 128);
    expect(restarted.memoryLimit(MemoryLimit.decodedApps), 32);
    expect(restarted.clearCachesOnBackground, isTrue);
    await restarted.resetMemoryLimits();
    for (final limit in MemoryLimit.values) {
      expect(restarted.memoryLimit(limit), limit.normal);
    }
    expect(restarted.clearCachesOnBackground, isFalse);
    expect(prefs.getString('other'), 'keep');
  });

  test('feature snapshots aggregate providers without double counting and retain old snapshots', () {
    final resources = MemoryResources();
    final owner = Object();
    var icons = 100;
    resources.register(owner, clear: () => icons = 0,
        stats: () => MemoryCacheStats(icons + 200, 3),
        breakdown: () => {
          MemoryCacheKind.appIcons: MemoryCacheStats(icons, 1),
          MemoryCacheKind.appBanners: const MemoryCacheStats(200, 2),
        });
    resources.register(Object(), clear: () {}, stats: () => const MemoryCacheStats(50, 1));
    final snapshot = resources.cacheBreakdown;
    expect(snapshot[MemoryCacheKind.appIcons]!.bytes, 100);
    expect(snapshot[MemoryCacheKind.other]!.bytes, 50);
    expect(snapshot.values.fold<int>(0, (sum, stats) => sum + stats.bytes), resources.encodedImages.bytes);
    resources.clearRecoverableCaches();
    expect(resources.cacheBreakdown[MemoryCacheKind.appIcons]!.bytes, 0);
    expect(snapshot[MemoryCacheKind.appIcons]!.bytes, 100);
    resources.unregister(owner);
    expect(resources.cacheBreakdown[MemoryCacheKind.appBanners]!.bytes, 0);
    resources.dispose();
  });
  test(
      'saving profile applies immediately and survives compatible settings import',
      () async {
    SharedPreferences.setMockInitialValues({});
    final settings = SettingsService(await SharedPreferences.getInstance());
    final resources = MemoryResources(settings: settings);
    var economy = false;
    resources.register(Object(),
        clear: () {},
        stats: () => const MemoryCacheStats(0, 0),
        configure: (value) => economy = value);
    await settings.setMemorySaverEnabled(true);
    expect(economy, isTrue);
    expect(
        PaintingBinding.instance.imageCache.maximumSizeBytes, 16 * 1024 * 1024);
    await settings.importSettingsMap({'show_time_in_status_bar': true});
    expect(settings.memorySaverEnabled, isTrue);
    await settings.importSettingsMap({'memory_saver_enabled': 'wrong'});
    expect(settings.memorySaverEnabled, isTrue);
    await settings.setMemorySaverEnabled(false);
    expect(economy, isFalse);
    expect(
        PaintingBinding.instance.imageCache.maximumSizeBytes, 50 * 1024 * 1024);
    resources.dispose();
    settings.dispose();
  });

  test(
      'pressure clears caches but normal app switching retains them',
      () {
    var count = 0;
    var bytes = 100;
    final owner = Object();
    final resources = MemoryResources();
    resources.register(owner,
        clear: () {
          count++;
          bytes = 0;
        },
        stats: () => MemoryCacheStats(bytes, 1));
    expect(resources.encodedImages.bytes, 100);
    resources.didHaveMemoryPressure();
    expect(resources.encodedImages.bytes, 0);
    resources.didChangeAppLifecycleState(AppLifecycleState.hidden);
    resources.didChangeAppLifecycleState(AppLifecycleState.paused);
    expect(count, 1);
    resources.didChangeAppLifecycleState(AppLifecycleState.resumed);
    resources.didChangeAppLifecycleState(AppLifecycleState.paused);
    expect(count, 1);
    resources.unregister(owner);
    resources.clearRecoverableCaches();
    expect(count, 1);
    resources.dispose();
  });

  test('economy clears once per background transition', () async {
    SharedPreferences.setMockInitialValues({'memory_saver_enabled': true});
    final settings = SettingsService(await SharedPreferences.getInstance());
    final resources = MemoryResources(settings: settings);
    var count = 0;
    resources.register(Object(), clear: () => count++,
        stats: () => const MemoryCacheStats(0, 0));
    resources.didChangeAppLifecycleState(AppLifecycleState.hidden);
    resources.didChangeAppLifecycleState(AppLifecycleState.paused);
    expect(count, 1);
    resources.didChangeAppLifecycleState(AppLifecycleState.resumed);
    resources.didChangeAppLifecycleState(AppLifecycleState.paused);
    expect(count, 2);
    resources.dispose();
    settings.dispose();
  });

  test('isolated disk limits, per-source clear, total freed and diagnostics', () async {
    SharedPreferences.setMockInitialValues({});
    final settings = SettingsService(await SharedPreferences.getInstance());
    addTearDown(settings.dispose);
    final root = await Directory.systemTemp.createTemp('three-caches-');
    addTearDown(() => root.delete(recursive: true));
    final feed = PosterDiskCache(() async => Directory('${root.path}/feed'));
    final watch = PosterDiskCache(() async => Directory('${root.path}/watch'));
    var artwork = 110;
    final resources = MemoryResources(settings: settings, posterDisks: {
      MemoryCacheKind.appChannelPosters: feed,
      MemoryCacheKind.watchNextPosters: watch,
    }, artworkCache: (action) async {
      final before = artwork;
      if (action == 'clear' || settings.memoryLimit(MemoryLimit.artworkDisk) == 0) artwork = 0;
      return {'bytes': artwork, 'entries': artwork == 0 ? 0 : 1, 'freed': before - artwork};
    });
    addTearDown(resources.dispose);
    for (final disk in [feed, watch]) {
      await disk.write('poster', kTransparentImage, fetchedAt: DateTime.now());
    }
    final snapshot = await resources.diskCacheBreakdown();
    expect(snapshot.length, 3);
    final bytes = snapshot[MemoryLimit.feedDisk]!.bytes;
    expect(await resources.clearDiskCaches(MemoryLimit.feedDisk), bytes);
    expect((await watch.stats())?.entries, 1);
    expect(artwork, 110);
    expect(await resources.clearDiskCaches(), bytes + 110);
    await settings.setMemoryLimit(MemoryLimit.preload, 0);
    await settings.setMemoryLimit(MemoryLimit.watchDisk, 0);
    await settings.setMemorySaverEnabled(true);
    await settings.setMemoryLimit(MemoryLimit.artworkDisk, 0);
    await settings.setMemoryLimit(MemoryLimit.feedDisk, 8);
    expect(await resources.appliedDiskLimit(MemoryLimit.watchDisk), isTrue);
    expect(watch.enabled, isFalse);
    expect(feed.enabled, isTrue);
    expect(settings.memoryLimit(MemoryLimit.feedDisk), 8);
    await settings.setMemorySaverEnabled(false);
    final report = await resources.imageCacheDiagnostics();
    expect(report['preloadCards'], 0);
    expect((report['watchDisk'] as Map)['enabled'], isFalse);
    expect((report['artworkDisk'] as Map)['enabled'], isFalse);
    expect((report['feedDisk'] as Map)['writeUs'], isA<int>());
    await settings.resetMemoryLimits();
    expect(await resources.appliedDiskLimit(MemoryLimit.watchDisk), isTrue);
    expect(watch.enabled, isTrue);
    expect(settings.memoryLimit(MemoryLimit.artworkDisk), 32);
  });
}
