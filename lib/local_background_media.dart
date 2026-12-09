import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:video_player/video_player.dart';

import 'background_video_diagnostics.dart';
import 'background_video_recovery.dart';
import 'native_wallpaper_video.dart';

const maximumBackgroundVideoBytes = 256 * 1024 * 1024;

enum BackgroundMediaKind { image, video }

enum BackgroundMediaFailure { format, videoSize, videoResolution, videoCodec }

class BackgroundMediaException implements Exception {
  final BackgroundMediaFailure reason;
  const BackgroundMediaException(this.reason);
}

/// Gives the staged-file validator the decoder before it checks a replacement.
class WallpaperVideoImport extends ChangeNotifier {
  final _players = <Future<bool> Function()>{};
  final _releases = <Future<bool>>{};
  Completer<void>? _validation;
  bool _releaseFailed = false;
  bool _disposed = false;

  bool get allowsPlayback => _validation == null && !_releaseFailed;

  void attach(Future<bool> Function() release) => _players.add(release);
  void detach(Future<bool> Function() release) => _players.remove(release);

  Future<bool> trackRelease(Future<bool> release) async {
    _releases.add(release);
    final released = await release;
    if (!released) _releaseFailed = true;
    _releases.remove(release);
    return released;
  }

  Future<bool> waitForReleases() async {
    while (_releases.isNotEmpty) {
      if ((await Future.wait(_releases.toList())).contains(false)) return false;
    }
    return !_releaseFailed;
  }

  Future<void> begin() async {
    while (_validation != null) {
      await _validation!.future;
    }
    if (_disposed) {
      throw const BackgroundMediaException(BackgroundMediaFailure.videoCodec);
    }
    _validation = Completer<void>();
    final releases = {
      ..._releases,
      for (final release in _players.toList()) release(),
    };
    if ((await Future.wait(releases)).contains(false) || _releaseFailed) {
      throw const BackgroundMediaException(BackgroundMediaFailure.videoCodec);
    }
  }

  void end() {
    _validation?.complete();
    _validation = null;
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    end();
    super.dispose();
  }
}

/// Inspect content, not provider MIME metadata or a filename extension.
BackgroundMediaKind backgroundMediaKind(List<int> bytes) {
  bool starts(List<int> signature, [int offset = 0]) =>
      bytes.length >= offset + signature.length &&
      List.generate(
        signature.length,
        (i) => bytes[offset + i] == signature[i],
      ).every((v) => v);
  if (starts([0xFF, 0xD8, 0xFF]) ||
      starts([0x89, 0x50, 0x4E, 0x47, 13, 10, 26, 10]) ||
      starts([71, 73, 70, 56]) ||
      starts([66, 77]) ||
      (starts([82, 73, 70, 70]) && starts([87, 69, 66, 80], 8))) {
    return BackgroundMediaKind.image;
  }
  if (starts([102, 116, 121, 112], 4) || starts([0x1A, 0x45, 0xDF, 0xA3])) {
    return BackgroundMediaKind.video;
  }
  throw const BackgroundMediaException(BackgroundMediaFailure.format);
}

void validateBackgroundVideoMetadata(VideoPlayerValue value) {
  final size = value.size;
  if (size.isEmpty || value.duration <= Duration.zero) {
    throw const BackgroundMediaException(BackgroundMediaFailure.videoCodec);
  }
  if (size.longestSide > 3840 || size.shortestSide > 2160) {
    throw const BackgroundMediaException(
      BackgroundMediaFailure.videoResolution,
    );
  }
}

