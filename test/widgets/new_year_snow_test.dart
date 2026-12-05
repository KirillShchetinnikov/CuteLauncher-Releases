import 'package:flauncher/adaptive_landscape.dart';
import 'package:flauncher/providers/new_year_service.dart';
import 'package:flauncher/providers/settings_service.dart';
import 'package:flauncher/providers/online_wallpaper_service.dart' show newYearWallpaperSource;
import 'package:flauncher/widgets/adaptive_landscape_background.dart';
import 'package:flauncher/widgets/new_year_decorations.dart';
import 'package:flutter/material.dart';
import 'package:flauncher/models/weather_data.dart';
import 'package:flauncher/providers/weather_service.dart';
import 'package:mockito/mockito.dart';
import '../mocks.mocks.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets(
    'holiday snow uses weather crystals only on non-landscape sources',
    (tester) async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      final settings = SettingsService(prefs);
      final weather = MockWeatherService();
      when(weather.hideHomeWeather).thenReturn(false);
      when(weather.weatherData).thenReturn(const WeatherData(currentConditionCode: 611));
      final holiday = NewYearService(
        prefs,
        clock: () => DateTime(2026, 12, 24),
      );
      await holiday.toggle(HolidayPart.animation, false);
      await tester.pumpWidget(
        MultiProvider(
          providers: [
            ChangeNotifierProvider<WeatherService>.value(value: weather),
            ChangeNotifierProvider<SettingsService>(create: (_) => settings),
            ChangeNotifierProvider<NewYearService>(create: (_) => holiday),
          ],
          child: const MaterialApp(home: Scaffold(body: HolidayHomeLayer())),
        ),
      );
      final snow = find.byWidgetPredicate(
        (w) =>
            w is CustomPaint && w.foregroundPainter is LandscapeEffectsPainter,
      );
      for (final source in [
        'picture',
        'gradient',
        'online',
        newYearWallpaperSource,
        'scheduled',
        'slideshow',
        'app',
        'videoFolder',
        'mediaFolder',
      ]) {
        await settings.setBackgroundSource(source);
        await tester.pump();
        expect(snow, findsOneWidget, reason: source);
        final painter =
            tester.widget<CustomPaint>(snow).foregroundPainter!
                as LandscapeEffectsPainter;
        expect(painter.particles, isNotNull);
        expect(painter.weather, LandscapeWeather.snow);
        expect(painter.detail.code, 600);
        expect(painter.animateWeather, isFalse);
      }
      await settings.setBackgroundSource(newYearWallpaperSource);
      await settings.setWallpaperPrecipitation(true);
      await tester.pump();
      expect(snow, findsNothing, reason: 'weather already supplies falling particles');
      await settings.setWallpaperPrecipitation(false);
      await tester.pump();
      expect(snow, findsOneWidget);
      await settings.setBackgroundSource('landscape');
      await tester.pump();
      expect(snow, findsNothing);
      await holiday.toggle(HolidayPart.snow, false);
      await settings.setBackgroundSource('picture');
      await tester.pump();
      expect(snow, findsNothing);
      expect(holiday.enabled(HolidayPart.garland), isTrue);
      await holiday.toggle(HolidayPart.snow, true);
      await tester.pump();
      expect(snow, findsOneWidget);
      await holiday.setMode(HolidayMode.off);
      await tester.pump();
      expect(snow, findsNothing);
      await tester.pumpWidget(const SizedBox());
    },
  );
}
