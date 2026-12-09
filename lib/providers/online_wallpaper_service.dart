import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/widgets.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../document_files.dart';
import '../aerial_wallpaper.dart';
import '../local_background_media.dart';
import '../native_wallpaper_video.dart';
import '../image_limits.dart';
import '../online_wallpaper_failure.dart';
import '../diagnostics_store.dart';
import '../versioned_file_image.dart';
import '../bing_wallpaper.dart';
import '../apod_wallpaper.dart';
import '../reddit_wallpaper.dart';
import '../wallhaven_wallpaper.dart';
import 'service_lifecycle.dart';
import 'foreground_work.dart';

const newYearWallpaperSource = 'newYear';
const wallpaperSourceBeforeNewYearKey = 'wallpaper_source_before_new_year';
const regularWallpaperSources = {
  'gradient', 'picture', 'scheduled', 'online', 'slideshow', 'app', 'landscape', 'videoFolder', 'mediaFolder',
};
const newYearWallpaperIntervalKey = 'new_year_wallpaper_interval';
const newYearWallpaperCacheKey = 'new_year_wallpaper_cache';
const _sources = ['url', 'bing', 'reddit', 'wallhaven', 'apod', 'aerial'];
const onlineWallpaperKey = 'online_wallpaper';
const onlineWallpaperCacheKey = 'online_wallpaper_cache';
bool validOnlineWallpaperConfiguration(String value) {
  try {
    final map = jsonDecode(value) as Map;
    if (map['source'] != null && !_sources.contains(map['source'])) return false;
    if (map['aerialCollection'] != null && !validAerialCollection(map['aerialCollection'])) return false;
    if (map['wallhavenTheme'] != null && !wallhavenWallpaperThemes.containsKey(map['wallhavenTheme'])) return false;
    if (map['redditTheme'] != null && !redditWallpaperThemes.containsKey(map['redditTheme'])) return false;
    if (map['redditResolution'] != null && !redditWallpaperResolutions.contains(map['redditResolution'])) return false;
    if (map['enabled'] is! bool || map['url'] is! String || ![1, 6, 12, 24].contains(map['intervalHours'])) return false;
    final config = OnlineWallpaperConfiguration.decode(value);
    return map['enabled'] == false || config.enabled && (config.validUrl || config.url.isEmpty);
  } catch (_) { return false; }
}
class OnlineWallpaperConfiguration {
  final bool enabled;
  final String url;
  final int _intervalHours;
  int get intervalHours => ['reddit', 'wallhaven', 'aerial'].contains(source) ? _intervalHours : 1;
  final String source;
  final String redditTheme, redditResolution;
  final String wallhavenTheme;
  final String aerialCollection;
  String get identity => switch (source) {
    'aerial' => 'aerial:$aerialCollection',
    'wallhaven' => 'wallhaven:$wallhavenTheme',
    'reddit' => 'reddit:$redditTheme:$redditResolution',
    'bing' || 'apod' => source,
    _ => url,
  };
  const OnlineWallpaperConfiguration({this.enabled = false, this.url = '', int intervalHours = 24, this.source = 'url',
    // Keep the public constructor argument while normalizing Bing/URL intervals in the getter.
    // ignore: prefer_initializing_formals
    this.aerialCollection = 'all', this.wallhavenTheme = 'all', this.redditTheme = 'all', this.redditResolution = 'fullHd'}) : _intervalHours = intervalHours;
  OnlineWallpaperConfiguration copyWith({bool? enabled, String? source, int? intervalHours, String? redditTheme, String? redditResolution, String? wallhavenTheme, String? aerialCollection}) =>
    OnlineWallpaperConfiguration(enabled: enabled ?? this.enabled, url: url, source: source ?? this.source,
      aerialCollection: aerialCollection ?? this.aerialCollection, intervalHours: intervalHours ?? _intervalHours, redditTheme: redditTheme ?? this.redditTheme,
      redditResolution: redditResolution ?? this.redditResolution, wallhavenTheme: wallhavenTheme ?? this.wallhavenTheme);
  bool get validUrl {
    if (source == 'aerial') return validAerialCollection(aerialCollection);
    if (source == 'wallhaven') return wallhavenWallpaperThemes.containsKey(wallhavenTheme);
    if (source == 'bing' || source == 'apod') return true;
    if (source == 'reddit') return redditWallpaperThemes.containsKey(redditTheme) && redditWallpaperResolutions.contains(redditResolution);
    final uri = Uri.tryParse(url);
    return url.length <= 2048 && uri != null && uri.scheme == 'https' && uri.host.isNotEmpty && uri.userInfo.isEmpty;
  }
  String encode() => jsonEncode({'enabled': enabled, 'url': url, 'intervalHours': _intervalHours, 'source': source,
    'aerialCollection': aerialCollection, 'wallhavenTheme': wallhavenTheme, 'redditTheme': redditTheme, 'redditResolution': redditResolution});
  static OnlineWallpaperConfiguration decode(String? value) {
    try {
      final map = jsonDecode(value ?? '{}') as Map;
      final config = OnlineWallpaperConfiguration(enabled: map['enabled'] == true,
        source: map['source'] == 'reddit' && !redditWallpapersAvailable ? 'bing' :
          _sources.contains(map['source']) ? map['source'] as String : 'url',
        aerialCollection: validAerialCollection(map['aerialCollection']) ? map['aerialCollection'] as String : 'all',
        wallhavenTheme: wallhavenWallpaperThemes.containsKey(map['wallhavenTheme']) ? map['wallhavenTheme'] as String : 'all',
        redditTheme: redditWallpaperThemes.containsKey(map['redditTheme']) ? map['redditTheme'] as String : 'all',
        redditResolution: redditWallpaperResolutions.contains(map['redditResolution']) ? map['redditResolution'] as String : 'fullHd',
        url: map['url'] as String? ?? '', intervalHours: [1, 6, 12, 24].contains(map['intervalHours']) ? map['intervalHours'] as int : 24);
      return !config.enabled || config.validUrl || config.url.isEmpty ? config : const OnlineWallpaperConfiguration();
    } catch (_) { return const OnlineWallpaperConfiguration(); }
  }
}
typedef WallpaperDownload = Future<Uint8List> Function(Uri uri);
Future<Uint8List> downloadWallpaper(Uri uri) async {
  final client = HttpClient()..connectionTimeout = const Duration(seconds: 12);
  try {
    return await (() async {
      for (var redirects = 0; redirects <= 3; redirects++) {
        if (uri.scheme != 'https' || uri.userInfo.isNotEmpty) throw const WallpaperException(WallpaperFailureReason.insecureUrl);
        final request = await client.getUrl(uri);
        request.followRedirects = false;
        final response = await request.close();
        if ([301, 302, 303, 307, 308].contains(response.statusCode)) {
          final target = response.headers.value(HttpHeaders.locationHeader);
          if (target == null) throw const WallpaperException(WallpaperFailureReason.redirect);
          uri = uri.resolve(target);
          await response.drain<void>();
          continue;
        }
        if (response.statusCode != 200) throw WallpaperException(WallpaperFailureReason.http, httpStatus: response.statusCode);
        if (response.contentLength > maximumImageInputBytes) throw const WallpaperException(WallpaperFailureReason.tooLarge);
        final bytes = await readBoundedImage(response);
        try {
          await validateImageBytes(bytes);
        } catch (error) {
          final failure = WallpaperFailure.from(error, WallpaperStage.validation);
          throw WallpaperException(failure.reason, stage: failure.stage);
        }
        return bytes;
      }
      throw const WallpaperException(WallpaperFailureReason.redirect);
    })().timeout(const Duration(seconds: 20));
  } finally { client.close(force: true); }
}

