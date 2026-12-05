import '../weather_sources.dart';
import 'dart:async';
import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:provider/provider.dart';

import '../adaptive_landscape.dart';
import '../landscape_schedule.dart';
import '../landscape_clouds.dart';
import '../landscape_cloud_cache.dart';
import '../providers/memory_resources.dart';
import '../landscape_meteors.dart';
import '../landscape_sky_events.dart';
import '../providers/launcher_state.dart';
import '../providers/night_mode_service.dart';
import '../providers/settings_service.dart';
import '../providers/weather_service.dart';
import '../image_limits.dart';
import 'landscape_horizon.dart';
import 'landscape_photo_clouds.dart';

// A visible Android activity can briefly lose input focus during a HOME intent.
bool isSceneVisible(AppLifecycleState? state) =>
    state == null || state == AppLifecycleState.resumed || state == AppLifecycleState.inactive;

/// Bounded procedural scene and one decoded photo. Hidden Home does no work.
class AdaptiveLandscapeBackground extends StatefulWidget {
  final bool paceCombinedEffects;
  final Widget Function(Widget)? staticLayerBuilder;
  final Widget Function(Widget)? effectsLayerBuilder;
  final LandscapeEffectsColors? effectsColors;

  /// Decorative content above terrain, outside color filters.
  final Widget? informationLayer;
  final bool informationAboveWeather;
  const AdaptiveLandscapeBackground({
    super.key,
    this.paceCombinedEffects = false,
    this.staticLayerBuilder,
    this.effectsLayerBuilder,
    this.effectsColors,
    this.informationLayer,
    this.informationAboveWeather = false,
  });
  @override
  State<AdaptiveLandscapeBackground> createState() => _LandscapeState();
}

