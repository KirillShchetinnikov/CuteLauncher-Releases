import '../diagnostics_store.dart';
import '../app_image_type.dart';
import '../home_tile_diagnostics.dart';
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

import 'service_lifecycle.dart';
import 'dart:convert';
import '../category_appearance.dart';
import 'app_catalog_cache.dart';
import 'foreground_work.dart';
import '../diagnostics/startup_trace.dart';
import 'memory_resources.dart';
import '../image_byte_cache.dart';
import '../image_limits.dart';
import 'dart:async';
import 'dart:io';
import 'package:collection/collection.dart' as collection;
import 'package:shared_preferences/shared_preferences.dart';
import 'settings_service.dart';

import 'package:drift/drift.dart';
import 'package:flauncher/database.dart';
import 'package:flauncher/flauncher_channel.dart';
import 'package:flutter/foundation.dart' hide Category;
import 'package:flutter/widgets.dart';
import 'package:pool/pool.dart';

import '../models/app.dart';
import '../models/category.dart';

typedef _StoredSections = (List<Category>, List<LauncherSpacer>, List<AppCategory>);

class AppsService extends ChangeNotifier with ServiceLifecycle, WidgetsBindingObserver {
  final FLauncherChannel _fLauncherChannel;
  final AppCatalogCache? catalogCache;
  final ForegroundWork? work;
  final bool fastInitialCatalog;
  Future<void>? _refreshOperation;
  bool _refreshAgain = false;
  bool _replacingApp = false;
  static const _placementsKey = 'adb_app_replacement_positions';
  int _appDataRevision = 0;
  final _imageVersions = <String, int>{};
  Map<String, String> _artworkRevisions = {};
  final _catalogEvents = Object();
  int contentRevision = 0;
  (int, int) imageRevisionFor(String package) => (_imageGeneration, _imageVersions[package] ?? 0);

  void _imageChanged(String package, HomeTileRevision reason) {
    if (package == _iconPack) clearImageCaches();
    _iconCache.remove(package);
    _bannerCache.remove(package);
    final revision = _imageVersions.update(package, (version) => version + 1, ifAbsent: () => 1);
    if (DiagnosticsStore.instance.isRecording) {
      DiagnosticsStore.instance.homeTiles.revision(package, reason, revision);
    }
  }

  String? _iconPack;
  void _notifyImages() {
    final pack = _settingsService?.appIconPack;
    if (pack != _iconPack) {
      _iconPack = pack;
      clearImageCaches();
    }
    super.notifyListeners();
  }

  Future<Map<String, String>> getIconPacks() => _fLauncherChannel.getIconPacks();

  @override
  void notifyListeners() {
    _sortedApplications = null;
    contentRevision++;
    super.notifyListeners();
  }
  final FLauncherDatabase _database;
  final SettingsService? _settingsService;
  final String? _ownPackageName;
  final MemoryResources? _memoryResources;
  int _imageGeneration = 0;

  bool _initialized = false;
  late final Future<void> initialLoad;
  bool _refreshAfterInit = false;
  StreamSubscription<dynamic>? _appsSubscription;

  final List<LauncherSection> _launcherSections = List.empty(growable: true);
  List<LauncherSection>? _startupSections;
  Map<String, App>? _startupApps;
  Map<String, App> _applications = {};
  List<App>? _sortedApplications;
  final _iconCache = ImageByteCache(maximumBytes: 2 * 1024 * 1024);
  final _bannerCache = ImageByteCache(maximumBytes: 6 * 1024 * 1024);
  final _imageLoads = <String, Future<Uint8List>>{};
  final _imagePool = Pool(2);
  int get imageCacheBytes => _iconCache.byteCount + _bannerCache.byteCount;
  int get imageCacheEntries => _iconCache.length + _bannerCache.length;

  void clearImageCaches() {
    ++_imageGeneration;
    _iconCache.clear();
    _bannerCache.clear();
    _imageLoads.clear();
  }

  void configureImageCache({required int iconBytes, required int bannerBytes}) {
    _iconCache.maximumBytes = iconBytes;
    _bannerCache.maximumBytes = bannerBytes;
  }

  Future<Uint8List> _loadImage(String key, ImageByteCache cache, Future<Uint8List> Function() loader) {
    if (isDisposed || _memoryResources?.isForeground == false) {
      if (DiagnosticsStore.instance.isRecording && !isDisposed) {
        _traceImageRead(key, HomeTileRead.background);
      }
      return Future.value(Uint8List(0));
    }
    final generation = _imageGeneration;
    final package = key.substring(key.indexOf(':') + 1);
    // Cache hits must not queue behind slow disk or platform-channel reads.
    final cached = cache[package];
    if (cached != null) {
      if (DiagnosticsStore.instance.isRecording) {
        _traceImageRead(key, cached.isEmpty ? HomeTileRead.cacheEmpty : HomeTileRead.cacheHit);
      }
      return Future.value(cached);
    }
    final scopedKey = '${imageRevisionFor(package)}:$key';
    return _imageLoads.putIfAbsent(scopedKey, () async {
      try {
        return await _imagePool.withResource(() {
          final obsolete = generation != _imageGeneration;
          if (isDisposed || obsolete || _memoryResources?.isForeground == false) {
            if (DiagnosticsStore.instance.isRecording && !isDisposed) {
              _traceImageRead(key, obsolete ? HomeTileRead.obsolete : HomeTileRead.background);
            }
            return Future.value(Uint8List(0));
          }
          if (!DiagnosticsStore.instance.isRecording) return loader();
          final traceGeneration = DiagnosticsStore.instance.homeTiles.generation;
          return loader().then((bytes) {
            if (!isDisposed && DiagnosticsStore.instance.isRecording &&
                traceGeneration == DiagnosticsStore.instance.homeTiles.generation) {
              _traceImageRead(key, bytes.isEmpty ? HomeTileRead.readEmpty : HomeTileRead.read);
            }
            return bytes;
          });
        });
      } finally { _imageLoads.remove(scopedKey); }
    });
  }

  void _traceImageRead(String key, HomeTileRead result) {
    final separator = key.indexOf(':');
    final type = key.startsWith('banner:') ? AppImageType.Banner : AppImageType.Icon;
    DiagnosticsStore.instance.homeTiles.read(key.substring(separator + 1), type, result);
  }

  Map<int, Category> _categoriesById = {};
  // Cached SharedPreferences instance to avoid repeated disk I/O
  SharedPreferences? _prefs;
  Future<SharedPreferences> get _prefsAsync async {
    _prefs ??= await SharedPreferences.getInstance();
    return _prefs!;
  }

  bool get initialized => _initialized;

  String? _pendingReorderFocusPackage;
  int? _pendingReorderFocusCategoryId;
  int? _pendingReorderFocusIndex;
  String? get pendingReorderFocusPackage => _pendingReorderFocusPackage;
  int? get pendingReorderFocusCategoryId => _pendingReorderFocusCategoryId;
  int? get pendingReorderFocusIndex => _pendingReorderFocusIndex;
  void clearPendingReorderFocusPackage() {
    _pendingReorderFocusPackage = null;
    _pendingReorderFocusCategoryId = null;
    _pendingReorderFocusIndex = null;
  }

  void setPendingReorderFocus(String packageName, int categoryId, int index) {
    _pendingReorderFocusPackage = packageName;
    _pendingReorderFocusCategoryId = categoryId;
    _pendingReorderFocusIndex = index;
  }

  List<App> get applications => _sortedApplications ??= List.unmodifiable(
      (_startupApps ?? _applications).values.sortedBy((application) => application.name));

  List<LauncherSection> get launcherSections =>
      _startupSections ?? List.unmodifiable(_launcherSections.map((section) => section is Category ? _displayCategory(section) : section));
  List<LauncherSection> get visibleLauncherSections => launcherSections.where((section) => section is! Category || section.visible).toList(growable: false);
  List<Category> get categories => _startupSections?.whereType<Category>().toList(growable: false) ?? _categoriesById.values
      .map(_displayCategory)
      .toList(growable: false);

