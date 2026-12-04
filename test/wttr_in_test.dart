import 'dart:async';
import 'dart:convert';

import 'package:flauncher/models/weather_data.dart';
import 'package:flauncher/providers/weather_service.dart';
import 'package:flauncher/settings_import.dart';
import 'package:flauncher/weather_sources.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'mocks.mocks.dart';

const _config = WeatherConfiguration(
  source: WeatherSource.wttrIn,
  locationMode: WeatherLocationMode.manual,
  location: 'Москва',
  cityLatitude: 55.7558,
  cityLongitude: 37.6176,
);

const _forecast = '''
{
  "current_condition": [{
    "temp_C": "-7", "FeelsLikeC": "-12", "humidity": "84", "weatherCode": "119",
    "weatherDesc": [{"value": "Cloudy"}], "windspeedKmph": "18", "winddirDegree": "90"
  }],
  "nearest_area": [{
    "areaName": [{"value": "Moscow"}], "latitude": "55.752", "longitude": "37.616"
  }],
  "weather": [
    {"date": "2026-12-01", "mintempC": "-8", "maxtempC": "-5", "hourly": [
      {"time": "0", "weatherCode": "119", "humidity": "80", "chanceofrain": "20"},
      {"time": "1200", "weatherCode": 116, "humidity": "84", "chanceofsnow": "41"},
      {"time": "2100", "weatherCode": "338", "chanceofsnow": "60"}
    ]},
    {"date": "2026-12-02", "mintempC": "-7", "maxtempC": "-5", "hourly": [
      {"time": "0", "weatherCode": "113"},
      {"time": "1200", "weatherCode": "116", "humidity": "bad", "chanceofrain": "105"}
    ]},
    {"date": "2026-12-03", "mintempC": "-9", "maxtempC": "-7"}
  ]
}
''';

class _Transport implements WeatherTransport {
  final requests = <Uri>[];
  FutureOr<String> Function() response = () => _forecast;

  @override
  Future<Map<String, dynamic>> request(
    Uri uri, {
    String? key,
    bool customServer = false,
    String? bearerToken,
    WeatherResponseDecoder? decode,
  }) async {
    expect(key, isNull);
    expect(bearerToken, isNull);
    expect(customServer, isFalse);
    requests.add(uri);
    try {
      return decode!(await response());
    } on FormatException {
      throw const WeatherException(WeatherFailure.invalidResponse);
    }
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test(
    'requests the selected coordinates once and normalizes three days',
    () async {
      final transport = _Transport();
      final data = await DirectWeatherProvider(transport).fetch(_config);
      expect(transport.requests, [
        Uri.parse('https://wttr.in/55.7558,37.6176?format=j1'),
      ]);
      final weather = WeatherData.fromJson(data);
      expect(weather.source, WeatherSource.wttrIn.name);
      expect(weather.location, 'Москва');
      expect(weather.latitude, 55.752);
      expect(weather.longitude, 37.616);
      expect(weather.currentTemp, -7);
      expect(weather.feelsLikeTemp, -12);
      expect(weather.currentHumidity, 84);
      expect(weather.currentConditionCode, 803);
      expect(weather.windSpeed, 5);
      expect(weather.windDirection, 90);
      expect(weather.todayMinTemp, -8);
      expect(weather.todayMaxTemp, -5);
      expect(weather.utcOffsetSeconds, isNull);
      final days = weather.forecastDays(DateTime(2026, 12, 1, 15), 7);
      expect(days.map((day) => day.date), [
        DateTime(2026, 12, 1),
        DateTime(2026, 12, 2),
        DateTime(2026, 12, 3),
      ]);
      expect(days.first.conditionCode, 602);
      expect(days.first.precipProbability, 60);
      expect(days.first.humidity, 82);
      expect(days[1].conditionCode, 801);
      expect(days[1].precipProbability, isNull);
      expect(days[1].humidity, isNull);
      expect(days[2].conditionCode, isNull);
    },
  );

  test(
    'handles invalid and partial responses without inventing fields',
    () async {
      final transport = _Transport();
      final provider = DirectWeatherProvider(transport);
      for (final body in [
        'upstream error',
        '{"weather": []}',
        _forecast.replaceFirst('"temp_C": "-7"', '"temp_C": "NaN"'),
      ]) {
        transport.response = () => body;
        await expectLater(
          provider.fetch(_config),
          throwsA(
            isA<WeatherException>().having(
              (error) => error.failure,
              'failure',
              WeatherFailure.invalidResponse,
            ),
          ),
        );
      }

      transport.response = () =>
          '{"data": ${_forecast.replaceFirst('2026-12-01', '2026-11-31')}}';
      final data = await provider.fetch(
        const WeatherConfiguration(
          source: WeatherSource.wttrIn,
          latitude: 55.7558,
          longitude: 37.6176,
        ),
      );
      final weather = WeatherData.fromJson(data);
      expect(weather.location, 'Moscow');
      expect(weather.forecasts, hasLength(2));
      expect(weather.todayMinTemp, isNull);
    },
  );

  test(
    'saves the source, discards late results, and retains cache on failure',
    () async {
      final incomplete = jsonEncode(
        const WeatherConfiguration(source: WeatherSource.wttrIn).toJson(),
      );
      expect(
        compatibleSettings({
          weatherConfigurationKey: incomplete,
        }, {})[weatherConfigurationKey],
        incomplete,
      );
      SharedPreferences.setMockInitialValues({
        weatherConfigurationKey: jsonEncode(_config.toJson()),
      });
      final prefs = await SharedPreferences.getInstance();
      final channel = MockFLauncherChannel();
      when(channel.addWeatherChangedListener(any))
          .thenAnswer((_) => const Stream<dynamic>.empty().listen((_) {}));
      final started = Completer<void>();
      final response = Completer<String>();
      final transport = _Transport()
        ..response = () {
          started.complete();
          return response.future;
        };
      final service = WeatherService(
        channel,
        preferences: prefs,
        transport: transport,
      );
      addTearDown(service.dispose);
      await started.future;
      service.didChangeAppLifecycleState(AppLifecycleState.paused);
      response.complete(_forecast);
      while (!service.initialized) {
        await Future<void>.delayed(Duration.zero);
      }
      expect(service.weatherData, isNull);
      expect(prefs.getString('weather_cache'), isNull);
      expect(transport.requests, hasLength(1));

      transport.response = () => _forecast;
      service.didChangeAppLifecycleState(AppLifecycleState.resumed);
      while (service.loading) {
        await Future<void>.delayed(Duration.zero);
      }
      final cached = prefs.getString('weather_cache');
      expect(cached, isNotNull);
      expect(service.weatherData?.currentTemp, -7);

      transport.response = () =>
          throw const WeatherException(WeatherFailure.rateLimit);
      await service.refresh();
      expect(service.failure, WeatherFailure.rateLimit);
      expect(service.weatherData?.forecasts, hasLength(3));
      expect(service.stale, isTrue);
      expect(service.hideHomeWeather, isTrue);
      expect(jsonDecode(prefs.getString('weather_cache')!), {
        ...jsonDecode(cached!), 'refreshFailed': true,
      });
      expect(transport.requests, hasLength(3));
    },
  );
}
