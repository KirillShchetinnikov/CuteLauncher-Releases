import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../adaptive_landscape.dart';
import '../providers/appearance_service.dart';
import '../providers/settings_service.dart';
import '../providers/weather_service.dart';

import 'adaptive_landscape_background.dart';
import 'background_raster_cache.dart';
import 'wallpaper_background.dart';

/// Keep the filtered terrain texture stable while weather particles move.
class LandscapeWallpaper extends StatelessWidget {
  final Gradient gradient;
  final double brightness, saturation, dimming;
  final bool memorySaver;
  final Widget? informationLayer;
  const LandscapeWallpaper({
    super.key,
    required this.gradient,
    this.brightness = 1,
    this.saturation = 1,
    this.dimming = 1,
    this.memorySaver = false,
    this.informationLayer,
  });

  // Clamping a brightened/oversaturated composite is not distributive over
  // alpha blending. Keep the original composition for those adjustments.
  bool get canSeparate => _canSeparate(brightness);
  bool _canSeparate(double effectiveBrightness) =>
      effectiveBrightness >= 0 &&
      effectiveBrightness <= 1 &&
      saturation >= 0 &&
      saturation <= 1 &&
      !memorySaver;

  bool canSeparateAt(Size size, double ratio, {double? effectiveBrightness}) =>
      _canSeparate(effectiveBrightness ?? brightness) &&
      (size.width * ratio).ceil() * (size.height * ratio).ceil() * 4 <=
          16 * 1024 * 1024;

  Widget _background(Widget artwork, double brightness) => WallpaperBackground(
    image: null,
    gradient: gradient,
    artwork: artwork,
    brightness: brightness,
    saturation: saturation,
    dimming: dimming,
    memorySaver: memorySaver,
  );

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final ratio = MediaQuery.devicePixelRatioOf(context);
    final settings = context.watch<SettingsService>();
    final weather = context.watch<WeatherService?>();
    final aboveWeather = context.select<AppearanceService?, bool>(
      (service) => service?.appearance.backgroundInformationAboveWeather ?? false,
    );
    final fog =
        settings.landscape.fog &&
        weather?.hideHomeWeather != true &&
        landscapeWeather(weather?.weatherData) == LandscapeWeather.fog;
    // Keep the terrain texture within the existing 16 MiB cache budget.
    return ValueListenableBuilder<LandscapeDemoFrame?>(
      valueListenable: settings.landscapeDemo,
      builder: (context, demo, _) {
        final preview = demo != null || settings.screenshotScene != null;
        final effectiveBrightness =
            preview ? brightness.clamp(0.0, 1.0) : brightness;
        final fogVisible = preview
            ? (demo?.weather ?? settings.screenshotScene?.weather) == LandscapeWeather.fog
            : fog;
        return _scene(
          canSeparateAt(size, ratio, effectiveBrightness: effectiveBrightness) && !fogVisible,
          aboveWeather,
          effectiveBrightness,
        );
      },
    );
  }

  Widget _scene(bool separate, bool informationAboveWeather, double brightness) {
    // Keep the combined cache for static fog and filters that clip colors.
    // Information between layers always retains its own text color.
    if (!separate && informationLayer == null) {
      return BackgroundRasterCache(
        enabled: !memorySaver,
        child: _background(
          const AdaptiveLandscapeBackground(paceCombinedEffects: true),
          brightness,
        ),
      );
    }
    return AdaptiveLandscapeBackground(
      informationLayer: informationLayer,
      informationAboveWeather: informationAboveWeather,
      effectsColors: LandscapeEffectsColors(
        brightness: brightness,
        saturation: saturation,
        dimming: dimming,
      ),
      staticLayerBuilder: (child) => BackgroundRasterCache(
        enabled: !memorySaver,
        child: _background(child, brightness),
      ),
      effectsLayerBuilder: (child) => RepaintBoundary(child: child),
    );
  }
}
