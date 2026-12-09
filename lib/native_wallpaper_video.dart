import 'dart:async';

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:video_player/video_player.dart';

import 'background_video_diagnostics.dart';

enum WallpaperVideoEngine {
  exoPlayer('ExoPlayer'),
  mediaPlayer('MediaPlayer'),
  mediaCodec('MediaCodec');

  const WallpaperVideoEngine(this.label);
  final String label;

  static const preferenceKey = 'wallpaper_video_engine';

  static WallpaperVideoEngine fromPreference(String? value) => values.firstWhere(
    (engine) => engine.name == value,
    orElse: () => exoPlayer,
  );
}

/// Adapts the native TextureView events to the shared wallpaper player state.
class NativeWallpaperVideoController extends VideoPlayerController {
  static const _viewType = 'cutelauncher/wallpaper_video';
  static const _host = MethodChannel('me.efesser.flauncher/method');
  final Uri source;
  final WallpaperVideoEngine engine;
  final _viewReady = Completer<MethodChannel?>();
  MethodChannel? _channel;
  bool _closed = false;
  bool hasFrame = false;

  NativeWallpaperVideoController(this.source, this.engine) : super.contentUri(source);

  static Future<bool> hasAcceleratedWindow() async {
    try {
      return await _host.invokeMethod<bool>('wallpaperVideoWindowReady') == true;
    } on PlatformException {
      return false;
    } on MissingPluginException {
      return false;
    }
  }

  static Future<bool> applyWindow() async =>
      await _host.invokeMethod<bool>('applyWallpaperVideoWindow') == true;

  Widget buildView() => PlatformViewLink(
    key: ObjectKey(this),
    viewType: _viewType,
    surfaceFactory: (_, controller) => AndroidViewSurface(
      controller: controller as AndroidViewController,
      hitTestBehavior: PlatformViewHitTestBehavior.transparent,
      gestureRecognizers: const {},
    ),
    onCreatePlatformView: (params) =>
        // TextureView needs an Android hardware canvas to consume decoder buffers.
        PlatformViewsService.initExpensiveAndroidView(
          id: params.id,
          viewType: _viewType,
          layoutDirection: TextDirection.ltr,
          creationParamsCodec: const StandardMessageCodec(),
          creationParams: {'uri': source.toString(), 'engine': engine.name},
        )
          ..addOnPlatformViewCreatedListener(params.onPlatformViewCreated)
          ..addOnPlatformViewCreatedListener(_attach)
          ..create(),
  );

  void _attach(int id) {
    if (_closed) return;
    final channel = _channel = MethodChannel('$_viewType/$id');
    channel.setMethodCallHandler((call) async {
      if (_closed) return;
      switch (call.method) {
        case 'frame':
          hasFrame = true;
          notifyListeners();
        case 'surfaceLost':
          hasFrame = false;
          notifyListeners();
        case 'completed':
          value = value.copyWith(isCompleted: true, isPlaying: false);
        case 'error':
          value = value.copyWith(errorDescription: call.arguments as String);
      }
    });
    _viewReady.complete(channel);
  }

  @override
  Future<void> initialize() async {
    final channel = await _viewReady.future;
    if (channel == null || _closed) return;
    final metadata = await channel.invokeMapMethod<String, int>('initialize');
    if (_closed || metadata == null) return;
    value = nativeWallpaperVideoMetadata(metadata);
  }

  @override
  Future<void> setVolume(double volume) async {
    if (!_closed) value = value.copyWith(volume: 0);
  }

  @override
  Future<void> setLooping(bool looping) async {
    await _channel?.invokeMethod<void>('loop', looping);
    if (!_closed) value = value.copyWith(isLooping: looping);
  }

  @override
  Future<void> play() async {
    await _channel?.invokeMethod<void>('play');
    if (!_closed && !value.isCompleted) value = value.copyWith(isPlaying: true);
  }

  @override
  Future<void> pause() async {
    await _channel?.invokeMethod<void>('pause');
    if (!_closed) value = value.copyWith(isPlaying: false);
  }

  @override
  Future<void> seekTo(Duration position) async {
    await _channel?.invokeMethod<void>('seek', position.inMilliseconds);
    if (!_closed) value = value.copyWith(position: position, isCompleted: false);
  }

  Future<Map<String, Object?>> diagnosticSample() async {
    try {
      final sample = await _channel
          ?.invokeMapMethod<String, dynamic>('diagnosticSample')
          .timeout(const Duration(milliseconds: 650));
      if (sample == null) return {'frameStatus': 'unavailable'};
      final pixels = sample['rgba'];
      final codec = sample['decoder'];
      final mime = sample['videoMime'];
      return {
        for (final key in ['positionMs', 'mediaFrames', 'mediaDropped'])
          if (sample[key] case final int value when value >= 0) key: value,
        for (final key in ['textureUpdated', 'hardwareAccelerated'])
          if (sample[key] case final bool value) key: value,
        if (codec is String && isVideoDiagnosticLabel(codec)) 'decoder': codec,
        if (mime is String && mime.startsWith('video/') &&
            isVideoDiagnosticLabel(mime.substring(6))) 'videoMime': mime,
        if (pixels is Uint8List && pixels.length == 12 * 8 * 4)
          'frame': summarizeVideoFrame(pixels)
        else
          'frameStatus': 'unavailable',
      };
    } catch (_) {
      return {'frameStatus': 'unavailable'};
    }
  }

  @override
  Future<void> dispose() async {
    if (_closed) return;
    _closed = true;
    if (!_viewReady.isCompleted) _viewReady.complete(null);
    final channel = _channel;
    channel?.setMethodCallHandler(null);
    try {
      await channel?.invokeMethod<void>('dispose');
    } on MissingPluginException {
      // The platform view only detaches its handler after releasing the decoder.
    } finally {
      await super.dispose();
    }
  }
}

VideoPlayerValue nativeWallpaperVideoMetadata(Map<String, int> metadata) =>
    VideoPlayerValue(
      size: Size(
        (metadata['width'] ?? 0).toDouble(),
        (metadata['height'] ?? 0).toDouble(),
      ),
      duration: Duration(milliseconds: metadata['duration'] ?? 0),
      isInitialized: true,
    );
