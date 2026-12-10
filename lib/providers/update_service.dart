import 'package:flauncher/bridge_result.dart';

import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:flutter/widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../image_limits.dart';
import '../diagnostics_store.dart';
import 'service_lifecycle.dart';

const automaticUpdatesKey = 'automatic_update_checks';
const updateNotificationsKey = 'show_update_notifications';
const prereleaseUpdatesKey = 'update_prereleases';
const updateCheckTimeKey = 'update_last_check';
const _releaseCacheKey = 'update_available_release';
const _pendingNotificationKey = 'update_pending_notification';
const _shownNotificationKey = 'update_shown_notification';
const updateRepository = 'KirillShchetinnikov/CuteLauncher-Releases';
const maximumUpdateBytes = 128 * 1024 * 1024;

/// Build metadata stays available for update checks, outside user-facing labels.
String displayAppVersion(String version) => version.split('+').first;

class AppRelease {
  final String version;
  final Uri uri;
  final int size;
  final String? digest;
  final String _assetName;
  final bool _prerelease;

  const AppRelease(String version, Uri uri, int size, String? digest)
    : this._(version, uri, size, digest, '', false);

  const AppRelease._(
    this.version,
    this.uri,
    this.size,
    this.digest,
    this._assetName,
    this._prerelease,
  );

  Map<String, dynamic> _metadata() => {
    'tag_name': version,
    'prerelease': _prerelease,
    'assets': [
      {
        'name': _assetName,
        'size': size,
        'browser_download_url': uri.toString(),
        if (digest != null) 'digest': 'sha256:$digest',
      },
    ],
  };

  static ({List<int> core, String? prerelease, int build})? _version(
    String value,
  ) {
    final match = RegExp(
      r'^v?(\d+)\.(\d+)\.(\d+)(?:-([0-9A-Za-z.-]+))?(?:\+(\d+))?$',
    ).firstMatch(value);
    if (match == null) return null;
    return (
      core: [
        for (var index = 1; index <= 3; index++)
          int.tryParse(match.group(index)!) ?? 0,
      ],
      prerelease: match.group(4),
      build: int.tryParse(match.group(5) ?? '') ?? 0,
    );
  }

  static int _compareVersions(
    ({List<int> core, String? prerelease, int build}) a,
    ({List<int> core, String? prerelease, int build}) b,
  ) {
    for (var index = 0; index < a.core.length; index++) {
      final order = a.core[index].compareTo(b.core[index]);
      if (order != 0) return order;
    }
    final left = a.prerelease, right = b.prerelease;
    if (left == right) return 0;
    if (left == null) return 1;
    if (right == null) return -1;
    final leftParts = left.split('.'), rightParts = right.split('.');
    for (
      var index = 0;
      index < leftParts.length && index < rightParts.length;
      index++
    ) {
      final l = leftParts[index], r = rightParts[index];
      if (l == r) continue;
      final ln = int.tryParse(l), rn = int.tryParse(r);
      if (ln != null && rn != null) {
        final order = ln.compareTo(rn);
        if (order != 0) return order;
      } else if (ln != null || rn != null) {
        return ln != null ? -1 : 1;
      } else {
        return l.compareTo(r);
      }
    }
    return leftParts.length.compareTo(rightParts.length);
  }