class OnlineWallpaperService extends ChangeNotifier with ServiceLifecycle, WidgetsBindingObserver {
  final SharedPreferences preferences;
  final Listenable? _newYearSourceChanges;
  bool get _seasonal => _newYearSourceChanges != null;
  String get _cacheKey => _seasonal ? newYearWallpaperCacheKey : onlineWallpaperCacheKey;
  OnlineWallpaperConfiguration _readConfiguration() {
    final source = preferences.getString('background_source');
    if (_seasonal) {
      final hours = preferences.get(newYearWallpaperIntervalKey);
      return OnlineWallpaperConfiguration(enabled: source == newYearWallpaperSource, source: 'wallhaven',
          intervalHours: hours is int && [1, 6, 12, 24].contains(hours) ? hours : 24);
    }
    final saved = OnlineWallpaperConfiguration.decode(preferences.getString(onlineWallpaperKey));
    if (source == null) return saved;
    final enabled = source == 'online';
    return saved.copyWith(enabled: enabled,
        source: enabled && !saved.validUrl && !saved.enabled ? 'bing' : saved.source);
  }

  void _syncNewYearSource() {
    final next = _readConfiguration();
    if (next.enabled != configuration.enabled || next.intervalHours != configuration.intervalHours) {
      unawaited(_applyConfiguration(next));
    }
  }
  final WallpaperDownload download;
  final Future<Directory> Function() directory;
  final Future<BingWallpaper> Function() bingLookup;
  final Future<ApodWallpaper> Function() apodLookup;
  final RedditWallpaperLookup redditLookup;
  final WallhavenWallpaperLookup wallhavenLookup;
  final DateTime Function() clock;
  final ForegroundWork? work;
  late OnlineWallpaperConfiguration configuration;
  File? _file;
  File? _video;
  HttpClient? _videoClient;
  File? _exportingVideo;
  File? _pendingVideo;
  final Future<List<AerialVideo>> Function(String, String?) aerialLookup;
  final Future<void> Function(Uri, File, HttpClient) videoDownload;
  final WallpaperVideoImport? videoImport;
  final Future<void> Function(File) _validateVideo;
  File? get video => hasCurrentWallpaper ? _video : null;
  bool _ready = false, _loading = false, _foreground = true;
  Completer<void>? _publishing;
  bool _frozen = false, _changingFreeze = false, _savingToDownloads = false;
  bool failed = false;
  WallpaperFailure? failure;
  bool _restoring = true;
  bool initialized = false;
  int version = 0, _generation = 0;
  DateTime? updatedAt, _lastAttempt;
  DateTime? _rotationResumedAt;
  String? _imageUrl;
  String copyright = '';
  Timer? _timer;
  bool get loading => _loading;
  bool get frozen => _frozen;
  bool get changingFreeze => _changingFreeze;
  bool get savingToDownloads => _savingToDownloads;
  bool get hasCurrentWallpaper => configuration.enabled && _ready && _file != null;
  ImageProvider? get wallpaper =>
      hasCurrentWallpaper && _video == null ? VersionedFileImage(_file!, version) : null;
  OnlineWallpaperService(this.preferences, {
    WallpaperDownload? download,
    Future<Directory> Function()? directory,
    Future<BingWallpaper> Function()? bingLookup,
    Future<ApodWallpaper> Function()? apodLookup,
    RedditWallpaperLookup? redditLookup,
    WallhavenWallpaperLookup? wallhavenLookup,
    DateTime Function()? clock,
    this.work,
    this._newYearSourceChanges,
    this.aerialLookup = fetchAerialVideos,
    this.videoDownload = downloadAerialVideo,
    this.videoImport,
    Future<void> Function(File)? validateVideo,
  }) : _validateVideo = validateVideo ??
          ((file) => validateBackgroundVideo(
            file,
            videoImport: videoImport,
            checkPlayback: true,
            engine: WallpaperVideoEngine.fromPreference(
              preferences.getString(WallpaperVideoEngine.preferenceKey),
            ),
          )),
       download = download ?? downloadWallpaper,
       directory = directory ?? getApplicationSupportDirectory,
       bingLookup = bingLookup ?? fetchBingWallpaper,
       apodLookup = apodLookup ?? fetchApodWallpaper,
       redditLookup = redditLookup ?? fetchRedditWallpaper,
       wallhavenLookup = wallhavenLookup ?? fetchWallhavenWallpaper,
       clock = clock ?? DateTime.now {
    configuration = _readConfiguration();
    _newYearSourceChanges?.addListener(_syncNewYearSource);
    final lifecycle = WidgetsBinding.instance.lifecycleState;
    _foreground = lifecycle == null || lifecycle == AppLifecycleState.resumed;
    WidgetsBinding.instance.addObserver(this);
    _init();
  }
  Future<void> _init() async {
    try {
      final root = await directory();
      if (isDisposed) return;
      final name = _seasonal ? 'new-year-wallpaper' : 'online-wallpaper';
      _file = File('${root.path}/$name');
      await _restore();
      if (isDisposed) return;
      _cleanVideoSlots(removeImage: true);
      _restoring = false;
      if (work == null) { await refresh(); }
      else if (!isDisposed) {
        notifyListeners();
        _scheduleRefresh();
      }
    } catch (error, stack) {
      if (!isDisposed) _recordFailure(error, stack, WallpaperStage.initialize, configuration.source, 0);
    }
    finally { if (!isDisposed) { initialized = true; _startTimer(); notifyListeners(); } }
  }
  Future<void> _restore() async {
    try {
      final cache = jsonDecode(preferences.getString(_cacheKey) ?? '{}') as Map;
      final identity = cache['url'];
      if (identity is! String || _file == null) return;
      if (identity.startsWith('aerial:')) {
        // Older licensed builds could freeze a Jetson clip in the mixed collection.
        if ((cache['copyright'] as String?)?.split(' · ').first == 'Jetson Creative') return;
        final slot = cache['videoSlot'];
        if (!validAerialCollection(identity.substring(7)) || (slot != 0 && slot != 1) ||
            cache['imageUrl'] is! String || !OnlineWallpaperConfiguration(url: cache['imageUrl'] as String).validUrl) {
          return;
        }
        final candidate = File('${_file!.path}.video$slot');
        final stat = await candidate.stat();
        if (stat.type != FileSystemEntityType.file || stat.size != cache['bytes'] ||
            stat.size <= 0 || stat.size > maximumBackgroundVideoBytes) {
          return;
        }
        _video = candidate;
      } else {
        if (!(identity == 'bing' || identity == 'apod' ||
            wallhavenWallpaperThemes.keys.any((theme) => identity == 'wallhaven:$theme') ||
            redditWallpapersAvailable && RegExp(r'^reddit:(all|nature|space|city|minimal):(hd|fullHd|4k)$').hasMatch(identity) ||
            OnlineWallpaperConfiguration(url: identity).validUrl)) {
          return;
        }
        await validateImageBytes(await readBoundedImage(_file!.openRead()));
      }
      if (isDisposed) return;
      updatedAt = cache['url'] == configuration.identity ? DateTime.tryParse(cache['updatedAt'] as String? ?? '') : null;
      _imageUrl = cache['imageUrl'] as String?;
      copyright = cache['copyright'] as String? ?? '';
      _ready = true;
      _frozen = cache['frozen'] == true;
      if (cache['resumedSource'] == configuration.identity) {
        final resumedAt = cache['resumedAt'];
        _rotationResumedAt = resumedAt is String ? DateTime.tryParse(resumedAt) : null;
      }
    } catch (_) {}
  }
  Future<void> configure(OnlineWallpaperConfiguration value) async {
    if (value.source == 'reddit' && !redditWallpapersAvailable) value = value.copyWith(source: 'bing');
    if (!_sources.contains(value.source) ||
        !validAerialCollection(value.aerialCollection) ||
        !wallhavenWallpaperThemes.containsKey(value.wallhavenTheme) ||
        !redditWallpaperThemes.containsKey(value.redditTheme) ||
        !redditWallpaperResolutions.contains(value.redditResolution)) {
      throw ImageInputException();
    }
    if (value.enabled && !value.validUrl && value.url.isNotEmpty) throw ImageInputException();
    if (![1, 6, 12, 24].contains(value._intervalHours)) throw ImageInputException();
    if (_seasonal) {
      if (!await preferences.setInt(newYearWallpaperIntervalKey, value.intervalHours)) {
        throw StateError('Could not save seasonal wallpaper interval');
      }
      value = _readConfiguration();
    } else {
      await preferences.setString(onlineWallpaperKey, value.encode());
    }
    await _applyConfiguration(value);
  }

