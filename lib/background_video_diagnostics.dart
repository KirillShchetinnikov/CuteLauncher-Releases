import 'dart:async';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:video_player/video_player.dart';

import 'bridge_result.dart';
import 'diagnostics_store.dart';

/// Bounded failure snapshots, no filenames, URIs or file contents.
class BackgroundVideoDiagnostics {
  static int _sequence = 0;
  static final _pending = <Future<void>>{};
  final int attempt = ++_sequence;
  final String operation;
  final Stopwatch _elapsed = Stopwatch()..start();
  int? fileBytes;
  final Future<String?> Function()? nativeLog;
  final String? source, requestedEngine, actualEngine, inputScheme;
  final String? surface;
  final _openedAtMs = DateTime.now().millisecondsSinceEpoch;
  int? _platformTraceGeneration;

  BackgroundVideoDiagnostics(this.operation, {
    this.nativeLog, this.source, this.requestedEngine, this.actualEngine,
    this.inputScheme, this.surface,
  });

  void trace(String phase, VideoPlayerValue value, {
    int? generation,
    Map<String, Object?> details = const {},
  }) {
    if (source == null) return;
    final store = DiagnosticsStore.instance;
    store.recordBackgroundVideo(generation ?? store.generation, {
      'attempt': attempt,
      'phase': phase,
      'attemptElapsedMs': _elapsed.elapsedMilliseconds,
      'source': source,
      'requestedEngine': requestedEngine,
      'actualEngine': actualEngine,
      'surface': surface ?? (actualEngine == 'exoPlayer' ? 'flutterSurfaceProducer' : 'textureView'),
      'inputScheme': inputScheme,
      if (fileBytes != null) 'fileBytes': fileBytes,
      'width': value.size.width.isFinite ? value.size.width.toInt() : 0,
      'height': value.size.height.isFinite ? value.size.height.toInt() : 0,
      'positionMs': value.position.inMilliseconds,
      'durationMs': value.duration.inMilliseconds,
      'playing': value.isPlaying,
      'buffering': value.isBuffering,
      'looping': value.isLooping,
      ...details,
    });
  }

  Future<void> tracePlatform(VideoPlayerValue value, int generation) async {
    if (!Platform.isAndroid || _platformTraceGeneration == generation ||
        _pending.length >= 4) {
      return;
    }
    _platformTraceGeneration = generation;
    final pending = _readPlatformTrace(value, generation);
    _pending.add(pending);
    try {
      await pending;
    } finally {
      _pending.remove(pending);
    }
  }

  Future<void> _readPlatformTrace(VideoPlayerValue value, int generation) async {
    Map<String, dynamic>? observed;
    try {
      observed = await const MethodChannel('me.efesser.flauncher/method')
          .invokeMapMethod<String, dynamic>('getVideoPlaybackTrace', _openedAtMs)
          .timeout(const Duration(seconds: 4));
    } catch (_) {
      // Some firmware does not expose process media logs.
    }
    trace('platform', value, generation: generation, details: {
      'logStatus': observed?['available'] == true ? 'available' : 'unavailable',
      if (observed?['forceSurfaceTexture'] case final bool forced)
        'forceSurfaceTexture': forced,
      'observedDecoders': _boundedLabels(observed?['observedDecoders']),
      'observedConsumers': _boundedLabels(observed?['observedConsumers']),
    });
  }

  static List<String> _boundedLabels(Object? labels) => labels is List
      ? labels.whereType<String>().where(isVideoDiagnosticLabel).take(8).toList()
      : const [];

  static Future<void> flush() async {
    try {
      await Future.wait(_pending.toList()).timeout(const Duration(seconds: 5));
    } catch (_) {}
  }

  Future<void> inspect(File file) async {
    try {
      fileBytes = await file.length();
    } on FileSystemException {
      /* Retain the player error. */
    }
  }

