import 'dart:async';
import 'package:flutter/widgets.dart';
import '../diagnostics_store.dart';
import '../home_tile_diagnostics.dart';
import '../launcher_image_cache.dart';
import '../poster_disk_cache.dart';
import 'service_lifecycle.dart';
import 'settings_service.dart';

class MemoryCacheStats {
  final int bytes;
  final int entries;
  const MemoryCacheStats(this.bytes, this.entries);
}

enum MemoryCacheKind { appIcons, appBanners, appChannelPosters, watchNextPosters, other }

class _Resource {
  final VoidCallback clear;
  final MemoryCacheStats Function() stats;
  final VoidCallback? resume;
  final void Function(bool)? configure;
  final Map<MemoryCacheKind, MemoryCacheStats> Function()? breakdown;
  final Map<String, int> Function()? activity;
  final Map<MemoryCacheKind, PosterDiskCache> disk;
  _Resource(this.clear, this.stats, this.resume, this.configure, this.breakdown, this.activity, this.disk);
}

/// Tracks reconstructible image caches. Disk eviction is separate from RAM cleanup.
class MemoryResources extends ChangeNotifier
    with ServiceLifecycle, WidgetsBindingObserver {
  final SettingsService? _settings;
  final bool secondaryEngine;
  final Map<MemoryCacheKind, PosterDiskCache> posterDisks;
  final Future<Map<String, int>?> Function(String)? artworkCache;
  int? _artworkLimit;
  Future<Map<String, int>?>? _applyingArtwork;
  bool _economy = false;
  (int, int, int, int)? _budgets;
  final _resources = <Object, _Resource>{};
  bool _foreground = true;
  bool get isForeground => _foreground;
  bool get economyEnabled => _economy;
  MemoryResources({this._settings, this.secondaryEngine = false, this.artworkCache, this.posterDisks = const {}}) {
    WidgetsBinding.instance.addObserver(this);
    _settings?.addListener(_updateProfile);
    _updateProfile();
  }
  void _updateProfile() {
    final enabled = _settings?.memorySaverEnabled ?? false;
    for (final entry in posterDisks.entries) {
      final limit = entry.key == MemoryCacheKind.appChannelPosters ? MemoryLimit.feedDisk : MemoryLimit.watchDisk;
      entry.value.maximumBytes = (_settings?.memoryLimit(limit) ?? limit.normal) * 1024 * 1024;
    }
    int limit(MemoryLimit value) => _settings?.memoryLimit(value) ?? value.normal;
    final artwork = limit(MemoryLimit.artworkDisk);
    if (artworkCache != null && artwork != _artworkLimit) {
      if (_artworkLimit != null || artwork != MemoryLimit.artworkDisk.normal) {
        _applyingArtwork = _artwork(artwork == 0 ? 'clear' : 'sync');
      }
      _artworkLimit = artwork;
    }
    final budgets = (limit(MemoryLimit.icons), limit(MemoryLimit.banners),
        limit(MemoryLimit.decodedApps), limit(MemoryLimit.decodedPosters));
    final modeChanged = _budgets == null || _economy != enabled;
    if (!modeChanged && budgets == _budgets) return;
    _budgets = budgets;
    _economy = enabled;
    configureLauncherImageCache(economy: enabled, secondaryEngine: secondaryEngine,
        applicationMiB: budgets.$3, posterMiB: budgets.$4);
    for (final resource in _resources.values.toList()) {
      resource.configure?.call(enabled);
    }
    if (modeChanged) _clearRecoverableCaches(HomeTileCacheClear.memoryProfile);
  }

  void register(Object owner,
      {required VoidCallback clear,
      required MemoryCacheStats Function() stats,
      VoidCallback? resume,
      void Function(bool)? configure,
      Map<MemoryCacheKind, MemoryCacheStats> Function()? breakdown,
      Map<MemoryCacheKind, PosterDiskCache> disk = const {},
      Map<String, int> Function()? activity}) {
    _resources[owner] = _Resource(clear, stats, resume, configure, breakdown, activity, disk);
    configure?.call(_economy);
  }

  void unregister(Object owner) => _resources.remove(owner);
  Map<String, int> get cacheActivity {
    final result = <String, int>{};
    for (final resource in _resources.values) {
      for (final entry in (resource.activity?.call() ?? <String, int>{}).entries) {
        result.update(entry.key, (value) => value + entry.value, ifAbsent: () => entry.value);
      }
    }
    return result;
  }
  Map<MemoryCacheKind, MemoryCacheStats> get cacheBreakdown {
    final result = {for (final kind in MemoryCacheKind.values) kind: const MemoryCacheStats(0, 0)};
    for (final resource in _resources.values.toList()) {
      final parts = resource.breakdown?.call() ?? {MemoryCacheKind.other: resource.stats()};
      for (final entry in parts.entries) {
        final previous = result[entry.key]!;
        result[entry.key] = MemoryCacheStats(previous.bytes + entry.value.bytes,
            previous.entries + entry.value.entries);
      }
    }
    return Map.unmodifiable(result);
  }
  Map<MemoryCacheKind, PosterDiskCache> get _disks => {
      ...posterDisks,
      for (final resource in _resources.values) ...resource.disk,
    };

  Map<MemoryLimit, PosterDiskCache> get _posterLimits => {
    for (final entry in _disks.entries)
      (entry.key == MemoryCacheKind.appChannelPosters ? MemoryLimit.feedDisk : MemoryLimit.watchDisk): entry.value,
  };

  Future<Map<String, int>?> _artwork(String action) async {
    try {
      final stats = await artworkCache?.call(action).timeout(const Duration(seconds: 5));
      if (stats == null || stats['entries'] == null || stats['bytes'] == null) return null;
      return {
        for (final key in const ['entries', 'bytes', 'freed', 'reads', 'diskHits',
          'writes', 'readUs', 'writeUs', 'queueWaitUs', 'writeErrors'])
          if (stats[key] case final int value) key: value,
      };
    } on Exception {
      return null;
    }
  }

  Future<bool> appliedDiskLimit(MemoryLimit limit) async {
    if (limit == MemoryLimit.artworkDisk) {
      return _applyingArtwork == null || await _applyingArtwork != null;
    }
    return await _posterLimits[limit]?.limitApplied ?? true;
  }

  Future<int?> clearDiskCaches([MemoryLimit? only]) async {
    final tasks = <Future<int?>>[
      for (final entry in _posterLimits.entries)
        if (only == null || only == entry.key) entry.value.clear(),
      if (artworkCache != null && (only == null || only == MemoryLimit.artworkDisk))
        _artwork('clear').then((stats) => stats?['freed']),
    ];
    final results = await Future.wait(tasks);
    if (results.contains(null)) return null;
    return results.fold<int>(0, (sum, bytes) => sum + bytes!);
  }

  Future<Map<String, int>?> _artworkStats() async =>
      _artworkLimit == 0 ? await _applyingArtwork : await _artwork('stats');

  Future<Map<MemoryLimit, MemoryCacheStats?>> diskCacheBreakdown() async {
    final result = <MemoryLimit, MemoryCacheStats?>{};
    for (final entry in _posterLimits.entries) {
      final stats = await entry.value.stats();
      result[entry.key] = stats == null ? null : MemoryCacheStats(stats.bytes, stats.entries);
    }
    if (artworkCache != null) {
      final stats = await _artworkStats();
      result[MemoryLimit.artworkDisk] = stats == null ? null : MemoryCacheStats(stats['bytes']!, stats['entries']!);
    }
    return result;
  }

  Future<Map<String, Object>> imageCacheDiagnostics() async => {
    'scope': 'cumulativeSinceCacheCreation',
    'limitsMiB': {
      for (final limit in MemoryLimit.values)
        if (limit != MemoryLimit.preload) limit.name: _settings?.memoryLimit(limit) ?? limit.normal,
    },
    'preloadCards': _settings?.memoryLimit(MemoryLimit.preload) ?? MemoryLimit.preload.normal,
    'clearRamInBackground': _settings?.clearCachesOnBackground ?? false,
    'ram': cacheActivity,
    for (final entry in _posterLimits.entries)
      entry.key.name: {'enabled': entry.value.enabled, ...entry.value.diagnostics},
    if (artworkCache != null)
      'artworkDisk': {'enabled': _artworkLimit != 0, ...?await _artworkStats()},
  };

  MemoryCacheStats get encodedImages => MemoryCacheStats(
        _resources.values
            .fold(0, (sum, resource) => sum + resource.stats().bytes),
        _resources.values
            .fold(0, (sum, resource) => sum + resource.stats().entries),
      );

  void clearRecoverableCaches() => _clearRecoverableCaches(HomeTileCacheClear.manual);

  void _clearRecoverableCaches(HomeTileCacheClear reason) {
    if (isDisposed) return;
    if (DiagnosticsStore.instance.isRecording && !secondaryEngine) {
      DiagnosticsStore.instance.homeTiles.clearCaches(reason);
    }
    for (final resource in _resources.values.toList()) {
      resource.clear();
    }
    PaintingBinding.instance.imageCache.clear();
    // Live image streams belong to mounted widgets; clearing their bookkeeping cannot free them.
    notifyListeners();
  }

  @override
  void didHaveMemoryPressure() => _clearRecoverableCaches(HomeTileCacheClear.memoryPressure);
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.hidden) {
      final wasForeground = _foreground;
      _foreground = false;
      // A background transition may deliver both hidden and paused.
      if (wasForeground) {
        _traceLifecycle();
        for (final disk in _disks.values) {
          disk.flushAccessTimes();
        }
        final clearAll = _settings?.clearCachesOnBackground ?? _economy;
        final cache = PaintingBinding.instance.imageCache;
        final releaseDecoded = !secondaryEngine && cache is LauncherImageCache &&
            (clearAll ? cache.currentSize > 0 : cache.trimForBackground());
        if (clearAll) {
          _clearRecoverableCaches(_economy ? HomeTileCacheClear.backgroundEconomy : HomeTileCacheClear.background);
        } else {
          notifyListeners();
        }
        // Flutter releases evicted image handles in a post-frame callback.
        // The hidden Home may not get another vsync until the user returns.
        if (releaseDecoded) WidgetsBinding.instance.scheduleWarmUpFrame();
      }
    } else if (state == AppLifecycleState.resumed) {
      final wasForeground = _foreground;
      _foreground = true;
      if (!wasForeground) {
        _traceLifecycle();
        for (final resource in _resources.values.toList()) {
          resource.resume?.call();
        }
        notifyListeners();
      }
    }
  }

  void _traceLifecycle() {
    if (DiagnosticsStore.instance.isRecording && !secondaryEngine) {
      DiagnosticsStore.instance.homeTiles.lifecycle(foreground: _foreground, economy: _economy);
    }
  }

  @override
  void dispose() {
    _settings?.removeListener(_updateProfile);
    WidgetsBinding.instance.removeObserver(this);
    _resources.clear();
    super.dispose();
  }
}