  Future<void> _applyConfiguration(OnlineWallpaperConfiguration value) async {
    _generation++;
    _videoClient?.close(force: true);
    if (!value.enabled) work?.cancel(this);
    if (_loading || !value.enabled) _lastAttempt = null;
    if (value.identity != configuration.identity) {
      updatedAt = null;
      _lastAttempt = null;
      _rotationResumedAt = null;
    }
    configuration = value;
    failed = false;
    failure = null;
    _startTimer();
    notifyListeners();
    await refresh();
  }
  Future<void> reload() async {
    final value = _readConfiguration();
    if (value.encode() != configuration.encode()) await _applyConfiguration(value);
  }

  Future<void> setFrozen(bool value) async {
    if (_publishing case final pending?) await pending.future;
    if (isDisposed ||
        !hasCurrentWallpaper ||
        _changingFreeze ||
        value == _frozen) {
      return;
    }
    _changingFreeze = true;
    if (value) {
      _generation++;
      _videoClient?.close(force: true);
      work?.cancel(this);
    }
    notifyListeners();
    try {
      final previousCache = preferences.getString(_cacheKey)!;
      final cache = jsonDecode(previousCache) as Map<String, dynamic>;
      final resumedAt = value ? null : clock();
      final resumedSource = configuration.identity;
      cache.remove('resumedAt');
      cache.remove('resumedSource');
      if (value) {
        cache['frozen'] = true;
      } else {
        cache.remove('frozen');
        cache['resumedAt'] = resumedAt!.toIso8601String();
        cache['resumedSource'] = resumedSource;
      }
      try {
        if (!await preferences.setString(_cacheKey, jsonEncode(cache))) {
          throw const FileSystemException('Could not save wallpaper rotation');
        }
      } catch (_) {
        // SharedPreferences updates its in-memory value before writing to disk.
        try { await preferences.setString(_cacheKey, previousCache); } catch (_) {}
        rethrow;
      }
      _frozen = value;
      _rotationResumedAt =
          resumedSource == configuration.identity ? resumedAt : null;
      if (!value) _lastAttempt = null;
    } finally {
      _changingFreeze = false;
      _startTimer();
      if (!isDisposed) notifyListeners();
    }
  }

