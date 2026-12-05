import 'package:flutter/material.dart';

import '../weather_text_format.dart';
import 'weather_glyph.dart';

final _inlineSymbol = RegExp(
  '$weatherInlineIcon|$weatherInlineWindArrow([↓↙←↖↑↗→↘])',
);

/// Use the same line limits before scaling the real widget or its preview.
double? weatherTextMaxWidth(
  WeatherTextFormat format, {
  double? backgroundScreenWidth,
}) => format.isStandard
    ? null
    : backgroundScreenWidth == null
    ? 300
    : backgroundScreenWidth * .75;

/// Keeps explicit line breaks while limiting the width of each custom line.
class WeatherDisplayText extends StatelessWidget {
  const WeatherDisplayText(
    this.text, {
    super.key,
    required this.style,
    this.maxWidth,
    this.singleLine = false,
    this.inlineIcon,
    this.iconScale = 1,
    this.alignment = 'left',
  });

  final String text;
  final TextStyle? style;
  final double? maxWidth;
  final bool singleLine;
  final Widget? inlineIcon;
  final double iconScale;
  final String alignment;

  @override
  Widget build(BuildContext context) {
    final width = maxWidth;
    final display = singleLine ? text.replaceAll('\n', ' ') : text;
    Widget line(String value, {int? maxLines, TextOverflow? overflow}) {
      if (!value.contains(_inlineSymbol)) {
        return Text(
          value,
          style: style,
          maxLines: maxLines,
          overflow: overflow,
        );
      }
      final spans = <InlineSpan>[];
      var offset = 0;
      for (final match in _inlineSymbol.allMatches(value)) {
        spans.add(TextSpan(text: value.substring(offset, match.start)));
        if (match[1] case final arrow?) {
          final fontSize =
              DefaultTextStyle.of(context).style.merge(style).fontSize ?? 14;
          spans.add(TextSpan(
            text: arrow,
            style: TextStyle(fontSize: fontSize * iconScale),
          ));
        } else if (inlineIcon case final icon?) {
          spans.add(WidgetSpan(
            // WidgetSpan scales its child using the enclosing text size.
            child: MediaQuery.withNoTextScaling(child: icon),
            alignment: icon is WeatherGlyph
                ? PlaceholderAlignment.baseline
                : PlaceholderAlignment.aboveBaseline,
            baseline: TextBaseline.alphabetic,
          ));
        }
        offset = match.end;
      }
      spans.add(TextSpan(text: value.substring(offset)));
      return Text.rich(
        TextSpan(children: spans),
        style: style,
        maxLines: maxLines,
        overflow: overflow,
      );
    }

    if (width == null) return line(display, maxLines: singleLine ? 1 : null);
    return ConstrainedBox(
      constraints: BoxConstraints(maxWidth: width),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        textDirection: TextDirection.ltr,
        crossAxisAlignment: switch (alignment) {
          'right' => CrossAxisAlignment.end, 'center' => CrossAxisAlignment.center,
          _ => CrossAxisAlignment.start,
        },
        children: [
          for (final value in display.split('\n'))
            // Custom output has at most two explicitly separated lines.
            // Each line keeps text and condition glyphs in the same flow.
            line(value, maxLines: 1, overflow: TextOverflow.ellipsis),
        ],
      ),
    );
  }
}
