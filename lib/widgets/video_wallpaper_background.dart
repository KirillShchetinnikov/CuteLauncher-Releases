import 'dart:async';
import 'dart:io';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:video_player/video_player.dart';

import '../l10n/app_localizations.dart';
import '../background_video_diagnostics.dart';
import '../background_video_recovery.dart';
import '../diagnostics_store.dart';
import '../local_background_media.dart';
import '../native_wallpaper_video.dart';
import '../providers/video_folder_service.dart';
import 'action_notice.dart';

/// One silent decoder, released with the background and paused outside Home.
class VideoWallpaperBackground extends StatefulWidget {
  final File? file;
  final VideoFolderClip? clip;
  final VoidCallback? onCompleted;
  final ValueChanged<bool>? onFailure;
  final bool queueFailed;
  final WallpaperVideoImport? videoImport;
  final bool enabled;
  final String mode;
  final bool memorySaver;
  final Widget background;
  final WallpaperVideoEngine engine;
  final bool online;
  const VideoWallpaperBackground({
    super.key,
    required this.file,
    required this.enabled,
    required this.mode,
    required this.memorySaver,
    this.background = const SizedBox.shrink(),
    this.videoImport,
    this.engine = WallpaperVideoEngine.exoPlayer,
    this.online = false,
  }) : clip = null,
       onCompleted = null,
       onFailure = null,
       queueFailed = false;

  const VideoWallpaperBackground.folder({
    super.key,
    required this.clip,
    required this.enabled,
    required this.mode,
    required this.memorySaver,
    required this.background,
    required this.onCompleted,
    required this.onFailure,
    this.queueFailed = false,
    this.videoImport,
    this.engine = WallpaperVideoEngine.exoPlayer,
  }) : file = null, online = false;

  @override
  State<VideoWallpaperBackground> createState() =>
      _VideoWallpaperBackgroundState();
}

