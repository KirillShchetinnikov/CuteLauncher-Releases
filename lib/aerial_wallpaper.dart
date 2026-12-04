import 'dart:async';
import 'dart:io';

import 'package:flutter/services.dart';

import 'local_background_media.dart';
import 'online_wallpaper_failure.dart';
import 'wallpaper_http.dart';

const aerialCollections = {
  'apple': (name: 'Apple Aerial', manifest: 'tvos26'),
  'amazon': (name: 'Amazon', manifest: 'fireos8'),
  'robin': (name: 'Robin Fourcade', manifest: 'comm2'),
};

bool validAerialCollection(Object? value) =>
    value == 'all' || aerialCollections.containsKey(value);

typedef AerialVideo = ({Uri uri, String credit});

Future<List<AerialVideo>> fetchAerialVideos(
  String collection,
  String? previous,
) async {
  final catalog = aerialCollections[collection]!;
  final manifest = await requestWallpaperJson(
    Uri.https(
      'raw.githubusercontent.com',
      '/theothernt/AerialViews/master/app/src/main/res/raw/${catalog.manifest}.json',
    ),
  );
  final clips = aerialVideos(manifest, collection, previous);
  if (clips.isEmpty) {
    throw const WallpaperException(WallpaperFailureReason.noVideo);
  }
  return clips..shuffle();
}

List<AerialVideo> aerialVideos(
  Map<String, dynamic> manifest,
  String id,
  String? previous,
) {
  final clips = <AerialVideo>[];
  for (final asset in (manifest['assets'] as List).whereType<Map>()) {
    final raw = asset['url-1080-H264'] ?? asset['url-1080-SDR'];
    if (raw is! String || raw == previous) continue;
    final uri = Uri.tryParse(raw);
    if (uri == null ||
        uri.scheme != 'https' ||
        uri.host.isEmpty ||
        uri.userInfo.isNotEmpty ||
        !RegExp(r'\.(mov|mp4|m4v)$', caseSensitive: false).hasMatch(uri.path)) {
      continue;
    }
    final title = [
      asset['title'],
      asset['accessibilityLabel'],
    ].whereType<String>().where((s) => s.isNotEmpty).toSet().join(', ');
    clips.add((
      uri: uri,
      credit: [
        aerialCollections[id]!.name,
        if (title.isNotEmpty) title,
      ].join(' · '),
    ));
  }
  return clips;
}

const _appleVideoHost = 'sylvan.apple.com';

Future<HttpClient> aerialHttpClient(Uri uri) async {
  SecurityContext? context;
  if (uri.host == _appleVideoHost) {
    // This CDN chains to Apple Root CA, absent from Android's system roots.
    final cert = await rootBundle.load('assets/apple_root_ca.crt');
    context = SecurityContext(withTrustedRoots: true)
      ..setTrustedCertificatesBytes(
        cert.buffer.asUint8List(cert.offsetInBytes, cert.lengthInBytes),
      );
  }
  return HttpClient(context: context)
    ..connectionTimeout = const Duration(seconds: 12);
}

// Stream to disk with backpressure. The caller closes the client on cancellation.
Future<void> downloadAerialVideo(Uri uri, File file, HttpClient client) async {
  final appleClient = uri.host == _appleVideoHost;
  const wait = Duration(seconds: 25);
  for (var hop = 0; hop <= 5; hop++) {
    if (uri.scheme != 'https' ||
        uri.host.isEmpty ||
        uri.userInfo.isNotEmpty ||
        (appleClient && uri.host != _appleVideoHost)) {
      throw const WallpaperException(WallpaperFailureReason.insecureUrl);
    }
    final request = await client.getUrl(uri).timeout(wait);
    request.followRedirects = false;
    final response = await request.close().timeout(wait);
    if (response.isRedirect) {
      final location = response.headers.value(HttpHeaders.locationHeader);
      await response.listen(null).cancel();
      if (location == null) break;
      uri = uri.resolve(location);
      continue;
    }
    if (response.statusCode != HttpStatus.ok) {
      throw WallpaperException(
        WallpaperFailureReason.http,
        httpStatus: response.statusCode,
      );
    }
    if (response.contentLength > maximumBackgroundVideoBytes) {
      throw const WallpaperException(WallpaperFailureReason.tooLarge);
    }
    var received = 0;
    final output = file.openWrite();
    try {
      await output.addStream(
        response.timeout(wait).map((chunk) {
          received += chunk.length;
          if (received > maximumBackgroundVideoBytes) {
            throw const WallpaperException(WallpaperFailureReason.tooLarge);
          }
          return chunk;
        }),
      );
      if (response.contentLength >= 0 && received != response.contentLength) {
        throw const HttpException('Incomplete video download');
      }
      if (received == 0) {
        throw const WallpaperException(WallpaperFailureReason.invalidResponse);
      }
    } finally {
      await output.close();
    }
    return;
  }
  throw const WallpaperException(WallpaperFailureReason.redirect);
}
