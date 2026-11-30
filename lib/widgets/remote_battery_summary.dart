import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:intl/intl.dart' show NumberFormat;

import '../l10n/app_localizations.dart';
import '../remote_battery_history.dart';

class RemoteBatterySummary extends StatelessWidget {
  final int? level;
  final RemoteBatteryHistory? history;
  const RemoteBatterySummary({
    super.key,
    required this.level,
    required this.history,
  });

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final h = history;
    final current = level;
    final dateFormat = MaterialLocalizations.of(context).formatShortDate;
    final last = h?.points.last;
    final String title;
    if (current != null) {
      title = l.remoteBatteryCurrent(current);
    } else if (last != null) {
      title = l.remoteBatteryLast(
        last.level,
        dateFormat(RemoteBatteryHistory.date(last.day)),
      );
    } else {
      title = '${l.remoteBatteryTitle} —';
    }
    final lines = <String>[];
    if (h != null && current != null && current == h.points.last.level) {
      final rate = h.weeklyRate;
      if (rate != null) {
        final locale = Localizations.localeOf(context).toString();
        lines.add(
          l.remoteBatteryWeekly(NumberFormat('0.##', locale).format(rate)),
        );
        final daysLeft = current * 7 / rate;
        final duration = daysLeft >= 60
            ? l.remoteBatteryMonths((daysLeft / 30.44).round())
            : daysLeft >= 14
            ? l.remoteBatteryWeeks((daysLeft / 7).round())
            : l.remoteBatteryDays(daysLeft.ceil());
        lines.add(l.remoteBatteryEstimate(duration));
      } else if (h.decline > 0 && !h.pendingRise) {
        lines.add(
          h.days == 0
              ? l.remoteBatteryDropToday(h.decline)
              : l.remoteBatteryDrop(h.decline, h.days),
        );
      } else {
        final held = h.points.last.day - h.since;
        lines.add(
          held == 0
              ? l.remoteBatteryToday
              : l.remoteBatteryHeld(l.remoteBatteryDays(held)),
        );
      }
    }
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(title, style: Theme.of(context).textTheme.titleMedium),
          for (final line in lines) Text(line),
          if (h != null) ...[
            const SizedBox(height: 10),
            Text(
              l.remoteBatteryHistory,
              style: Theme.of(context).textTheme.labelMedium,
            ),
            _ChargeChart(points: h.points),
          ],
        ],
      ),
    );
  }
}

class _ChargeChart extends StatelessWidget {
  final List<BatteryPoint> points;
  const _ChargeChart({required this.points});

  @override
  Widget build(BuildContext context) {
    final first = points.first, last = points.last;
    final levels = points.map((point) => point.level);
    // A visible vertical range also gives flat histories an honest scale.
    final min = math.min(90, (levels.reduce(math.min) ~/ 10) * 10);
    final max = math.max(min + 10, (levels.reduce(math.max) / 10).ceil() * 10);
    final theme = Theme.of(context);
    final date = MaterialLocalizations.of(context).formatShortDate;
    return DefaultTextStyle(
      style: theme.textTheme.bodySmall!,
      child: Directionality(
        textDirection: TextDirection.ltr,
        child: Column(
          children: [
            Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text('$max%'),
                    const SizedBox(height: 22),
                    Text('$min%'),
                  ],
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: CustomPaint(
                    size: const Size(double.infinity, 54),
                    painter: _ChargePainter(
                      points,
                      min,
                      max,
                      theme.colorScheme.primary,
                      theme.dividerColor,
                    ),
                  ),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(date(RemoteBatteryHistory.date(first.day))),
                if (first.day != last.day)
                  Text(date(RemoteBatteryHistory.date(last.day))),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ChargePainter extends CustomPainter {
  final List<BatteryPoint> points;
  final int min, max;
  final Color color, gridColor;
  const _ChargePainter(
    this.points,
    this.min,
    this.max,
    this.color,
    this.gridColor,
  );

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = gridColor;
    const pad = 3.0;
    for (final y in [pad, size.height - pad]) {
      canvas.drawLine(Offset(pad, y), Offset(size.width - pad, y), paint);
    }
    paint
      ..color = color
      ..strokeWidth = 2;
    final span = math.max(1, points.last.day - points.first.day);
    Offset? previous;
    for (var i = 0; i < points.length; i++) {
      final p = points[i];
      final xy = Offset(
        pad + (p.day - points.first.day) / span * (size.width - 2 * pad),
        pad + (max - p.level) / (max - min) * (size.height - 2 * pad),
      );
      if (previous != null && p.day == points[i - 1].day + 1) {
        final step = Offset(xy.dx, previous.dy);
        canvas.drawLine(previous, step, paint);
        canvas.drawLine(step, xy, paint);
      }
      canvas.drawCircle(xy, 2, paint);
      previous = xy;
    }
  }

  @override
  bool shouldRepaint(_ChargePainter old) =>
      old.points != points || old.color != color || old.gridColor != gridColor;
}