class _VideoWallpaperBackgroundState extends State<VideoWallpaperBackground>
    with WidgetsBindingObserver, SingleTickerProviderStateMixin {
  static const _channel = MethodChannel('me.efesser.flauncher/method');
  final _textureKey = GlobalKey();
  late final _outgoingOpacity = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 160),
    value: 1,
  )..addStatusListener((status) {
    if (status == AnimationStatus.dismissed) setState(_clearHeldFrame);
  });
  ui.Image? _heldFrame;
  Size? _heldSize;
  ui.Image? _poster;
  bool _posterLoaded = false;
  bool _firstFrameVisible = false;
  Timer? _firstFrameProbe;
  VideoPlayerController? _controller;
  Future<void>? _starting;
  bool _ready = false;
  bool _failed = false;
  bool _resumed = true;
  Timer? _initializationTimer;
  BackgroundVideoDiagnostics? _diagnostics;
  Timer? _traceTimer;
  BackgroundVideoDiagnostics? _sampledAttempt;
  int? _sampledGeneration;
  int _samplesTaken = 0;
  bool _recovering = false;
  bool _retried = false;
  Future<bool>? _disposal;
  bool _switching = false;
  bool _completed = false;
  String _stage = 'videoInitialize';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    DiagnosticsStore.instance.recording.addListener(_recordingChanged);
    widget.videoImport?.attach(_releaseForImport);
    widget.videoImport?.addListener(_resumeAfterImport);
    _resumed =
        WidgetsBinding.instance.lifecycleState == null ||
        WidgetsBinding.instance.lifecycleState == AppLifecycleState.resumed;
    if (widget.file != null || (widget.enabled && _resumed)) _startPlayer();
  }

  void _startPlayer() {
    if (_starting != null ||
        _switching ||
        widget.videoImport?.allowsPlayback == false) {
      return;
    }
    final clip = widget.clip;
    final uri = clip?.uri;
    final file =
        widget.file ?? (uri?.scheme == 'file' ? File.fromUri(uri!) : null);
    final source = file?.absolute.uri ?? uri;
    if (source == null) return;
    _starting = _preparePlayer(source, file, clip).whenComplete(() {
      _starting = null;
    });
  }

  Future<ui.Image?> _loadPoster(Uri source, VideoFolderClip? clip) async {
    try {
      final bytes = await _channel.invokeMethod<Uint8List>(
        'readWallpaperVideoFrame',
        {
          'uri': source.toString(),
          'modified': clip?.modified,
          'size': clip?.size,
        },
      );
      if (bytes == null) return null;
      final codec = await ui.instantiateImageCodec(bytes);
      try {
        return (await codec.getNextFrame()).image;
      } finally {
        codec.dispose();
      }
    } catch (_) {
      return null;
    }
  }

  Future<void> _preparePlayer(
    Uri source,
    File? file,
    VideoFolderClip? clip,
  ) async {
    if (widget.videoImport case final videoImport?) {
      // The previous wallpaper may be disposing as this widget mounts.
      await Future<void>.value();
      if (!await videoImport.waitForReleases() || !mounted || _switching ||
          !videoImport.allowsPlayback) {
        return;
      }
    }
    if (!_posterLoaded) {
      final load = _loadPoster(source, clip);
      // Frame extraction can occupy the same hardware decoder as validation.
      unawaited(widget.videoImport?.trackRelease(load.then((_) => true)));
      final poster = await load;
      if (!mounted || _switching) {
        poster?.dispose();
        return;
      }
      _posterLoaded = true;
      if (poster != null) setState(() => _poster = poster);
    }
    if (widget.videoImport?.allowsPlayback == false ||
        (clip != null && (!widget.enabled || !_resumed))) {
      return;
    }
    var engine = widget.engine;
    if (engine != WallpaperVideoEngine.exoPlayer) {
      final accelerated = await NativeWallpaperVideoController.hasAcceleratedWindow();
      if (!mounted || _switching || widget.videoImport?.allowsPlayback == false) {
        return;
      }
      if (!accelerated) engine = WallpaperVideoEngine.exoPlayer;
    }
    _firstFrameVisible = false;
    final diagnostics = _diagnostics = BackgroundVideoDiagnostics(
      'backgroundVideoPlayback',
      source: clip != null ? 'folder' : widget.online ? 'aerial' : 'local',
      requestedEngine: widget.engine.name,
      actualEngine: engine.name,
      inputScheme: source.scheme == 'content' ? 'content' : 'file',
    );
    if (clip != null && clip.size > 0) diagnostics.fileBytes = clip.size;
    _stage = 'videoInitialize';
    final options = VideoPlayerOptions(
      mixWithOthers: true,
      // Lifecycle is owned here so plugin auto-resume cannot restart a hidden Home.
      allowBackgroundPlayback: true,
      preventsDisplaySleepDuringVideoPlayback: false,
    );
    final controller = _controller = switch (engine) {
      WallpaperVideoEngine.exoPlayer => file == null
          ? VideoPlayerController.contentUri(source, videoPlayerOptions: options)
          : VideoPlayerController.file(file, videoPlayerOptions: options),
      final selected => NativeWallpaperVideoController(source, selected),
    };
    diagnostics.trace('open', controller.value);
    if (controller is NativeWallpaperVideoController) setState(() {});
    _disposal = null;
    controller.addListener(_onValue);
    if (file != null) unawaited(diagnostics.inspect(file));
    _initializationTimer = Timer(
      const Duration(seconds: 20),
      () => _fail(
        TimeoutException('Video initialization exceeded 20 seconds'),
        StackTrace.current,
        controller,
      ),
    );
    unawaited(_initialize(controller));
  }

  bool _active(VideoPlayerController controller) =>
      mounted &&
      !_failed &&
      !_switching &&
      !_recovering &&
      identical(controller, _controller);

  Future<void> _initialize(VideoPlayerController controller) async {
    try {
      await controller.initialize();
      if (!_active(controller)) return;
      _diagnostics?.trace('ready', controller.value);
      _initializationTimer?.cancel();
      if (widget.clip != null) {
        _stage = 'videoMetadata';
        validateBackgroundVideoMetadata(controller.value);
      }
      _stage = 'videoConfigure';
      await controller.setVolume(0);
      if (!_active(controller)) return;
      await controller.setLooping(widget.onCompleted == null);
      if (!_active(controller)) return;
      setState(() => _ready = true);
      await _syncPlayback();
      if (_retried && _active(controller)) {
        recordBackgroundVideoRecovery(_diagnostics!.attempt, 'succeeded');
      }
    } catch (error, stack) {
      if (_active(controller)) {
        _initializationTimer?.cancel();
        _fail(error, stack, controller);
      }
    }
  }

  void _onValue() {
    final controller = _controller;
    if (controller == null || !_active(controller)) return;
    if ((_ready || _stage != 'videoInitialize') && controller.value.hasError) {
      _fail(
        StateError(
          controller.value.errorDescription ?? 'Video playback failed',
        ),
        StackTrace.current,
        controller,
      );
    } else if (_ready &&
        !_completed &&
        controller.value.isCompleted &&
        widget.onCompleted != null) {
      _completed = true;
      widget.onCompleted!();
    } else if (controller is NativeWallpaperVideoController &&
        _ready &&
        controller.hasFrame != _firstFrameVisible) {
      if (controller.hasFrame) {
        _firstFrameProbe?.cancel();
        _showLiveFrame();
      } else {
        setState(() => _firstFrameVisible = false);
        if (widget.enabled && _resumed) _awaitNativeFrame(controller);
      }
    }
  }

  void _fail(Object error, StackTrace stack, VideoPlayerController controller) {
    if (!_active(controller)) return;
    _diagnostics!.failure(
      _stage,
      error,
      stack,
      controller.value,
      visible: widget.enabled,
      resumed: _resumed,
    );
    final mayRetry = controller is! NativeWallpaperVideoController &&
        !_retried && canRecoverBackgroundVideo(_stage);
    _initializationTimer?.cancel();
    _firstFrameProbe?.cancel();
    _cancelTraceSample();
    final generation = DiagnosticsStore.instance.generation;
    if (DiagnosticsStore.instance.isRecording) {
      unawaited(_diagnostics!.tracePlatform(controller.value, generation));
    }
    controller.removeListener(_onValue);
    setState(() {
      _ready = false;
      _recovering = true;
      if (_poster != null) _clearHeldFrame();
    });
    unawaited(_recover(controller, mayRetry));
  }

  Future<void> _recover(VideoPlayerController controller, bool mayRetry) async {
    final diagnostics = _diagnostics!;
    final released = await _disposePlayer(controller);
    if (!mounted || _switching || !identical(_controller, controller)) return;
    if (mayRetry &&
        released &&
        await enableBackgroundVideoRecovery(diagnostics.attempt)) {
      if (!mounted || _switching || !identical(_controller, controller)) return;
      _retried = true;
      _recovering = false;
      _startPlayer();
      return;
    }
    if (!mounted || _switching || !identical(_controller, controller)) return;
    if (_retried) recordBackgroundVideoRecovery(diagnostics.attempt, 'failed');
    setState(() {
      _failed = true;
      _recovering = false;
    });
    final onFailure = widget.onFailure;
    if (onFailure != null) {
      onFailure(released);
      return;
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        showActionNotice(
          context,
          AppLocalizations.of(context)!.backgroundVideoCodecError,
          error: true,
        );
      }
    });
  }

  Future<void> _syncPlayback() async {
    if (_switching) return;
    if (_controller == null && !_failed && widget.enabled && _resumed) {
      _startPlayer();
      return;
    }
    final controller = _controller;
    if (controller == null || !_ready || _completed || !_active(controller)) {
      return;
    }
    try {
      final looping = widget.onCompleted == null;
      if (controller.value.isLooping != looping) {
        _stage = 'videoConfigure';
        await controller.setLooping(looping);
        if (!_active(controller) || _completed) return;
      }
      if (widget.enabled && _resumed) {
        _stage = 'videoPlay';
        await controller.play();
        if (!_active(controller)) return;
        _diagnostics?.trace('play', controller.value);
        _scheduleTraceSample(controller);
        if (controller is NativeWallpaperVideoController) {
          _awaitNativeFrame(controller);
        } else {
          _probeFirstFrame(controller);
        }
      } else {
        _firstFrameProbe?.cancel();
        _cancelTraceSample();
        _stage = 'videoPause';
        await controller.pause();
      }
    } catch (error, stack) {
      _fail(error, stack, controller);
    }
  }

  void _recordingChanged() {
    _cancelTraceSample();
    setState(() {});
    final controller = _controller;
    if (controller != null && _ready && controller.value.isPlaying) {
      if (DiagnosticsStore.instance.isRecording) {
        _diagnostics?.trace('alreadyPlaying', controller.value,
            details: {'frameObserved': _firstFrameVisible});
      }
      _scheduleTraceSample(controller);
    }
  }

  void _cancelTraceSample() {
    _traceTimer?.cancel();
    _traceTimer = null;
  }

  void _scheduleTraceSample(VideoPlayerController controller) {
    final attempt = _diagnostics;
    final store = DiagnosticsStore.instance;
    final generation = store.generation;
    bool active() => store.isRecording && store.generation == generation &&
        _active(controller) && widget.enabled && _resumed;
    if (attempt == null || !active() || _traceTimer != null) return;
    if (attempt != _sampledAttempt || generation != _sampledGeneration) {
      _sampledAttempt = attempt;
      _sampledGeneration = generation;
      _samplesTaken = 0;
    }
    if (_samplesTaken >= 4) return;
    late final Timer timer;
    timer = _traceTimer = Timer(Duration(milliseconds: _samplesTaken == 0 ? 350 : 900), () async {
      if (!active()) {
        if (identical(_traceTimer, timer)) _traceTimer = null;
        return;
      }
      final sample = await _traceFrame(controller);
      if (!identical(_traceTimer, timer)) return;
      _traceTimer = null;
      if (!active()) return;
      _samplesTaken++;
      final frame = sample['frame'];
      attempt.trace('sample', controller.value, generation: generation, details: {
        'sample': _samplesTaken,
        'frameObserved': _firstFrameVisible ||
            (frame is Map<String, int> && (frame['opaquePixels'] ?? 0) > 0),
        ...sample,
      });
      if (_samplesTaken == 1) {
        unawaited(attempt.tracePlatform(controller.value, generation));
      }
      _scheduleTraceSample(controller);
    });
  }

  Future<Map<String, Object?>> _traceFrame(VideoPlayerController controller) async {
    if (controller is NativeWallpaperVideoController) {
      return controller.diagnosticSample();
    }
    final frame = await _captureFrame(12);
    if (frame == null) return {'frameStatus': 'unavailable'};
    try {
      final data = await frame.toByteData(format: ui.ImageByteFormat.rawRgba);
      return data == null
          ? {'frameStatus': 'unavailable'}
          : {'frame': summarizeVideoFrame(data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes))};
    } catch (_) {
      return {'frameStatus': 'unavailable'};
    } finally {
      frame.dispose();
    }
  }

  @override
  void didUpdateWidget(covariant VideoWallpaperBackground oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!identical(oldWidget.videoImport, widget.videoImport)) {
      oldWidget.videoImport?.detach(_releaseForImport);
      oldWidget.videoImport?.removeListener(_resumeAfterImport);
      widget.videoImport?.attach(_releaseForImport);
      widget.videoImport?.addListener(_resumeAfterImport);
    }
    if (!oldWidget.queueFailed && widget.queueFailed) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && widget.queueFailed) {
          showActionNotice(
            context,
            AppLocalizations.of(context)!.mediaFolderError,
            error: true,
          );
        }
      });
    }
    if (oldWidget.queueFailed && !widget.queueFailed && widget.clip == null) {
      _clearPoster();
    }
    if (oldWidget.engine != widget.engine ||
        oldWidget.file?.path != widget.file?.path ||
        !identical(oldWidget.clip, widget.clip)) {
      final previous = oldWidget.clip;
      final current = widget.clip;
      final controller = _controller;
      if (oldWidget.engine == widget.engine &&
          previous != null &&
          current != null &&
          _sameFile(previous, current) &&
          controller != null &&
          _ready &&
          _active(controller)) {
        unawaited(_restartClip(controller, current));
      } else {
        unawaited(_switchClip());
      }
    } else if (oldWidget.enabled != widget.enabled ||
        (oldWidget.onCompleted == null) != (widget.onCompleted == null)) {
      unawaited(_syncPlayback());
    }
  }

  bool _sameFile(VideoFolderClip a, VideoFolderClip b) =>
      a.uri == b.uri && a.modified == b.modified && a.size == b.size;

  Future<void> _restartClip(
    VideoPlayerController controller,
    VideoFolderClip clip,
  ) async {
    _switching = true;
    try {
      await controller.seekTo(Duration.zero);
    } catch (error, stack) {
      _switching = false;
      _fail(error, stack, controller);
      return;
    }
    _switching = false;
    if (!mounted || !identical(_controller, controller)) return;
    final next = widget.clip;
    if (next == null || !_sameFile(clip, next)) {
      await _switchClip();
      return;
    }
    _completed = false;
    await _syncPlayback();
  }

  Future<ui.Image?> _captureFrame(int maxEdge) async {
    final boundary = _textureKey.currentContext?.findRenderObject();
    if (boundary is! RenderRepaintBoundary ||
        !boundary.hasSize ||
        boundary.size.isEmpty) {
      return null;
    }
    final size = boundary.size;
    var expired = false;
    try {
      // Rasterization may complete after Home has been hidden.
      return await boundary.toImage(
        pixelRatio: math.min(1, maxEdge / math.max(size.width, size.height)),
      ).then<ui.Image?>((image) {
        if (!expired) return image;
        image.dispose();
        return null;
      }).timeout(const Duration(milliseconds: 160), onTimeout: () {
        expired = true;
        return null;
      });
    } catch (_) {
      return null;
    }
  }

  void _probeFirstFrame(VideoPlayerController controller, [int attempt = 0]) {
    _firstFrameProbe?.cancel();
    bool needsFrame() =>
        _active(controller) &&
        widget.enabled &&
        _resumed &&
        (_heldFrame != null || (_poster != null && !_firstFrameVisible)) &&
        !_outgoingOpacity.isAnimating;
    if (!needsFrame()) return;
    _firstFrameProbe = Timer(const Duration(milliseconds: 32), () async {
      final frame = await _captureFrame(4);
      bool visible = false;
      if (frame != null) {
        try {
          final rgba = await frame.toByteData(
            format: ui.ImageByteFormat.rawRgba,
          );
          // A texture with no frame is transparent. A black video frame is opaque.
          visible =
              rgba != null && rgba.lengthInBytes >= 4 && rgba.getUint8(3) != 0;
        } catch (_) {
          // Retry when the texture becomes drawable.
        } finally {
          frame.dispose();
        }
      }
      if (!mounted || !needsFrame()) return;
      if (visible) {
        _showLiveFrame();
      } else if (attempt < 59) {
        _probeFirstFrame(controller, attempt + 1);
      } else if (_heldFrame != null) {
        _fail(
          TimeoutException('No drawable video frame after initialization'),
          StackTrace.current,
          controller,
        );
      }
    });
  }

  void _awaitNativeFrame(NativeWallpaperVideoController controller) {
    _firstFrameProbe?.cancel();
    if (!_active(controller) || !widget.enabled || !_resumed) return;
    if (controller.hasFrame) {
      if (!_firstFrameVisible) _showLiveFrame();
      return;
    }
    _firstFrameProbe = Timer(const Duration(seconds: 5), () {
      if (_active(controller) && widget.enabled && _resumed && !controller.hasFrame) {
        _fail(TimeoutException('TextureView did not receive a video frame'), StackTrace.current, controller);
      }
    });
  }

  void _showLiveFrame() {
    if (_controller case final controller?) {
      _diagnostics?.trace('firstFrame', controller.value);
    }
    final fade = _heldFrame != null && !widget.memorySaver &&
        !MediaQuery.disableAnimationsOf(context);
    setState(() {
      _firstFrameVisible = true;
      if (!fade) _clearHeldFrame();
    });
    if (fade) _outgoingOpacity.reverse();
  }

  void _clearHeldFrame() {
    _heldFrame?.dispose();
    _heldFrame = null;
    _heldSize = null;
  }

  void _clearPoster() {
    _poster?.dispose();
    _poster = null;
    _posterLoaded = false;
  }

  Future<void> _switchClip() async {
    if (_switching) return;
    _switching = true;
    _firstFrameProbe?.cancel();
    _cancelTraceSample();
    _initializationTimer?.cancel();
    if (_starting case final starting?) await starting;
    if (!mounted) return;
    final controller = _controller;
    if (_ready &&
        controller != null &&
        widget.clip != null &&
        widget.enabled &&
        _resumed &&
        (_heldFrame == null || _outgoingOpacity.isAnimating)) {
      final frame = controller is NativeWallpaperVideoController
          ? _poster?.clone()
          : await _captureFrame(widget.memorySaver ? 480 : 768);
      if (!mounted || !identical(_controller, controller)) {
        frame?.dispose();
        _switching = false;
        return;
      }
      if (frame != null) {
        _clearHeldFrame();
        _heldFrame = frame;
        _heldSize = controller.value.size;
        _outgoingOpacity.value = 1;
      }
    }
    setState(() {
      _ready = false;
      if (widget.clip == null) _clearHeldFrame();
    });
    if (controller != null) {
      controller.removeListener(_onValue);
      final released = await _disposePlayer(controller);
      if (!mounted) return;
      if (!released) {
        _switching = false;
        _failed = true;
        widget.onFailure?.call(false);
        return;
      }
    }
    _controller = null;
    _switching = false;
    _failed = false;
    _recovering = false;
    _retried = false;
    _completed = false;
    if (!widget.queueFailed || widget.clip != null) setState(_clearPoster);
    if (widget.enabled && _resumed) _startPlayer();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _resumed = state == AppLifecycleState.resumed;
    unawaited(_syncPlayback());
  }

  @override
  void dispose() {
    _firstFrameProbe?.cancel();
    _cancelTraceSample();
    DiagnosticsStore.instance.recording.removeListener(_recordingChanged);
    _outgoingOpacity.dispose();
    _clearHeldFrame();
    _clearPoster();
    WidgetsBinding.instance.removeObserver(this);
    widget.videoImport?.detach(_releaseForImport);
    widget.videoImport?.removeListener(_resumeAfterImport);
    _initializationTimer?.cancel();
    final controller = _controller;
    if (controller != null) {
      controller.removeListener(_onValue);
      unawaited(_disposePlayer(controller));
    }
    super.dispose();
  }

  Future<bool> _releaseForImport() async {
    final controller = _controller;
    if (controller == null) return true;
    _initializationTimer?.cancel();
    _firstFrameProbe?.cancel();
    _cancelTraceSample();
    controller.removeListener(_onValue);
    setState(() {
      _controller = null;
      _ready = false;
      _recovering = false;
      _retried = false;
      _completed = false;
      _clearHeldFrame();
    });
    return _disposePlayer(controller);
  }

  void _resumeAfterImport() {
    // Let a successfully applied wallpaper replace this widget first.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && widget.videoImport?.allowsPlayback == true) {
        unawaited(_syncPlayback());
      }
    });
    WidgetsBinding.instance.ensureVisualUpdate();
  }

  Future<bool> _disposePlayer(VideoPlayerController controller) {
    if (_disposal case final pending?) return pending;
    final disposal = _releasePlayer(controller);
    return _disposal = widget.videoImport?.trackRelease(disposal) ?? disposal;
  }

  Future<bool> _releasePlayer(VideoPlayerController controller) async {
    final diagnostics = _diagnostics!;
    try {
      await controller.dispose().timeout(const Duration(seconds: 3));
      diagnostics.trace('released', controller.value);
      return true;
    } catch (error, stack) {
      diagnostics.failure('videoDispose', error, stack, controller.value);
      return false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = _controller;
    final native = controller is NativeWallpaperVideoController && !_failed
        ? controller
        : null;
    final playing = controller != null && _ready && !_failed;
    final held = _heldFrame;
    final poster = !playing || !_firstFrameVisible ? _poster : null;
    if (native == null && !playing && held == null && poster == null) {
      return widget.background;
    }
    return IgnorePointer(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final viewport = constraints.biggest;
          Widget artwork(
            Size size,
            Widget Function(bool) video, {
            bool showBackground = true,
          }) {
            Widget fitted(BoxFit fit, {bool primary = false}) =>
                SizedBox.expand(
                  child: FittedBox(
                    fit: fit,
                    clipBehavior: Clip.hardEdge,
                    child: SizedBox(
                      width: size.width,
                      height: size.height,
                      child: video(primary),
                    ),
                  ),
                );
            final coversViewport =
                viewport.isFinite &&
                viewport.height > 0 &&
                (viewport.aspectRatio - size.aspectRatio).abs() < 1e-9;
            final blurred = widget.mode == 'blurred' && !widget.memorySaver;
            return Stack(
              fit: StackFit.expand,
              children: [
                if (showBackground &&
                    widget.mode != 'cover' &&
                    !coversViewport &&
                    !blurred)
                  widget.background,
                if (blurred && !coversViewport)
                  ClipRect(
                    child: ImageFiltered(
                      imageFilter: ui.ImageFilter.blur(sigmaX: 20, sigmaY: 20),
                      child: fitted(BoxFit.cover),
                    ),
                  ),
                fitted(
                  widget.mode == 'cover' ? BoxFit.cover : BoxFit.contain,
                  primary: true,
                ),
              ],
            );
          }

          Widget still(ui.Image image) => RawImage(
            image: image,
            fit: BoxFit.fill,
            filterQuality: FilterQuality.low,
          );
          final nativeSourceSize = native?.value.size;
          final nativeSize = nativeSourceSize != null && !nativeSourceSize.isEmpty
              ? applyBoxFit(BoxFit.contain, nativeSourceSize, viewport).destination
              : viewport;
          return Stack(
            fit: StackFit.expand,
            children: [
              if (native == null && poster != null && held == null)
                artwork(
                  Size(poster.width.toDouble(), poster.height.toDouble()),
                  (_) => still(poster),
                ),
              if (native != null)
                artwork(nativeSize, (primary) {
                  if (primary) return native.buildView();
                  final frame = _poster;
                  return frame == null ? widget.background : still(frame);
                })
              else if (playing)
                artwork(controller.value.size, (primary) {
                  final video = VideoPlayer(controller);
                  return primary && (widget.file == null || _poster != null ||
                          DiagnosticsStore.instance.isRecording)
                      ? RepaintBoundary(key: _textureKey, child: video)
                      : video;
                }, showBackground: poster == null || held != null),
              if (native != null && poster != null && held == null)
                artwork(
                  Size(poster.width.toDouble(), poster.height.toDouble()),
                  (_) => still(poster),
                  showBackground: false,
                ),
              if (held != null)
                FadeTransition(
                  opacity: _outgoingOpacity,
                  child: artwork(
                    _heldSize!,
                    (_) => still(held),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}