class _LandscapeState extends State<AdaptiveLandscapeBackground>
    with WidgetsBindingObserver, SingleTickerProviderStateMixin {
  Timer? _clock, _meteorWake;
  late final Ticker _motion;
  double _motionStartSeconds = 0;
  Timer? _combinedMotion;
  final _animationClock = Stopwatch();
  double get _animationSeconds =>
      _animationClock.elapsedMicroseconds / Duration.microsecondsPerSecond;
  final _frame = ValueNotifier<double>(0);
  final _cloudsMoveLeft = math.Random().nextBool();
  final _cloudCache = LandscapeCloudCache();
  late final _precipitation = FallingPrecipitation();
  late final _meteorEvents = LandscapeSkyEvents.meteors();
  late final _lightningEvents = LandscapeSkyEvents.lightning();
  MemoryResources? _cloudResources;
  bool _cloudCachePressure = false;
  DateTime _now = DateTime.now();
  bool _foreground = true;

  @override
  void initState() {
    super.initState();
    _motion = createTicker((elapsed) {
      _frame.value =
          _motionStartSeconds +
          elapsed.inMicroseconds / Duration.microsecondsPerSecond;
    });
    WidgetsBinding.instance.addObserver(this);
    _foreground = isSceneVisible(WidgetsBinding.instance.lifecycleState);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final resources = context.read<MemoryResources?>();
    if (!identical(resources, _cloudResources)) {
      _cloudResources?.unregister(this);
      _cloudResources = resources;
      resources?.register(
        this,
        clear: _cloudCache.clear,
        stats: () => const MemoryCacheStats(0, 0),
        activity: () => {'landscape_cloud_bytes': _cloudCache.bytes},
      );
    }
    _configure();
  }

  @override
  void didHaveMemoryPressure() {
    _cloudCache.clear();
    if (mounted) setState(() => _cloudCachePressure = true);
  }

  List<Map<String, dynamic>> _configure() {
    final settings = context.watch<SettingsService>();
    final visible = context.watch<LauncherState?>()?.launcherVisible ?? true;
    final demo = settings.landscapeDemo.value;
    final active =
        _foreground &&
        (visible || demo != null) &&
        TickerMode.valuesOf(context).enabled;
    if (!active || settings.memorySaverEnabled || !settings.landscape.clouds) {
      _cloudCache.clear();
    }
    if (active &&
        (settings.landscape.timeOfDay || settings.landscape.seasons)) {
      _now = DateTime.now();
      _clock ??= Timer.periodic(const Duration(minutes: 1), (_) {
        if (mounted) setState(() => _now = DateTime.now());
      });
    } else {
      _clock?.cancel();
      _clock = null;
    }
    final config = demo == null && settings.screenshotScene == null
        ? settings.landscape
        : settings.landscape.forDemo();
    final source = context.watch<WeatherService?>();
    final night = context.watch<NightModeService?>();
    final sceneNow = demo?.now ?? settings.screenshotScene?.now ?? _now;
    final solarDays = demo?.timeline.solarDays ??
        resolveLandscapeSchedule(
          sceneNow, config, night, source,
          request: active && config.timeOfDay,
        ).days;
    final condition =
        demo?.weather ??
        settings.screenshotScene?.weather ??
        landscapeWeather(
          source?.hideHomeWeather == true ? null : source?.weatherData,
        );
    final precipitation =
        condition == LandscapeWeather.rain ||
        condition == LandscapeWeather.snow;
    if (!config.clouds ||
        (!precipitation && condition != LandscapeWeather.cloudy)) {
      _cloudCache.clear();
    }
    final weatherMoving =
        config.motion &&
        demo?.sampleSeconds == null &&
        (config.precipitation && precipitation ||
            config.clouds &&
                (precipitation || condition == LandscapeWeather.cloudy));
    final animated =
        active &&
        !settings.memorySaverEnabled &&
        !MediaQuery.disableAnimationsOf(context);
    if (animated) {
      _animationClock.start();
    } else {
      _animationClock.stop();
    }
    final seconds = _animationSeconds;
    final lighting = landscapeLight(
      sceneNow,
      config,
      solarDays: solarDays,
    );
    final skyMoving = animated && landscapeNightOpacity(lighting) > 0;
    final events = demo == null && settings.screenshotScene == null ? _meteorEvents : null;
    final meteorMoving =
        skyMoving &&
        LandscapeMeteors.at(seconds, demo: demo != null, events: events).isNotEmpty;
    _meteorWake?.cancel();
    _meteorWake = null;
    if (skyMoving) {
      final wait = LandscapeMeteors.untilBoundary(seconds, demo: demo != null, events: events);
      _meteorWake = Timer(
        Duration(microseconds: (wait * Duration.microsecondsPerSecond).ceil()),
        () {
          if (mounted) setState(() {});
        },
      );
    }
    final moving = animated && (weatherMoving || meteorMoving);
    if (!moving || !widget.paceCombinedEffects) {
      _combinedMotion?.cancel();
      _combinedMotion = null;
    }
    if (moving && widget.paceCombinedEffects) {
      _motion.stop();
      _combinedMotion ??= Timer.periodic(const Duration(milliseconds: 100), (_) {
        _frame.value = _animationSeconds;
      });
    } else if (!moving) {
      _motion.stop();
      _frame.value = seconds;
    } else if (!_motion.isActive) {
      _motionStartSeconds = seconds;
      _frame.value = seconds;
      _motion.start();
    }
    return solarDays;
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final visible = isSceneVisible(state);
    if (_foreground == visible) return;
    _foreground = visible;
    // Dependency registration belongs to didChangeDependencies/build.
    if (!_foreground) {
      _cloudCache.clear();
      _clock?.cancel();
      _clock = null;
      _motion.stop();
      _combinedMotion?.cancel();
      _combinedMotion = null;
      _meteorWake?.cancel();
      _meteorWake = null;
      _animationClock.stop();
    } else if (mounted) {
      _cloudCachePressure = false;
      setState(() => _now = DateTime.now());
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _clock?.cancel();
    _motion.dispose();
    _combinedMotion?.cancel();
    _meteorWake?.cancel();
    _animationClock.stop();
    _frame.dispose();
    _cloudResources?.unregister(this);
    _cloudCache.clear();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsService>();
    return ValueListenableBuilder<LandscapeDemoFrame?>(
      valueListenable: settings.landscapeDemo,
      builder: (context, demo, _) => _buildScene(context, settings, demo),
    );
  }

  Widget _buildScene(
    BuildContext context,
    SettingsService settings,
    LandscapeDemoFrame? demo,
  ) {
    final solarDays = _configure();
    final config = demo == null && settings.screenshotScene == null
        ? settings.landscape
        : settings.landscape.forDemo();
    final now = demo?.now ?? settings.screenshotScene?.now ?? _now;
    final weather = context.watch<WeatherService?>();
    final night = context.watch<NightModeService?>();
    final coordinates = weather?.configuration;
    final latitude = coordinates?.source == WeatherSource.customOpenMeteo
        ? weather?.weatherData?.latitude
        : coordinates?.selectedCoordinates?.latitude;
    final season =
        demo?.season ??
        landscapeSeason(
          now,
          config,
          latitude: latitude ?? night?.configuration.latitude,
        );
    final phase = landscapePhase(
      now,
      config,
      solarDays: solarDays,
    );
    final lighting = landscapeLight(
      now,
      config,
      solarDays: solarDays,
    );
    final glow = LandscapeGlow.at(
      now,
      config,
      solarDays: solarDays,
    );
    final starAngle = landscapeStarAngle(now, config);
    final bodies = config.celestialBodies
        ? LandscapeCelestialState.at(
            now,
            config,
            solarDays: solarDays,
          )
        : null;
    final live =
        demo == null &&
        settings.screenshotScene == null &&
        weather?.hideHomeWeather != true;
    final data = live ? weather?.weatherData : null;
    final condition =
        demo?.weather ??
        settings.screenshotScene?.weather ??
        landscapeWeather(data);
    final sample = demo?.sample;
    final detail = (
      code: sample?.code ?? data?.currentConditionCode,
      wind: sample?.windSpeed ?? data?.windSpeed,
    );
    final canClear =
        detail.code != null && detail.code! >= 800 && detail.code! <= 802;
    final clearing = sample == LandscapeDemoWeather.rainbow
        ? now
        : live && canClear && config.precipitation && config.timeOfDay
        ? weather?.clearedAfterRain
        : null;
    final rainbow = landscapeRainbow(
      now,
      clearing,
      clearing == null
          ? 0.5
          : (bodies ??
                    LandscapeCelestialState.at(
                      now,
                      config,
                      solarDays: solarDays,
                    ))
                .sunProgress,
    );
    final photographic = config.variant == 'realistic';
    final photoClouds = photographic && config.clouds
        ? detail.photoClouds(condition)
        : null;
    final shade = config.clouds && !photographic ? detail.skyShade : 0.0;
    final staticScene = RepaintBoundary(
      child: config.variant == 'realistic'
          ? _PhotoScene(
              season: season,
              phase: phase,
              lighting: lighting,
              bodies: bodies,
              starAngle: starAngle,
              glow: glow,
            )
          : CustomPaint(
              painter: LandscapePainter(
                season,
                phase,
                lighting: lighting,
                bodies: bodies,
                starAngle: starAngle,
                glow: glow,
              ),
              child: const SizedBox.expand(),
            ),
    );
    return IgnorePointer(
      child: ExcludeSemantics(
        child: Stack(
          fit: StackFit.expand,
          children: [
            _staticLayer(
              AnimatedSwitcher(
                // Old normal-mode controllers keep their original 3s duration.
                // Recreate them at demo boundaries so every season uses 500ms.
                key: ValueKey(demo != null),
                duration:
                    settings.memorySaverEnabled ||
                        MediaQuery.disableAnimationsOf(context)
                    ? Duration.zero
                    : demo != null
                    ? const Duration(milliseconds: 500)
                    : const Duration(seconds: 3),
                child: SizedBox.expand(
                  key: ValueKey('${config.variant}_${season.name}'),
                  child: staticScene,
                ),
              ),
            ),
            if (widget.informationLayer != null && !widget.informationAboveWeather)
              widget.informationLayer!,
            _effectsLayer(
              Stack(
                fit: StackFit.expand,
                children: [
                  if (shade > 0 || rainbow != null)
                    RepaintBoundary(
                      child: CustomPaint(
                        painter: LandscapeWeatherSkyPainter(
                          season: season,
                          photographic: config.variant == 'realistic',
                          shade: shade,
                          rainbow: rainbow,
                          colors: widget.effectsColors,
                        ),
                      ),
                    ),
                  RepaintBoundary(
                    child: CustomPaint(
                      painter: LandscapeMeteorsPainter(
                        _frame,
                        nightOpacity: landscapeNightOpacity(lighting),
                        season: season,
                        photographic: config.variant == 'realistic',
                        demo: demo != null,
                        events: demo == null && settings.screenshotScene == null ? _meteorEvents : null,
                        colors: widget.effectsColors,
                        enabled:
                            _foreground &&
                            (demo != null ||
                                (context
                                        .watch<LauncherState?>()
                                        ?.launcherVisible ??
                                    true)) &&
                            TickerMode.valuesOf(context).enabled &&
                            !settings.memorySaverEnabled &&
                            !MediaQuery.disableAnimationsOf(context),
                      ),
                    ),
                  ),
                  if (photoClouds != null)
                    LandscapePhotoClouds(
                      asset: photoClouds,
                      season: season,
                      phase: phase,
                      frame: _frame,
                      speed:
                          config.motion &&
                              !settings.memorySaverEnabled &&
                              !MediaQuery.disableAnimationsOf(context)
                          ? detail.cloudSpeed * (_cloudsMoveLeft ? .001 : -.001)
                          : 0,
                      sampleSeconds: demo?.sampleSeconds,
                      brightness: widget.effectsColors?.brightness ?? 1,
                      saturation: widget.effectsColors?.saturation ?? 1,
                      dimming: widget.effectsColors?.dimming ?? 0,
                      memorySaver:
                          settings.memorySaverEnabled || _cloudCachePressure,
                    ),
                  RepaintBoundary(
                    child: CustomPaint(
                      painter: LandscapeEffectsPainter(
                        config,
                        condition,
                        phase,
                        _frame,
                        colors: widget.effectsColors,
                        detail: detail,
                        previewSeconds: demo?.sampleSeconds,
                        particles: (condition == LandscapeWeather.rain || condition == LandscapeWeather.snow) &&
                                demo == null && settings.screenshotScene == null
                            ? _precipitation : null,
                        lightning: detail.storm && demo == null && settings.screenshotScene == null
                            ? _lightningEvents : null,
                        season: season,
                        animateWeather:
                            !settings.memorySaverEnabled &&
                            !MediaQuery.disableAnimationsOf(context),
                        cloudsMoveLeft: _cloudsMoveLeft,
                        cloudCache:
                            _foreground &&
                                !_cloudCachePressure &&
                                !settings.memorySaverEnabled &&
                                TickerMode.valuesOf(context).enabled &&
                                (demo != null ||
                                    (context
                                            .watch<LauncherState?>()
                                            ?.launcherVisible ??
                                        true))
                            ? _cloudCache
                            : null,
                        pixelRatio: MediaQuery.devicePixelRatioOf(context),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            if (widget.informationLayer != null && widget.informationAboveWeather)
              widget.informationLayer!,
          ],
        ),
      ),
    );
  }

  Widget _staticLayer(Widget child) =>
      widget.staticLayerBuilder?.call(child) ?? child;
  Widget _effectsLayer(Widget child) =>
      widget.effectsLayerBuilder?.call(child) ?? child;
}

class _PhotoScene extends StatelessWidget {
  final LandscapeSeason season;
  final LandscapePhase phase;
  final LandscapeLight lighting;
  final LandscapeCelestialState? bodies;
  final double starAngle;
  final LandscapeGlow glow;
  const _PhotoScene({
    required this.season,
    required this.phase,
    required this.lighting,
    required this.bodies,
    required this.starAngle,
    required this.glow,
  });
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final memorySaver = context.select<SettingsService, bool>(
      (settings) => settings.memorySaverEnabled,
    );
    Color tintFor(LandscapePhase phase) => switch (phase) {
      LandscapePhase.day => Colors.transparent,
      LandscapePhase.dawn => const Color(0x226C7799),
      LandscapePhase.dusk => const Color(0x334D4061),
      LandscapePhase.twilight => const Color(0xA02A244F),
      LandscapePhase.night => const Color(0xCD06152F),
    };
    final photo = Image(
      image: sizedImage(
        AssetImage(
          'assets/landscapes/${season == LandscapeSeason.summer ? 'valley' : season.name}.png',
        ),
        size,
        MediaQuery.devicePixelRatioOf(context) * (memorySaver ? 0.75 : 1.0),
      ),
      fit: BoxFit.cover,
      errorBuilder: (_, _, _) => CustomPaint(
        painter: LandscapePainter(season, phase, lighting: lighting),
      ),
    );
    // dart format off
    final filter = switch (season) {
      LandscapeSeason.spring => const ColorFilter.matrix([
        1.01, 0, -.02, 0, 4,
        0, 1.06, 0, 0, 5,
        -.01, 0, .99, 0, 2,
        0, 0, 0, 1, 0,
      ]),
      LandscapeSeason.summer => const ColorFilter.matrix([
        1.04, 0, 0, 0, 3,
        0, .98, 0, 0, 0,
        0, 0, .88, 0, 0,
        0, 0, 0, 1, 0,
      ]),
      _ => null,
    };
    // dart format on
    return Stack(
      fit: StackFit.expand,
      children: [
        if (filter == null)
          photo
        else
          ColorFiltered(colorFilter: filter, child: photo),
        CustomPaint(
          painter: LandscapeSeasonAccentsPainter(season, photographic: true),
        ),
        ColoredBox(
          color: Color.lerp(
            tintFor(lighting.from),
            tintFor(lighting.to),
            lighting.mix,
          )!,
        ),
        CustomPaint(
          painter: LandscapeSkyGlowPainter(
            glow,
            photographic: true,
            season: season,
          ),
        ),
        if (bodies != null)
          CustomPaint(
            painter: LandscapeCelestialPainter(
              bodies!,
              photoHorizon: true,
              season: season,
            ),
          ),
        Opacity(
          opacity: Color.lerp(
            lighting.from == LandscapePhase.night
                ? Colors.white
                : Colors.transparent,
            lighting.to == LandscapePhase.night
                ? Colors.white
                : Colors.transparent,
            lighting.mix,
          )!.a,
          child: CustomPaint(
            painter: LandscapeStarsPainter(
              angle: starAngle,
              photoHorizon: true,
              season: season,
            ),
          ),
        ),
      ],
    );
  }
}

/// Separate bodies travel behind the terrain; they never turn into one another.
class LandscapeCelestialPainter extends CustomPainter {
  final LandscapeCelestialState bodies;
  final bool photoHorizon;
  final LandscapeSeason season;
  const LandscapeCelestialPainter(
    this.bodies, {
    this.photoHorizon = false,
    this.season = LandscapeSeason.summer,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) return;
    canvas.save();
    final horizon = LandscapeHorizon(size, season, photographic: photoHorizon);
    canvas.clipPath(horizon.sky);
    void body(double progress, {required bool moon}) {
      if (moon
          ? (progress < -.12 || progress > 1.12)
          : (progress <= 0 || progress >= 1)) {
        return;
      }
      final elevation = math.sin(progress * math.pi);
      final sun = horizon.sunDisc(progress);
      final centre = moon
          ? Offset(
              size.width * (.18 + .64 * progress),
              size.height * (.46 - .32 * elevation),
            )
          : sun.centre;
      final radius = moon ? size.height * .026 : sun.radius;
      final color = moon
          ? const Color(0xFFE2E7EF)
          : Color.lerp(
              const Color(0xFFFFEDD0),
              const Color(0xFFFF6936),
              bodies.sunWarmth,
            )!;
      canvas.drawCircle(
        centre,
        radius * 2.4,
        Paint()
          ..shader = RadialGradient(
            colors: [
              color.withValues(alpha: moon ? .10 : .18),
              color.withValues(alpha: 0),
            ],
          ).createShader(Rect.fromCircle(center: centre, radius: radius * 2.4)),
      );
      canvas.drawCircle(centre, radius, Paint()..color = color);
      if (moon) {
        for (final crater in [
          const Offset(-.28, -.18),
          const Offset(.30, .25),
          const Offset(-.05, .45),
        ]) {
          canvas.drawCircle(
            centre + crater * radius,
            radius * .13,
            Paint()..color = const Color(0xFFBFC9D8),
          );
        }
      }
    }

    body(bodies.sunProgress, moon: false);
    body(bodies.moonProgress, moon: true);
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant LandscapeCelestialPainter old) =>
      old.bodies.sunProgress != bodies.sunProgress ||
      old.bodies.moonProgress != bodies.moonProgress ||
      old.bodies.sunWarmth != bodies.sunWarmth ||
      old.photoHorizon != photoHorizon ||
      old.season != season;
}

/// Elliptical waves spread from the sun's horizon point, strongest in the sky.
class LandscapeSkyGlowPainter extends CustomPainter {
  final LandscapeGlow glow;
  final bool photographic;
  final LandscapeSeason season;
  const LandscapeSkyGlowPainter(
    this.glow, {
    this.photographic = false,
    this.season = LandscapeSeason.summer,
  });

  void _wave(Canvas canvas, Size size, double opacity) {
    final strength = glow.strength * opacity;
    canvas.save();
    final origin = LandscapeHorizon(
      size,
      season,
      photographic: photographic,
    ).sunHorizonPoint(glow.sunrise);
    canvas.translate(origin.dx, origin.dy - size.height * .025);
    canvas.scale(size.width * .95, size.height * .65);
    canvas.drawCircle(
      Offset.zero,
      1,
      Paint()
        ..shader = RadialGradient(
          colors: [
            const Color(0xFFFF8D4A).withValues(alpha: strength * .72),
            const Color(0xFFF16A4B).withValues(alpha: strength * .62),
            const Color(0xFFE76777).withValues(alpha: strength * .32),
            const Color(0xFFDC7899).withValues(alpha: strength * .16),
            const Color(0xFFE482A2).withValues(alpha: strength * .22),
            const Color(0xFFCB84A3).withValues(alpha: strength * .07),
            Colors.transparent,
          ],
          stops: const [0, .14, .32, .47, .59, .78, 1],
        ).createShader(const Rect.fromLTWH(-1, -1, 2, 2)),
    );
    canvas.restore();
  }

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty || glow.strength <= 0) return;
    canvas.save();
    canvas.clipRect(Offset.zero & size);
    if (photographic) {
      // A faint reflected tint on the terrain, then the main glow only in sky.
      _wave(canvas, size, .08);
      canvas.saveLayer(Offset.zero & size, Paint());
      _wave(canvas, size, 1);
      // Feather the approximate ridge so no polygon edge appears against the photo.
      canvas.saveLayer(
        Offset.zero & size,
        Paint()..blendMode = BlendMode.dstIn,
      );
      canvas.drawPath(
        LandscapeHorizon(size, season, photographic: true).sky,
        Paint()
          ..color = Colors.white
          ..maskFilter = MaskFilter.blur(BlurStyle.normal, size.height * .025),
      );
      canvas.restore();
      canvas.restore();
    } else {
      _wave(canvas, size, 1);
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant LandscapeSkyGlowPainter old) =>
      old.glow.strength != glow.strength ||
      old.glow.sunrise != glow.sunrise ||
      old.photographic != photographic ||
      old.season != season;
}

class LandscapePainter extends CustomPainter {
  final LandscapeSeason season;
  final LandscapePhase phase;
  final LandscapeLight? lighting;
  final LandscapeCelestialState? bodies;
  final double starAngle;
  final LandscapeGlow glow;
  LandscapePainter(
    this.season,
    this.phase, {
    this.lighting,
    this.bodies,
    this.starAngle = 0,
    this.glow = LandscapeGlow.none,
  });
  Color blend(Color Function(LandscapePhase) value) => lighting == null
      ? value(phase)
      : Color.lerp(value(lighting!.from), value(lighting!.to), lighting!.mix)!;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width, h = size.height;
    List<Color> skyFor(LandscapePhase phase) => switch (phase) {
      LandscapePhase.dawn => [const Color(0xFF5C6D97), const Color(0xFFCBD5DF)],
      LandscapePhase.day =>
        season == LandscapeSeason.spring
            ? [const Color(0xFF81BBD8), const Color(0xFFE5F1E5)]
            : season == LandscapeSeason.summer
            ? [const Color(0xFF709BC0), const Color(0xFFF2E6C4)]
            : [const Color(0xFF73A4C8), const Color(0xFFDAE8E3)],
      LandscapePhase.dusk => [const Color(0xFF4D547F), const Color(0xFFB8A8AF)],
      LandscapePhase.twilight => [
        const Color(0xFF242447),
        const Color(0xFF81608D),
      ],
      LandscapePhase.night => [
        const Color(0xFF0C1530),
        const Color(0xFF36466A),
      ],
    };
    canvas.drawRect(
      Offset.zero & size,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [for (var i = 0; i < 2; i++) blend((p) => skyFor(p)[i])],
        ).createShader(Offset.zero & size),
    );
    LandscapeSkyGlowPainter(glow, season: season).paint(canvas, size);
    final nightWeight = blend(
      (p) => p == LandscapePhase.night ? Colors.white : Colors.transparent,
    ).a;
    if (bodies != null) {
      LandscapeCelestialPainter(bodies!, season: season).paint(canvas, size);
    }
    if (nightWeight > 0) {
      canvas.saveLayer(
        Offset.zero & size,
        Paint()..color = Colors.white.withValues(alpha: nightWeight),
      );
      LandscapeStarsPainter(angle: starAngle).paint(canvas, size);
      canvas.restore();
    }
    final colours = switch (season) {
      LandscapeSeason.spring => [
        const Color(0xFF9BC3AD),
        const Color(0xFF82B575),
        const Color(0xFF609D55),
        const Color(0xFF447D42),
      ],
      LandscapeSeason.summer => [
        const Color(0xFF81A18C),
        const Color(0xFF548761),
        const Color(0xFF2F6944),
        const Color(0xFF204C34),
      ],
      LandscapeSeason.autumn => [
        const Color(0xFFA5948F),
        const Color(0xFF967A65),
        const Color(0xFF826649),
        const Color(0xFF514D3D),
      ],
      LandscapeSeason.winter => [
        const Color(0xFFC5D6E3),
        const Color(0xFFAABFD0),
        const Color(0xFF8DA6BB),
        const Color(0xFF617E95),
      ],
    };
    Color tone(Color c) => blend(
      (phase) => phase == LandscapePhase.night
          ? Color.lerp(c, const Color(0xFF111D38), .65)!
          : phase == LandscapePhase.twilight
          ? Color.lerp(c, const Color(0xFF262341), .48)!
          : phase == LandscapePhase.dusk
          ? Color.lerp(c, const Color(0xFF7F5867), .16)!
          : c,
    );
    for (var i = 0; i < 4; i++) {
      final y = .40 + i * .13;
      final hill = Path()
        ..moveTo(0, h)
        ..lineTo(0, h * y)
        ..cubicTo(
          w * .18,
          h * (y - .17),
          w * .34,
          h * (y + .22),
          w * .56,
          h * (y + .05),
        )
        ..cubicTo(
          w * .75,
          h * (y - .14),
          w * .85,
          h * (y + .08),
          w,
          h * (y - .07),
        )
        ..lineTo(w, h)
        ..close();
      canvas.drawPath(hill, Paint()..color = tone(colours[i]));
    }
    // A lake and its broad calm reflection sit behind the foreground trees.
    final lake = Path()
      ..moveTo(w * .2, h * .72)
      ..cubicTo(w * .35, h * .60, w * .50, h * .70, w * .69, h * .65)
      ..cubicTo(w * .66, h * .76, w * .46, h * .80, w * .30, h * .82)
      ..close();
    canvas.drawPath(
      lake,
      Paint()
        ..color = tone(
          season == LandscapeSeason.winter
              ? const Color(0xFFCEDDE2)
              : season == LandscapeSeason.spring
              ? const Color(0xFF94C9C2)
              : const Color(0xFF639EA6),
        ),
    );
    for (var i = 0; i < 28; i++) {
      final x = w * (i < 14 ? .015 + i * .018 : .73 + (i - 14) * .021);
      final y = h * (.67 + .05 * math.sin(i * 2));
      final treeHeight = h * (.055 + (i % 4) * .009);
      final tree = Path()
        ..moveTo(x, y - treeHeight)
        ..lineTo(x - treeHeight * .30, y)
        ..lineTo(x + treeHeight * .30, y)
        ..close();
      canvas.drawPath(
        tree,
        Paint()
          ..color = tone(
            season == LandscapeSeason.winter
                ? const Color(0xFFCDD9DE)
                : season == LandscapeSeason.spring
                ? const Color(0xFF427B50)
                : const Color(0xFF234F37),
          ),
      );
    }
    final house = Rect.fromLTWH(w * .28, h * .64, w * .047, h * .048);
    canvas.drawRect(house, Paint()..color = tone(const Color(0xFFB29C80)));
    final roof = Path()
      ..moveTo(house.left - w * .007, house.top)
      ..lineTo(house.center.dx, house.top - h * .027)
      ..lineTo(house.right + w * .007, house.top)
      ..close();
    canvas.drawPath(
      roof,
      Paint()
        ..color = season == LandscapeSeason.winter
            ? tone(const Color(0xFFF0EDE5))
            : const Color(0xFF493E3F),
    );
    final windowColor = blend(
      (p) =>
          p == LandscapePhase.night ||
              p == LandscapePhase.dusk ||
              p == LandscapePhase.twilight
          ? const Color(0xFFFFD28C)
          : const Color(0xFF91B4BA),
    );
    for (var i = 0; i < 2; i++) {
      canvas.drawRect(
        Rect.fromLTWH(
          house.left + w * (.008 + i * .023),
          house.top + h * .012,
          w * .009,
          h * .017,
        ),
        Paint()..color = windowColor,
      );
    }
    LandscapeSeasonAccentsPainter(
      season,
      lighting: lighting ?? LandscapeLight(phase, phase, 0),
    ).paint(canvas, size);
  }

  @override
  bool shouldRepaint(covariant LandscapePainter old) =>
      old.season != season ||
      old.phase != phase ||
      old.lighting != lighting ||
      old.bodies != bodies ||
      old.starAngle != starAngle ||
      old.glow != glow;
}

/// Static seasonal foreground details; weather animation never controls them.
class LandscapeSeasonAccentsPainter extends CustomPainter {
  final LandscapeSeason season;
  final LandscapeLight lighting;
  final bool photographic;
  const LandscapeSeasonAccentsPainter(
    this.season, {
    this.lighting = const LandscapeLight(
      LandscapePhase.day,
      LandscapePhase.day,
      0,
    ),
    this.photographic = false,
  });
  Color _tone(Color color) {
    double darkness(LandscapePhase phase) => switch (phase) {
      LandscapePhase.night => .78,
      LandscapePhase.twilight => .6,
      LandscapePhase.dusk => .2,
      _ => 0,
    };
    final darknessMix =
        darkness(lighting.from) * (1 - lighting.mix) +
        darkness(lighting.to) * lighting.mix;
    return Color.lerp(color, const Color(0xFF152439), darknessMix)!;
  }

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty ||
        (season != LandscapeSeason.spring &&
            season != LandscapeSeason.summer)) {
      return;
    }
    final w = size.width, h = size.height;
    final spring = season == LandscapeSeason.spring;
    final random = math.Random(0xB10550);
    if (spring && !photographic) {
      for (final (x, y) in const [(.11, .69), (.88, .67)]) {
        final base = Offset(w * x, h * y);
        canvas.drawLine(
          base,
          base - Offset(0, h * .09),
          Paint()
            ..strokeWidth = h * .007
            ..color = _tone(const Color(0xFF705E51)),
        );
        for (final (dx, dy) in const [
          (-.022, -.078),
          (.022, -.075),
          (0.0, -.10),
          (-.012, -.10),
          (.012, -.09),
          (0.0, -.067),
        ]) {
          canvas.drawCircle(
            base + Offset(h * dx, h * dy),
            h * .024,
            Paint()
              ..color = _tone(
                dx < 0 ? const Color(0xFFE6B6CE) : const Color(0xFFFFE4EC),
              ),
          );
        }
      }
    }
    for (var i = 0; i < (spring ? 105 : 48); i++) {
      final x =
          (i.isEven
              ? .02 + random.nextDouble() * .22
              : .73 + random.nextDouble() * .25) *
          w;
      final y = (.85 + random.nextDouble() * .145) * h;
      final stem = h * (.007 + random.nextDouble() * .012);
      canvas.drawLine(
        Offset(x, y),
        Offset(x - stem * .15, y - stem),
        Paint()
          ..strokeWidth = .7
          ..color = _tone(
            spring ? const Color(0xFF688D48) : const Color(0xFFB8AD60),
          ),
      );
      if (spring) {
        final radius = h * (.002 + random.nextDouble() * .0025);
        final color = i % 3 == 0
            ? const Color(0xFFECA7CA)
            : const Color(0xFFFFF1DE);
        for (var petal = 0; petal < 4; petal++) {
          final angle = petal * math.pi / 2;
          canvas.drawCircle(
            Offset(
              x + math.cos(angle) * radius,
              y - stem + math.sin(angle) * radius,
            ),
            radius * .75,
            Paint()..color = _tone(color),
          );
        }
        canvas.drawCircle(
          Offset(x, y - stem),
          radius * .45,
          Paint()..color = _tone(const Color(0xFFE4C356)),
        );
      } else {
        canvas.drawOval(
          Rect.fromCenter(
            center: Offset(x - stem * .15, y - stem),
            width: h * .0025,
            height: h * .007,
          ),
          Paint()..color = _tone(const Color(0xFFCABD73)),
        );
      }
    }
  }

  @override
  bool shouldRepaint(covariant LandscapeSeasonAccentsPainter old) =>
      old.season != season ||
      old.lighting != lighting ||
      old.photographic != photographic;
}

/// A seeded sky: irregular positions, stable across rebuilds and resizes.
class LandscapeStarsPainter extends CustomPainter {
  final double angle;
  final bool photoHorizon;
  final LandscapeSeason season;
  const LandscapeStarsPainter({
    this.angle = 0,
    this.photoHorizon = false,
    this.season = LandscapeSeason.summer,
  });
  static final _stars = _makeStars();
  static List<(double, double, double, double)> _makeStars() {
    final random = math.Random(0xC07E);
    return List.generate(700, (_) {
      final direction = random.nextDouble() * math.pi * 2;
      final radius = math.sqrt(random.nextDouble()) * .9;
      return (
        math.cos(direction) * radius,
        math.sin(direction) * radius,
        .35 + random.nextDouble() * .85,
        .35 + random.nextDouble() * .65,
      );
    }, growable: false);
  }

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) return;
    final scale = math.max(size.width, size.height);
    final pole = Offset(size.width * .5, size.height * .14);
    canvas.save();
    canvas.clipRect(Rect.fromLTWH(0, 0, size.width, size.height * .30));
    if (photoHorizon) {
      canvas.clipPath(LandscapeHorizon(size, season, photographic: true).sky);
    }
    canvas.translate(pole.dx, pole.dy);
    canvas.rotate(angle);
    final paint = Paint();
    final cosine = math.cos(angle), sine = math.sin(angle);
    final visible = Rect.fromLTWH(
      0,
      0,
      size.width,
      size.height * .30,
    ).inflate(2);
    for (final (x, y, radius, opacity) in _stars) {
      final point = Offset(x * scale, y * scale);
      final screen =
          pole +
          Offset(
            point.dx * cosine - point.dy * sine,
            point.dx * sine + point.dy * cosine,
          );
      if (!visible.contains(screen)) continue;
      paint.color = const Color(0xFFDCE6F5).withValues(alpha: opacity);
      canvas.drawCircle(point, radius, paint);
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant LandscapeStarsPainter old) =>
      old.angle != angle ||
      old.photoHorizon != photoHorizon ||
      old.season != season;
}