  void failure(
    String stage,
    Object error,
    StackTrace? stack,
    VideoPlayerValue value, {
    String? reason,
    bool? visible,
    bool? resumed,
  }) {
    trace('error', value, details: {
      'stage': stage,
      'reason': reason ?? (error is TimeoutException ? 'video_timeout' : 'video_player'),
      'exception': DiagnosticsStore.exceptionKind(error),
    });
    final details = <String, Object?>{
      'stage': stage,
      'reason':
          reason ??
          (error is TimeoutException ? 'video_timeout' : 'video_player'),
      'exception': DiagnosticsStore.exceptionKind(error),
      'attempt': attempt,
      'fileBytes': fileBytes,
      'width': value.size.width.isFinite ? value.size.width.toInt() : 0,
      'height': value.size.height.isFinite ? value.size.height.toInt() : 0,
      'durationMs': value.duration.inMilliseconds,
      'positionMs': value.position.inMilliseconds,
      'initialized': value.isInitialized,
      'playing': value.isPlaying,
      'buffering': value.isBuffering,
      'visible': visible,
      'resumed': resumed,
    };
    DiagnosticsStore.instance.record(
      'dart',
      operation,
      'error',
      'operation_failed',
      context: {
        'durationMs': _elapsed.elapsedMilliseconds,
        'nativeCode': error is PlatformException ? error.code : null,
        'details': details,
        'errorText': error.toString(),
        'errorDetails': value.errorDescription,
        'frames': DiagnosticsStore.safeFrames(stack),
      },
    );
    if (DiagnosticsStore.instance.isRecording && _pending.length < 4 &&
        (Platform.isAndroid || nativeLog != null)) {
      final future = _native(details, DiagnosticsStore.instance.generation);
      _pending.add(future);
      unawaited(future.whenComplete(() => _pending.remove(future)));
    }
  }

  Future<void> _native(Map<String, Object?> details, int generation) async {
    String log;
    try {
      log =
          await (nativeLog?.call() ??
                  const BridgeChannel('me.efesser.flauncher/method')
                      .invokeMethod<String>('getVideoPlaybackLog'))
              .timeout(const Duration(seconds: 4)) ??
          'Media log unavailable';
    } catch (_) {
      log = 'Media log unavailable';
    }
    if (!DiagnosticsStore.instance.isRecording ||
        generation != DiagnosticsStore.instance.generation) {
      return;
    }
    DiagnosticsStore.instance.record(
      'dart',
      'backgroundVideoNative',
      'error',
      'operation_failed',
      context: {
        'details': details,
        'errorText': log.substring(0, log.length.clamp(0, 2000)),
        if (log.length > 2000)
          'errorDetails': log.substring(2000, log.length.clamp(2000, 4000)),
      },
    );
  }
}

final _videoDiagnosticLabel = RegExp(r'^[A-Za-z0-9._-]{1,120}$');

bool isVideoDiagnosticLabel(String label) => _videoDiagnosticLabel.hasMatch(label);

/// Summarise a tiny RGBA sample, with no pixels or images in the report.
Map<String, int> summarizeVideoFrame(Uint8List rgba) {
  var opaque = 0, green = 0, redSum = 0, greenSum = 0, blueSum = 0;
  for (var i = 0; i + 3 < rgba.length; i += 4) {
    if (rgba[i + 3] < 250) continue;
    final r = rgba[i], g = rgba[i + 1], b = rgba[i + 2];
    opaque++;
    redSum += r;
    greenSum += g;
    blueSum += b;
    if (g >= 80 && g - r >= 24 && g - b >= 24) green++;
  }
  return {
    'pixels': rgba.length ~/ 4,
    'opaquePixels': opaque,
    if (opaque > 0) ...{
      'greenPercent': (green * 100 / opaque).round(),
      'meanR': redSum ~/ opaque,
      'meanG': greenSum ~/ opaque,
      'meanB': blueSum ~/ opaque,
    },
  };
}
