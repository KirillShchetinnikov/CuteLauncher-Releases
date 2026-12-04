import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:provider/provider.dart';

import '../adaptive_landscape.dart';
import '../providers/weather_service.dart';
import 'adaptive_landscape_background.dart';

class WallpaperPrecipitation extends StatelessWidget {
  final LandscapeEffectsColors colors;
  const WallpaperPrecipitation({super.key, required this.colors});

  @override
  Widget build(BuildContext context) {
    if (!TickerMode.valuesOf(context).enabled ||
        MediaQuery.disableAnimationsOf(context)) {
      return const SizedBox.shrink();
    }
    final conditions = context.select((WeatherService? service) {
      final data = service?.hideHomeWeather == false
          ? service?.weatherData
          : null;
      return (
        weather: landscapeWeather(data),
        detail: (code: data?.currentConditionCode, wind: data?.windSpeed),
      );
    });
    if (conditions.weather != LandscapeWeather.rain &&
        conditions.weather != LandscapeWeather.snow) {
      return const SizedBox.shrink();
    }
    return _FallingPrecipitation(
      weather: conditions.weather,
      detail: conditions.detail,
      colors: colors,
    );
  }
}

class _FallingPrecipitation extends StatefulWidget {
  final LandscapeWeather weather;
  final LandscapeWeatherDetail detail;
  final LandscapeEffectsColors colors;
  const _FallingPrecipitation({
    required this.weather,
    required this.detail,
    required this.colors,
  });

  @override
  State<_FallingPrecipitation> createState() => _FallingPrecipitationState();
}

class _FallingPrecipitationState extends State<_FallingPrecipitation>
    with SingleTickerProviderStateMixin, WidgetsBindingObserver {
  final _seconds = ValueNotifier<double>(0);
  late final Ticker _ticker;
  double _startSeconds = 0;

  @override
  void initState() {
    super.initState();
    _ticker = createTicker((elapsed) {
      _seconds.value =
          _startSeconds +
          elapsed.inMicroseconds / Duration.microsecondsPerSecond;
    });
    WidgetsBinding.instance.addObserver(this);
    didChangeAppLifecycleState(
      WidgetsBinding.instance.lifecycleState ?? AppLifecycleState.resumed,
    );
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed) {
      _ticker.stop();
    } else if (!_ticker.isActive) {
      _startSeconds = _seconds.value;
      _ticker.start();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _ticker.dispose();
    _seconds.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => IgnorePointer(
    child: RepaintBoundary(
      child: CustomPaint(
        painter: LandscapeEffectsPainter(
          const LandscapeConfiguration(motion: true, clouds: false, fog: false),
          widget.weather,
          LandscapePhase.day,
          _seconds,
          detail: widget.detail,
          colors: widget.colors,
          lightning: false,
        ),
      ),
    ),
  );
}
