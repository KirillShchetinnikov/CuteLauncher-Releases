import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:provider/provider.dart';

import '../adaptive_landscape.dart';
import '../landscape_sky_events.dart';
import '../models/weather_data.dart';
import '../providers/weather_service.dart';
import '../providers/settings_service.dart';
import '../providers/video_folder_service.dart';
import '../providers/wallpaper_service.dart';
import 'adaptive_landscape_background.dart';

/// Shared by the weather layer and seasonal snow so only one renderer
/// supplies falling particles on a still background.
bool wallpaperWeatherEnabled(BuildContext context) {
  final source = context.select<SettingsService?, String?>(
    (s) =>
        s != null &&
            !s.memorySaverEnabled &&
            supportsWallpaperPrecipitation(s.backgroundSource) &&
            s.wallpaperPrecipitation
        ? s.backgroundSource
        : null,
  );
  if (source == null ||
      !TickerMode.valuesOf(context).enabled ||
      MediaQuery.disableAnimationsOf(context))
    return false;
  if (source == 'picture')
    return context.select<WallpaperService?, bool>((s) => s?.video == null);
  if (source == mediaFolderSource)
    return context.select<VideoFolderService?, bool>(
      (s) => s?.clip?.isImage == true,
    );
  return true;
}

bool hasWallpaperPrecipitation(BuildContext context) =>
    context.select<WeatherService?, bool>((s) {
      final weather = landscapeWeather(
        s?.hideHomeWeather == false ? s?.weatherData : null,
      );
      return weather == LandscapeWeather.snow ||
          weather == LandscapeWeather.rain;
    });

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
        clearNight: data?.getCondition() == WeatherCondition.moon,
        detail: (code: data?.currentConditionCode, wind: data?.windSpeed),
      );
    });
    if (!conditions.clearNight &&
        conditions.weather != LandscapeWeather.rain &&
        conditions.weather != LandscapeWeather.snow) {
      return const SizedBox.shrink();
    }
    return _FallingPrecipitation(
      clearNight: conditions.clearNight,
      weather: conditions.weather,
      detail: conditions.detail,
      colors: colors,
    );
  }
}

class _FallingPrecipitation extends StatefulWidget {
  final bool clearNight;
  final LandscapeWeather weather;
  final LandscapeWeatherDetail detail;
  final LandscapeEffectsColors colors;
  const _FallingPrecipitation({
    required this.clearNight,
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
  late final _particles = FallingPrecipitation();
  late final _lightning = LandscapeSkyEvents.lightning();
  late final _meteors = LandscapeSkyEvents.meteors();
  Timer? _wake;
  bool _visible = false;

  @override
  void initState() {
    super.initState();
    _ticker = createTicker((elapsed) {
      _seconds.value =
          _startSeconds +
          elapsed.inMicroseconds / Duration.microsecondsPerSecond;
      if (widget.clearNight && _meteors.at(_seconds.value) == null) _schedule();
    });
    WidgetsBinding.instance.addObserver(this);
    didChangeAppLifecycleState(
      WidgetsBinding.instance.lifecycleState ?? AppLifecycleState.resumed,
    );
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _visible = isSceneVisible(state);
    _schedule();
  }

  @override
  void didUpdateWidget(_FallingPrecipitation oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.clearNight != widget.clearNight) _schedule();
  }

  void _schedule() {
    if (!_visible) {
      _wake?.cancel();
      _wake = null;
      _ticker.stop();
      return;
    }
    final t = _seconds.value;
    if (widget.clearNight && _meteors.at(t) == null) {
      _ticker.stop();
      if (_wake == null) {
        final delay = Duration(
          microseconds:
              (_meteors.untilBoundary(t) * Duration.microsecondsPerSecond)
                  .ceil(),
        );
        _wake = Timer(delay, () {
          _wake = null;
          _seconds.value =
              t + delay.inMicroseconds / Duration.microsecondsPerSecond;
          _schedule();
        });
      }
      return;
    }
    _wake?.cancel();
    _wake = null;
    if (!_ticker.isActive) {
      _startSeconds = t;
      _ticker.start();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _wake?.cancel();
    _ticker.dispose();
    _seconds.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => IgnorePointer(
    child: RepaintBoundary(
      child: CustomPaint(
        painter: widget.clearNight
            ? LandscapeMeteorsPainter(
                _seconds,
                nightOpacity: 1,
                season: LandscapeSeason.summer,
                clipToHorizon: false,
                colors: widget.colors,
                events: _meteors,
              )
            : LandscapeEffectsPainter(
                const LandscapeConfiguration(
                  motion: true,
                  clouds: false,
                  fog: false,
                ),
                widget.weather,
                LandscapePhase.day,
                _seconds,
                detail: widget.detail,
                colors: widget.colors,
                particles: _particles,
                lightning: widget.detail.storm ? _lightning : null,
              ),
      ),
    ),
  );
}