double landscapeNightOpacity(LandscapeLight light) =>
    (light.from == LandscapePhase.night ? 1.0 : 0.0) * (1 - light.mix) +
    (light.to == LandscapePhase.night ? 1.0 : 0.0) * light.mix;

class LandscapeMeteorsPainter extends CustomPainter {
  final LandscapeEffectsColors? colors;
  final ValueNotifier<double> frame;
  final double nightOpacity;
  final LandscapeSeason season;
  final bool photographic, demo, enabled, clipToHorizon;
  final LandscapeSkyEvents? events;
  LandscapeMeteorsPainter(
    this.frame, {
    required this.nightOpacity,
    required this.season,
    this.photographic = false,
    this.demo = false,
    this.events,
    this.clipToHorizon = true,
    this.enabled = true,
    this.colors,
  }) : super(repaint: frame);
  @override
  void paint(Canvas canvas, Size size) {
    if (!enabled || nightOpacity <= 0 || size.isEmpty) return;
    canvas.save();
    if (clipToHorizon) {
      canvas.clipPath(LandscapeHorizon(size, season, photographic: photographic).sky);
    }
    for (final meteor in LandscapeMeteors.at(frame.value, demo: demo, events: events)) {
      final head = Offset(meteor.x * size.width, meteor.y * size.height);
      final tail =
          head - Offset(meteor.tailX * size.width, meteor.tailY * size.height);
      final opacity = meteor.opacity * nightOpacity;
      final bounds = Rect.fromPoints(tail, head).inflate(3);
      final dim = colors != null && colors!.dimming != 0;
      if (dim) canvas.saveLayer(bounds, Paint());
      Color tone(Color color) => colors?.tone(color) ?? color;
      canvas.drawLine(
        tail,
        head,
        Paint()
          ..strokeWidth = 1.4
          ..strokeCap = StrokeCap.round
          ..shader = LinearGradient(
            begin: meteor.tailX < 0 ? Alignment.centerRight : Alignment.centerLeft,
            end: meteor.tailX < 0 ? Alignment.centerLeft : Alignment.centerRight,
            colors: [
              Colors.transparent,
              tone(const Color(0xFFE0EFFF).withValues(alpha: opacity)),
            ],
          ).createShader(Rect.fromPoints(tail, head)),
      );
      canvas.drawCircle(
        head,
        1.5,
        Paint()
          ..color = tone(const Color(0xFFF1F6FF).withValues(alpha: opacity)),
      );
      if (dim) {
        canvas.drawRect(
          bounds,
          Paint()
            ..blendMode = BlendMode.modulate
            ..shader = colors!.dimmingShader(size),
        );
        canvas.restore();
      }
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant LandscapeMeteorsPainter old) =>
      old.nightOpacity != nightOpacity ||
      old.season != season ||
      old.photographic != photographic ||
      old.demo != demo ||
      old.events != events ||
      old.clipToHorizon != clipToHorizon ||
      old.enabled != enabled ||
      old.colors != colors ||
      old.frame != frame;
}

final _rainDrops = _generateRainDrops();

List<({double x, double y, double speed})> _generateRainDrops() {
  final random = math.Random(831);
  return List.generate(
    LandscapeWeatherAppearance.maxRainCount,
    (_) => (
      x: random.nextDouble(),
      y: random.nextDouble(),
      speed: .68 + .64 * random.nextDouble(),
    ),
    growable: false,
  );
}

/// Drops share the wind direction but have independent positions and speeds.
Offset landscapeRainPosition(
  int index,
  double seconds,
  Size size, {
  double slope = -.12,
  double fall = 105,
}) {
  final drop = _rainDrops[index];
  final distance = seconds * fall * drop.speed;
  return Offset(
    (drop.x * size.width + distance * slope) % size.width,
    (drop.y * size.height + distance) % size.height,
  );
}

Offset landscapeRainStreak(
  Size size, {
  double slope = -.12,
  double length = .0215,
}) => Offset(slope, 1) * (size.height * length);

/// Keep each particle's motion continuous across repaints and painter rebuilds.
class _PrecipitationParticle {
  static final all = _generate();