  static AppRelease? parse(
    Map<String, dynamic> data,
    String installed,
    int build,
    List<String> abis, {
    bool includePrereleases = false,
  }) {
    if (data['releases'] is List) {
      final releases =
          (data['releases'] as List).whereType<Map<String, dynamic>>().toList()
            ..sort((a, b) {
              final av = _version(a['tag_name'] as String? ?? '');
              final bv = _version(b['tag_name'] as String? ?? '');
              if (av == null) return bv == null ? 0 : 1;
              if (bv == null) return -1;
              // Historical tags carry a global build; new tags carry SemVer only.
              final withBuilds =
                  (a['tag_name'] as String? ?? '').contains('+') &&
                  (b['tag_name'] as String? ?? '').contains('+');
              final buildOrder = bv.build.compareTo(av.build);
              if (withBuilds && buildOrder != 0) return buildOrder;
              final versionOrder = _compareVersions(bv, av);
              return versionOrder == 0 ? buildOrder : versionOrder;
            });
      for (final release in releases) {
        final candidate = parse(
          release,
          installed,
          build,
          abis,
          includePrereleases: includePrereleases,
        );
        if (candidate != null) return candidate;
      }
      return null;
    }
    if (data['draft'] == true) return null;
    final tag = data['tag_name'] as String? ?? '';
    if (!includePrereleases &&
        (data['prerelease'] == true || tag.split('+').first.contains('-'))) {
      return null;
    }
    final next = _version(tag), current = _version(installed);
    if (next == null || current == null) return null;
    if (tag.contains('+')
        ? next.build <= build
        : _compareVersions(next, current) <= 0) {
      return null;
    }
    final candidates = <Map>[];
    for (final item in (data['assets'] as List? ?? [])) {
      if (item is! Map || item['name'] is! String || item['size'] is! int) {
        continue;
      }
      final name = (item['name'] as String).toLowerCase();
      if (!name.endsWith('.apk') ||
          item['size'] <= 0 ||
          item['size'] > maximumUpdateBytes) {
        continue;
      }
      // Universal now contains ARM only; x64 devices require their own APK.
      if ((name.contains('universal') &&
              abis.any((abi) => abi == 'armeabi-v7a' || abi == 'arm64-v8a')) ||
          name == 'app-release.apk' ||
          abis.any(name.contains)) {
        candidates.add(item);
      }
    }
    int rank(Map item) {
      final name = (item['name'] as String).toLowerCase();
      if (name.contains('universal') || name == 'app-release.apk') {
        return abis.length;
      }
      return abis.indexWhere(name.contains);
    }

    candidates.sort((a, b) => rank(a).compareTo(rank(b)));
    for (final item in candidates) {
      final uri = Uri.tryParse(item['browser_download_url'] as String? ?? '');
      if (uri == null ||
          uri.scheme != 'https' ||
          uri.host != 'github.com' ||
          uri.userInfo.isNotEmpty ||
          !uri.path.startsWith('/$updateRepository/releases/download/')) {
        continue;
      }
      final digest = item['digest'] as String?;
      if (digest != null &&
          !RegExp(r'^sha256:[a-fA-F0-9]{64}$').hasMatch(digest)) {
        continue;
      }
      return AppRelease._(
        tag,
        uri,
        item['size'] as int,
        digest?.substring(7).toLowerCase(),
        item['name'] as String,
        data['prerelease'] == true,
      );
    }
    return null;
  }
}

Future<Map<String, dynamic>?> fetchAppRelease() async {
  final client = HttpClient()..connectionTimeout = const Duration(seconds: 12);
  try {
    return await (() async {
      final request = await client.getUrl(
        Uri.https('api.github.com', '/repos/$updateRepository/releases', {
          'per_page': '100',
        }),
      );
      request.followRedirects = false;
      request.headers.set(HttpHeaders.userAgentHeader, 'CuteLauncher');
      request.headers.set(
        HttpHeaders.acceptHeader,
        'application/vnd.github+json',
      );
      final response = await request.close();
      if (response.statusCode == 404) return null;
      if (response.statusCode != 200) {
        throw FormatException(
          'Release unavailable (HTTP ${response.statusCode})',
        );
      }
      final bytes = await readBoundedImage(response, limit: 2 * 1024 * 1024);
      return {'releases': jsonDecode(utf8.decode(bytes)) as List};
    })().timeout(const Duration(seconds: 20));
  } finally {
    client.close(force: true);
  }
}

/// Reads the notes for the offered tag from the public release snapshot.
Future<String?> fetchAppReleaseNotes(String tag, String languageCode) async {
  if (AppRelease._version(tag) == null) return null;
  final language = languageCode == 'ru' ? 'RU' : 'EN';
  final uri = Uri(
    scheme: 'https',
    host: 'raw.githubusercontent.com',
    pathSegments: [
      ...updateRepository.split('/'),
      tag,
      'CHANGELOG_$language.md',
    ],
  );
  final client = HttpClient()..connectionTimeout = const Duration(seconds: 12);
  try {
    return await (() async {
      final request = await client.getUrl(uri);
      request.followRedirects = false;
      final response = await request.close();
      if (response.statusCode == HttpStatus.notFound) return null;
      if (response.statusCode != HttpStatus.ok) {
        throw FormatException(
          'Changelog unavailable (HTTP ${response.statusCode})',
        );
      }
      final bytes = await readBoundedImage(response, limit: 512 * 1024);
      final changelog = utf8.decode(bytes);
      final heading = RegExp(
        '^## ${RegExp.escape(tag)} — '
        r'\d{4}-\d{2}-\d{2}\r?$',
        multiLine: true,
      ).firstMatch(changelog);
      if (heading == null) return null;
      final rest = changelog.substring(heading.end);
      final next = RegExp(r'^## ', multiLine: true).firstMatch(rest);
      final notes = rest.substring(0, next?.start).trim();
      return notes.isEmpty ? null : notes;
    })().timeout(const Duration(seconds: 20));
  } finally {
    client.close(force: true);
  }
}

