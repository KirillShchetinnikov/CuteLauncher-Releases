import 'dart:ui' as ui;

import 'package:flauncher/adaptive_landscape.dart';
import 'package:flauncher/widgets/landscape_horizon.dart';
import 'package:flauncher/widgets/landscape_photo_clouds.dart';
import 'package:flutter/foundation.dart' show listEquals;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets(
    'photo weather states resolve to the twelve bundled cloud strips',
    (tester) async {
      final manifest = await AssetManifest.loadFromAssetBundle(rootBundle);
      final assets = manifest.listAssets().toSet();
      for (final (weather, codes) in [
        (
          LandscapeWeather.cloudy,
          {801: 'few', 802: 'scattered', 803: 'broken', 804: 'overcast'},
        ),
        (
          LandscapeWeather.rain,
          {
            300: 'drizzle',
            500: 'drizzle',
            501: 'rain',
            502: 'downpour',
            211: 'storm',
          },
        ),
        (
          LandscapeWeather.snow,
          {
            600: 'light_snow',
            601: 'snow',
            602: 'blizzard',
            611: 'sleet',
            616: 'sleet',
            620: 'light_snow',
            622: 'blizzard',
          },
        ),
      ]) {
        for (final entry in codes.entries) {
          final cloud = (code: entry.key, wind: null).photoClouds(weather)!;
          expect(cloud, entry.value);
          expect(assets, contains('assets/landscape_clouds/$cloud.webp'));
        }
      }
      for (final weather in [LandscapeWeather.clear, LandscapeWeather.fog]) {
        expect((code: null, wind: null).photoClouds(weather), isNull);
      }
    },
  );

  testWidgets(
    'clouds drift seamlessly within the winter skyline and can stand still',
    (tester) async {
      const size = Size(320, 180);
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final clock = ValueNotifier<double>(0);
      addTearDown(clock.dispose);
      const key = ValueKey('sky');
      Widget scene(double speed) => Directionality(
        textDirection: TextDirection.ltr,
        child: RepaintBoundary(
          key: key,
          child: LandscapePhotoClouds(
            asset: 'overcast',
            season: LandscapeSeason.winter,
            phase: LandscapePhase.day,
            frame: clock,
            speed: speed,
            sampleSeconds: null,
            brightness: .9,
            saturation: .8,
            dimming: 1,
            memorySaver: false,
          ),
        ),
      );
      await tester.pumpWidget(scene(.001));
      await tester.runAsync(
        () => precacheImage(
          const AssetImage('assets/landscape_clouds/overcast.webp'),
          tester.element(find.byKey(key)),
        ),
      );
      await tester.pump();
      Future<Uint8List> capture(double seconds) async {
        clock.value = seconds;
        await tester.pump();
        final boundary = tester.renderObject<RenderRepaintBoundary>(
          find.byKey(key),
        );
        return (await tester.runAsync(() async {
          final image = await boundary.toImage();
          final bytes = await image.toByteData(
            format: ui.ImageByteFormat.rawRgba,
          );
          image.dispose();
          return bytes!.buffer.asUint8List();
        }))!;
      }

      final start = await capture(0);
      final shifted = await capture(500);
      expect(listEquals(start, shifted), false);
      expect(listEquals(start, await capture(1000)), true);
      final horizon = LandscapeHorizon(
        size,
        LandscapeSeason.winter,
        photographic: true,
      );
      for (var x = 0; x < 320; x++) {
        for (var y = horizon.heightAt(x.toDouble()).ceil() + 1; y < 180; y++) {
          expect(shifted[(y * 320 + x) * 4 + 3], 0);
        }
      }
      await tester.pumpWidget(scene(0));
      expect(listEquals(await capture(66), start), true);
      expect(listEquals(await capture(90), start), true);
    },
  );
}