  static List<_PrecipitationParticle> _generate() {
    final random = math.Random(617);
    return List.generate(
      LandscapeWeatherAppearance.maxSnowCount,
      (_) => _PrecipitationParticle(random),
      growable: false,
    );
  }

  final double x, y, radius, drift, sway, frequency, phase;
  final double fall;
  double get rainSpeed => .68 + .32 * (radius - 1);
  late final double crystalCos = math.cos(phase) * radius * 2.35 / 14;
  late final double crystalSin = math.sin(phase) * radius * 2.35 / 14;

  _PrecipitationParticle(math.Random random)
    : x = random.nextDouble(),
      y = random.nextDouble(),
      radius = 1 + random.nextDouble() * 2,
      drift = .75 + random.nextDouble() * .5,
      sway = 3 + random.nextDouble() * 11,
      frequency = .25 + random.nextDouble() * .65,
      phase = random.nextDouble() * 2 * math.pi,
      fall = .35 + random.nextDouble() * .55;

  double flakeX(Size size, double t, double windDrift) =>
      (x * size.width + windDrift * drift * t + sway * math.sin(phase + t * frequency)) % size.width;

  Offset flakePosition(
    Size size,
    double t,
    double windDrift,
    double fallSpeed,
  ) => Offset(
    flakeX(size, t, windDrift),
    (y * size.height + fallSpeed * (fall + radius * .23) * t) % size.height,
  );