  Future<void> saveToDownloads() async {
    if (isDisposed || !hasCurrentWallpaper || _savingToDownloads) return;
    if (_video case final video?) {
      _exportingVideo = video;
      _savingToDownloads = true;
      notifyListeners();
      try {
        final ext = Uri.parse(_imageUrl!).path.split('.').last.toLowerCase();
        if (await DocumentFiles.saveWallpaperDownloads(video, videoExtension: ext) == null) {
          throw const FileSystemException('Could not export video');
        }
      } finally {
        _exportingVideo = null;
        _savingToDownloads = false;
        notifyListeners();
        _cleanVideoSlots();
      }
      return;
    }
    final file = _file!;
    final staging = File('${file.path}.export');
    _savingToDownloads = true;
    try {
      // Keep the opened file even if rotation replaces the cache before export.
      final input = file.openSync();
      late Uint8List bytes;
      try {
        notifyListeners();
        bytes = await input.read(maximumImageInputBytes + 1);
      } finally {
        await input.close();
      }
      if (bytes.isEmpty || bytes.length > maximumImageInputBytes) {
        throw const ImageInputException();
      }
      await staging.writeAsBytes(bytes);
      if (await DocumentFiles.saveWallpaperDownloads(staging) == null) {
        throw const FileSystemException('Could not save wallpaper to Downloads');
      }
    } finally {
      try {
        if (await staging.exists()) await staging.delete();
      } on FileSystemException {
        // The next export overwrites the staging file.
      } finally {
        _savingToDownloads = false;
        if (!isDisposed) notifyListeners();
      }
    }
  }