Future<File> downloadAppRelease(
  AppRelease release,
  Directory directory,
  void Function(double) progress,
  VoidCallback onVerifying,
) async {
  final client = HttpClient()..connectionTimeout = const Duration(seconds: 15);
  final temporary = File('${directory.path}/update.tmp');
  IOSink? sink;
  var cancelled = false;
  try {
    return await (() async {
      await directory.create(recursive: true);
      var uri = release.uri;
      for (var redirects = 0; redirects <= 5; redirects++) {
        if (uri.scheme != 'https' ||
            uri.userInfo.isNotEmpty ||
            !(uri.host == 'github.com' ||
                uri.host.endsWith('.githubusercontent.com'))) {
          throw const FormatException('Invalid download host');
        }
        final request = await client.getUrl(uri);
        request.followRedirects = false;
        final response = await request.close();
        if ([301, 302, 303, 307, 308].contains(response.statusCode)) {
          final location = response.headers.value(HttpHeaders.locationHeader);
          if (location == null) throw const FormatException('Invalid redirect');
          uri = uri.resolve(location);
          await response.drain<void>();
          continue;
        }
        if (response.statusCode != 200) {
          throw FormatException(
            'Invalid APK download (HTTP ${response.statusCode})',
          );
        }
        if (response.contentLength > maximumUpdateBytes) {
          throw FormatException(
            'APK Content-Length ${response.contentLength} exceeds $maximumUpdateBytes',
          );
        }
        sink = temporary.openWrite();
        var received = 0;
        await for (final chunk in response) {
          if (cancelled) throw const FormatException('Download cancelled');
          received += chunk.length;
          if (received > release.size || received > maximumUpdateBytes) {
            throw const FormatException('APK too large');
          }
          sink!.add(chunk);
          await sink!.flush();
          progress(received / release.size);
        }
        await sink!.close();
        sink = null;
        if (cancelled) throw const FormatException('Download cancelled');
        onVerifying();
        if (received != release.size) {
          throw FormatException(
            'Incomplete APK: received $received of ${release.size} bytes',
          );
        }
        if (release.digest != null &&
            (await sha256.bind(temporary.openRead()).first).toString() !=
                release.digest) {
          throw const FormatException('APK digest mismatch');
        }
        final target = File('${directory.path}/update.apk');
        final exists = await target.exists();
        if (cancelled) throw const FormatException('Download cancelled');
        if (exists) await target.delete();
        if (cancelled) throw const FormatException('Download cancelled');
        return temporary.rename(target.path);
      }
      throw const FormatException('Too many redirects');
    })().timeout(const Duration(minutes: 5));
  } finally {
    cancelled = true;
    client.close(force: true);
    await sink?.close();
    if (await temporary.exists()) await temporary.delete();
  }
}

typedef UpdateDownload = Future<File> Function(
  AppRelease,
  Directory,
  void Function(double),
  VoidCallback,
);

enum UpdatePhase { checking, downloading, verifying }

