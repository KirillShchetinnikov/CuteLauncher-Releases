import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import '../adaptive_landscape.dart';
import 'landscape_horizon.dart';

/// A seamless cloud strip moves behind the stationary mountain ridge.
class LandscapePhotoClouds extends StatefulWidget {
  final String asset;
  final LandscapeSeason season;
  final LandscapePhase phase;
  final ValueNotifier<double> frame;
  final double speed;
  final double? sampleSeconds;
  final double brightness, saturation, dimming;
  final bool memorySaver;

  const LandscapePhotoClouds({
    super.key,
    required this.asset,
    required this.season,
    required this.phase,
    required this.frame,
    required this.speed,
    required this.sampleSeconds,
    required this.brightness,
    required this.saturation,
    required this.dimming,
    required this.memorySaver,
  });

  @override
  State<LandscapePhotoClouds> createState() => _PhotoCloudsState();
}

class _PhotoCloudsState extends State<LandscapePhotoClouds> {
  ImageStream? _stream;
  ImageInfo? _info;
  late final _listener = ImageStreamListener(_loaded);
  ui.Image? _tinted;
  Object? _tintKey;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _resolve();
  }

  @override
  void didUpdateWidget(LandscapePhotoClouds old) {
    super.didUpdateWidget(old);
    if (old.asset != widget.asset || old.memorySaver != widget.memorySaver) {
      _resolve();
    }
  }

  void _resolve() {
    final asset = AssetImage('assets/landscape_clouds/${widget.asset}.webp');
    final stream = ResizeImage.resizeIfNeeded(
      widget.memorySaver ? 384 : null,
      null,
      asset,
    ).resolve(createLocalImageConfiguration(context));
    if (_stream?.key == stream.key) return;
    _stream?.removeListener(_listener);
    _stream = stream..addListener(_listener);
  }

  void _loaded(ImageInfo image, bool synchronous) {
    _info?.dispose();
    if (synchronous) {
      _info = image;
    } else {
      setState(() => _info = image);
    }
  }

  @override
  void dispose() {
    _stream?.removeListener(_listener);
    _info?.dispose();
    _tinted?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final image = _info?.image;
    if (image == null) return const SizedBox.expand();
    final key = (
      image,
      widget.phase,
      widget.brightness,
      widget.saturation,
      widget.dimming,
    );
    if (_tintKey != key) {
      _tinted?.dispose();
      _tinted = _tint(image);
      _tintKey = key;
    }
    return RepaintBoundary(
      child: CustomPaint(painter: _CloudPainter(widget, _tinted ?? image)),
    );
  }

  ui.Image? _tint(ui.Image image) {
    if (widget.phase == LandscapePhase.day &&
        widget.brightness == 1 &&
        widget.saturation == 1 &&
        widget.dimming == 0) {
      return null;
    }
    final light = switch (widget.phase) {
      LandscapePhase.night => const Color(0xff424f66),
      LandscapePhase.twilight => const Color(0xff79839e),
      LandscapePhase.dusk => const Color(0xffd0bcca),
      LandscapePhase.dawn => const Color(0xffe6d3ce),
      LandscapePhase.day => Colors.white,
    };
    final v = widget.brightness, s = widget.saturation;
    final tint = Paint();
    final r = (1 - s) * .2126, g = (1 - s) * .7152, b = (1 - s) * .0722;
    final red = v * light.r, green = v * light.g, blue = v * light.b;
    if (light != Colors.white || v != 1 || s != 1) {
      tint.colorFilter = ColorFilter.matrix([
        (r + s) * red,
        g * green,
        b * blue,
        0,
        0,
        r * red,
        (g + s) * green,
        b * blue,
        0,
        0,
        r * red,
        g * green,
        (b + s) * blue,
        0,
        0,
        0,
        0,
        0,
        1,
        0,
      ]);
    }
    final recorder = ui.PictureRecorder();
    final canvas = Canvas(recorder);
    final rect = Rect.fromLTWH(
      0,
      0,
      image.width.toDouble(),
      image.height.toDouble(),
    );
    canvas.drawImage(image, Offset.zero, tint);
    if (widget.dimming != 0) {
      canvas.drawRect(
        rect,
        Paint()
          ..blendMode = BlendMode.modulate
          ..shader = LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              for (final k in [.35, .15])
                Color.lerp(
                  Colors.white,
                  Colors.black,
                  (k * widget.dimming).clamp(0, 1),
                )!,
            ],
          ).createShader(rect),
      );
    }
    final picture = recorder.endRecording();
    try {
      return picture.toImageSync(image.width, image.height);
    } finally {
      picture.dispose();
    }
  }
}

class _CloudPainter extends CustomPainter {
  final LandscapePhotoClouds clouds;
  final ui.Image image;
  final _paint = Paint()..filterQuality = FilterQuality.low;
  _CloudPainter(this.clouds, this.image)
    : super(
        repaint: clouds.speed != 0 && clouds.sampleSeconds == null
            ? clouds.frame
            : null,
      );

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) return;
    final shift =
        ((clouds.sampleSeconds ?? clouds.frame.value) * clouds.speed) % 1;
    final horizon = LandscapeHorizon(size, clouds.season, photographic: true);
    canvas.save();
    canvas.clipPath(horizon.sky, doAntiAlias: false);
    final w = image.width.toDouble(), h = image.height.toDouble();
    final half = size.height / 2;
    final split = size.width * (1 - shift);
    if (split > 0) {
      canvas.drawImageRect(
        image,
        Rect.fromLTRB(shift * w, 0, w, h),
        Rect.fromLTRB(0, 0, split, half),
        _paint,
      );
    }
    if (shift > 0) {
      canvas.drawImageRect(
        image,
        Rect.fromLTRB(0, 0, shift * w, h),
        Rect.fromLTRB(split, 0, size.width, half),
        _paint,
      );
    }
    if (horizon.sky.getBounds().bottom > half) {
      canvas.drawImageRect(
        image,
        Rect.fromLTWH(0, h - 1, 1, 1),
        Rect.fromLTRB(0, half, size.width, size.height),
        _paint,
      );
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(_CloudPainter old) =>
      old.clouds != clouds || old.image != image;
}