  Future<void> refresh({bool force = false}) async {
    if (configuration.source == 'reddit' && !redditWallpapersAvailable) return;
    if (isDisposed ||
        !configuration.enabled ||
        !configuration.validUrl ||
        !_foreground ||
        _file == null ||
        _restoring ||
        _loading ||
        _exportingVideo != null ||
        _changingFreeze ||
        (_frozen && !force)) {
      return;
    }
    final now = clock();
    if (!force && _lastAttempt != null && now.difference(_lastAttempt!) < const Duration(minutes: 5)) return;
    final rotationStart = _rotationResumedAt ?? updatedAt;
    if (!force &&
        rotationStart != null &&
        !rotationStart.isAfter(now) &&
        now.difference(rotationStart) < Duration(hours: configuration.intervalHours)) {
      return;
    }
    final generation = ++_generation;
    final config = configuration;
    _lastAttempt = now;
    _loading = true;
    notifyListeners();
    File? temporary;
    var stage = config.source == 'url' ? WallpaperStage.download : WallpaperStage.metadata;
    final stopwatch = Stopwatch()..start();
    try {
      if (config.source == 'aerial') {
        await _refreshVideo(config, generation);
        return;
      }
      final bing = config.source == 'bing' ? await bingLookup() : null;
      final apod = config.source == 'apod' ? await apodLookup() : null;
      final reddit = config.source == 'reddit' ? await redditLookup(config.redditTheme, config.redditResolution, _imageUrl) : null;
      final wallhaven = config.source == 'wallhaven' ? await wallhavenLookup(_seasonal ? newYearWallhavenQuery : config.wallhavenTheme, _imageUrl) : null;
      final uri = wallhaven?.uri ?? reddit?.uri ?? apod?.uri ?? bing?.uri ?? Uri.parse(config.url);
      if (wallhaven != null && uri.toString() == _imageUrl) throw const WallpaperException(WallpaperFailureReason.noImage);
      if (reddit != null && uri.toString() == _imageUrl) throw const WallpaperException(WallpaperFailureReason.noImage);
      if (isDisposed || generation != _generation) return;
      if (force || !_ready || _imageUrl != uri.toString() || !['bing', 'apod'].contains(config.source)) {
      stage = WallpaperStage.download;
      final bytes = await download(uri);
      if (isDisposed || generation != _generation) return;
      stage = WallpaperStage.validation;
      await validateImageBytes(bytes);
      if (isDisposed || generation != _generation) return;
      stage = WallpaperStage.save;
      await _file!.parent.create(recursive: true);
      temporary = File('${_file!.path}.tmp');
      await temporary.writeAsBytes(bytes, flush: true);
      if (isDisposed || generation != _generation) return;
      // There must be no await between the generation check and publishing the new image.
      temporary.renameSync(_file!.path);
      temporary = null;
      unawaited(FileImage(_file!).evict());
      version++;
      }
      stage = WallpaperStage.save;
      final updated = clock();
      final credit = wallhaven?.credit ?? reddit?.credit ?? apod?.credit ?? bing?.copyright ?? '';
      final metadata = jsonEncode({'url': config.identity, 'updatedAt': updated.toIso8601String(),
        'imageUrl': uri.toString(), 'copyright': credit, 'expiresAt': bing?.expiresAt.toIso8601String(),
        if (_frozen) 'frozen': true});
      if (_video != null) {
        await _saveReplacementCache(metadata, generation);
        _video = null;
        _cleanVideoSlots();
      } else {
        await preferences.setString(_cacheKey, metadata);
      }
      updatedAt = updated;
      _rotationResumedAt = null;
      _imageUrl = uri.toString();
      copyright = credit;
      _ready = true;
      failed = false;
      failure = null;
    } catch (error, stack) {
      if (!isDisposed && generation == _generation) {
        _recordFailure(error, stack, stage, config.source, stopwatch.elapsedMilliseconds);
      }
    }
    finally {
      try { if (temporary != null && await temporary.exists()) await temporary.delete(); } catch (_) {}
      _loading = false;
      if (!isDisposed) {
        notifyListeners();
        if (generation != _generation) {
          if (work == null) { await refresh(); }
          else { unawaited(_scheduleRefresh()); }
        }
      }
    }
  }
  Future<void> _saveReplacementCache(String metadata, int generation) async {
    final previous = preferences.getString(_cacheKey);
    final publishing = _publishing = Completer<void>();
    try {
      if (!await preferences.setString(_cacheKey, metadata) ||
          isDisposed || generation != _generation) {
        throw const FileSystemException('Could not commit wallpaper replacement');
      }
    } catch (_) {
      if (previous != null) {
        await preferences.setString(_cacheKey, previous);
      } else {
        await preferences.remove(_cacheKey);
      }
      rethrow;
    } finally {
      _publishing = null;
      publishing.complete();
    }
  }

