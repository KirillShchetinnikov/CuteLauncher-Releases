import 'package:flutter/widgets.dart';

/// Retarget with a cubic Hermite segment ending at rest. Bound the incoming
/// slope so a shorter step never overshoots or continues in the old direction.
class ScrollMotion extends Simulation {
  ScrollMotion._(
    this._from,
    this._target,
    this._duration,
    this._relative,
    this._slope,
    this._ramp,
  );

  final double _duration;
  double _from, _target;
  bool _relative;
  double get target => _target;
  bool get relative => _relative;
  double _start = 0, _time = 0, _slope;
  double _ramp;
  double _carry = 0, _carryTime = 1;

  static final _motions = Expando<ScrollMotion>();

  static ScrollMotion? active(ScrollPosition position) {
    final motion = _motions[position];
    if (motion == null ||
        !position.isScrollingNotifier.value ||
        motion.isDone(motion._time)) {
      return null;
    }
    return motion;
  }

  /// Retarget on the same frame clock, even when repeats arrive between frames.
  static void animate(
    ScrollPosition position,
    double target, {
    required Duration duration,
    double initialSlope = 0,
    double initialRamp = 0,
    bool relative = false,
    double step = double.infinity,
  }) {
    assert(initialRamp >= 0 && initialRamp <= .5);
    if (position is! ScrollPositionWithSingleContext) {
      position.animateTo(target, duration: duration, curve: Curves.easeInOut);
      return;
    }
    final motion = active(position);
    final seconds = duration.inMicroseconds / Duration.microsecondsPerSecond;
    if (motion != null && motion._duration == seconds) {
      motion._retarget(position.pixels, target, relative, step);
      return;
    }
    final next = ScrollMotion._(
      position.pixels,
      target,
      seconds,
      relative,
      initialSlope,
      initialRamp,
    );
    final activity = DrivenScrollActivity.simulation(
      position,
      next,
      vsync: position.context.vsync,
    );
    _motions[position] = next;
    position.beginActivity(activity);
    activity.done.whenComplete(() {
      if (_motions[position] == next) _motions[position] = null;
    });
  }

  void _retarget(double from, double to, bool byStep, double step) {
    if (target == to && relative == byStep) return;
    final velocity = dx(_time);
    _ramp = 0;
    final distance = to - from;
    // Blend any unfinished cards into the new step instead of jumping over
    // them. Only the backlog follows the repeat cadence, never the final step.
    _carry = distance - distance.clamp(-step, step);
    final interval = _time - _start;
    if (interval > 0 || _start == 0) {
      // At the next repeat the two curves reach complementary fractions
      // t and 1-t. Together they cover at least one card without a hard stop.
      _carryTime = interval > 0 && interval < _duration / 2
          ? interval / (1 - interval / _duration)
          : _duration;
    }
    final rate = (distance - _carry) / _duration + _carry / _carryTime;
    _slope = (velocity / rate).clamp(0.0, 3.0);
    _from = from;
    _target = to;
    _start = _time;
    _relative = byStep;
  }

  @override
  double x(double time) {
    _time = time;
    if (isDone(time)) return target;
    final elapsed = time - _start;
    return _from +
        (target - _from - _carry) * _progress(elapsed / _duration) +
        _carry * _progress(elapsed / _carryTime);
  }

  double _progress(double t) {
    if (t >= 1) return 1;
    if (_ramp == 0) {
      return t * t * (3 - 2 * t) + _slope * t * (1 - t) * (1 - t);
    }
    // Integrate a short linear acceleration, constant speed and mirrored stop.
    final edge = t < .5 ? t : 1 - t;
    final distance = edge < _ramp ? edge * edge / (2 * _ramp) : edge - _ramp / 2;
    final fraction = distance / (1 - _ramp);
    return t < .5 ? fraction : 1 - fraction;
  }

  @override
  double dx(double time) {
    final elapsed = time - _start;
    return (target - _from - _carry) / _duration * _rate(elapsed / _duration) +
        _carry / _carryTime * _rate(elapsed / _carryTime);
  }

  double _rate(double t) {
    if (t >= 1) return 0;
    if (_ramp == 0) return (1 - t) * (6 * t + _slope * (1 - 3 * t));
    final edge = t < .5 ? t : 1 - t;
    return (edge / _ramp).clamp(0.0, 1.0) / (1 - _ramp);
  }

  @override
  bool isDone(double time) => time + 1e-9 >= _start + _duration;
}
