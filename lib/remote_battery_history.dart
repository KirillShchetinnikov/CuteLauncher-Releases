import 'dart:convert';

typedef BatteryPoint = ({int day, int level});

class RemoteBatteryHistory {
  final String? name;
  final int startDay, startLevel, since, drops;
  final bool pendingRise;
  final List<BatteryPoint> points;

  RemoteBatteryHistory._(
    this.name,
    this.startDay,
    this.startLevel,
    this.since,
    this.drops,
    this.pendingRise,
    this.points,
  );

  static RemoteBatteryHistory? parse(String? encoded) {
    if (encoded == null) return null;
    try {
      final data = jsonDecode(encoded);
      if (data case {
        'startDay': int start,
        'startLevel': int level,
        'since': int since,
        'drops': int drops,
        'points': List raw,
      }) {
        final points = <BatteryPoint>[];
        for (final item in raw) {
          if (item case [int day, int value] when value >= 0 && value <= 100) {
            if (points.isNotEmpty && day <= points.last.day) return null;
            points.add((day: day, level: value));
          } else {
            return null;
          }
        }
        if (points.isNotEmpty &&
            level >= 0 &&
            level <= 100 &&
            since <= points.last.day &&
            start <= points.last.day) {
          return RemoteBatteryHistory._(
            data['name'] as String?,
            start,
            level,
            since,
            drops,
            data['riseTime'] != null,
            points,
          );
        }
      }
    } on FormatException {
      return null;
    }
    return null;
  }

  int get days => points.last.day - startDay;
  int get decline => startLevel - points.last.level;
  double? get weeklyRate =>
      days >= 14 && drops >= 2 && decline > 0 && !pendingRise
      ? 7 * decline / days
      : null;

  static DateTime date(int day) => DateTime.utc(1970, 1, 1 + day);
}