  bool _showTile(App app) =>
      (_settingsService?.hideLauncherTile != true || app.packageName != _ownPackageName) &&
      (_settingsService?.hideAndroidSettingsTile == false ||
          (app.packageName != 'com.android.tv.settings' &&
              app.packageName != 'com.android.settings' &&
              app.action != 'android.settings.SETTINGS'));

  /// Tile preferences hide apps independently of their stored manual flag.
  bool isTileHidden(App app) => !_showTile(app);

  Category _displayCategory(Category category, [Map<String, App>? catalog]) {
    final applications = catalog ?? _applications;
    if (category.isAutomatic) {
      final apps = applications.values.where((app) => !app.hidden && app.isLaunchable && _showTile(app) &&
          switch (category.systemKey) {
            'all_apps' => true,
            'tv_apps' => !app.sideloaded,
            'other_apps' => app.sideloaded,
            _ => false,
          }).toList();
      final existing = category.applications.map((app) => app.packageName).toSet();
      if (existing.length != apps.length || apps.any((app) => !existing.contains(app.packageName))) {
        category.applications..clear()..addAll(apps);
        sortCategory(category);
      } else {
        for (var index = 0; index < category.applications.length; index++) {
          category.applications[index] = applications[category.applications[index].packageName]!;
        }
        if (category.sort != CategorySort.manual) sortCategory(category);
      }
      return category.unmodifiable();
    }
    if (category.applications.every(_showTile)) return category.unmodifiable();
    return category.withApps(List.unmodifiable(category.applications.where(_showTile)));
  }

  final VoidCallback? onAppLaunched;