  void _cleanVideoSlots({bool removeImage = false}) {
    if (_file == null) return;
    final candidates = [
      if (removeImage && _video != null) _file!,
      for (final slot in [0, 1]) File('${_file!.path}.video$slot'),
    ];
    for (final file in candidates) {
      if (file.path != _video?.path && file.path != _exportingVideo?.path && file.path != _pendingVideo?.path && file.existsSync()) {
        try { file.deleteSync(); } on FileSystemException { /* Retry on the next refresh. */ }
      }
    }
  }

  Future<T> _withReconnect<T>(Future<T> Function() request, bool Function() current) async {
    try {
      return await request();
    } catch (error) {
      final transient = error is SocketException || error is TimeoutException ||
          error is HttpException || error is WallpaperException &&
          const {408, 500, 502, 503, 504}.contains(error.httpStatus);
      if (!current() || !transient) rethrow;
      await Future<void>.delayed(const Duration(seconds: 1));
      if (!current()) rethrow;
      return request();
    }
  }

  Future<AerialVideo?> _downloadVideo(List<AerialVideo> clips, File candidate, bool Function() current) async {
    // Large variants often exceed the TV cache. Try at most three different
    // clips from the same manifest without downloading the catalog again.
    for (final clip in clips.take(3)) {
      if (!current()) return null;
      try {
        await _withReconnect(() async {
          final client = _videoClient = await aerialHttpClient(clip.uri);
          try {
            if (current()) await videoDownload(clip.uri, candidate, client);
          } finally {
            client.close(force: true);
            _videoClient = null;
          }
        }, current);
        if (!current()) return null;
        return clip;
      } on WallpaperException catch (error) {
        if (error.reason != WallpaperFailureReason.tooLarge) rethrow;
      }
    }
    throw WallpaperException(clips.isEmpty ? WallpaperFailureReason.noVideo : WallpaperFailureReason.tooLarge);
  }