class UpdateService extends ChangeNotifier
    with ServiceLifecycle, WidgetsBindingObserver {
  static const channel = BridgeChannel('cutelauncher/updates');
  final SharedPreferences preferences;
  final Future<Map<String, dynamic>?> Function() lookup;
  final Future<Map<dynamic, dynamic>?> Function() environment;
  final Future<String?> Function() installer;
  final UpdateDownload download;
  final Future<String?> Function(String tag, String languageCode) releaseNotes;
  Map<dynamic, dynamic>? _environment;
  bool initialized = false,
      checked = false,
      busy = false,
      failed = false,
      ready = false,
      _foreground = true;
  String? installStatus;
  double? progress;
  UpdatePhase? _phase;
  UpdatePhase? get phase => busy ? _phase : null;
  UpdatePhase? get failedPhase => failed ? _phase : null;
  AppRelease? release;
  Timer? _timer;
  int _generation = 0;
  bool _checkAfterReload = false;
  Completer<void>? _activeCheck;
  Future<void>? get activeCheck => _activeCheck?.future;
  bool get fromPlay => _environment?['play'] == true;
  String? get availableVersion => fromPlay ? null : release?.version;
  bool get automatic => preferences.getBool(automaticUpdatesKey) ?? false;
  bool get prereleases => preferences.getBool(prereleaseUpdatesKey) ?? false;
  bool get notificationsEnabled =>
      preferences.getBool(updateNotificationsKey) ?? true;
  bool get hasUpdateNotification =>
      automatic && notificationsEnabled && !fromPlay && release != null;
  late final Future<void> startup;

  /// Consumes a deferred notice only while the launcher can display it.
  String? takeUpdateNotification() {
    if (!initialized ||
        !automatic ||
        !notificationsEnabled ||
        fromPlay ||
        isDisposed) {
      return null;
    }
    final version = preferences.getString(_pendingNotificationKey);
    if (version == null) return null;
    final next = AppRelease._version(version);
    final current = AppRelease._version(installedVersion);
    final build = _environment?['versionCode'] as int?;
    if (next == null ||
        current == null ||
        build == null ||
        (!prereleases && version.split('+').first.contains('-'))) {
      return null;
    }
    final newer = version.contains('+')
        ? next.build > build
        : AppRelease._compareVersions(next, current) > 0;
    unawaited(preferences.remove(_pendingNotificationKey));
    if (!newer || preferences.getString(_shownNotificationKey) == version) {
      return null;
    }
    unawaited(preferences.setString(_shownNotificationKey, version));
    return version;
  }

  String get installedVersion => _environment?['version'] as String? ?? '';
  List<String> get supportedAbis =>
      List<String>.from(_environment?['abis'] as List? ?? []);
  UpdateService(
    this.preferences, {
    Future<Map<String, dynamic>?> Function()? lookup,
    Future<Map<dynamic, dynamic>?> Function()? environment,
    Future<String?> Function()? installer,
    UpdateDownload? download,
    this.releaseNotes = fetchAppReleaseNotes,
  }) : lookup = lookup ?? fetchAppRelease,
       environment =
           environment ?? (() => channel.invokeMapMethod('environment')),
       installer = installer ?? (() => channel.invokeMethod<String>('install')),
       download = download ?? downloadAppRelease {
    final lifecycle = WidgetsBinding.instance.lifecycleState;
    _foreground = lifecycle == null || lifecycle == AppLifecycleState.resumed;
    WidgetsBinding.instance.addObserver(this);
    startup = _initialize();
  }
  Future<void> _initialize() async {
    try {
      _environment = await environment();
      if (isDisposed) return;
      if (_environment != null) await _restoreCachedRelease();
    } catch (error, stack) {
      DiagnosticsStore.instance.recordException(
        'updateInitialize',
        error,
        stack,
      );
      failed = true;
    }
    if (isDisposed) return;
    initialized = true;
    notifyListeners();
    _schedule();
    if (automatic) check();
  }

  AppRelease? _parseRelease(Map<String, dynamic> data) => AppRelease.parse(
    data,
    installedVersion,
    _environment!['versionCode'] as int,
    supportedAbis,
    includePrereleases: prereleases,
  );

  Future<void> _restoreCachedRelease() async {
    final cached = preferences.get(_releaseCacheKey);
    if (cached == null) return;
    if (!fromPlay && cached is String) {
      try {
        final data = jsonDecode(cached);
        if (data is Map<String, dynamic>) release = _parseRelease(data);
      } on FormatException {
        // Discard an unreadable cache.
      } on TypeError {
        // Discard cache data with an incompatible schema.
      }
    }
    if (release == null) await preferences.remove(_releaseCacheKey);
  }

  Future<void> _storeCachedRelease(AppRelease? next) async {
    final previous = preferences.get(_releaseCacheKey);
    if (next == null) {
      if (previous != null) await preferences.remove(_releaseCacheKey);
      return;
    }
    final metadata = jsonEncode(next._metadata());
    if (metadata != previous) {
      await preferences.setString(_releaseCacheKey, metadata);
    }
  }

  void _schedule() {
    _timer?.cancel();
    if (!isDisposed && _foreground && automatic && !fromPlay) {
      _timer = Timer.periodic(const Duration(hours: 1), (_) => check());
    }
  }

  void reloadPreferences() {
    if (isDisposed) return;
    ++_generation;
    _checkAfterReload = automatic;
    release = null;
    ready = false;
    checked = false;
    failed = false;
    installStatus = null;
    progress = null;
    _phase = null;
    unawaited(preferences.remove(_releaseCacheKey));
    unawaited(preferences.remove(_pendingNotificationKey));
    notifyListeners();
    _schedule();
    if (automatic) check(force: true);
  }

  Future<void> setPrereleases(bool enabled) async {
    if (busy || isDisposed) return;
    await preferences.setBool(prereleaseUpdatesKey, enabled);
    if (isDisposed) return;
    release = null;
    ready = false;
    checked = false;
    await _storeCachedRelease(null);
    await preferences.remove(_pendingNotificationKey);
    if (isDisposed) return;
    notifyListeners();
    await check(force: true);
  }

  Future<void> setAutomatic(bool enabled) async {
    await preferences.setBool(automaticUpdatesKey, enabled);
    if (!enabled) await preferences.remove(_pendingNotificationKey);
    if (isDisposed) return;
    notifyListeners();
    _schedule();
    if (enabled) await check();
  }

  Future<void> setNotificationsEnabled(bool enabled) async {
    await preferences.setBool(updateNotificationsKey, enabled);
    if (!enabled) await preferences.remove(_pendingNotificationKey);
    if (!isDisposed) notifyListeners();
  }

  Future<void> check({bool force = false, bool notify = true}) async {
    if (!initialized ||
        isDisposed ||
        !_foreground ||
        fromPlay ||
        _environment == null ||
        busy) {
      return;
    }
    final last = preferences.getInt(updateCheckTimeKey);
    final elapsed = last == null
        ? null
        : DateTime.now().difference(DateTime.fromMillisecondsSinceEpoch(last));
    if (!force &&
        !_checkAfterReload &&
        elapsed != null &&
        !elapsed.isNegative &&
        elapsed < const Duration(hours: 24)) {
      return;
    }
    final generation = _generation;
    bool current() => !isDisposed && generation == _generation;
    _checkAfterReload = false;
    final activeCheck = _activeCheck = Completer<void>();
    busy = true;
    _phase = UpdatePhase.checking;
    failed = false;
    installStatus = null;
    notifyListeners();
    try {
      // Record attempts as well as success to avoid repeated polling during an outage.
      await preferences.setInt(
        updateCheckTimeKey,
        DateTime.now().millisecondsSinceEpoch,
      );
      if (!current()) return;
      final data = await lookup();
      if (!current()) return;
      checked = true;
      final next = data == null ? null : _parseRelease(data);
      if (next?.uri != release?.uri || next?.digest != release?.digest) {
        ready = false;
      }
      release = next;
      await _storeCachedRelease(next);
      if (!current()) return;
      if (next == null) {
        await preferences.remove(_pendingNotificationKey);
      } else if (notify &&
          hasUpdateNotification &&
          preferences.getString(_shownNotificationKey) != next.version) {
        await preferences.setString(_pendingNotificationKey, next.version);
      }
    } catch (error, stack) {
      DiagnosticsStore.instance.recordException('updateCheck', error, stack);
      if (current()) failed = true;
    } finally {
      _activeCheck = null;
      activeCheck.complete();
      _finishOperation();
    }
  }

  void _finishOperation() {
    busy = false;
    if (isDisposed) return;
    notifyListeners();
    // A restore may invalidate work while busy, or while the launcher is hidden.
    if (_checkAfterReload && automatic) unawaited(check(force: true));
  }

  Future<void> downloadAndInstall() async {
    if (isDisposed ||
        busy ||
        fromPlay ||
        release == null ||
        _environment == null) {
      return;
    }
    final generation = _generation;
    final selected = release!;
    bool current() => !isDisposed && generation == _generation;
    busy = true;
    _phase = ready ? UpdatePhase.verifying : UpdatePhase.downloading;
    progress = ready ? null : 0;
    failed = false;
    installStatus = null;
    notifyListeners();
    try {
      if (!current()) return;
      if (!ready) {
        await download(
          selected,
          Directory(_environment!['directory'] as String),
          (value) {
            if (current() &&
                progress != null &&
                (value - progress! >= 0.01 || value == 1)) {
              progress = value;
              notifyListeners();
            }
          },
          () {
            if (!current()) return;
            _phase = UpdatePhase.verifying;
            progress = null;
            notifyListeners();
          },
        );
        if (!current()) return;
        ready = true;
        _phase = UpdatePhase.verifying;
        progress = null;
        notifyListeners();
      }
      if (!current()) return;
      final status = await installer();
      if (!current()) return;
      installStatus = status;
      final rejected =
          installStatus == 'invalid' ||
          (installStatus?.startsWith('invalid_') ?? false);
      if (rejected) ready = false;
      failed =
          installStatus == null || rejected || installStatus == 'unavailable';
    } catch (error, stack) {
      DiagnosticsStore.instance.recordException(
        'updateDownloadInstall',
        error,
        stack,
      );
      if (current()) failed = true;
    } finally {
      progress = null;
      _finishOperation();
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (isDisposed) return;
    _foreground = state == AppLifecycleState.resumed;
    _schedule();
    if (_foreground && automatic) check();
  }

  @override
  void dispose() {
    _timer?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }
}
