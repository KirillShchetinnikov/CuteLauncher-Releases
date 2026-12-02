import 'dart:async';
import 'dart:convert';
import 'package:flauncher/models/weather_data.dart';
import 'package:flauncher/providers/weather_service.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';

import '../mocks.mocks.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late MockFLauncherChannel mockChannel;
  late StreamController<dynamic> weatherStreamController;
  late WeatherService weatherService;

  const validWeatherJson = '''
  {
    "timestamp": 1690000000,
    "location": "Berlin",
    "currentTemp": 18,
    "currentConditionCode": 800,
    "currentCondition": "Sunny",
    "forecasts": [
      {
        "conditionCode": 500,
        "precipProbability": 70,
        "minTemp": 14,
        "maxTemp": 20
      }
    ]
  }
  ''';

  setUp(() {
    mockChannel = MockFLauncherChannel();
    weatherStreamController = StreamController<dynamic>.broadcast();

    when(mockChannel.isBreezyWeatherInstalled()).thenAnswer((_) async => true);
    when(mockChannel.getLatestWeatherData()).thenAnswer((_) async => validWeatherJson);
    when(mockChannel.addWeatherChangedListener(any)).thenAnswer((invocation) {
      final void Function(dynamic) listener = invocation.positionalArguments[0];
      return weatherStreamController.stream.listen(listener);
    });
    when(mockChannel.openBreezyWeather()).thenAnswer((_) async => true);
  });

  tearDown(() {
    weatherStreamController.close();
  });

  group('WeatherService', () {
    test('Breezy receipt expires during sleep and replay cannot undo a failed refresh', () async {
      var now = DateTime.utc(2026, 12, 2);
      String receipt(int temperature) => jsonEncode({
        'currentTemp': temperature, 'receivedAt': now.millisecondsSinceEpoch,
      });
      final initial = receipt(8);
      when(mockChannel.getLatestWeatherData()).thenAnswer((_) async => initial);
      final service = WeatherService(mockChannel, clock: () => now);
      addTearDown(service.dispose);
      await pumpEventQueue();
      expect(service.hideHomeWeather, isFalse);
      service.didChangeAppLifecycleState(AppLifecycleState.paused);
      now = now.add(const Duration(hours: 12));
      final pending = Completer<String?>();
      when(mockChannel.getLatestWeatherData()).thenAnswer((_) => pending.future);
      service.didChangeAppLifecycleState(AppLifecycleState.resumed);
      expect(service.hideHomeWeather, isTrue);
      pending.complete(receipt(9));
      await pumpEventQueue();
      expect(service.hideHomeWeather, isFalse);
      expect(service.weatherData?.currentTemp, 9);

      final last = receipt(9);
      when(mockChannel.getLatestWeatherData()).thenAnswer((_) async => null);
      await service.refresh();
      expect(service.hideHomeWeather, isTrue);
      weatherStreamController.add(last);
      await pumpEventQueue();
      expect(service.hideHomeWeather, isTrue);
      now = now.add(const Duration(minutes: 1));
      weatherStreamController.add(receipt(11));
      await pumpEventQueue();
      expect(service.hideHomeWeather, isFalse);
      expect(service.weatherData?.currentTemp, 11);
    });
    test('only a nearby rain-to-clearing observation starts a rainbow', () async {
      final service = WeatherService(mockChannel);
      addTearDown(service.dispose);
      while (!service.initialized) {
        await Future<void>.delayed(Duration.zero);
      }
      final start = DateTime.now().millisecondsSinceEpoch ~/ 1000;
      Future<void> sample(
        int minutes,
        int code, {
        String city = 'Berlin',
      }) async {
        weatherStreamController.add(
          '{"timestamp":${start + minutes * 60},"location":"$city","currentConditionCode":$code,"forecasts":[]}',
        );
        await Future<void>.delayed(Duration.zero);
      }

      await sample(0, 501);
      await sample(15, 801);
      expect(
        service.clearedAfterRain?.millisecondsSinceEpoch,
        (start + 900) * 1000,
      );
      await sample(20, 800);
      expect(
        service.clearedAfterRain?.millisecondsSinceEpoch,
        (start + 900) * 1000,
      );
      await sample(25, 211);
      expect(service.clearedAfterRain, isNull);
      await sample(26, 800, city: 'Munich');
      expect(service.clearedAfterRain, isNull);
      await sample(30, 300);
      await sample(240, 800);
      expect(service.clearedAfterRain, isNull);
    });
    test('initializes with cached data and Breezy installed status', () async {
      weatherService = WeatherService(mockChannel);
      while (!weatherService.initialized) {
        await Future.delayed(Duration.zero);
      }

      expect(weatherService.isBreezyInstalled, true);
      expect(weatherService.hasWeather, true);
      expect(weatherService.weatherData?.location, "Berlin");
      expect(weatherService.weatherData?.currentTemp, 18);
      expect(weatherService.weatherData?.hasWarning, true);
      expect(weatherService.weatherData?.warningType, WeatherWarningType.rain);
      expect(weatherService.weatherData?.warningText, "70% Rain today");
    });

    test('updates weather data when stream emits new json', () async {
      weatherService = WeatherService(mockChannel);
      while (!weatherService.initialized) {
        await Future.delayed(Duration.zero);
      }

      int notifyCount = 0;
      weatherService.addListener(() {
        notifyCount++;
      });

      const updatedJson = '''
      {
        "location": "Munich",
        "currentTemp": 24,
        "currentConditionCode": 800,
        "currentCondition": "Clear",
        "forecasts": []
      }
      ''';

      weatherStreamController.add(updatedJson);
      await Future.delayed(Duration.zero);

      expect(notifyCount, greaterThanOrEqualTo(1));
      expect(weatherService.weatherData?.location, "Munich");
      expect(weatherService.weatherData?.currentTemp, 24);
      expect(weatherService.weatherData?.hasWarning, false);
    });

    test('openBreezyWeather calls channel method', () async {
      weatherService = WeatherService(mockChannel);
      while (!weatherService.initialized) {
        await Future.delayed(Duration.zero);
      }

      final success = await weatherService.openBreezyWeather();
      expect(success, true);
      verify(mockChannel.openBreezyWeather()).called(1);
    });

    test('deduplicates identical weather json without notifying listeners', () async {
      weatherService = WeatherService(mockChannel);
      while (!weatherService.initialized) {
        await Future.delayed(Duration.zero);
      }

      int notifyCount = 0;
      weatherService.addListener(() {
        notifyCount++;
      });

      // Emitting the exact same JSON that was loaded on init
      weatherStreamController.add(validWeatherJson);
      await Future.delayed(Duration.zero);

      expect(notifyCount, 0);
    });

    test('refreshes weather on app lifecycle resumed', () async {
      weatherService = WeatherService(mockChannel);
      while (!weatherService.initialized) {
        await Future.delayed(Duration.zero);
      }

      const updatedJson = '''
      {
        "location": "Hamburg",
        "currentTemp": 15,
        "currentConditionCode": 800,
        "currentCondition": "Clear",
        "forecasts": []
      }
      ''';
      when(mockChannel.getLatestWeatherData()).thenAnswer((_) async => updatedJson);

      weatherService.didChangeAppLifecycleState(AppLifecycleState.resumed);
      await pumpEventQueue();

      expect(weatherService.weatherData?.location, "Hamburg");
      expect(weatherService.weatherData?.currentTemp, 15);
    });
  });
}