  Offset dropPosition(Size size, double t, double slope, double fallSpeed) {
    final distance = t * fallSpeed * (.45 + fall);
    return Offset(
      (x * size.width + distance * slope) % size.width,
      (y * size.height + distance) % size.height,
    );
  }
}

/// Scene-owned live particles. A flake or drop gets a new appearance and
/// trajectory only after its whole sprite leaves the viewport.
class FallingPrecipitation {
  FallingPrecipitation({math.Random? random}) : _random = random ?? math.Random();
  final math.Random _random;
  final _items = <_PrecipitationParticle>[];
  final _progress = <double>[];
  final _x = <double>[];
  double? _lastTime;
  double _margin = 9;

  void _advance(int count, double seconds, Size size, {
    required bool snow, required bool sleet, required double snowFall,
    required double rainFall, required double slope, required double streakLength,
  }) {
    final elapsed = math.max(0.0, seconds - (_lastTime ?? seconds));
    _lastTime = seconds;
    _margin = sleet ? math.max(12.0, size.height * streakLength * 1.3 + 2) : snow ? 9 : 12;
    while (_items.length < count) {
      final item = _PrecipitationParticle(_random);
      _items.add(item);
      _progress.add(item.y);
      _x.add(item.x);
    }
    if (elapsed == 0) return;
    final travel = size.height + 2 * _margin;
    for (var i = 0; i < count; i++) {
      final item = _items[i];
      final rain = !snow || (sleet && i.isOdd);
      final distance = elapsed * (rain ? rainFall * item.rainSpeed : snowFall * (item.fall + item.radius * .23));
      final next = _progress[i] + distance / travel;
      if (next >= 1) {
        final fresh = _PrecipitationParticle(_random);
        _items[i] = fresh;
        _progress[i] = next % 1;
        _x[i] = fresh.x;
      } else {
        _progress[i] = next;
        if (rain) _x[i] = (_x[i] + distance * slope / size.width) % 1;
      }
    }
  }