Future<void> validateBackgroundVideo(
  File file, {
  WallpaperVideoImport? videoImport,
  bool checkPlayback = false,
  WallpaperVideoEngine engine = WallpaperVideoEngine.exoPlayer,
}) async {
  if (await file.length() > maximumBackgroundVideoBytes) {
    throw const BackgroundMediaException(BackgroundMediaFailure.videoSize);
  }
  BackgroundVideoDiagnostics diagnosticsForAttempt() => BackgroundVideoDiagnostics(
    'backgroundVideoValidate',
    source: checkPlayback ? 'aerialImport' : 'localImport',
    requestedEngine: engine.name,
    actualEngine: engine.name,
    inputScheme: 'file',
    surface: engine == WallpaperVideoEngine.exoPlayer ? null : 'validationSurfaceTexture',
  );
  if (engine != WallpaperVideoEngine.exoPlayer) {
    final diagnostics = diagnosticsForAttempt();
    await diagnostics.inspect(file);
    var value = const VideoPlayerValue.uninitialized();
    diagnostics.trace('open', value);
    try {
      final metadata = await const MethodChannel('me.efesser.flauncher/method')
          .invokeMapMethod<String, int>('validateNativeWallpaperVideo', {
            'uri': file.absolute.uri.toString(),
            'engine': engine.name,
            'checkPlayback': checkPlayback,
          });
      value = nativeWallpaperVideoMetadata(metadata ?? const {});
      validateBackgroundVideoMetadata(value);
      diagnostics.trace('validated', value);
    } on BackgroundMediaException catch (error, stack) {
      diagnostics.failure('videoMetadata', error, stack, value,
          reason: error.reason == BackgroundMediaFailure.videoResolution
              ? 'video_resolution' : 'video_metadata');
      rethrow;
    } on PlatformException catch (error, stack) {
      diagnostics.failure('videoInitialize', error, stack, value);
      throw const BackgroundMediaException(BackgroundMediaFailure.videoCodec);
    }
    return;
  }
  for (var attempt = 0; attempt < 2; attempt++) {
    final controller = VideoPlayerController.file(
      file,
      videoPlayerOptions: VideoPlayerOptions(
        mixWithOthers: true,
        preventsDisplaySleepDuringVideoPlayback: false,
      ),
    );
    final diagnostics = diagnosticsForAttempt();
    await diagnostics.inspect(file);
    diagnostics.trace('open', controller.value);
    var stage = 'videoInitialize';
    var retry = false;
    try {
      await controller.initialize().timeout(const Duration(seconds: 20));
      stage = 'videoMetadata';
      validateBackgroundVideoMetadata(controller.value);
      if (checkPlayback) {
        stage = 'videoPlay';
        await controller.setVolume(0);
        await controller.play().timeout(const Duration(seconds: 5));
        final started = Completer<void>();
        void checkPosition() {
          if (started.isCompleted) return;
          if (controller.value.hasError) {
            started.completeError(
              const BackgroundMediaException(BackgroundMediaFailure.videoCodec),
            );
          } else if (controller.value.position > Duration.zero) {
            started.complete();
          }
        }

        controller.addListener(checkPosition);
        try {
          checkPosition();
          await started.future.timeout(const Duration(seconds: 5));
        } finally {
          controller.removeListener(checkPosition);
        }
      }
      if (attempt == 1) {
        recordBackgroundVideoRecovery(diagnostics.attempt, 'succeeded');
      }
      diagnostics.trace('validated', controller.value);
      return;
    } on BackgroundMediaException catch (error, stack) {
      diagnostics.failure(
        stage,
        error,
        stack,
        controller.value,
        reason: error.reason == BackgroundMediaFailure.videoResolution
            ? 'video_resolution'
            : 'video_metadata',
      );
      if (attempt == 1) {
        recordBackgroundVideoRecovery(diagnostics.attempt, 'failed');
      }
      rethrow;
    } catch (error, stack) {
      diagnostics.failure(stage, error, stack, controller.value);
      retry = attempt == 0 && canRecoverBackgroundVideo(stage);
      if (attempt == 1) {
        recordBackgroundVideoRecovery(diagnostics.attempt, 'failed');
      }
    } finally {
      final disposal = _disposeValidationPlayer(controller, diagnostics);
      final released = await (videoImport?.trackRelease(disposal) ?? disposal);
      if (!released) {
        throw const BackgroundMediaException(BackgroundMediaFailure.videoCodec);
      }
    }
    if (retry && await enableBackgroundVideoRecovery(diagnostics.attempt)) {
      continue;
    }
    throw const BackgroundMediaException(BackgroundMediaFailure.videoCodec);
  }
}

Future<bool> _disposeValidationPlayer(
  VideoPlayerController controller,
  BackgroundVideoDiagnostics diagnostics,
) async {
  try {
    await controller.dispose().timeout(const Duration(seconds: 3));
    return true;
  } catch (error, stack) {
    diagnostics.failure('videoDispose', error, stack, controller.value);
    return false;
  }
}
