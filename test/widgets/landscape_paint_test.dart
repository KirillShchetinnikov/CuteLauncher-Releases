import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show listEquals;
import 'package:flutter_test/flutter_test.dart';
import 'package:flauncher/adaptive_landscape.dart';
import 'package:flauncher/landscape_cloud_cache.dart';
import 'package:flauncher/landscape_sky_events.dart';
import 'package:flauncher/widgets/adaptive_landscape_background.dart';

Future<ui.Image> render(CustomPainter painter, {Color? background}) async {
  final recorder = ui.PictureRecorder();
  final canvas = Canvas(recorder);
  if (background != null) canvas.drawColor(background, BlendMode.src);
  painter.paint(canvas, const Size(320, 180));
  final picture = recorder.endRecording();
  final image = await picture.toImage(320, 180);
  picture.dispose();
  return image;
}

Future<Uint8List> pixels(ui.Image image) async =>
    (await image.toByteData(format: ui.ImageByteFormat.rawRgba))!.buffer
        .asUint8List();

void main() {
  testWidgets('the snow sprite has six distinct tips and forked rays', (
    tester,
  ) async {
    final frame = ValueNotifier<double>(0);
    addTearDown(frame.dispose);
    final canvas = TestRecordingCanvas();
    LandscapeEffectsPainter(
      const LandscapeConfiguration(clouds: false),
      LandscapeWeather.snow,
      LandscapePhase.day,
      frame,
    ).paint(canvas, const Size(320, 180));
    final atlas =
        canvas.invocations
                .map((call) => call.invocation)
                .singleWhere((call) => call.memberName == #drawRawAtlas)
                .positionalArguments[0]
            as ui.Image;
    final rgba = (await tester.runAsync(() => pixels(atlas)))!;
    int alpha(double x, double y) =>
        rgba[(y.floor() * atlas.width + x.floor()) * 4 + 3];
    for (var ray = 0; ray < 6; ray++) {
      final a = ray * math.pi / 3;
      final dx = math.cos(a), dy = math.sin(a);
      expect(alpha(16 + 12.5 * dx, 16 + 12.5 * dy), greaterThan(60));
      expect(
        alpha(
          16 + 13 * math.cos(a + math.pi / 6),
          16 + 13 * math.sin(a + math.pi / 6),
        ),
        0,
      );
      for (final fork in [-.91, .91]) {
        expect(
          alpha(
            16 + 8 * dx + 3.6 * math.cos(a + fork),
            16 + 8 * dy + 3.6 * math.sin(a + fork),
          ),
          greaterThan(60),
        );
      }
    }
  });
  testWidgets(
    'downpour uses smaller pointed drops and falls vertically at 195 dp/s before per-drop variation',
    (tester) async {
      const size = Size(960, 540);
      final frame = ValueNotifier<double>(0);
      addTearDown(frame.dispose);
      ({ui.Image image, Float32List transforms}) sample(int code, double time) {
        frame.value = time;
        final canvas = TestRecordingCanvas();
        LandscapeEffectsPainter(
          const LandscapeConfiguration(motion: true, clouds: false),
          LandscapeWeather.rain,
          LandscapePhase.day,
          frame,
          detail: (code: code, wind: 18),
        ).paint(canvas, size);
        final args = canvas.invocations
            .map((c) => c.invocation)
            .singleWhere((c) => c.memberName == #drawRawAtlas)
            .positionalArguments;
        return (image: args[0] as ui.Image, transforms: args[1] as Float32List);
      }

      final light = sample(500, 0), heavy = sample(502, 0);
      final nextLight = sample(500, .1), nextHeavy = sample(502, .1);
      expect(light.transforms.length, 44 * 4);
      expect(heavy.transforms.length, 145 * 4);
      for (var i = 0; i < light.transforms.length; i += 4) {
        final c = light.transforms[i], s = light.transforms[i + 1];
        expect(
          heavy.transforms[i] / math.sqrt(c * c + s * s),
          closeTo(14 / 18, .00001),
        );
        expect(heavy.transforms[i + 1], 0);
        expect(nextHeavy.transforms[i + 2], heavy.transforms[i + 2]);
        final dy =
            (nextHeavy.transforms[i + 3] - heavy.transforms[i + 3]) %
            size.height;
        final lightDy =
            (nextLight.transforms[i + 3] - light.transforms[i + 3]) %
            size.height;
        expect(dy / lightDy, closeTo(195 / 70, .0001));
      }
      final pearl = (await tester.runAsync(() => pixels(light.image)))!;
      final pointed = (await tester.runAsync(() => pixels(heavy.image)))!;
      int alpha(Uint8List rgba, int x, int y) => rgba[(y * 32 + x) * 4 + 3];
      expect(alpha(pearl, 16, 7), 0);
      expect(alpha(pointed, 16, 7), greaterThan(0));
      expect(alpha(pearl, 16, 16), greaterThan(100));
    },
  );
  test('maximum dimming keeps TV rain in one atlas draw without a fullscreen layer', () {
    final frame = ValueNotifier<double>(1);
    addTearDown(frame.dispose);
    for (final code in [500, 502]) {
      final canvas = TestRecordingCanvas();
      LandscapeEffectsPainter(
        const LandscapeConfiguration(motion: true, clouds: false),
        LandscapeWeather.rain,
        LandscapePhase.day,
        frame,
        detail: (code: code, wind: 18),
        colors: const LandscapeEffectsColors(brightness: 1, saturation: 1, dimming: 2),
      ).paint(canvas, const Size(960, 540));
      final calls = canvas.invocations.map((call) => call.invocation.memberName);
      expect(calls.where((method) => method == #drawRawAtlas), hasLength(1));
      expect(calls, isNot(contains(#saveLayer)));
    }
  });
  test('live snow changes individual flakes only between falls', () {
    final frame = ValueNotifier<double>(0);
    addTearDown(frame.dispose);
    final field = FallingPrecipitation();
    List<double> draw(FallingPrecipitation snow, double t) {
      frame.value = t;
      final canvas = TestRecordingCanvas();
      LandscapeEffectsPainter(
        const LandscapeConfiguration(motion: true, clouds: false),
        LandscapeWeather.snow, LandscapePhase.day, frame,
        detail: const (code: 600, wind: null), particles: snow,
      ).paint(canvas, const Size(240, 90));
      final call = canvas.invocations.map((c) => c.invocation)
          .singleWhere((c) => c.memberName == #drawRawAtlas);
      return List.of(call.positionalArguments[1] as Float32List);
    }

    var previous = draw(field, 0);
    expect(draw(field, 0), previous);
    expect(draw(FallingPrecipitation(), 0), isNot(equals(previous)));
    final renewed = <int>{};
    double centerY(List<double> a, int i) => a[i+3] + 16 * (a[i+1] + a[i]);
    for (var step = 1; step <= 150; step++) {
      final current = draw(field, step / 10);
      for (var i = 0; i < current.length; i += 4) {
        if (centerY(current, i) < centerY(previous, i)) {
          expect(centerY(previous, i), greaterThan(90));
          expect(centerY(current, i), lessThan(0));
          expect(current.sublist(i, i + 2), isNot(equals(previous.sublist(i, i + 2))));
          renewed.add(i);
        } else {
          expect(current.sublist(i, i + 2), previous.sublist(i, i + 2));
        }
      }
      previous = current;
    }
    expect(renewed, hasLength(previous.length ~/ 4));
    expect(draw(field, 15), previous);
  });

  test('live rain, downpour and sleet drops respawn independently outside the frame', () {
    const size = Size(240, 90);
    final frame = ValueNotifier<double>(0);
    addTearDown(frame.dispose);
    for (final code in [500, 501, 502, 211, 611]) {
      final field = FallingPrecipitation(random: math.Random(code));
      List<(double, double, double)> draw(double t) {
        frame.value = t;
        final canvas = TestRecordingCanvas();
        LandscapeEffectsPainter(const LandscapeConfiguration(motion: true, clouds: false),
          code == 611 ? LandscapeWeather.snow : LandscapeWeather.rain,
          LandscapePhase.day, frame, detail: (code: code, wind: 0), particles: field,
        ).paint(canvas, size);
        final calls = canvas.invocations.map((c) => c.invocation);
        if (code == 611) {
          final lines = calls.where((c) => c.memberName == #drawLine).toList();
          return [
            for (var i = 0; i < lines.length; i += 2)
              ((lines[i].positionalArguments[0] as Offset).dx,
               (lines[i].positionalArguments[0] as Offset).dy,
               ((lines[i].positionalArguments[1] as Offset) - (lines[i].positionalArguments[0] as Offset)).distance),
          ];
        }
        final raw = calls.singleWhere((c) => c.memberName == #drawRawAtlas).positionalArguments[1] as Float32List;
        return [for (var i = 0; i < raw.length; i += 4)
          (raw[i+2] + 16*(raw[i]-raw[i+1]), raw[i+3] + 16*(raw[i+1]+raw[i]), raw[i])];
      }

      var prior = draw(0);
      expect(draw(0), prior);
      final replaced = <int>{};
      for (var step = 1; step <= 150; step++) {
        final next = draw(step / 50);
        for (var i = 0; i < next.length; i++) {
          final (x, y, scale) = next[i];
          if (y < prior[i].$2) {
            expect(prior[i].$2, greaterThan(size.height));
            expect(y, lessThan(0));
            if ((x - prior[i].$1).abs() > 1) replaced.add(i);
          } else {
            expect(x, closeTo(prior[i].$1, .001));
            expect(scale, closeTo(prior[i].$3, 1e-8));
          }
        }
        prior = next;
      }
      expect(replaced.length, greaterThan(prior.length * .9));
    }
  });

  test('live lightning stays anchored for one flash and varies on the next', () {
    final events = LandscapeSkyEvents.lightning(seed: 35);
    final frame = ValueNotifier<double>(0);
    addTearDown(frame.dispose);
    Rect? boltAt(double t, {bool moving = true}) {
      frame.value = t;
      final canvas = TestRecordingCanvas();
      LandscapeEffectsPainter(const LandscapeConfiguration(motion: true, clouds: false),
        LandscapeWeather.rain, LandscapePhase.day, frame, detail: const (code: 211, wind: 5),
        lightning: events, animateWeather: moving,
      ).paint(canvas, const Size(960, 540));
      final paths = canvas.invocations.map((c) => c.invocation)
          .where((c) => c.memberName == #drawPath);
      return paths.isEmpty ? null : (paths.single.positionalArguments.first as Path).getBounds();
    }

    var time = 0.0;
    final bounds = <Rect>{};
    for (var i = 0; i < 5; i++) {
      final start = time + events.untilBoundary(time) + .000001;
      final flash = events.at(start)!;
      expect(boltAt(start - .001), isNull);
      final first = boltAt(start + .05)!;
      expect(boltAt(start + .2), first);
      expect(boltAt(start + .2, moving: false), isNull);
      expect(boltAt(flash.end), isNull);
      bounds.add(first);
      time = flash.end;
    }
    expect(bounds, hasLength(5));
  });

  test('snow and sleet particles keep their own positions and fall speeds', () {
    const size = Size(960, 540);
    final frame = ValueNotifier<double>(0);
    addTearDown(frame.dispose);

    List<Offset> positions(
      int code,
      Symbol shape,
      double time, {
      bool motion = true,
    }) {
      frame.value = time;
      final canvas = TestRecordingCanvas();
      LandscapeEffectsPainter(
        LandscapeConfiguration(motion: motion, clouds: false),
        LandscapeWeather.snow,
        LandscapePhase.day,
        frame,
        detail: (code: code, wind: 0),
      ).paint(canvas, size);
      // Sleet draws each drop twice, with an edge and a center.
      final calls = canvas.invocations
          .map((call) => call.invocation)
          .where((call) => call.memberName == shape);
      if (shape == #drawRawAtlas) {
        final call = calls.single;
        final atlas = call.positionalArguments.first as ui.Image;
        expect(atlas.width, 32);
        final transforms = call.positionalArguments[1] as Float32List;
        return [
          for (var i = 0; i < transforms.length; i += 4)
            Offset(
              transforms[i + 2] + 16 * (transforms[i] - transforms[i + 1]),
              transforms[i + 3] + 16 * (transforms[i + 1] + transforms[i]),
            ),
        ];
      }
      return calls
          .map((call) => call.positionalArguments.first as Offset)
          .toSet()
          .toList();
    }

    for (final (code, shape, count) in [
      (600, #drawRawAtlas, 36),
      (601, #drawRawAtlas, 70),
      (602, #drawRawAtlas, 100),
      (611, #drawRawAtlas, 35),
      (611, #drawLine, 35),
      (620, #drawRawAtlas, 36),
      (621, #drawRawAtlas, 70),
      (622, #drawRawAtlas, 100),
    ]) {
      final start = positions(code, shape, 0);
      final next = positions(code, shape, 1);
      expect(start, hasLength(count));
      expect(next, hasLength(count));
      expect(positions(code, shape, 1), next);
      expect(positions(code, shape, 12, motion: false), start);
      // Modulo removes screen wrap. A lattice has one spacing, and a sheet
      // of particles falling together has just one vertical displacement.
      final spacing = <int>{};
      final speeds = <int>{};
      for (var i = 0; i < count; i++) {
        if (i > 0) {
          spacing.add(((start[i].dy - start[i - 1].dy) % size.height).round());
        }
        speeds.add(((next[i].dy - start[i].dy) % size.height).round());
      }
      expect(spacing.length, greaterThan(5));
      expect(speeds.length, greaterThan(5));
    }
  });

  testWidgets(
    'weather detail changes particles, clouds and localized lightning',
    (tester) async {
      await tester.runAsync(() async {
        final frame = ValueNotifier<double>(4.25);
        addTearDown(frame.dispose);
        Future<Uint8List> sample(
          int code,
          LandscapeWeather kind, {
          double wind = 0,
          bool motion = true,
          bool clouds = true,
        }) async {
          final image = await render(
            LandscapeEffectsPainter(
              LandscapeConfiguration(motion: motion, clouds: clouds),
              kind,
              LandscapePhase.day,
              frame,
              detail: (code: code, wind: wind),
            ),
          );
          try {
            return await pixels(image);
          } finally {
            image.dispose();
          }
        }

        int coverage(Uint8List bytes) {
          var count = 0;
          for (var i = 3; i < bytes.length; i += 4) {
            if (bytes[i] != 0) count++;
          }
          return count;
        }

        expect(
          coverage(await sample(502, LandscapeWeather.rain)),
          greaterThan(coverage(await sample(300, LandscapeWeather.rain))),
        );
        expect(
          coverage(await sample(804, LandscapeWeather.cloudy)),
          greaterThan(coverage(await sample(801, LandscapeWeather.cloudy))),
        );
        expect(
          listEquals(
            await sample(611, LandscapeWeather.snow),
            await sample(601, LandscapeWeather.snow),
          ),
          false,
        );
        expect(
          listEquals(
            await sample(602, LandscapeWeather.snow, wind: 18),
            await sample(602, LandscapeWeather.snow),
          ),
          false,
        );
        final bolt = await sample(211, LandscapeWeather.rain, clouds: false);
        final rain = await sample(502, LandscapeWeather.rain, clouds: false);
        expect(listEquals(bolt, rain), false);
        expect(
          listEquals(bolt.sublist(320 * 90 * 4), rain.sublist(320 * 90 * 4)),
          true,
        );
        final still = await sample(211, LandscapeWeather.rain, motion: false);
        frame.value = 9;
        expect(
          listEquals(
            await sample(211, LandscapeWeather.rain, motion: false),
            still,
          ),
          true,
        );
        expect(
          listEquals(
            await sample(211, LandscapeWeather.rain, clouds: false),
            await sample(502, LandscapeWeather.rain, clouds: false),
          ),
          true,
        );
        for (final photo in [false, true]) {
          final image = await render(
            LandscapeWeatherSkyPainter(
              season: LandscapeSeason.autumn,
              photographic: photo,
              shade: 0,
              rainbow: (morning: true, opacity: .3),
            ),
          );
          final sky = await pixels(image);
          image.dispose();
          expect(coverage(sky), greaterThan(20));
          expect(coverage(sky.sublist(320 * 110 * 4)), 0);
        }
        final cache = LandscapeCloudCache();
        addTearDown(cache.clear);
        Future<int> cachedBytes(int code) async {
          final image = await render(
            LandscapeEffectsPainter(
              const LandscapeConfiguration(),
              LandscapeWeather.cloudy,
              LandscapePhase.day,
              frame,
              cloudCache: cache,
              detail: (code: code, wind: null),
            ),
          );
          image.dispose();
          return cache.bytes;
        }

        final fewClouds = await cachedBytes(801);
        expect(fewClouds, greaterThan(0));
        expect(await cachedBytes(804), greaterThan(fewClouds));
        expect(await cachedBytes(801), fewClouds);
      });
    },
  );
  testWidgets(
    'cloud sprites are bounded, preserve appearance and can be evicted',
    (tester) async {
      await tester.runAsync(() async {
        final cache = LandscapeCloudCache();
        final frame = ValueNotifier<double>(30);
        const colors = LandscapeEffectsColors(
          brightness: .7,
          saturation: .4,
          dimming: 1,
        );
        LandscapeEffectsPainter painter({
          bool cached = false,
          double ratio = 2,
        }) => LandscapeEffectsPainter(
          const LandscapeConfiguration(motion: true),
          LandscapeWeather.cloudy,
          LandscapePhase.day,
          frame,
          colors: colors,
          cloudsMoveLeft: true,
          cloudCache: cached ? cache : null,
          pixelRatio: ratio,
        );
        final vector = await render(painter());
        final sprite = await render(painter(cached: true));
        expect(cache.bytes, inExclusiveRange(0, LandscapeCloudCache.maxBytes));
        final a = await pixels(vector), b = await pixels(sprite);
        var error = 0;
        for (var i = 0; i < a.length; i++) {
          error += (a[i] - b[i]).abs();
        }
        expect(error / a.length, lessThan(.5));
        vector.dispose();
        sprite.dispose();
        final huge = await render(painter(cached: true, ratio: 100));
        expect(cache.bytes, 0);
        huge.dispose();
        final restored = await render(painter(cached: true));
        expect(cache.bytes, greaterThan(0));
        restored.dispose();
        cache.clear();
        expect(cache.bytes, 0);
        frame.dispose();
      });
    },
  );
  testWidgets(
    'cloud animation moves only when enabled and respects visibility',
    (tester) async {
      await tester.runAsync(() async {
        for (final motion in [false, true]) {
          final frame = ValueNotifier<double>(0);
          final painter = LandscapeEffectsPainter(
            LandscapeConfiguration(motion: motion),
            LandscapeWeather.cloudy,
            LandscapePhase.day,
            frame,
            cloudsMoveLeft: true,
          );
          final first = await render(painter);
          final before = await pixels(first);
          frame.value = 30;
          final second = await render(painter);
          expect(listEquals(before, await pixels(second)), !motion);
          first.dispose();
          second.dispose();
          frame.dispose();
        }
        final frame = ValueNotifier<double>(20);
        final hidden = await render(
          LandscapeEffectsPainter(
            const LandscapeConfiguration(clouds: false),
            LandscapeWeather.cloudy,
            LandscapePhase.day,
            frame,
          ),
        );
        expect((await pixels(hidden)).every((value) => value == 0), true);
        hidden.dispose();
        frame.dispose();
      });
    },
  );
  testWidgets(
    'glow spreads from sunrise/sunset across sky with weaker terrain and smooth fading',
    (tester) async {
      await tester.runAsync(() async {
        for (final sunrise in [true, false]) {
          final glow = LandscapeGlow(1, sunrise: sunrise);
          final image = await render(
            LandscapeSkyGlowPainter(glow, photographic: true),
          );
          final data = await pixels(image);
          final x = (320 * (sunrise ? .18 : .82)).round();
          int alpha(int y) => data[(y * 320 + x) * 4 + 3];
          expect(alpha(38), greaterThan(90));
          for (var y = 55; y < 95; y++) {
            expect(
              (alpha(y + 1) - alpha(y)).abs(),
              lessThan(20),
              reason:
                  'horizon edge must fade rather than show the ridge polygon',
            );
          }
          expect(
            alpha(38),
            greaterThan(alpha(100) * 5),
            reason: 'sky glow dominates forest/ground',
          );
          expect(
            data[(38 * 320 + x) * 4],
            greaterThan(data[(38 * 320 + x) * 4 + 1]),
          );
          final opposite = (38 * 320 + (320 - x)) * 4 + 3;
          expect(
            alpha(38),
            greaterThan(data[opposite]),
            reason: 'sun horizon point is brightest',
          );
          final half = await render(
            LandscapeSkyGlowPainter(
              LandscapeGlow(.5, sunrise: sunrise),
              photographic: true,
            ),
          );
          final b = await pixels(half);
          expect(b[(38 * 320 + x) * 4 + 3], closeTo(alpha(38) / 2, 4));
          image.dispose();
          half.dispose();
        }
        final off = await render(
          const LandscapeSkyGlowPainter(LandscapeGlow.none),
        );
        expect((await pixels(off)).every((v) => v == 0), true);
        off.dispose();
      });
    },
  );

  testWidgets(
    'sun sets completely behind terrain, moon rises separately, both can be absent',
    (tester) async {
      await tester.runAsync(() async {
        const config = LandscapeConfiguration();
        for (final hour in [12, 18, 20, 0]) {
          final now = DateTime(2026, 10, 24, hour);
          final phase = landscapePhase(now, config);
          final light = landscapeLight(now, config);
          final state = LandscapeCelestialState.at(now, config);
          final baseline = await render(
            LandscapePainter(LandscapeSeason.summer, phase, lighting: light),
          );
          final scene = await render(
            LandscapePainter(
              LandscapeSeason.summer,
              phase,
              lighting: light,
              bodies: state,
            ),
          );
          final a = await pixels(baseline), b = await pixels(scene);
          var changed = 0;
          for (var i = 0; i < a.length; i += 4) {
            if (a[i] != b[i] || a[i + 1] != b[i + 1] || a[i + 2] != b[i + 2]) {
              changed++;
            }
            if (i ~/ 4 ~/ 320 > 100) {
              expect(a.sublist(i, i + 4), b.sublist(i, i + 4));
            }
          }
          if (hour == 18) {
            expect(
              changed,
              0,
              reason: 'last sun pixel has disappeared at the local sunset',
            );
          } else {
            expect(
              changed,
              greaterThan(40),
              reason: hour == 12 ? 'visible sun' : 'visible moon',
            );
          }
          baseline.dispose();
          scene.dispose();
        }
        for (final progress in [.5, 1.12]) {
          final photo = await render(
            LandscapeCelestialPainter(
              LandscapeCelestialState(progress, 2),
              photoHorizon: true,
            ),
          );
          final data = await pixels(photo);
          var visible = 0;
          for (var y = 0; y < 180; y++) {
            for (var x = 0; x < 320; x++) {
              final alpha = data[(y * 320 + x) * 4 + 3];
              if (alpha > 0) visible++;
              if (y >= 80) {
                expect(alpha, 0, reason: 'photo foreground must stay clear');
              }
            }
          }
          expect(visible, progress == .5 ? greaterThan(40) : 0);
          photo.dispose();
        }
      });
    },
  );

  testWidgets(
    'random stars are stable, rotate visibly and leave the ground clear',
    (tester) async {
      await tester.runAsync(() async {
        final initial = await render(const LandscapeStarsPainter());
        final repeat = await render(const LandscapeStarsPainter());
        final rotated = await render(
          const LandscapeStarsPainter(angle: 1.04719755),
        );
        final a = await pixels(initial),
            b = await pixels(repeat),
            c = await pixels(rotated);
        expect(a, orderedEquals(b));
        var changed = 0;
        final occupied = <int>{};
        for (var y = 0; y < 180; y++) {
          for (var x = 0; x < 320; x++) {
            final i = (y * 320 + x) * 4;
            if (a[i + 3] != c[i + 3]) changed++;
            if (y >= 54) expect(a[i + 3], 0);
            if (a[i + 3] > 60) occupied.add((x ~/ 32) + (y ~/ 18) * 10);
          }
        }
        expect(changed, greaterThan(150));
        expect(
          occupied.length,
          greaterThan(18),
          reason: 'stars fill the sky rather than a few bands',
        );
        initial.dispose();
        repeat.dispose();
        rotated.dispose();
      });
    },
  );

  testWidgets(
    'spring and summer have clearly different terrain and seasonal details',
    (tester) async {
      await tester.runAsync(() async {
        final spring = await render(
          LandscapePainter(LandscapeSeason.spring, LandscapePhase.day),
        );
        final summer = await render(
          LandscapePainter(LandscapeSeason.summer, LandscapePhase.day),
        );
        final a = await pixels(spring), b = await pixels(summer);
        var different = 0;
        for (var i = 0; i < a.length; i += 4) {
          if ((a[i] - b[i]).abs() > 15 ||
              (a[i + 1] - b[i + 1]).abs() > 15 ||
              (a[i + 2] - b[i + 2]).abs() > 15) {
            different++;
          }
        }
        expect(different, greaterThan(320 * 180 * .4));
        for (final season in [LandscapeSeason.spring, LandscapeSeason.summer]) {
          final photo = await render(
            LandscapeSeasonAccentsPainter(season, photographic: true),
          );
          final data = await pixels(photo);
          var visible = 0;
          for (var y = 0; y < 180; y++) {
            for (var x = 0; x < 320; x++) {
              final alpha = data[(y * 320 + x) * 4 + 3];
              if (alpha > 0) visible++;
              if (y < 140) {
                expect(
                  alpha,
                  0,
                  reason: 'season accents stay in the foreground',
                );
              }
            }
          }
          expect(visible, greaterThan(80));
          photo.dispose();
        }
        spring.dispose();
        summer.dispose();
      });
    },
  );

  testWidgets(
    'normal rain has visible drops on light and dark backgrounds, and obeys the precipitation switch',
    (tester) async {
      final frame = ValueNotifier<double>(0);
      addTearDown(frame.dispose);
      await tester.runAsync(() async {
        for (final background in [
          const Color(0xffeeeeee),
          const Color(0xff102030),
        ]) {
          final painter = LandscapeEffectsPainter(
            const LandscapeConfiguration(clouds: false),
            LandscapeWeather.rain,
            LandscapePhase.day,
            frame,
          );
          final image = await render(painter, background: background);
          final data = await pixels(image);
          var changed = 0, light = 0, dark = 0;
          final base = (background.r * 255).round();
          for (var i = 0; i < data.length; i += 4) {
            if ((data[i] - base).abs() > 10) changed++;
            if (data[i] - base > 20) light++;
            if (base - data[i] > 20) dark++;
          }
          expect(changed, inExclusiveRange(3000, 8000));
          if (base > 200) {
            expect(dark, greaterThan(150));
          } else {
            expect(light, greaterThan(600));
          }
          image.dispose();
        }
        final disabled = await render(
          LandscapeEffectsPainter(
            const LandscapeConfiguration(clouds: false, precipitation: false),
            LandscapeWeather.rain,
            LandscapePhase.day,
            frame,
          ),
        );
        expect((await pixels(disabled)).every((value) => value == 0), true);
        disabled.dispose();
        if (Platform.environment['LANDSCAPE_PREVIEW_CAPTURE'] == '1') {
          final recorder = ui.PictureRecorder();
          final canvas = Canvas(recorder);
          final scenes = <CustomPainter>[
            LandscapePainter(LandscapeSeason.summer, LandscapePhase.day),
            LandscapePainter(LandscapeSeason.summer, LandscapePhase.dawn),
            LandscapePainter(LandscapeSeason.summer, LandscapePhase.dusk),
            LandscapeEffectsPainter(
              const LandscapeConfiguration(clouds: false),
              LandscapeWeather.rain,
              LandscapePhase.day,
              frame,
            ),
          ];
          for (var i = 0; i < scenes.length; i++) {
            final image = await render(
              scenes[i],
              background: i == 3 ? const Color(0xffeeeeee) : null,
            );
            canvas.drawImage(
              image,
              Offset((i % 2) * 320.0, (i ~/ 2) * 180.0),
              Paint(),
            );
            image.dispose();
          }
          final picture = recorder.endRecording();
          final image = await picture.toImage(640, 360);
          final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
          await File('.local/landscape-sky-rain-review.png')
              .writeAsBytes(bytes!.buffer.asUint8List());
          image.dispose();
          picture.dispose();
        }
      });
    },
  );
}