  double _y(int i, double height) => _progress[i] * (height + 2 * _margin) - _margin;
  Offset _rainPosition(int i, Size size) => Offset(_x[i] * size.width, _y(i, size.height));
}

/// Each precipitation shape is a shared 32 Г— 32 texture (4 KiB).
class _WeatherAtlas {
  static final snow = _makeSnow();
  static final pearl = _makeRain(pointed: false);
  static final downpour = _makeRain(pointed: true);
  final ui.Image image;
  final Float32List transforms, rects;
  final Int32List colors;
  final paint = Paint()..filterQuality = FilterQuality.low;
  _WeatherAtlas(this.image, int count, {double saturation = 1})
    : transforms = Float32List(count * 4),
      rects = Float32List(count * 4),
      colors = Int32List(count) {
    for (var i = 0; i < count; i++) {
      rects[i * 4 + 2] = rects[i * 4 + 3] = 32;
    }
    if (saturation != 1) {
      final r = (1 - saturation) * .2126;
      final g = (1 - saturation) * .7152;
      final b = (1 - saturation) * .0722;
      paint.colorFilter = ColorFilter.matrix([
        r + saturation,
        g,
        b,
        0,
        0,
        r,
        g + saturation,
        b,
        0,
        0,
        r,
        g,
        b + saturation,
        0,
        0,
        0,
        0,
        0,
        1,
        0,
      ]);
    }
  }

  static ui.Image _makeRain({required bool pointed}) {
    final recorder = ui.PictureRecorder();
    final canvas = Canvas(recorder)
      ..translate(16, 16)
      ..scale(1 / 6)
      ..translate(-60, -96);
    final fill = Paint();
    final edge = Paint()..style = PaintingStyle.stroke;
    if (pointed) {
      final drop = Path()
        ..moveTo(60, 15)
        ..cubicTo(60, 50, 20, 97, 23, 126)
        ..cubicTo(25, 178, 96, 180, 97, 126)
        ..cubicTo(99, 96, 68, 56, 60, 15)
        ..close();
      canvas.drawPath(drop, fill..color = const Color(0xBDAACCDE));
      canvas.drawPath(
        drop,
        edge
          ..color = const Color(0xC651738E)
          ..strokeWidth = 4,
      );
      canvas.drawArc(
        const Rect.fromLTRB(33, 91, 84, 154),
        76 * math.pi / 180,
        106 * math.pi / 180,
        false,
        edge
          ..color = const Color(0xFAE4F4FA)
          ..strokeWidth = 6,
      );
    } else {
      const body = Rect.fromLTRB(27, 63, 92, 139);
      canvas.drawOval(body, fill..color = const Color(0xA2A5C9DA));
      canvas.drawOval(
        body,
        edge
          ..color = const Color(0xD24F6F87)
          ..strokeWidth = 5,
      );
      canvas.drawArc(
        const Rect.fromLTRB(34, 69, 87, 131),
        98 * math.pi / 180,
        86 * math.pi / 180,
        false,
        edge
          ..color = const Color(0xEEDAECF4)
          ..strokeWidth = 5,
      );
      canvas.drawOval(
        const Rect.fromLTRB(44, 77, 57, 88),
        fill..color = const Color(0xF2F2FAFF),
      );
    }
    final picture = recorder.endRecording();
    try {
      return picture.toImageSync(32, 32);
    } finally {
      picture.dispose();
    }
  }

  static ui.Image _makeSnow() {
    final recorder = ui.PictureRecorder();
    final canvas = Canvas(recorder)..translate(16, 16);
    final branches = Path();
    for (var ray = 0; ray < 6; ray++) {
      final a = ray * math.pi / 3;
      final tip = Offset(math.cos(a), math.sin(a)) * 14;
      branches.moveTo(0, 0);
      branches.lineTo(tip.dx, tip.dy);
      final fork = tip * .57;
      for (final delta in [-.91, .91]) {
        branches.moveTo(fork.dx, fork.dy);
        branches.relativeLineTo(
          math.cos(a + delta) * 4.76,
          math.sin(a + delta) * 4.76,
        );
      }
    }
    canvas.drawPath(
      branches,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.65
        ..color = const Color(0xC9FFFFFF),
    );
    final picture = recorder.endRecording();
    try {
      return picture.toImageSync(32, 32);
    } finally {
      picture.dispose();
    }
  }

  void place(int index, double c, double s, Offset centre, int tint) {
    final i = index * 4;
    transforms[i] = c;
    transforms[i + 1] = s;
    transforms[i + 2] = centre.dx - 16 * (c - s);
    transforms[i + 3] = centre.dy - 16 * (s + c);
    colors[index] = tint;
  }

