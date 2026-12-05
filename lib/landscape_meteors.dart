import 'dart:math' as math;

import 'landscape_sky_events.dart';

class LandscapeMeteorFlight {
  final double x, y, tailX, tailY, opacity;
  const LandscapeMeteorFlight(
    this.x,
    this.y,
    this.tailX,
    this.tailY,
    this.opacity,
  );
}

/// The live scene supplies its event schedule. Previews use repeatable samples.
class LandscapeMeteors {
  static const duration = 1.25;
  static double _period(bool demo) => demo ? 5.5 : 30;
  static List<double> _offsets(bool demo) =>
      demo ? const [.8, 3.6] : const [2, 18];

  static List<LandscapeMeteorFlight> at(
    double seconds, {
    bool demo = false,
    LandscapeSkyEvents? events,
  }) {
    if (events != null) {
      final event = events.at(seconds);
      if (event == null) return const [];
      return [
        _flight(
          (seconds - event.start) / event.duration,
          event.x,
          event.y,
          event.dx,
          event.dy,
          fromRight: event.x > .5,
        ),
      ];
    }
    final period = _period(demo);
    final cycle = (seconds / period).floor();
    final phase = seconds - cycle * period;
    final result = <LandscapeMeteorFlight>[];
    for (var i = 0; i < 2; i++) {
      final elapsed = phase - _offsets(demo)[i];
      if (elapsed < 0 || elapsed >= duration) continue;
      final progress = elapsed / duration;
      final random = math.Random(781 + cycle * 719 + i * 37);
      result.add(
        _flight(
          progress,
          random.nextDouble(),
          random.nextDouble(),
          random.nextDouble(),
          random.nextDouble(),
        ),
      );
    }
    return result;
  }

  static LandscapeMeteorFlight _flight(
    double progress,
    double x,
    double y,
    double span,
    double descent, {
    bool fromRight = false,
  }) {
    final dx = .10 + span * .09, dy = .07 + descent * .06;
    final tail = math.min(1.0, progress * 5) * .35;
    final headX = .13 + (fromRight ? 1 - x : x) * .52 + dx * progress;
    return LandscapeMeteorFlight(
      fromRight ? 1 - headX : headX,
      .035 + y * .055 + dy * progress,
      (fromRight ? -dx : dx) * tail,
      dy * tail,
      math.sin(progress * math.pi),
    );
  }

  static double untilBoundary(
    double seconds, {
    bool demo = false,
    LandscapeSkyEvents? events,
  }) {
    if (events != null) return events.untilBoundary(seconds);
    final period = _period(demo);
    final phase = seconds % period;
    var wait = period;
    for (final offset in _offsets(demo)) {
      for (final boundary in [offset, offset + duration]) {
        var delta = boundary - phase;
        if (delta <= .000001) delta += period;
        wait = math.min(wait, delta);
      }
    }
    return wait;
  }
}
