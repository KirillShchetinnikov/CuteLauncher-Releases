import 'dart:async';
import 'dart:ui' as ui;

import 'package:flauncher/widgets/wallpaper_background.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';

class _DelayedWallpaper extends ImageProvider<_DelayedWallpaper> {
  final frame = Completer<ImageInfo>();

  @override
  Future<_DelayedWallpaper> obtainKey(ImageConfiguration configuration) =>
      SynchronousFuture(this);

  @override
  ImageStreamCompleter loadImage(
    _DelayedWallpaper key,
    ImageDecoderCallback decode,
  ) => OneFrameImageStreamCompleter(frame.future);

  void complete(Color color) {
    final recorder = ui.PictureRecorder();
    Canvas(recorder)
        .drawRect(const Rect.fromLTWH(0, 0, 2, 2), Paint()..color = color);
    final picture = recorder.endRecording();
    frame.complete(ImageInfo(image: picture.toImageSync(2, 2)));
    picture.dispose();
  }
}

void main() {
  testWidgets(
    'wallpaper crossfade waits for decoding and blends the whole frame',
    (tester) async {
      final viewportKey = GlobalKey();
      Future<void> show(ImageProvider image, {bool animate = true}) =>
          tester.pumpWidget(
            MaterialApp(
              home: RepaintBoundary(
                key: viewportKey,
                child: WallpaperCrossfade(
                  image: image,
                  animate: animate,
                  background: (frame) => WallpaperBackground(
                    image: frame,
                    memorySaver: true,
                    opaqueImage: true,
                    dimming: 0,
                    gradient: const LinearGradient(
                      colors: [Colors.black, Colors.black],
                    ),
                  ),
                ),
              ),
            ),
          );
      final layers = find.descendant(
        of: find.byType(WallpaperCrossfade),
        matching: find.byType(FadeTransition),
      );
      final first = _DelayedWallpaper()..complete(const Color(0xffff0000));
      await show(first);
      await tester.pumpAndSettle();
      final old = tester.widget<RawImage>(find.byType(RawImage)).image;
      expect(old, isNotNull);
      final stale = _DelayedWallpaper();
      await show(stale);
      final failed = _DelayedWallpaper();
      await show(failed);
      stale.complete(Colors.yellow);
      failed.frame.completeError(StateError('bad image'));
      await tester.pumpAndSettle();
      expect(tester.widget<RawImage>(find.byType(RawImage)).image, same(old));
      final next = _DelayedWallpaper();
      await show(next);
      await tester.pump(const Duration(seconds: 1));
      expect(tester.widget<RawImage>(find.byType(RawImage)).image, same(old));
      next.complete(const Color(0xff0000ff));
      await tester.pump();
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 120));
      expect(layers, findsNWidgets(2));
      final boundary =
          viewportKey.currentContext!.findRenderObject()!
              as RenderRepaintBoundary;
      await tester.runAsync(() async {
        final frame = await boundary.toImage();
        try {
          final pixels = (await frame.toByteData())!;
          for (final x in [20, 400, 780]) {
            final offset = (300 * frame.width + x) * 4;
            expect(pixels.getUint8(offset), closeTo(128, 2));
            expect(pixels.getUint8(offset + 2), closeTo(128, 2));
            expect(pixels.getUint8(offset + 3), 255);
          }
        } finally {
          frame.dispose();
        }
      });
      await tester.pumpAndSettle();
      expect(layers, findsOneWidget);
      await show(_DelayedWallpaper()..complete(Colors.green), animate: false);
      await tester.pump();
      expect(layers, findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );
  for (final mode in ['cover', 'contain', 'blurred']) {
    for (final memorySaver in [false, true]) {
      testWidgets(
        'keeps the previous slide until decoded: $mode economy=$memorySaver',
        (tester) async {
          Future<void> show(ImageProvider? image) async {
            await tester.pumpWidget(
              MaterialApp(
                home: WallpaperBackground(
                  image: image,
                  mode: mode,
                  memorySaver: memorySaver,
                  gradient: const LinearGradient(
                    colors: [Colors.black, Colors.black],
                  ),
                ),
              ),
            );
            await tester.pumpAndSettle();
          }

          List<ui.Image?> displayed() => tester
              .widgetList<RawImage>(find.byType(RawImage))
              .map((raw) => raw.image)
              .toList();

          final first = _DelayedWallpaper()..complete(Colors.red);
          await show(first);
          final previous = displayed();
          expect(previous, isNotEmpty);
          expect(previous.every((image) => image != null), isTrue);

          final second = _DelayedWallpaper();
          await show(second);
          expect(displayed(), previous);
          await tester.pump(const Duration(seconds: 2));
          expect(displayed(), previous);

          final third = _DelayedWallpaper();
          await show(third);
          second.complete(
            Colors.green,
          ); // A stale decode must not replace the slide.
          await tester.pumpAndSettle();
          expect(displayed(), previous);
          third.complete(const Color(0xff0000ff));
          await tester.pumpAndSettle();
          final replacement = displayed();
          expect(replacement.every((image) => image != null), isTrue);
          expect(replacement, isNot(previous));
          final bytes = await tester.runAsync(
            () async => (await replacement.last!.toByteData(
              format: ui.ImageByteFormat.rawRgba,
            ))!.buffer.asUint8List().take(4).toList(),
          );
          expect(bytes, [0, 0, 255, 255]);

          // Choosing a non-image source still removes the previous slide.
          await show(null);
          expect(find.byType(RawImage), findsNothing);
          expect(tester.takeException(), isNull);
          await tester.pumpWidget(const SizedBox());
          PaintingBinding.instance.imageCache.clear();
          PaintingBinding.instance.imageCache.clearLiveImages();
        },
      );
    }
  }
}