  AppsService(this._fLauncherChannel, this._database, {this._settingsService, this._ownPackageName, this._memoryResources, this.catalogCache, this.work, this.fastInitialCatalog = false, this.onAppLaunched}) {
    _memoryResources?.register(this, clear: clearImageCaches,
      activity: () {
        final icons = _iconCache.activity, banners = _bannerCache.activity;
        return {
          for (final key in icons.keys) ...{
            key: icons[key]! + banners[key]!,
            'icons_$key': icons[key]!,
            'banners_$key': banners[key]!,
          },
          'pending_loads': _imageLoads.length,
        };
      },
      stats: () => MemoryCacheStats(imageCacheBytes, imageCacheEntries), resume: _notifyImages,
      breakdown: () => {
        MemoryCacheKind.appIcons: MemoryCacheStats(_iconCache.byteCount, _iconCache.length),
        MemoryCacheKind.appBanners: MemoryCacheStats(_bannerCache.byteCount, _bannerCache.length),
      },
      configure: (economy) => configureImageCache(
        iconBytes: (_settingsService?.memoryLimit(MemoryLimit.icons) ?? (economy ? 1 : 2)) * 1024 * 1024,
        bannerBytes: (_settingsService?.memoryLimit(MemoryLimit.banners) ?? (economy ? 2 : 6)) * 1024 * 1024));
    _iconPack = _settingsService?.appIconPack;
    _settingsService?.addListener(_notifyImages);
    WidgetsBinding.instance.addObserver(this);
    initialLoad = _init().catchError((Object error) {
      debugPrint('Unable to initialize apps: $error');
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    work?.cancel(this);
    work?.cancel(_catalogEvents);
    _memoryResources?.unregister(this);
    _appsSubscription?.cancel();
    unawaited(_imagePool.close());
    _iconCache.clear();
    _bannerCache.clear();
    _sortedApplications = null;
    _settingsService?.removeListener(_notifyImages);
    super.dispose();
  }

  @override
  void didChangeLocales(List<Locale>? locales) {
    if (isDisposed) return;
    if (!_initialized) {
      _refreshAfterInit = true;
      return;
    }
    unawaited((work?.schedule(_catalogEvents, refreshState, priority: 3) ?? refreshState())
        .catchError((Object error, StackTrace stack) {
          DiagnosticsStore.instance.recordException('appsService', error, stack);
        }));
  }

  Future<void> _init() async {
    StartupTrace.mark('appsStart');
    List<App>? persisted;
    List<Map<dynamic, dynamic>>? cached;
    _StoredSections? stored;
    final cache = catalogCache;
    if (cache != null) {
      final cachedCatalog = cache.read();
      (persisted, stored) = await (_database.getApplications(),
        (_database.getCategories(), _database.getLauncherSpacers(), _database.getAppsCategories()).wait).wait;
      if (!isDisposed && stored.$1.isNotEmpty &&
          !stored.$1.any((category) => category.visible && category.isAutomatic)) {
        _showStartupLayout(stored, persisted, null);
      }
      cached = await cachedCatalog;
      if (persisted.isEmpty) cached = null;
    }
    if (isDisposed) return;
    var initialCatalog = cached;
    if (initialCatalog == null && fastInitialCatalog) {
      try { initialCatalog = await _fLauncherChannel.getLauncherApplications(); }
      catch (diagnosticError, diagnosticStack) {
        DiagnosticsStore.instance.recordException(
          'appsService', diagnosticError, diagnosticStack,
        ); /* A failed fast query falls back to the complete catalog. */ }
    }
    if (!isDisposed && _startupSections == null && stored != null &&
        stored.$1.isNotEmpty && initialCatalog != null) {
      _showStartupLayout(stored, persisted!, initialCatalog);
    }
    await _refreshState(shouldNotifyListeners: false, catalog: initialCatalog,
        persistCatalog: cached == null && initialCatalog != null,
        initialApps: persisted, stored: stored);
    if (isDisposed) return;
    if (_database.wasCreated && _categoriesById.isEmpty) {
      await _initDefaultCategories();
    } else {
      await _ensureTvAppsSectionOrder();
    }

    if (isDisposed) return;
    _appsSubscription = _fLauncherChannel.addAppsChangedListener((event) async {
      if (isDisposed) return;
      String? changedPackageName;
      if (event.containsKey('packageName')) {
        changedPackageName = event['packageName'];
      } else if (event.containsKey('activityInfo')) {
        changedPackageName = event['activityInfo']['packageName'];
      }

      if (changedPackageName != null) {
        _imageChanged(changedPackageName, HomeTileRevision.catalogEvent);
      }

      switch (event["action"]) {
        case "CATALOG_CHANGED":
          final packages = event['packages'];
          if (packages is List) {
            for (final package in packages.whereType<String>()) {
              _imageChanged(package, HomeTileRevision.catalogEvent);
            }
          }
          await (work?.schedule(_catalogEvents, refreshState,
              delay: const Duration(milliseconds: 100), priority: 3) ?? refreshState());
          return;
        case "PACKAGE_ADDED":
        case "PACKAGE_CHANGED":
          Map<dynamic, dynamic> applicationInfo = event['activityInfo'];
          final changedPackage = applicationInfo['packageName'] as String;
          await _database.persistApps([_buildAppCompanion(applicationInfo)]);
          final savedApps = await _database.getApplications(packages: [changedPackage]);

          if (isDisposed) return;
          App newApp = App.fromSystem(applicationInfo);
          final savedApp = savedApps.firstOrNull;
          newApp.launchCount = savedApp?.launchCount ?? 0;
          newApp.lastLaunchedAt = savedApp?.lastLaunchedAt;
          App? existingApp = _applications[newApp.packageName];

          if (existingApp != null) {
            newApp.customName = existingApp.customName;
            newApp.hidden = existingApp.hidden;
            newApp.categoryOrders = Map.from(existingApp.categoryOrders);
            for (int categoryId in newApp.categoryOrders.keys) {
              final category = _categoriesById[categoryId];
              if (category != null) {
                int index = category.applications.indexOf(existingApp);
                if (index != -1) {
                  category.applications[index] = newApp;
                } else {
                  category.applications.add(newApp);
                }
              }
            }
            _applications[newApp.packageName] = newApp;
          } else {
            newApp.customName = savedApp?.customName;
            _applications[newApp.packageName] = newApp;
            final targetCategory =
                newApp.isLaunchable ? _findTargetCategoryForNewApp(newApp.sideloaded) : null;
            if (targetCategory != null) {
              await addToCategory(newApp, targetCategory,
                  shouldNotifyListeners: false);
            }
          }
          break;
        case "PACKAGES_AVAILABLE":
          List<dynamic> applicationsInfo = event["activitiesInfo"];
          await _database
              .persistApps((applicationsInfo).map(_buildAppCompanion));
          final savedApps = await _database.getApplications(
            packages: applicationsInfo.map((info) => info['packageName'] as String),
          );
          final savedByPackage = {for (final app in savedApps) app.packageName: app};

          if (isDisposed) return;
          for (Map<dynamic, dynamic> applicationInfo in applicationsInfo) {
            App newApp = App.fromSystem(applicationInfo);
            final savedApp = savedByPackage[newApp.packageName];
            newApp.launchCount = savedApp?.launchCount ?? 0;
            newApp.lastLaunchedAt = savedApp?.lastLaunchedAt;
            App? existingApp = _applications[newApp.packageName];

            if (existingApp != null) {
              newApp.customName = existingApp.customName;
              newApp.hidden = existingApp.hidden;
              newApp.categoryOrders = Map.from(existingApp.categoryOrders);
              for (int categoryId in newApp.categoryOrders.keys) {
                final category = _categoriesById[categoryId];
                if (category != null) {
                  int index = category.applications.indexOf(existingApp);
                  if (index != -1) {
                    category.applications[index] = newApp;
                  } else {
                    category.applications.add(newApp);
                  }
                }
              }
              _applications[newApp.packageName] = newApp;
            } else {
              newApp.customName = savedApp?.customName;
              _applications[newApp.packageName] = newApp;
            }
            _iconCache.remove(newApp.packageName);
            _bannerCache.remove(newApp.packageName);
          }
          break;
        case "PACKAGE_REMOVED":
          String packageName = event['packageName'];
          await _database.deleteApps([packageName]);

          if (isDisposed) return;
          // Clear icon cache for removed app
          _iconCache.remove(packageName);
          _bannerCache.remove(packageName);

          App? application = _applications.remove(packageName);

          if (application != null) {
            for (int categoryId in application.categoryOrders.keys) {
              final category = _categoriesById[categoryId];
              if (category != null) {
                category.applications.remove(application);
              }
            }
          }
          if (_settingsService?.selectedAppChannels.any(
                (key) => key.startsWith('$packageName:'),
              ) == true) {
            try {
              await refreshState();
              return;
            } catch (error, stack) {
              DiagnosticsStore.instance.recordException('appsService', error, stack);
            }
          }
          break;
      }

      notifyListeners();
    });

    _startupSections = null;
    _startupApps = null;
    _initialized = true;
    StartupTrace.mark('appsReady', {'count': _applications.length});
    notifyListeners();

    if (initialCatalog != null) {
      StartupTrace.mark(cached == null ? 'launcherCatalogReady' : 'catalogCacheReady');
    }
    if (initialCatalog != null || _refreshAfterInit) {
      (work?.schedule(this, refreshState, priority: 2) ?? refreshState())
          .catchError((Object error) { debugPrint('Catalog reconciliation failed: $error'); });
    }

  }

  void _showStartupLayout(_StoredSections stored, List<App> apps,
      List<Map<dynamic, dynamic>>? catalog) {
    final (categories, spacers, links) = stored;
    final metadata = {for (final row in catalog ?? const <Map>[]) row['packageName']: row};
    final savedApps = <String, App>{};
    for (final app in apps) {
      final row = metadata[app.packageName];
      if (catalog != null && row == null) continue;
      if (row != null) _applySystemMetadata(app, row);
      savedApps[app.packageName] = app;
    }
    final members = <int, List<App>>{};
    for (final link in links) {
      final app = savedApps[link.appPackageName];
      if (app == null) continue;
      app.categoryOrders[link.categoryId] = link.order;
      (members[link.categoryId] ??= []).add(app);
    }
    _startupApps = savedApps;
    final sections = <LauncherSection>[...spacers];
    for (final category in categories) {
      final preview = category.withApps(members[category.id] ?? []);
      sortCategory(preview);
      sections.add(_displayCategory(preview, savedApps));
    }
    _startupSections = sections..sort((a, b) => a.order.compareTo(b.order));
    final first = sections.whereType<Category>().where((section) => section.visible &&
        (section.isAppChannels || section.applications.isNotEmpty)).firstOrNull;
    if (first != null && !first.isAppChannels && _settingsService?.cardFocusMode != CardFocusMode.settings) {
      unawaited(_warmEntryArtwork(first.applications.first.packageName));
    }
    notifyListeners();
  }

  Future<void> _warmEntryArtwork(String package) async {
    try {
      final revision = imageRevisionFor(package);
      if ((await getAppBanner(package)).isEmpty && !isDisposed && revision == imageRevisionFor(package)) {
        await getAppIcon(package);
      }
    } catch (error) {
      // The card retries through the ordinary cache when it is mounted.
      debugPrint('Startup artwork read failed: $error');
    }
  }

  AppsCompanion _buildAppCompanion(dynamic data) {
    String? version = data["version"];
    version ??= "";

    return AppsCompanion(
        packageName: Value(data["packageName"]),
        name: Value(data["name"]),
        version: Value(version),
        hidden: const Value.absent());
  }

  /// Restore section defaults atomically without changing app data or statistics.
  Future<void> resetSections() async {
    final prefs = await _prefsAsync;
    final previousLayouts = prefs.getString(categoryAppearanceKey);
    try {
    await _database.transaction(() async {
      final layouts = <String, dynamic>{
        if (prefs.containsKey(legacyWatchNextCardSizeKey))
          '${ContinueWatchingSection.sectionId}': <String, dynamic>{},
      };
      await _database.delete(_database.appsCategories).go();
      await _database.delete(_database.launcherSpacers).go();
      await _database.delete(_database.categories).go();
      final defaults = [
        ('All Apps', 'all_apps', CategoryType.grid),
        ('TV Apps', 'tv_apps', CategoryType.grid),
        ('Non-TV Apps', 'other_apps', Category.Type),
        ('Favorites', 'favorites', Category.Type),
        ('App Feeds', 'app_channels', CategoryType.row),
      ];
      for (var i = 0; i < defaults.length; i++) {
        final (name, key, type) = defaults[i];
        final id = await _database.insertCategory(
          CategoriesCompanion.insert(
            name: name,
            systemKey: Value(key),
            order: i,
            type: Value(type),
            visible: Value(key == 'all_apps' || key == 'app_channels'),
            sort: Value(key == 'all_apps' ? CategorySort.alphabetical : Category.Sort),
          ),
        );
        if (key == 'all_apps') layouts['$id'] = {'layout': 'grid', 'columns': 6, 'maxRows': 3};
        if (key == 'tv_apps' || key == 'other_apps') {
          final apps =
              _applications.values
                  .where((app) => app.isLaunchable && app.sideloaded == (key == 'other_apps'))
                  .toList()
                ..sort((a, b) => a.packageName.compareTo(b.packageName));
          await _database.insertAppsCategories([
            for (var j = 0; j < apps.length; j++)
              AppsCategoriesCompanion.insert(
                categoryId: id,
                appPackageName: apps[j].packageName,
                order: j,
              ),
          ]);
        }
      }
      if (!await prefs.setString(categoryAppearanceKey, jsonEncode(layouts))) {
        throw StateError('Could not reset section layout');
      }
    });
    } catch (diagnosticError, diagnosticStack) {
      DiagnosticsStore.instance.recordException(
        'appsService', diagnosticError, diagnosticStack,
      );
      if (previousLayouts == null) { await prefs.remove(categoryAppearanceKey); }
      else { await prefs.setString(categoryAppearanceKey, previousLayouts); }
      rethrow;
    }
    await refreshState();
  }

  Future<void> _initDefaultCategories() => _database.transaction(() async {
    await addCategory('All Apps', systemKey: 'all_apps',
        type: CategoryType.grid, sort: CategorySort.alphabetical,
        shouldNotifyListeners: false);
    await addCategory('TV Apps', systemKey: 'tv_apps', type: CategoryType.grid,
        shouldNotifyListeners: false);
    await addCategory('Non-TV Apps', systemKey: 'other_apps',
        shouldNotifyListeners: false);
    await addCategory('Favorites', systemKey: 'favorites',
        shouldNotifyListeners: false);
    await addCategory('App Feeds', systemKey: 'app_channels', type: CategoryType.row,
        shouldNotifyListeners: false);
  });

  /// Ensures that "TV Apps" section is placed above "Non-TV Apps" section by default.
  /// This fixes existing installs where "Non-TV Apps" was previously created at order 0.
  Future<void> _ensureTvAppsSectionOrder() async {
    final prefs = await _prefsAsync;
    const migrationKey = "tv_apps_section_order_default_v1";
    if (prefs.getBool(migrationKey) == true) {
      return;
    }

    int tvAppsIndex = -1;
    int nonTvAppsIndex = -1;

    for (int i = 0; i < _launcherSections.length; i++) {
      final section = _launcherSections[i];
      if (section is Category) {
        final name = section.name.toLowerCase();
        if (name == "tv apps" || name == "tv applications") {
          tvAppsIndex = i;
        } else if (name == "non-tv apps" || name == "non-tv applications") {
          nonTvAppsIndex = i;
        }
      }
    }

    if (tvAppsIndex != -1 &&
        nonTvAppsIndex != -1 &&
        tvAppsIndex > nonTvAppsIndex) {
      final tvAppsSection = _launcherSections.removeAt(tvAppsIndex);
      _launcherSections.insert(nonTvAppsIndex, tvAppsSection);
      await persistSectionsOrder();
      notifyListeners();
    }

    await prefs.setBool(migrationKey, true);
  }

  Future<void> refreshState() {
    if (_refreshOperation != null) {
      _refreshAgain = true;
      return _refreshOperation!;
    }
    return _refreshOperation = _refreshCatalog().whenComplete(() => _refreshOperation = null);
  }

  Future<void> _refreshCatalog() async {
    do {
      _refreshAgain = false;
      await _refreshState();
    } while (_refreshAgain && !isDisposed);
  }

  Future<void> _refreshState({bool shouldNotifyListeners = true, List<Map<dynamic, dynamic>>? catalog,
      bool persistCatalog = false, List<App>? initialApps, _StoredSections? stored}) async {
    if (isDisposed) return;
    var appDataRevision = _appDataRevision;
    Future<List<App>> appsFromDatabaseFuture = initialApps == null
        ? _database.getApplications() : Future.value(initialApps);
    Future<List<AppCategory>> appsCategoriesFuture =
        stored == null ? _database.getAppsCategories() : Future.value(stored.$3);
    Future<List<Category>> categoriesFuture = stored == null ? _database.getCategories() : Future.value(stored.$1);
    Future<List<LauncherSpacer>> spacersFuture = stored == null ? _database.getLauncherSpacers() : Future.value(stored.$2);
    List<Map<dynamic, dynamic>> appsFromSystem =
        catalog ?? await _fLauncherChannel.getApplications();
    if (isDisposed) return;
    Iterable<MapEntry<String, (Map, AppsCompanion)>> appEntries =
        appsFromSystem.map((appFromSystem) => MapEntry(
            appFromSystem['packageName'],
            (appFromSystem, _buildAppCompanion(appFromSystem))));
    Map<String, (Map, AppsCompanion)> appsFromSystemByPackageName =
        Map.fromEntries(appEntries);

    final persisted = await appsFromDatabaseFuture;
    var wrote = false;
    if (catalog == null || persistCatalog) {
      final byPackage = {for (final app in persisted) app.packageName: app};
      final changes = appsFromSystemByPackageName.entries.where((entry) {
        final old = byPackage[entry.key];
        return old == null || old.name != entry.value.$1['name'] || old.version != (entry.value.$1['version'] ?? '');
      }).map((entry) => entry.value.$2).toList();
      if (changes.isNotEmpty) {
        await _database.transaction(() => _database.persistApps(changes));
        wrote = true;
      }
    }

    if (catalog == null) {
      if (_iconPack != null && _artworkRevisions.containsKey(_iconPack) &&
          !appsFromSystemByPackageName.containsKey(_iconPack)) {
        clearImageCaches();
      }
      for (final entry in appsFromSystemByPackageName.entries) {
        final package = entry.key;
        final previous = _artworkRevisions[package];
        final metadata = entry.value.$1;
        final next = metadata['artworkRevision'];
        final old = _applications[package];
        final changed = previous != null && next is String
            ? previous != next
            : old != null && (old.version != metadata['version'] || old.name != metadata['name']);
        if (changed) {
          _imageChanged(package, HomeTileRevision.catalogMetadata);
        }
      }
      unawaited(catalogCache?.save(appsFromSystem) ?? Future.value());
    }

    appsFromDatabaseFuture = wrote ? _database.getApplications() : Future.value(persisted);

    await Future.wait([
      appsFromDatabaseFuture,
      appsCategoriesFuture,
      categoriesFuture,
      spacersFuture
    ]);

    List<App> appsFromDatabase = await appsFromDatabaseFuture;
    List<AppCategory> appsCategories = await appsCategoriesFuture;
    List<Category> categories = await categoriesFuture;
    if (catalog == null && !_replacingApp &&
        await _restoreReplacementPositions(appsFromSystemByPackageName)) {
      appsCategories = await _database.getAppsCategories();
    }
    List<LauncherSpacer> spacers = await spacersFuture;

    // The database snapshot can predate an app or membership edit.
    while (appDataRevision != _appDataRevision && !isDisposed) {
      appDataRevision = _appDataRevision;
      appsFromDatabase = await _database.getApplications();
      appsCategories = await _database.getAppsCategories();
    }

    if (isDisposed) return;
    _artworkRevisions = {
      for (final entry in appsFromSystemByPackageName.entries)
        if (entry.value.$1['artworkRevision'] case final String revision)
          entry.key: revision,
    };
    _categoriesById = Map.fromEntries(
        categories.map((category) => MapEntry(category.id, category)));
    _applications = Map.fromEntries(appsFromDatabase
        .where((application) =>
            appsFromSystemByPackageName.containsKey(application.packageName))
        .map((application) => MapEntry(application.packageName, application)));
    _sortedApplications = null;

    _launcherSections.clear();
    _launcherSections.addAll(categories);
    _launcherSections.addAll(spacers);
    _launcherSections.sort((ls0, ls1) => ls0.order.compareTo(ls1.order));

    Map<String, List<AppCategory>> appsCategoriesByPackage = {};
    if (appsCategories.isNotEmpty) {
      for (AppCategory appCategory in appsCategories) {
        (appsCategoriesByPackage[appCategory.appPackageName] ??= [])
            .add(appCategory);
      }
    }

    final List<App> orphanedApps = [];

    for (App application in _applications.values) {
      Map? applicationFromSystem =
          appsFromSystemByPackageName[application.packageName]?.$1;

      if (applicationFromSystem != null) {
        _applySystemMetadata(application, applicationFromSystem);
      }

      if (_categoriesById.isNotEmpty) {
        List<AppCategory>? currentApplicationCategories =
            appsCategoriesByPackage[application.packageName];

        if (currentApplicationCategories != null) {
          for (AppCategory appCategory in currentApplicationCategories) {
            final category = _categoriesById[appCategory.categoryId];
            if (category != null) {
              application.categoryOrders[category.id] = appCategory.order;
              category.applications.add(application);
            }
          }
        } else {
          orphanedApps.add(application);
        }
      }
    }

    if (orphanedApps.isNotEmpty) {
      await _repairOrphanedAppCategories(orphanedApps);
    }

    for (Category category in _categoriesById.values) {
      sortCategory(category);
    }

    // A cached or launcher-only startup list omits installed publishers.
    final settings = _settingsService;
    if (catalog == null && settings != null && !isDisposed) {
      final selected = settings.selectedAppChannels;
      final remaining = selected
          .where((key) =>
              appsFromSystemByPackageName.containsKey(key.split(':').first))
          .toList();
      if (remaining.length != selected.length) {
        try {
          await settings.setSelectedAppChannels(remaining);
        } catch (error, stack) {
          DiagnosticsStore.instance.recordException('appsService', error, stack);
        }
      }
    }

    if (shouldNotifyListeners) {
      notifyListeners();
    }
  }

  static void _applySystemMetadata(App application, Map metadata) {
    if (metadata.containsKey('action')) application.action = metadata['action'];
    application.isSystem = metadata['system'] == true;
    application.isLaunchable = metadata['launchable'] != false;
    if (metadata.containsKey('sideloaded')) application.sideloaded = metadata['sideloaded'];
  }

  void sortCategory(Category category) {
    if (category.sort == CategorySort.alphabetical) {
      category.applications.sort(
        (a, b) => a.displayName.toLowerCase().compareTo(b.displayName.toLowerCase()),
      );
    } else if (category.sort == CategorySort.mostUsed) {
      category.applications.sort((a, b) {
        final frequency = b.launchCount.compareTo(a.launchCount);
        return frequency != 0 ? frequency : a.packageName.compareTo(b.packageName);
      });
    } else if (category.sort == CategorySort.lastUsed) {
      category.applications.sort((a, b) {
        final aTime =
            a.lastLaunchedAt ?? DateTime.fromMillisecondsSinceEpoch(0);
        final bTime =
            b.lastLaunchedAt ?? DateTime.fromMillisecondsSinceEpoch(0);
        return bTime.compareTo(aTime); // Descending (newest first)
      });
    } else {
      category.applications.sort((a, b) {
        final aOrder = a.categoryOrders[category.id] ?? double.infinity;
        final bOrder = b.categoryOrders[category.id] ?? double.infinity;
        if (aOrder == bOrder) {
          return a.packageName.compareTo(b.packageName);
        }
        return aOrder.compareTo(bOrder);
      });
    }
  }

  /// Assigns persisted category membership and manual order for installed apps
  /// that are missing AppsCategories rows.
  Future<void> _repairOrphanedAppCategories(Iterable<App> orphanedApps) async {
    if (orphanedApps.isEmpty || _categoriesById.isEmpty) {
      return;
    }

    final Map<int, List<App>> appsByCategoryId = {};
    for (final app in orphanedApps) {
      if (!app.isLaunchable) continue;
      final targetCategory = _findTargetCategoryForNewApp(app.sideloaded);
      if (targetCategory == null) {
        continue;
      }
      (appsByCategoryId[targetCategory.id] ??= []).add(app);
    }

    final List<AppsCategoriesCompanion> batch = [];
    for (final entry in appsByCategoryId.entries) {
      final category = _categoriesById[entry.key];
      if (category == null) {
        continue;
      }

      final sortedApps = List<App>.from(entry.value)
        ..sort((a, b) => a.packageName.compareTo(b.packageName));
      int nextOrder = await _database.nextAppCategoryOrder(category.id) ?? 0;

      for (final app in sortedApps) {
        batch.add(AppsCategoriesCompanion.insert(
          categoryId: category.id,
          appPackageName: app.packageName,
          order: nextOrder,
        ));
        app.categoryOrders[category.id] = nextOrder;
        if (!app.hidden) {
          category.applications.add(app);
        }
        nextOrder++;
      }
    }

    if (batch.isNotEmpty) {
      await _database.insertAppsCategories(batch);
    }
  }

  /// Automatic placement never falls back to Favorites or a custom section.
  Category? _findTargetCategoryForNewApp(bool isSideloaded) =>
      _categoriesById.values.firstWhereOrNull((category) =>
          category.systemKey == (isSideloaded ? 'other_apps' : 'tv_apps'));

  Future<Uint8List> getAppBanner(String packageName) =>
      _loadImage('banner:$packageName', _bannerCache, () => _readAppBanner(packageName));

  Future<Uint8List> _readAppBanner(String packageName) async {
    final revision = imageRevisionFor(packageName);
    if (isDisposed) return Uint8List(0);
    if (_bannerCache.containsKey(packageName)) {
      return _bannerCache[packageName]!;
    }

    try {
      final prefs = await _prefsAsync;
      if (isDisposed) return Uint8List(0);
      final customBannerPath = prefs.getString('custom_banner_$packageName');
      if (customBannerPath != null) {
        final file = File(customBannerPath);
        if (await file.exists()) {
          final bytes = await readBoundedImage(file.openRead());
          await validateImageBytes(bytes);
          if (!isDisposed && revision == imageRevisionFor(packageName)) _bannerCache[packageName] = bytes;
          return _bannerCache[packageName] ?? bytes;
        }
      }
    } on ImageInputException {
      if (!isDisposed && revision == imageRevisionFor(packageName)) _bannerCache[packageName] = Uint8List(0);
      return Uint8List(0); // Keep the original file and preference; show the app icon instead.
    } on FileSystemException {
      // File was deleted between check and read - clear stale reference
      final prefs = await _prefsAsync;
      await prefs.remove('custom_banner_$packageName');
    } catch (diagnosticError, diagnosticStack) {
      DiagnosticsStore.instance.recordException(
        'appsService', diagnosticError, diagnosticStack,
      );
      // Ignore other errors reading custom banner
    }

    if (isDisposed) return Uint8List(0);
    final pack = _iconPack;
    if (pack != null && pack.isNotEmpty) {
      final packed = await _fLauncherChannel.getPackedIcon(pack, packageName);
      if (packed.isNotEmpty) {
        if (!isDisposed && revision == imageRevisionFor(packageName)) {
          _iconCache[packageName] = packed;
          _bannerCache[packageName] = Uint8List(0);
        }
        return Uint8List(0);
      }
    }
    final bytes = await _fLauncherChannel.getApplicationBanner(packageName);
    if (!isDisposed && revision == imageRevisionFor(packageName)) {
      _bannerCache[packageName] = bytes;
    }
    return _bannerCache[packageName] ?? bytes;
  }

  Future<void> setCustomAppBanner(String packageName, String imagePath) async {
    final bytes = await readBoundedImage(File(imagePath).openRead());
    await validateImageBytes(bytes);
    if (isDisposed) return;
    final prefs = await _prefsAsync;
    await prefs.setString('custom_banner_$packageName', imagePath);
    _bannerCache.remove(packageName);
    _imageChanged(packageName, HomeTileRevision.customBannerSet);
    notifyListeners();
  }

  Future<void> removeCustomAppBanner(String packageName) async {
    final prefs = await _prefsAsync;
    final customBannerPath = prefs.getString('custom_banner_$packageName');
    if (customBannerPath != null) {
      try {
        await File(customBannerPath).delete();
      } catch (diagnosticError, diagnosticStack) {
        DiagnosticsStore.instance.recordException(
          'appsService', diagnosticError, diagnosticStack,
        );
        // Ignore file deletion errors
      }
    }
    await prefs.remove('custom_banner_$packageName');
    _bannerCache.remove(packageName);
    _imageChanged(packageName, HomeTileRevision.customBannerRemoved);
    notifyListeners();
  }

  Future<bool> hasCustomBanner(String packageName) async {
    final prefs = await _prefsAsync;
    return prefs.containsKey('custom_banner_$packageName');
  }

  App? getApp(String packageName) => _applications[packageName];

  Future<void> setCustomAppName(String packageName, String? name) async {
    final customName = name?.trim();
    if (customName != null && customName.isEmpty) {
      throw ArgumentError('Custom app names must not be empty');
    }
    final app = _applications[packageName];
    if (app == null) throw StateError('Application is unavailable');
    if (app.customName == customName) return;

    final updated = await _database.updateApp(
      packageName,
      AppsCompanion(customName: Value(customName)),
    );
    if (updated == 0) throw StateError('Application is unavailable');
    if (isDisposed) return;
    _appDataRevision++;

    final current = _applications[packageName];
    if (current != null) {
      current.customName = customName;
      for (final category in _categoriesById.values) {
        if (category.sort == CategorySort.alphabetical &&
            category.applications.contains(current)) {
          sortCategory(category);
        }
      }
    }
    notifyListeners();
  }

  Future<Uint8List> getAppIcon(String packageName) =>
      _loadImage('icon:$packageName', _iconCache, () => _readAppIcon(packageName));

  Future<Uint8List> _readAppIcon(String packageName) async {
    final revision = imageRevisionFor(packageName);
    if (isDisposed) return Uint8List(0);
    if (_iconCache.containsKey(packageName)) {
      return _iconCache[packageName]!;
    }
    final pack = _iconPack;
    final packed = pack == null || pack.isEmpty ? null :
        await _fLauncherChannel.getPackedIcon(pack, packageName);
    final bytes = packed != null && packed.isNotEmpty ? packed :
        await _fLauncherChannel.getApplicationIcon(packageName);
    if (!isDisposed && revision == imageRevisionFor(packageName)) {
      _iconCache[packageName] = bytes;
    }
    return _iconCache[packageName] ?? bytes;
  }

  Future<bool> launchApp(App app) async {
    final bool launched;
    try {
      launched = app.action == null
          ? await _fLauncherChannel.launchApp(app.packageName)
          : await _fLauncherChannel.launchActivityFromAction(app.action!);
    } catch (error, diagnosticStack) {
      DiagnosticsStore.instance.recordException(
        'appsService', error, diagnosticStack,
      );
      debugPrint('Failed to launch ${app.packageName}: $error');
      return false;
    }
    if (!launched || isDisposed) return false;
    try {
      if (!_initialized) await initialLoad;
      await recordAppLaunch(app.packageName, fallback: app);
    } finally {
      onAppLaunched?.call();
    }
    return true;
  }

  Future<void> _launchStatisticsWrite = Future.value();

  Future<void> recordAppLaunch(String packageName, {App? fallback}) {
    final write = _launchStatisticsWrite.then((_) async {
      if (isDisposed) return;
      if (!_applications.containsKey(packageName) && fallback == null) return;
      final time = DateTime.now();
      final count = await _database.incrementAppLaunchCount(packageName, time);
      if (isDisposed) return;
      _appDataRevision++;
      final app = _applications[packageName];
      if (app != null) {
        app.lastLaunchedAt = time;
        app.launchCount = count;
      }
      if (fallback != null) {
        fallback.lastLaunchedAt = time;
        fallback.launchCount = count;
      }
      for (final category in _categoriesById.values) {
        if (category.sort == CategorySort.lastUsed || category.sort == CategorySort.mostUsed) {
          sortCategory(category);
        }
      }
      notifyListeners();
    });
    _launchStatisticsWrite = write.catchError((Object error) {
      debugPrint('Failed to persist launch statistics: ${error.runtimeType}');
    });
    return _launchStatisticsWrite;
  }

  Future<void> openAppInfo(App app) =>
      _fLauncherChannel.openAppInfo(app.packageName);

  Future<void> uninstallApp(App app) =>
      _fLauncherChannel.uninstallApp(app.packageName);

  /// A removal broadcast can delete all of the old package's category links.
  /// Persist their positions before Android runs, including across process death.
  Future<String> replaceApp(App old, String target, Future<String> Function() install) async {
    if (_replacingApp || !_initialized || old.isSystem || old.packageName == _ownPackageName) return 'denied';
    _replacingApp = true;
    var status = 'operation_failed';
    try {
      final prefs = await _prefsAsync;
      final current = _applications[old.packageName];
      if (current == null) return 'denied';
      for (final section in categories) {
        if (section.isAutomatic && section.sort == CategorySort.manual &&
            !current.categoryOrders.containsKey(section.id) &&
            section.applications.any((app) => app.packageName == old.packageName)) {
          await saveApplicationOrderInCategory(section);
        }
      }
      final positions = {for (final link in await _database.getAppsCategories())
        if (link.appPackageName == old.packageName) link.categoryId.toString(): link.order};
      final entry = jsonEncode({'old': old.packageName, 'new': target, 'positions': positions});
      final pending = prefs.getStringList(_placementsKey) ?? [];
      if (!await prefs.setStringList(_placementsKey, [...pending, entry])) throw StateError('Unable to save positions');
      status = await install();
      if (status != 'success' && status != 'partial') {
        await prefs.setStringList(_placementsKey, (prefs.getStringList(_placementsKey) ?? [])..remove(entry));
      }
    } finally {
      _replacingApp = false;
      if (!isDisposed) {
        try {
          await refreshState();
          if (status == 'success' && !_applications.containsKey(target)) status = 'layoutPending';
        } catch (error, stack) {
          DiagnosticsStore.instance.recordException('appsService', error, stack);
          if (status == 'success') status = 'layoutPending';
        }
      }
    }
    return status;
  }

  Future<bool> _restoreReplacementPositions(Map<String, Object?> installed) async {
    final prefs = await _prefsAsync;
    if (_replacingApp) return false;
    final pending = prefs.getStringList(_placementsKey) ?? [];
    final consumed = <String>{};
    for (final entry in pending) {
      final data = jsonDecode(entry) as Map;
      final target = data['new'] as String;
      if (!installed.containsKey(target) || (target != data['old'] && installed.containsKey(data['old']))) continue;
      final positions = data['positions'] as Map;
      await _database.transaction(() async {
        final links = _database.appsCategories;
        await (_database.delete(links)..where((row) => row.appPackageName.equals(target))).go();
        await _database.replaceAppsCategories([
          for (final category in await _database.getCategories())
            if (positions[category.id.toString()] case final int order)
              AppsCategoriesCompanion.insert(categoryId: category.id, appPackageName: target, order: order),
        ]);
      });
      consumed.add(entry);
    }
    if (consumed.isEmpty) return false;
    // Keep entries added while SQLite was writing. Reapplying a position is idempotent.
    final remaining = (prefs.getStringList(_placementsKey) ?? [])..removeWhere(consumed.contains);
    await prefs.setStringList(_placementsKey, remaining);
    return true;
  }

  Future<void> openSettings() => _fLauncherChannel.openSettings();

  Future<bool> isDefaultLauncher() => _fLauncherChannel.isDefaultLauncher();

  Future<void> startAmbientMode() => _fLauncherChannel.startAmbientMode();

  Future<void> addToCategory(App app, Category category,
      {bool shouldNotifyListeners = true}) async {
    await addAllToCategory([app], category,
        shouldNotifyListeners: shouldNotifyListeners);
  }

  Future<void> addAllToCategory(Iterable<App> apps, Category category,
      {bool shouldNotifyListeners = true}) async {
    if (apps.isEmpty) return;

    final categoryFound = _categoriesById[category.id];
    if (categoryFound == null || categoryFound.isAutomatic || categoryFound.isAppChannels) return;

    int nextOrder = await _database.nextAppCategoryOrder(categoryFound.id) ?? 0;
    List<AppsCategoriesCompanion> batch = [];

    final existingPackages = categoryFound.applications.map((app) => app.packageName).toSet();
    for (final candidate in apps) {
      if (!existingPackages.add(candidate.packageName)) continue;
      final app = _applications[candidate.packageName] ?? candidate;
      batch.add(AppsCategoriesCompanion.insert(
        categoryId: categoryFound.id,
        appPackageName: app.packageName,
        order: nextOrder,
      ));
      app.categoryOrders[categoryFound.id] = nextOrder;
      categoryFound.applications.add(app);
      nextOrder++;
    }

    await _database.insertAppsCategories(batch);

    sortCategory(
        categoryFound); // also for new apps, which arrive without notify
    if (shouldNotifyListeners) {
      notifyListeners();
    }
  }

  Future<void> removeFromCategory(App application, Category category) async {
    // Computed catalogs cannot be edited through manual membership actions.
    if ((_categoriesById[category.id] ?? category).isAutomatic) return;
    await _database.deleteAppCategory(category.id, application.packageName);
    final categoryFound = _categoriesById[category.id];
    if (categoryFound != null) {
      application.categoryOrders.remove(categoryFound.id);
      _applications[application.packageName]?.categoryOrders.remove(categoryFound.id);
      categoryFound.applications.removeWhere((app) => app.packageName == application.packageName);

      notifyListeners();
    }
  }

  Future<bool> replaceAppInCategory(
    App source,
    App replacement,
    Category category,
  ) async {
    final actual = _categoriesById[category.id];
    final target = _applications[replacement.packageName];
    if (actual == null ||
        actual.isAutomatic ||
        actual.isAppChannels ||
        target == null ||
        target.packageName == source.packageName ||
        !target.isLaunchable ||
        target.hidden ||
        !_showTile(target)) {
      return false;
    }

    final order = await _database.transaction(() async {
      final links = _database.appsCategories;
      final oldLink = await (_database.select(links)..where((row) =>
        row.categoryId.equals(category.id) &
        row.appPackageName.equals(source.packageName),
      )).getSingleOrNull();
      if (oldLink == null) return null;
      await _database.replaceAppsCategories([
        AppsCategoriesCompanion.insert(
          categoryId: category.id,
          appPackageName: target.packageName,
          order: oldLink.order,
        ),
      ]);
      await _database.deleteAppCategory(category.id, source.packageName);
      return oldLink.order;
    });
    if (order == null) return false;

    _appDataRevision++;
    final current = _categoriesById[category.id];
    final currentTarget = _applications[target.packageName];
    source.categoryOrders.remove(category.id);
    _applications[source.packageName]?.categoryOrders.remove(category.id);
    if (current != null && !isDisposed) {
      current.applications.removeWhere((app) =>
        app.packageName == source.packageName || app.packageName == target.packageName,
      );
      if (currentTarget != null) {
        currentTarget.categoryOrders[category.id] = order;
        current.applications.add(currentTarget);
      }
      sortCategory(current);
      notifyListeners();
    }
    return true;
  }

  /// Refresh a computed category without changing manual memberships.
  Future<void> autoPopulateCategory(Category category) async {
    final actual = _categoriesById[category.id];
    if (actual == null || !actual.isAutomatic) return;
    _displayCategory(actual);
    notifyListeners();
  }

  // === FAVORITES METHODS ===

  /// Gets the Favorites category, creating it if it doesn't exist
  Future<Category> getOrCreateFavoritesCategory() async {
    // Look for existing Favorites category
    Category? favorites = _categoriesById.values
        .firstWhereOrNull((category) => category.systemKey == 'favorites');

    if (favorites != null) {
      return favorites;
    }

    // Create Favorites category if it doesn't exist
    int categoryId =
        await addCategory('Favorites', systemKey: 'favorites', shouldNotifyListeners: false);
    return _categoriesById[categoryId]!;
  }

  /// Checks if an app is in the Favorites category
  bool isAppInFavorites(App app) {
    Category? favorites = _categoriesById.values
        .firstWhereOrNull((category) => category.systemKey == 'favorites');

    if (favorites == null) {
      return false;
    }

    return favorites.applications.any((a) => a.packageName == app.packageName);
  }

  /// Adds an app to Favorites
  Future<void> addToFavorites(App app) async {
    Category favorites = await getOrCreateFavoritesCategory();

    // Check if already in favorites
    if (!favorites.applications.any((a) => a.packageName == app.packageName)) {
      await addToCategory(app, favorites);
    }
  }

  /// Removes an app from Favorites
  Future<void> removeFromFavorites(App app) async {
    Category? favorites = _categoriesById.values
        .firstWhereOrNull((category) => category.systemKey == 'favorites');

    if (favorites != null) {
      await removeFromCategory(app, favorites);
    }
  }

  /// Toggles an app in/out of Favorites
  Future<void> toggleFavorite(App app) async {
    if (isAppInFavorites(app)) {
      await removeFromFavorites(app);
    } else {
      await addToFavorites(app);
    }
  }

  Future<void> saveApplicationOrderInCategory(Category category) async {
    if (!_categoriesById.containsKey(category.id)) {
      return;
    }

    Category categoryFound = _categoriesById[category.id]!;
    List<App> applications = categoryFound.applications;
    List<AppsCategoriesCompanion> orderedAppCategories = [];

    for (int i = 0; i < applications.length; ++i) {
      applications[i].categoryOrders[categoryFound.id] = i;
      orderedAppCategories.add(AppsCategoriesCompanion(
        categoryId: Value(categoryFound.id),
        appPackageName: Value(applications[i].packageName),
        order: Value(i),
      ));
    }
    await _database.replaceAppsCategories(orderedAppCategories);
    notifyListeners();
  }

  Future<void> moveAppToAdjacentCategory(
      App app, Category currentCategory, AxisDirection direction) async {
    int currentSectionIndex = _launcherSections.indexOf(currentCategory);
    if (currentSectionIndex == -1) {
      return;
    }

    Category? targetCategory;

    // Find next valid category (skip spacers)
    if (direction == AxisDirection.down) {
      for (int i = currentSectionIndex + 1; i < _launcherSections.length; i++) {
        if (_launcherSections[i] is Category) {
          targetCategory = _launcherSections[i] as Category;
          break;
        }
      }
    } else if (direction == AxisDirection.up) {
      for (int i = currentSectionIndex - 1; i >= 0; i--) {
        if (_launcherSections[i] is Category) {
          targetCategory = _launcherSections[i] as Category;
          break;
        }
      }
    }

    if (targetCategory == null) {
      return;
    }

    // Remove from current
    await removeFromCategory(app, currentCategory);

    // Add to target
    // DB Insert Logic
    // 1. Get current items in target
    List<App> targetApps = targetCategory.applications;

    // 2. Adjust local list
    if (direction == AxisDirection.down) {
      targetApps.insert(0, app); // Insert at top
    } else {
      targetApps.add(app); // Insert at bottom
    }

    int newIndex = direction == AxisDirection.down ? 0 : targetApps.length - 1;
    setPendingReorderFocus(app.packageName, targetCategory.id, newIndex);

    // 3. Update orders for all items in target category
    List<AppsCategoriesCompanion> orderedAppCategories = [];
    for (int i = 0; i < targetApps.length; ++i) {
      App a = targetApps[i];
      a.categoryOrders[targetCategory.id] = i; // Update local map
      orderedAppCategories.add(AppsCategoriesCompanion(
        categoryId: Value(targetCategory.id),
        appPackageName: Value(a.packageName),
        order: Value(i),
      ));
    }

    // 4. Batch DB update
    await _database.replaceAppsCategories(orderedAppCategories);

    notifyListeners();
  }

  void reorderApplication(Category category, int oldIndex, int newIndex) {
    if (!_categoriesById.containsKey(category.id)) {
      return;
    }
    Category categoryFound = _categoriesById[category.id]!;
    List<App> applications = categoryFound.applications;
    App application = applications.removeAt(oldIndex);
    applications.insert(newIndex, application);

    notifyListeners();
  }

  void cancelReorderApplication(Category category) {
    if (!_categoriesById.containsKey(category.id)) {
      return;
    }
    Category categoryFound = _categoriesById[category.id]!;
    sortCategory(categoryFound);
    notifyListeners();
  }

  Future<int> addCategory(String categoryName,
      {String? systemKey,
      CategorySort sort = Category.Sort,
      CategoryType type = Category.Type,
      int columnsCount = Category.ColumnsCount,
      int rowHeight = Category.RowHeight,
      bool visible = true,
      bool initializeLayout = false,
      bool shouldNotifyListeners = true}) async {
    categoryName = Category.normalizeName(categoryName, systemKey);
    late final int order;
    int newCategoryId = -1;

    try {
      newCategoryId = await _database.transaction(() async {
        order = await _database.nextSectionOrder();
        if (!visible && !(await _database.getCategories()).any((c) => c.visible)) {
          visible = true;
        }
        final newCategoryId = await _database.insertCategory(CategoriesCompanion.insert(
          name: categoryName,
          order: order,
          systemKey: Value(systemKey),
          sort: Value(sort),
          type: Value(type),
          columnsCount: Value(columnsCount),
          rowHeight: Value(rowHeight),
          visible: Value(visible),
        ));
        if (initializeLayout) {
          final prefs = await _prefsAsync;
          final layouts = CategoryAppearance.decode(prefs.getString(categoryAppearanceKey));
          final grid = type == CategoryType.grid;
          layouts['$newCategoryId'] = {
            'layout': type.name, 'columns': grid ? columnsCount : 0, 'maxRows': grid ? 3 : 0,
          };
          if (!await prefs.setString(categoryAppearanceKey, jsonEncode(layouts))) {
            throw StateError('Could not save section layout');
          }
        }
        return newCategoryId;
      });

      Category newCategory = Category(
          systemKey: systemKey,
          visible: visible,
          id: newCategoryId,
          name: categoryName,
          sort: sort,
          type: type,
          columnsCount: columnsCount,
          rowHeight: rowHeight,
          order: order);

      _categoriesById[newCategoryId] = newCategory;
      _launcherSections.add(newCategory);

      if (shouldNotifyListeners) {
        notifyListeners();
      }
    } catch (ex, diagnosticStack) {
      DiagnosticsStore.instance.recordException(
        'appsService', ex, diagnosticStack,
      );
      // Preserve the existing fallback when category creation fails.
    }

    return newCategoryId;
  }

  Future<void> updateCategory(int categoryId, String name, CategorySort sort,
      CategoryType type, int columnsCount, int rowHeight,
      {bool shouldNotifyListeners = true}) async {
    Category? category = _categoriesById[categoryId];
    assert(category != null);
    name = Category.normalizeName(name, category?.systemKey);

    await _database.updateCategory(
        categoryId,
        CategoriesCompanion(
            name: Value(name),
            sort: Value(sort),
            type: Value(type),
            columnsCount: Value(columnsCount),
            rowHeight: Value(rowHeight)));

    CategorySort oldSort = category!.sort;

    category.name = name;
    category.sort = sort;
    category.type = type;
    category.columnsCount = columnsCount;
    category.rowHeight = rowHeight;

    if (oldSort != sort) {
      sortCategory(category);
    }

    if (shouldNotifyListeners) {
      notifyListeners();
    }
  }

  Future<LauncherSpacer> addSpacer(int height) async {
    final spacer = await _database.transaction(() async {
      final order = await _database.nextSectionOrder();
      final id = await _database.insertSpacer(
          LauncherSpacersCompanion.insert(height: height, order: order));
      return LauncherSpacer(id: id, height: height, order: order);
    });
    _launcherSections.add(spacer);
    notifyListeners();
    return spacer;
  }

  Future<void> updateSpacerHeight(LauncherSpacer spacer, int height) async {
    await _database.updateSpacer(
        spacer.id, LauncherSpacersCompanion(height: Value(height)));

    spacer.height = height;
    notifyListeners();
  }

  Future<void> renameCategory(Category category, String categoryName) async {
    categoryName = Category.normalizeName(categoryName, (_categoriesById[category.id] ?? category).systemKey);
    await _database.updateCategory(
        category.id, CategoriesCompanion(name: Value(categoryName)));

    final categoryFound = _categoriesById[category.id];
    if (categoryFound != null) {
      categoryFound.name = categoryName;
        notifyListeners();
    }
  }

  Future<void> deleteSection(int index) async {
    assert(index < _launcherSections.length);

    LauncherSection section = _launcherSections[index];
    if (section is Category) {
      if (section.isSystem || _categoriesById.length <= 1 || (section.visible && _categoriesById.values.where((c) => c.visible).length <= 1)) return;
      final affected = <String, App>{
        for (final app in section.applications) app.packageName: app,
        for (final app in _applications.values.where((app) => app.categoryOrders.containsKey(section.id))) app.packageName: app,
      }.values;

      await _database.transaction(() => _database.deleteCategory(section.id));
      for (final app in affected) {
        app.categoryOrders.remove(section.id);
      }
      _categoriesById.remove(section.id);
    } else {
      await _database.deleteSpacer(section.id);
    }

    _launcherSections.removeAt(index);

    notifyListeners();
  }

  Future<bool> setCategoryVisible(int id, bool visible) async {
    // Keep validation and update in the database transaction so simultaneous
    // requests cannot hide the last visible category.
    final changed = await _database.transaction(() async {
      final stored = await _database.getCategories();
      final category = stored.firstWhereOrNull((c) => c.id == id);
      if (category == null) return false;
      if (!visible && category.visible && stored.where((c) => c.visible).length <= 1) return false;
      await _database.updateCategory(id, CategoriesCompanion(visible: Value(visible)));
      return true;
    });
    if (changed) {
      _categoriesById[id]?.visible = visible;
      notifyListeners();
    }
    return changed;
  }

  void moveSectionInMemory(int oldIndex, int newIndex) {
    if (oldIndex < 0 ||
        oldIndex >= _launcherSections.length ||
        newIndex < 0 ||
        newIndex >= _launcherSections.length) {
      return;
    }

    final section = _launcherSections.removeAt(oldIndex);
    _launcherSections.insert(newIndex, section);
    notifyListeners();
  }

  Future<void> persistSectionsOrder() async {
    List<CategoriesCompanion> orderedCategories = [];
    List<LauncherSpacersCompanion> orderedSpacers = [];

    for (int i = 0; i < _launcherSections.length; ++i) {
      LauncherSection section = _launcherSections[i];
      // Update the order property on the object itself
      if (section is Category) {
        section.order = i;
      } else if (section is LauncherSpacer) {
        section.order = i;
      }

      if (section is Category) {
        orderedCategories
            .add(CategoriesCompanion(id: Value(section.id), order: Value(i)));
      } else {
        orderedSpacers.add(
            LauncherSpacersCompanion(id: Value(section.id), order: Value(i)));
      }
    }

    await _database.transaction(() async {
      await _database.updateCategories(orderedCategories);
      await _database.updateSpacers(orderedSpacers);
    });
  }

  Future<void> moveSection(int oldIndex, int newIndex) async {
    moveSectionInMemory(oldIndex, newIndex);
    await persistSectionsOrder();
  }

  Future<void> hideApplication(App application) async {
    await _database.updateApp(
        application.packageName, const AppsCompanion(hidden: Value(true)));

    final applicationFound = _applications[application.packageName];
    if (applicationFound != null) {
      applicationFound.hidden = true;

      notifyListeners();
    }
  }

  Future<void> showApplication(App application) async {
    if (application.packageName == _ownPackageName) {
      await _settingsService?.setHideLauncherTile(false);
    }
    if (application.packageName == 'com.android.tv.settings' ||
        application.packageName == 'com.android.settings' ||
        application.action == 'android.settings.SETTINGS') {
      await _settingsService?.setHideAndroidSettingsTile(false);
    }
    await _database.updateApp(
        application.packageName, const AppsCompanion(hidden: Value(false)));

    final applicationFound = _applications[application.packageName];
    if (applicationFound != null) {
      applicationFound.hidden = false;

      notifyListeners();
    }
  }

  Future<void> setCategoryType(Category category, CategoryType type,
      {bool shouldNotifyListeners = true}) async {
    await _database.updateCategory(
        category.id, CategoriesCompanion(type: Value(type)));

    final categoryFound = _categoriesById[category.id];
    if (categoryFound != null) {
      categoryFound.type = type;

      if (shouldNotifyListeners) {
        notifyListeners();
      }
    }
  }

  Future<void> setCategorySort(Category category, CategorySort sort) async {
    await _database.updateCategory(
        category.id, CategoriesCompanion(sort: Value(sort)));
    final categoryFound = _categoriesById[category.id];
    if (categoryFound != null) {
      categoryFound.sort = sort;
      sortCategory(categoryFound);

      notifyListeners();
    }
  }

  Future<void> setCategoryColumnsCount(
      Category category, int columnsCount) async {
    await _database.updateCategory(
        category.id, CategoriesCompanion(columnsCount: Value(columnsCount)));

    final categoryFound = _categoriesById[category.id];
    if (categoryFound != null) {
      categoryFound.columnsCount = columnsCount;

      notifyListeners();
    }
  }

  Future<void> setCategoryRowHeight(Category category, int rowHeight) async {
    await _database.updateCategory(
        category.id, CategoriesCompanion(rowHeight: Value(rowHeight)));

    final categoryFound = _categoriesById[category.id];
    if (categoryFound != null) {
      categoryFound.rowHeight = rowHeight;
      notifyListeners();
    }
  }
}

