import 'dart:async';
import 'dart:io';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:video_player/video_player.dart';

import '../l10n/app_localizations.dart';
import '../background_video_diagnostics.dart';
import '../background_video_recovery.dart';
import '../local_background_media.dart';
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
  const VideoWallpaperBackground({
    super.key,
    required this.file,
    required this.enabled,
    required this.mode,
    required this.memorySaver,
    this.background = const SizedBox.shrink(),
    this.videoImport,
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
  }) : file = null;

  @override
  State<VideoWallpaperBackground> createState() =>
      _VideoWallpaperBackgroundState();
}

class _VideoWallpaperBackgroundState extends State<VideoWallpaperBackground>
    with WidgetsBindingObserver, SingleTickerProviderStateMixin {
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
  Timer? _firstFrameProbe;
  VideoPlayerController? _controller;
  bool _ready = false;
  bool _failed = false;
  bool _resumed = true;
  Timer? _initializationTimer;
  BackgroundVideoDiagnostics? _diagnostics;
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
    widget.videoImport?.attach(_releaseForImport);
    widget.videoImport?.addListener(_resumeAfterImport);
    _resumed =
        WidgetsBinding.instance.lifecycleState == null ||
        WidgetsBinding.instance.lifecycleState == AppLifecycleState.resumed;
    if (widget.file != null || (widget.enabled && _resumed)) _startPlayer();
  }

  void _startPlayer() {
    if (widget.videoImport?.allowsPlayback == false) return;
    final uri = widget.clip?.uri;
    final file =
        widget.file ?? (uri?.scheme == 'file' ? File.fromUri(uri!) : null);
    if (uri == null && file == null) return;
    final diagnostics = _diagnostics = BackgroundVideoDiagnostics(
      'backgroundVideoPlayback',
    );
    _stage = 'videoInitialize';
    final options = VideoPlayerOptions(
      mixWithOthers: true,
      // Lifecycle is owned here so plugin auto-resume cannot restart a hidden Home.
      allowBackgroundPlayback: true,
      preventsDisplaySleepDuringVideoPlayback: false,
    );
    final controller = _controller = file == null
        ? VideoPlayerController.contentUri(uri!, videoPlayerOptions: options)
        : VideoPlayerController.file(file, videoPlayerOptions: options);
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
    final mayRetry = !_retried && canRecoverBackgroundVideo(_stage);
    _initializationTimer?.cancel();
    _firstFrameProbe?.cancel();
    controller.removeListener(_onValue);
    setState(() {
      _ready = false;
      _recovering = true;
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
        _probeFirstFrame(controller);
      } else {
        _firstFrameProbe?.cancel();
        _stage = 'videoPause';
        await controller.pause();
      }
    } catch (error, stack) {
      _fail(error, stack, controller);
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
    if (oldWidget.file?.path != widget.file?.path || !identical(oldWidget.clip, widget.clip)) {
      final previous = oldWidget.clip;
      final current = widget.clip;
      final controller = _controller;
      if (previous != null && current != null &&
          _sameFile(previous, current) &&
          controller != null && _ready && _active(controller)) {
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
    if (_heldFrame == null || !_active(controller) || !widget.enabled ||
        !_resumed || _outgoingOpacity.isAnimating) {
      return;
    }
    _firstFrameProbe = Timer(const Duration(milliseconds: 32), () async {
      final frame = await _captureFrame(4);
      bool visible = false;
      if (frame != null) {
        try {
          final rgba = await frame.toByteData(format: ui.ImageByteFormat.rawRgba);
          // A texture with no frame is transparent. A black video frame is opaque.
          visible = rgba != null && rgba.lengthInBytes >= 4 &&
              rgba.getUint8(3) != 0;
        } catch (_) {
          // Retry when the texture becomes drawable.
        } finally {
          frame.dispose();
        }
      }
      if (!mounted || !_active(controller) || _heldFrame == null ||
          !widget.enabled || !_resumed || _outgoingOpacity.isAnimating) {
        return;
      }
      if (visible) {
        if (MediaQuery.disableAnimationsOf(context) || widget.memorySaver) {
          setState(_clearHeldFrame);
        } else {
          _outgoingOpacity.reverse();
        }
      } else if (attempt < 59) {
        _probeFirstFrame(controller, attempt + 1);
      } else {
        _fail(
          TimeoutException('No drawable video frame after initialization'),
          StackTrace.current,
          controller,
        );
      }
    });
  }

  void _clearHeldFrame() {
    _heldFrame?.dispose();
    _heldFrame = null;
    _heldSize = null;
  }

  Future<void> _switchClip() async {
    if (_switching) return;
    _switching = true;
    _firstFrameProbe?.cancel();
    _initializationTimer?.cancel();
    final controller = _controller;
    if (_ready && controller != null && widget.clip != null && widget.enabled &&
        _resumed && (_heldFrame == null || _outgoingOpacity.isAnimating)) {
      final frame = await _captureFrame(widget.memorySaver ? 480 : 768);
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
    _outgoingOpacity.dispose();
    _clearHeldFrame();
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
      return true;
    } catch (error, stack) {
      diagnostics.failure('videoDispose', error, stack, controller.value);
      return false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = _controller;
    final playing = controller != null && _ready && !_failed;
    final held = _heldFrame;
    if (!playing && held == null) return widget.background;
    return IgnorePointer(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final viewport = constraints.biggest;
          Widget artwork(Size size, Widget Function(bool) video) {
            Widget fitted(BoxFit fit, {bool primary = false}) => SizedBox.expand(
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
            final coversViewport = viewport.isFinite && viewport.height > 0 &&
                (viewport.aspectRatio - size.aspectRatio).abs() < 1e-9;
            final blurred = widget.mode == 'blurred' && !widget.memorySaver;
            return Stack(
              fit: StackFit.expand,
              children: [
                if (widget.mode != 'cover' && !coversViewport && !blurred)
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
          return Stack(
            fit: StackFit.expand,
            children: [
              if (playing)
                artwork(controller.value.size, (primary) {
                  final video = VideoPlayer(controller);
                  return primary && widget.file == null
                      ? RepaintBoundary(key: _textureKey, child: video)
                      : video;
                }),
              if (held != null)
                FadeTransition(
                  opacity: _outgoingOpacity,
                  child: artwork(_heldSize!, (_) => RawImage(
                    image: held,
                    fit: BoxFit.fill,
                    filterQuality: FilterQuality.low,
                  )),
                ),
            ],
          );
        },
      ),
    );
  }
}