  Future<void> _refreshVideo(OnlineWallpaperConfiguration config, int generation) async {
    final slot = _video?.path.endsWith('.video0') == true ? 1 : 0;
    final candidate = _pendingVideo = File('${_file!.path}.video$slot');
    bool current() => !isDisposed && generation == _generation;
    var stage = WallpaperStage.metadata;
    final elapsed = Stopwatch()..start();
    var validating = false;
    try {
      final choices = config.aerialCollection == 'all'
          ? (aerialCollections.keys.toList()..shuffle())
          : [config.aerialCollection];
      for (final id in choices) {
        stage = WallpaperStage.metadata;
        final AerialVideo? clip;
        try {
          final clips = await _withReconnect(() => aerialLookup(id, _imageUrl), current);
          if (!current()) return;
          stage = WallpaperStage.download;
          await candidate.parent.create(recursive: true);
          clip = await _downloadVideo(clips, candidate, current);
          if (clip == null) return;
        } catch (error) {
          if (!current() || error is FileSystemException || id == choices.last) rethrow;
          continue;
        }
        if (!current()) return;
        stage = WallpaperStage.validation;
        if (videoImport != null) {
          validating = true;
          await videoImport!.begin();
        }
        if (!current()) return;
        await _validateVideo(candidate);
        final bytes = await candidate.length();
        if (!current()) return;
        stage = WallpaperStage.save;
        final updated = clock();
        final metadata = jsonEncode({'url': config.identity, 'updatedAt': updated.toIso8601String(),
          'imageUrl': clip.uri.toString(), 'copyright': clip.credit, 'videoSlot': slot,
          'bytes': bytes, if (_frozen) 'frozen': true});
        await _saveReplacementCache(metadata, generation);
        _video = candidate;
        _ready = true;
        _imageUrl = clip.uri.toString();
        updatedAt = config.identity == configuration.identity ? updated : null;
        _rotationResumedAt = null;
        copyright = clip.credit;
        version++;
        failed = false;
        failure = null;
        return;
      }
    } catch (error, stack) {
      if (current()) {
        _recordFailure(error is BackgroundMediaException
            ? const WallpaperException(WallpaperFailureReason.invalidVideo) : error,
            stack, stage, config.source, elapsed.elapsedMilliseconds);
      }
    } finally {
      _pendingVideo = null;
      _cleanVideoSlots(removeImage: true);
      if (validating) videoImport!.end();
    }
  }
  void _recordFailure(Object error, StackTrace stack, WallpaperStage stage, String source, int durationMs) {
    failed = true;
    failure = WallpaperFailure.from(error, stage);
    DiagnosticsStore.instance.record('dart', 'onlineWallpaperRefresh', 'error', 'operation_failed', context: {
      'durationMs': durationMs,
      'frames': DiagnosticsStore.safeFrames(stack),
      'details': {...failure!.details(source), 'exception': DiagnosticsStore.exceptionKind(error)},
    });
  }
  Future<void> _scheduleRefresh() {
    if (isDisposed || !_foreground || _frozen || _changingFreeze) return Future.value();
    return work?.schedule(this, () => refresh(), delay: const Duration(seconds: 1)) ?? refresh();
  }