  void draw(Canvas canvas) => canvas.drawRawAtlas(
    image,
    transforms,
    rects,
    colors,
    BlendMode.modulate,
    null,
    paint,
  );
}

int _particleTint(double fraction, double brightness, double dimming) {
  final y = fraction.clamp(0.0, 1.0);
  final amount = y < .5 ? .35 - .4 * y : .15 + .6 * (y - .5);
  final gray =
      (255 * brightness * (1 - (amount * dimming).clamp(0.0, 1.0))).round();
  return 0xff000000 | (gray << 16) | (gray << 8) | gray;
}

/// Linear wallpaper adjustments baked into particle paints, avoiding a
/// fullscreen ShaderMask pass for every weather update.
class LandscapeEffectsColors {
  final double brightness, saturation, dimming;
  const LandscapeEffectsColors({
    required this.brightness,
    required this.saturation,
    required this.dimming,
  });
  Color tone(Color c) {
    final gray = c.r * .2126 + c.g * .7152 + c.b * .0722;
    double channel(double value) =>
        ((gray * (1 - saturation) + value * saturation) * brightness).clamp(
          0,
          1,
        );
    return c.withValues(
      red: channel(c.r),
      green: channel(c.g),
      blue: channel(c.b),
    );
  }

  Shader dimmingShader(Size size, [Color color = Colors.white]) =>
      LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          for (final alpha in [.35, .15, .45])
            color.withValues(
              red: color.r * (1 - (alpha * dimming).clamp(0, 1)),
              green: color.g * (1 - (alpha * dimming).clamp(0, 1)),
              blue: color.b * (1 - (alpha * dimming).clamp(0, 1)),
            ),
        ],
      ).createShader(Offset.zero & size);
  Paint paint(Color color, Size size) => dimming == 0
      ? (Paint()..color = tone(color))
      : (Paint()..shader = dimmingShader(size, tone(color)));
  @override
  bool operator ==(Object other) =>
      other is LandscapeEffectsColors &&
      other.brightness == brightness &&
      other.saturation == saturation &&
      other.dimming == dimming;
  @override
  int get hashCode => Object.hash(brightness, saturation, dimming);
}

