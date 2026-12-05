import 'dart:io';
import 'dart:ui' as ui;

import 'package:flauncher/models/weather_data.dart';
import 'package:flauncher/tile_appearance.dart';
import 'package:flauncher/weather_text_format.dart';
import 'package:flauncher/widgets/weather_display_text.dart';
import 'package:flauncher/widgets/weather_glyph.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';

import '../support/design_fixture.dart';

void main() {
  testWidgets('rain uses the same cloud at the baseline and paints below it', (tester) async {
    await loadDesignFonts(tester);
    const style = TextStyle(fontFamily: 'Outfit', fontSize: 24, color: Colors.white);
    for (final (scale, textScale) in [(1.0, 1.0), (2.0, 1.4)]) {
      for (final pack in WeatherIconPack.values) {
        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: MediaQuery(
              data: MediaQueryData(textScaler: TextScaler.linear(textScale)),
              child: Align(
                alignment: Alignment.topLeft,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (final condition in [WeatherCondition.cloudy, WeatherCondition.rain])
                      RepaintBoundary(
                        key: ValueKey(condition),
                        child: WeatherDisplayText(
                          '$weatherInlineIcon 12°C',
                          style: style,
                          maxWidth: 250,
                          inlineIcon: WeatherGlyph(
                            key: ValueKey((condition, 'icon')),
                            condition: condition,
                            pack: pack,
                            scale: scale,
                            textStyle: style,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        );
        final cloud = find.byKey(const ValueKey(WeatherCondition.cloudy));
        final rain = find.byKey(const ValueKey(WeatherCondition.rain));
        double baseline(Finder row) => tester.renderObject<RenderParagraph>(
          find.descendant(of: row, matching: find.byType(RichText)).first,
        ).computeDistanceToActualBaseline(TextBaseline.alphabetic);
        final cloudBaseline = baseline(cloud);
        final rainBaseline = baseline(rain);
        final bodyWidth = tester.getSize(find.byKey(
          const ValueKey((WeatherCondition.cloudy, 'icon')),
        )).width;
        expect(tester.getSize(find.byKey(
          const ValueKey((WeatherCondition.rain, 'icon')),
        )).width, closeTo(bodyWidth, .01), reason: '$pack at ×$scale');
        expect(rainBaseline, closeTo(cloudBaseline, .01));
        await tester.runAsync(() async {
          final cloudPixels = await _paintedRows(tester, cloud, width: bodyWidth);
          final rainPixels = await _paintedRows(tester, rain, width: bodyWidth);
          final baselineRow = (cloudBaseline * _pixelRatio).round();
          expect(rainPixels.take(baselineRow), cloudPixels.take(baselineRow));
          expect(rainPixels.skip(baselineRow + 1).any((row) => row), isTrue);
        });
      }
    }
  });

  testWidgets('all weather drawings track the rendered capital height', (tester) async {
    await loadDesignFonts(tester);
    for (final (family, size, scale) in [
      ('Outfit', 20.0, 1.0),
      ('PanelSans', 30.0, 1.4),
    ]) {
      final style = TextStyle(
        fontFamily: family,
        fontSize: size,
        color: Colors.white,
      );
      await tester.pumpWidget(
        Directionality(
          textDirection: TextDirection.ltr,
          child: MediaQuery(
            data: MediaQueryData(textScaler: TextScaler.linear(scale)),
            child: DefaultTextStyle(
              style: style,
              child: Align(
                alignment: Alignment.topLeft,
                child: Wrap(
                  children: [
                    const RepaintBoundary(
                      key: ValueKey('capital'),
                      child: Text('H'),
                    ),
                    for (final pack in WeatherIconPack.values)
                      for (final condition in WeatherCondition.values)
                        RepaintBoundary(
                          key: ValueKey((pack, condition)),
                          child: Padding(
                            padding: const EdgeInsets.all(2),
                            child: WeatherGlyph(
                              condition: condition,
                              pack: pack,
                              color: Colors.white,
                            ),
                          ),
                        ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );

      await tester.runAsync(() async {
        final capital = await _paintedHeight(tester, const ValueKey('capital'));
        for (final pack in WeatherIconPack.values) {
          for (final condition in WeatherCondition.values) {
          final key = ValueKey((pack, condition));
          final finder = find.byKey(key);
          final rows = await _paintedRows(tester, finder);
          final render = tester.renderObject<RenderBox>(
            find.descendant(of: finder, matching: find.byType(WeatherGlyph)),
          );
          final baseline = render.getDryBaseline(
            render.constraints,
            TextBaseline.alphabetic,
          )!;
          final bodyRows = ((baseline + 2) * _pixelRatio).round();
          final glyph = _heightOfPaintedRows(rows.take(bodyRows).toList(), key);
            // Text hinting and antialiasing can round the painted edges differently.
            expect(
              glyph,
              closeTo(capital, 1),
              reason: '$family at $scale: $pack $condition',
            );
          }
        }
      });
    }
  });

  testWidgets('inline and standalone weather glyphs scale once', (tester) async {
    const inline = ValueKey('inline');
    const standalone = ValueKey('standalone');
    const style = TextStyle(fontFamily: 'Outfit', fontSize: 24);
    await tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.ltr,
        child: MediaQuery(
          data: const MediaQueryData(textScaler: TextScaler.linear(1.5)),
          child: const Column(
            children: [
              WeatherGlyph(
                key: standalone,
                condition: WeatherCondition.sun,
                pack: WeatherIconPack.standard,
                textStyle: style,
              ),
              WeatherDisplayText(
                '$weatherInlineIcon H',
                style: style,
                inlineIcon: WeatherGlyph(
                  key: inline,
                  condition: WeatherCondition.sun,
                  pack: WeatherIconPack.standard,
                  textStyle: style,
                ),
              ),
            ],
          ),
        ),
      ),
    );
    final size = tester.getRect(find.byKey(standalone)).size;
    expect(tester.getRect(find.byKey(inline)).height, closeTo(size.height, .01));
    expect(tester.getRect(find.byKey(inline)).width, closeTo(size.width, .01));
  });

  testWidgets(
    'every custom set paints distinct conditions using the selected tint',
    (tester) async {
      const capture = bool.fromEnvironment('WEATHER_ICON_CAPTURE');
      if (capture) await loadDesignFonts(tester);
      const tint = Color(0xff3978ba);
      final packs = WeatherIconPack.values
          .where((pack) => pack != WeatherIconPack.standard)
          .toList();
      await tester.pumpWidget(
        MaterialApp(
          home: Wrap(
            children: [
              for (final pack in packs)
                for (final condition in WeatherCondition.values)
                  WeatherGlyph(
                    key: ValueKey((pack, condition)),
                    condition: condition,
                    pack: pack,
                    textStyle: const TextStyle(fontSize: 24),
                    color: tint,
                  ),
            ],
          ),
        ),
      );

      await tester.runAsync(() async {
        final masks = <(WeatherIconPack, WeatherCondition), String>{};
        final sheet = capture ? ui.PictureRecorder() : null;
        final sheetCanvas = sheet == null ? null : Canvas(sheet);
        sheetCanvas?.drawColor(const Color(0xfff2f5fa), BlendMode.src);
        void caption(String text, Offset offset, double width) {
          final label = TextPainter(
            text: TextSpan(text: text, style: const TextStyle(
              fontFamily: 'Roboto', fontSize: 11, color: Color(0xff263547))),
            textDirection: TextDirection.ltr,
          )..layout(maxWidth: width);
          label.paint(sheetCanvas!, offset);
          label.dispose();
        }
        for (final pack in packs) {
          for (final condition in WeatherCondition.values) {
            final glyph = find.byKey(ValueKey((pack, condition)));
            final painter = tester
                .widget<CustomPaint>(
                  find.descendant(
                    of: glyph,
                    matching: find.byType(CustomPaint),
                  ),
                )
                .painter!;
            if (sheetCanvas != null) {
              final x = 118.0 + condition.index * 66;
              final y = packs.indexOf(pack) * 74.0;
              if (condition == WeatherCondition.values.first) {
                caption(switch (pack) {
                  WeatherIconPack.outline => 'Контурные',
                  WeatherIconPack.solid => 'С заливкой',
                  WeatherIconPack.duotone => 'Двухтонные',
                  WeatherIconPack.pixel => 'Пиксельные',
                  WeatherIconPack.geometric => 'Геометрические',
                  WeatherIconPack.circled => 'В круге',
                  _ => pack.name,
                }, Offset(12, y + 20), 100);
              }
              sheetCanvas.save();
              sheetCanvas.translate(x + 12, y + 5);
              painter.paint(sheetCanvas, const Size.square(36));
              sheetCanvas.restore();
              caption(switch (condition) {
                WeatherCondition.unknown => 'Нет данных',
                WeatherCondition.sun => 'Солнце',
                WeatherCondition.moon => 'Ночь',
                WeatherCondition.partlyCloudy => 'Солнце\nи облака',
                WeatherCondition.cloudy => 'Облака',
                WeatherCondition.rain => 'Дождь',
                WeatherCondition.snow => 'Снег',
                WeatherCondition.storm => 'Гроза',
                WeatherCondition.fog => 'Туман',
                WeatherCondition.wind => 'Ветер',
              }, Offset(x, y + 46), 64);
            }
            final recorder = ui.PictureRecorder();
            painter.paint(Canvas(recorder), const Size.square(24));
            final picture = recorder.endRecording();
            final image = picture.toImageSync(24, 24);
            try {
              final data = (await image.toByteData())!;
              final alpha = <int>[];
              for (var i = 0; i < data.lengthInBytes; i += 4) {
                alpha.add(data.getUint8(i + 3));
                if (alpha.last == 255) expect(data.getUint32(i), 0x3978baff);
              }
              expect(
                alpha.where((a) => a == 255).length,
                greaterThan(5),
                reason: '$pack $condition',
              );
              if (pack == WeatherIconPack.duotone) {
                expect(
                  alpha.where((a) => a >= 120 && a <= 124).length,
                  greaterThan(5),
                );
              }
              expect(alpha.first, 0);
              masks[(pack, condition)] = String.fromCharCodes(alpha);
            } finally {
              image.dispose();
              picture.dispose();
            }
          }
        }
        expect(masks.values.toSet(), hasLength(masks.length));
        if (sheet != null) {
          final picture = sheet.endRecording();
          final image = picture.toImageSync(780, packs.length * 74);
          try {
            final png = await image.toByteData(format: ui.ImageByteFormat.png);
            final file = File('.local/weather-icons-preview.png');
            await file.parent.create(recursive: true);
            await file.writeAsBytes(png!.buffer.asUint8List());
          } finally {
            image.dispose();
            picture.dispose();
          }
        }
      });
    },
  );
}

const _pixelRatio = 4.0;

Future<List<bool>> _paintedRows(WidgetTester tester, Finder finder, {double? width}) async {
  final boundary = tester.renderObject<RenderRepaintBoundary>(finder);
  final image = boundary.toImageSync(pixelRatio: _pixelRatio);
  try {
    final pixels = (await image.toByteData())!;
    final columns = width == null ? image.width : (width * _pixelRatio).floor();
    return List.generate(image.height, (y) {
      for (var x = 0; x < columns; x++) {
        if (pixels.getUint8((y * image.width + x) * 4 + 3) < 32) {
          continue;
        }
        return true;
      }
      return false;
    });
  } finally {
    image.dispose();
  }
}

Future<double> _paintedHeight(WidgetTester tester, Key key) async {
  final rows = await _paintedRows(tester, find.byKey(key));
  return _heightOfPaintedRows(rows, key);
}

double _heightOfPaintedRows(List<bool> rows, Key key) {
  final top = rows.indexOf(true);
  expect(top, isNonNegative, reason: '$key must paint');
  return (rows.lastIndexOf(true) - top + 1) / _pixelRatio;
}