  void _startTimer() {
    _timer?.cancel();
    if (!isDisposed && configuration.enabled && _foreground && !_frozen && !_changingFreeze) {
      _timer = Timer.periodic(['reddit', 'wallhaven', 'aerial'].contains(configuration.source) ? const Duration(minutes: 5) : const Duration(hours: 1), (_) => _scheduleRefresh());
    }
  }
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (isDisposed) return;
    final foreground = state == AppLifecycleState.resumed;
    if (foreground == _foreground) return;
    _foreground = foreground;
    if (!_foreground) {
      _generation++;
      _videoClient?.close(force: true);
      // An interrupted attempt is not a failure; resume may retry without delay.
      if (_loading) _lastAttempt = null;
      work?.cancel(this);
    }
    _startTimer();
    if (_foreground) {
      _scheduleRefresh();
    }
  }
  @override
  void dispose() {
    _newYearSourceChanges?.removeListener(_syncNewYearSource);
    work?.cancel(this);
    _generation++;
    _videoClient?.close(force: true);
    _timer?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }
}

/// Uses the online wallpaper pipeline with its own image, freeze state and schedule.
class NewYearWallpaperService extends OnlineWallpaperService {
  NewYearWallpaperService(super.preferences, Listenable sourceChanges, {
    super.work,
    super.download,
    super.directory,
    super.wallhavenLookup,
    super.clock,
  }) : super(newYearSourceChanges: sourceChanges);
}
