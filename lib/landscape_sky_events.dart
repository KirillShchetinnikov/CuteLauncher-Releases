import 'dart:math' as math;

/// Randomize one event within each time slot. Seeded slots are cheap to seek
/// after a long pause and give the scheduler and painter the same event.
class LandscapeSkyEvents {
  LandscapeSkyEvents.meteors({int? seed}) : this._(15, .9, 1.6, seed);
  LandscapeSkyEvents.lightning({int? seed}) : this._(13, .32, .55, seed);

  LandscapeSkyEvents._(this._period, this._shortest, this._longest, int? seed)
    : _seed = seed ?? math.Random().nextInt(1 << 30);

  final double _period, _shortest, _longest;
  final int _seed;
  int? _slot;
  late LandscapeSkyEvent _current, _next;

  LandscapeSkyEvent _sample(int slot) {
    final random = math.Random(_seed + 719 * slot);
    final duration = _shortest + random.nextDouble() * (_longest - _shortest);
    // Leave a gap on each side so two flashes cannot run into each other.
    final start =
        slot * _period + 1 + random.nextDouble() * (_period - duration - 2);
    return LandscapeSkyEvent(
      start,
      duration,
      random.nextDouble(),
      random.nextDouble(),
      random.nextDouble(),
      random.nextDouble(),
    );
  }

  void _seek(double seconds) {
    final slot = (seconds / _period).floor();
    if (slot == _slot) return;
    _current = _slot == slot - 1 ? _next : _sample(slot);
    _next = _sample(slot + 1);
    _slot = slot;
  }

  LandscapeSkyEvent? at(double seconds) {
    _seek(seconds);
    return seconds >= _current.start && seconds < _current.end
        ? _current
        : null;
  }

  double untilBoundary(double seconds) {
    _seek(seconds);
    if (seconds < _current.start) return _current.start - seconds;
    if (seconds < _current.end) return _current.end - seconds;
    return _next.start - seconds;
  }
}

class LandscapeSkyEvent {
  final double start, duration;
  // Unit samples for horizontal/vertical position and span of the path.
  final double x, y, dx, dy;
  const LandscapeSkyEvent(
    this.start,
    this.duration,
    this.x,
    this.y,
    this.dx,
    this.dy,
  );
  double get end => start + duration;
}