/// Static weather tint and rainbow share the terrain's exact sky contour.
class LandscapeWeatherSkyPainter extends CustomPainter {
  final LandscapeSeason season;
  final bool photographic;
  final double shade;
  final LandscapeRainbow? rainbow;
  final LandscapeEffectsColors? colors;
  const LandscapeWeatherSkyPainter({
    required this.season,
    required this.photographic,
    required this.shade,
    required this.rainbow,
    this.colors,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) return;
    final ridge = LandscapeHorizon(size, season, photographic: photographic);
    canvas.save();
    canvas.clipPath(ridge.sky);
    if (shade > 0) {
      final color = const Color(0xFF364356).withValues(alpha: shade);
      canvas.drawPaint(colors?.paint(color, size) ?? (Paint()..color = color));
      if (!photographic && shade >= .3) {
        // Continuous cloud deck, thinning towards the mountains.
        final top = Path()
          ..moveTo(0, 0)
          ..lineTo(size.width, 0)
          ..lineTo(size.width, size.height * .21)
          ..cubicTo(
            size.width * .81,
            size.height * .28,
            size.width * .72,
            size.height * .17,
            size.width * .51,
            size.height * .22,
          )
          ..cubicTo(
            size.width * .29,
            size.height * .29,
            size.width * .17,
            size.height * .18,
            0,
            size.height * .24,
          )
          ..close();
        final bank = const Color(0xFF596477).withValues(alpha: shade * .85);
        canvas.drawPath(
          top,
          colors?.paint(bank, size) ?? (Paint()..color = bank),
        );
      }
    }
    final arc = rainbow;
    if (arc != null) {
      final x = size.width * (arc.morning ? .76 : .24);
      final center = Offset(x, ridge.heightAt(x) + size.height * .08);
      final radius = size.height * .31;
      const bands = [
        0xFFEF9693,
        0xFFF1BD88,
        0xFFF0DB9B,
        0xFF9AC7A2,
        0xFF92B3D5,
        0xFFAA9ACB,
      ];
      for (var i = 0; i < bands.length; i++) {
        final color = Color(bands[i]).withValues(alpha: arc.opacity);
        final paint = (colors?.paint(color, size) ?? (Paint()..color = color))
          ..style = PaintingStyle.stroke
          ..strokeWidth = size.height * .003;
        canvas.drawArc(
          Rect.fromCircle(
            center: center,
            radius: radius - i * size.height * .003,
          ),
          math.pi,
          math.pi,
          false,
          paint,
        );
      }
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(LandscapeWeatherSkyPainter old) =>
      old.season != season ||
      old.photographic != photographic ||
      old.shade != shade ||
      old.rainbow != rainbow ||
      old.colors != colors;
}

class LandscapeEffectsPainter extends CustomPainter {
  final FallingPrecipitation? particles;
  final LandscapeSkyEvents? lightning;
  final double? previewSeconds;
  final LandscapeWeatherDetail detail;
  final LandscapeSeason season;
  final bool animateWeather;
  final bool cloudsMoveLeft;
  final LandscapeCloudCache? cloudCache;
  final double pixelRatio;
  Size? _cloudSize;
  List<Path> _cloudPaths = const [];
  _WeatherAtlas? _atlas;
  final LandscapeEffectsColors? colors;
  final LandscapeConfiguration config;
  final LandscapeWeather weather;
  final LandscapePhase phase;
  final ValueNotifier<double> frame;
  LandscapeEffectsPainter(
    this.config,
    this.weather,
    this.phase,
    this.frame, {
    this.colors,
    this.cloudsMoveLeft = false,
    this.cloudCache,
    this.pixelRatio = 1,
    this.detail = const (code: null, wind: null),
    this.previewSeconds,
    this.particles,
    this.lightning,
    this.season = LandscapeSeason.summer,
    this.animateWeather = true,
  }) : super(repaint: previewSeconds == null ? frame : null);
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width, h = size.height;
    if (w <= 0 || h <= 0) return;
    final moving = config.motion && animateWeather;
    final t = moving ? (previewSeconds ?? frame.value) : 0.0;
    final wind = detail.windStrength;
    final direction = cloudsMoveLeft ? -1.0 : 1.0;
    if (config.variant != 'realistic' &&
        config.clouds &&
        weather != LandscapeWeather.clear &&
        weather != LandscapeWeather.fog) {
      final color =
          (detail.storm
                  ? const Color(0xFF435069)
                  : phase == LandscapePhase.night
                  ? const Color(0xFF47546B)
                  : const Color(0xFFC5CCD0))
              .withValues(
                alpha: detail.storm || detail.code == 804 ? .64 : .40,
              );
      final paint = colors?.paint(color, size) ?? (Paint()..color = color);
      if (_cloudSize != size) {
        _cloudSize = size;
        _cloudPaths = [
          for (final cloud in LandscapeCloud.all.take(detail.clouds))
            cloud.silhouette(size).shift(Offset(0, cloud.altitude * h)),
        ];
      }
      final cached =
          cloudCache?.prepare(size, pixelRatio, _cloudPaths, paint, (
            color,
            colors,
            detail.clouds,
          )) ??
          false;
      for (var i = 0; i < _cloudPaths.length; i++) {
        final position = LandscapeCloud.all[i].position(
          t * detail.cloudSpeed,
          size,
          left: cloudsMoveLeft,
        );
        if (cached) {
          cloudCache!.draw(canvas, i, position.dx);
          continue;
        }
        // Reuse path geometry; horizontal translation leaves the vertical
        // wallpaper dimming gradient in the same screen coordinates.
        canvas.save();
        canvas.translate(position.dx, 0);
        canvas.drawPath(_cloudPaths[i], paint);
        canvas.restore();
      }
    }
    if (config.precipitation &&
        (weather == LandscapeWeather.rain ||
            weather == LandscapeWeather.snow)) {
      final snow = weather == LandscapeWeather.snow;
      final sleetColor = Colors.white.withValues(alpha: .62);
      late final sleetPaint =
          (colors?.paint(sleetColor, size) ?? (Paint()..color = sleetColor))
            ..strokeWidth = 1;
      late final rainEdge =
          (colors?.paint(const Color(0x33304459), size) ??
                (Paint()..color = const Color(0x33304459)))
            ..strokeWidth = 2;
      final heavy = !snow && detail.downpour;
      final slope = heavy
          ? 0.0
          : wind == null
          ? -.12
          : direction * wind * .75;
      final fall = detail.lightRain
          ? 70.0
          : heavy
          ? 195.0
          : 105.0;
      late final streak = landscapeRainStreak(
        size,
        slope: slope,
        length: detail.rainLength,
      );
      final drift = (wind ?? 0) * 90 * direction;
      final snowFall = 14 + (wind ?? 0) * 20;
      final treatment = colors;
      final brightness = (treatment?.brightness ?? 1).clamp(0.0, 1.0);
      final dimming = treatment?.dimming ?? 0.0;
      // Bound the visible tint change by radius times premultiplied intensity.
      // The pointed tip is translucent, and the brighter highlight is nearer the centre.
      final gradient = .6 * dimming * brightness / h;
      final mask = snow
          ? 7.1 * 201 * gradient > 2
          : (heavy ? 1320 : 1190) * gradient > 3;
      final count = snow ? detail.snowCount : detail.rainCount;
      final atlas = _atlas ??= _WeatherAtlas(
        snow
            ? _WeatherAtlas.snow
            : heavy
            ? _WeatherAtlas.downpour
            : _WeatherAtlas.pearl,
        snow && detail.sleet ? (count + 1) ~/ 2 : count,
        saturation: snow ? 1 : treatment?.saturation ?? 1,
      );
      final rainScale =
          (heavy ? 14.0 : 18.0) / (32 * math.sqrt(1 + slope * slope));
      final live = moving ? particles : null;
      live?._advance(count, t, size, snow: snow, sleet: detail.sleet,
          snowFall: snowFall, rainFall: fall, slope: slope, streakLength: detail.rainLength);
      var index = 0;
      for (var i = 0; i < count; i++) {
        if (snow && detail.sleet && i.isOdd) {
          final from = live?._rainPosition(i, size) ?? _PrecipitationParticle.all[i].dropPosition(size, t, slope, fall);
          final tip = from + (live == null ? streak : streak * live._items[i].rainSpeed);
          canvas.drawLine(from, tip, rainEdge);
          canvas.drawLine(from, tip, sleetPaint);
        } else {
          final particle = snow ? (live?._items[i] ?? _PrecipitationParticle.all[i]) : null;
          final centre = particle == null
              ? live?._rainPosition(i, size) ?? landscapeRainPosition(i, t, size, slope: slope, fall: fall)
              : live == null
              ? particle.flakePosition(size, t, drift, snowFall)
              : Offset(particle.flakeX(size, t, drift), live._y(i, h));
          final scale = particle == null
              ? rainScale * (.76 + .75 * ((live?._items[i].rainSpeed ?? _rainDrops[i].speed) - .68))
              : 0.0;
          atlas.place(
            index++,
            particle?.crystalCos ?? scale,
            particle?.crystalSin ?? -scale * slope,
            centre,
            mask ? 0xffffffff : _particleTint(centre.dy / h, brightness, dimming),
          );
        }
      }
      if (mask) canvas.saveLayer(Offset.zero & size, Paint());
      atlas.draw(canvas);
      if (mask) {
        canvas.drawRect(
          Offset.zero & size,
          Paint()
            ..blendMode = BlendMode.modulate
            ..shader = treatment!.dimmingShader(
              size,
              treatment.tone(Colors.white),
            ),
        );
        canvas.restore();
      }
      if (detail.storm && moving) _lightning(canvas, size, t);
    }
    if (config.fog && weather == LandscapeWeather.fog) {
      // Fog is static; retain exact compositing for its varying alpha gradient.
      final treatment = colors;
      if (treatment != null) {
        final inverse = 1 - treatment.saturation;
        final r = inverse * .2126, g = inverse * .7152, b = inverse * .0722;
        final v = treatment.brightness, s = treatment.saturation;
        canvas.saveLayer(
          Offset.zero & size,
          Paint()
            ..colorFilter = ColorFilter.matrix([
              (r + s) * v,
              g * v,
              b * v,
              0,
              0,
              r * v,
              (g + s) * v,
              b * v,
              0,
              0,
              r * v,
              g * v,
              (b + s) * v,
              0,
              0,
              0,
              0,
              0,
              1,
              0,
            ]),
        );
      }
      canvas.drawRect(
        Offset.zero & size,
        Paint()
          ..shader = LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              const Color(0x007F91A0),
              const Color(0xB3B5C3CA),
              const Color(0x6683949D),
            ],
          ).createShader(Offset.zero & size),
      );
      if (treatment != null) {
        canvas.drawRect(
          Offset.zero & size,
          Paint()
            ..blendMode = BlendMode.modulate
            ..shader = treatment.dimmingShader(size),
        );
        canvas.restore();
      }
    }
  }

  void _lightning(Canvas canvas, Size size, double seconds) {
    final event = lightning?.at(seconds);
    if (lightning != null && event == null) return;
    final elapsed = event == null ? seconds % 13 - 4 : seconds - event.start;
    final duration = event?.duration ?? .55;
    if (elapsed < 0 || elapsed >= duration) return;
    final strength = math.sin(math.pi * elapsed / duration);
    final ridge = LandscapeHorizon(
      size,
      season,
      photographic: config.variant == 'realistic',
    );
    final cloudIndex = event == null
        ? ((seconds ~/ 13).isEven ? 1 : 2)
        : (event.x * detail.clouds).floor();
    final cloud = LandscapeCloud.all[cloudIndex];
    final origin = cloud.position(
      (event?.start ?? seconds) * detail.cloudSpeed,
      size,
      left: cloudsMoveLeft,
    );
    final offset = event == null ? 0.0 : (event.y - .5) * cloud.width * size.width * .6;
    final x = (origin.dx + offset).clamp(size.width * .06, size.width * .94).toDouble();
    final y = math.min(origin.dy, ridge.heightAt(x) - size.height * .10);
    final h = size.height;
    final center = Offset(x, y);
    final glow = Color.fromRGBO(212, 223, 252, strength * .26);
    final bounds = Rect.fromCenter(
      center: center,
      width: h * .23,
      height: h * .13,
    );
    canvas.drawOval(
      bounds,
      Paint()
        ..shader = RadialGradient(
          colors: [colors?.tone(glow) ?? glow, Colors.transparent],
        ).createShader(bounds),
    );
    final line = const Color(0xFFD6DFF6).withValues(alpha: strength * .72);
    final bend = event == null ? h : h * (.7 + .6 * event.dx) * (event.y < .5 ? -1 : 1);
    final length = event == null ? h : h * (.75 + .5 * event.dy);
    final bolt = Path()
      ..moveTo(x, y)
      ..relativeLineTo(-bend * .013, length * .027)
      ..relativeLineTo(bend * .012, -length * .003)
      ..relativeLineTo(-bend * .018, length * .033);
    canvas.drawPath(
      bolt,
      (colors?.paint(line, size) ?? (Paint()..color = line))
        ..style = PaintingStyle.stroke
        ..strokeWidth = h * .002,
    );
  }

  @override
  bool shouldRepaint(covariant LandscapeEffectsPainter old) =>
      old.particles != particles ||
      old.lightning != lightning ||
      old.cloudsMoveLeft != cloudsMoveLeft ||
      old.cloudCache != cloudCache ||
      old.pixelRatio != pixelRatio ||
      old.config.encode() != config.encode() ||
      old.weather != weather ||
      old.detail != detail ||
      old.previewSeconds != previewSeconds ||
      old.animateWeather != animateWeather ||
      old.season != season ||
      old.phase != phase ||
      old.colors != colors ||
      old.frame != frame;
}
