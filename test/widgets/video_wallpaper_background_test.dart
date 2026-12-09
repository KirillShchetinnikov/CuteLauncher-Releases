import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flauncher/diagnostics_store.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:video_player_platform_interface/video_player_platform_interface.dart';
import 'package:flauncher/l10n/app_localizations.dart';
import 'package:flauncher/local_background_media.dart';
import 'package:flauncher/providers/video_folder_service.dart';
import 'package:flauncher/widgets/video_wallpaper_background.dart';

import '../fake_background_video.dart';

const _posterPng =
    'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAIAAACQd1PeAAAADElEQVR4nGNQbb0NAAJYAYaQwaSQAAAAAElFTkSuQmCC';

// Platform event subscriptions may finish cancellation on the real async zone.
Future<void> settleVideo(WidgetTester tester) async {
  for (var i = 0; i < 3; i++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 10)),
    );
    await tester.pumpAndSettle();
  }
}

void main() {
  late FakeBackgroundVideo fake;
  late VideoPlayerPlatform previous;
  const channel = MethodChannel('me.efesser.flauncher/method');
  setUp(() {
    DiagnosticsStore.instance
      ..clear()
      ..startRecording();
    previous = VideoPlayerPlatform.instance;
    fake = FakeBackgroundVideo();
    VideoPlayerPlatform.instance = fake;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          channel,
          (call) async => call.method == 'readWallpaperVideoFrame' ? null : false,
        );
  });
  tearDown(() {
    DiagnosticsStore.instance.clear();
    VideoPlayerPlatform.instance = previous;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, null);
  });
  Widget background(
    bool enabled, {
    String mode = 'cover',
    bool economy = false,
    Widget backdrop = const SizedBox.shrink(),
    WallpaperVideoImport? videoImport,
  }) => MaterialApp(
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: VideoWallpaperBackground(
      file: File('test.mp4'),
      enabled: enabled,
      mode: mode,
      memorySaver: economy,
      background: backdrop,
      videoImport: videoImport,
    ),
  );

  testWidgets('keeps the poster until a video frame and restores it on error', (
    tester,
  ) async {
    final response = Completer<Uint8List>();
    final color = ValueNotifier<Color>(Colors.transparent);
    addTearDown(color.dispose);
    fake.viewBuilder = (_) => ValueListenableBuilder<Color>(
      valueListenable: color,
      builder: (_, value, _) => ColoredBox(color: value),
    );
    var requests = 0;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (call) async {
          if (call.method != 'readWallpaperVideoFrame') return false;
          requests++;
          return response.future;
        });
    await tester.pumpWidget(background(true));
    expect(fake.streams, isEmpty);

    response.complete(base64Decode(_posterPng));
    await settleVideo(tester);
    expect(fake.calls, contains('play'));
    final poster = tester.widget<RawImage>(find.byType(RawImage)).image;
    expect(poster, isNotNull);
    await tester.pump(const Duration(milliseconds: 40));
    await settleVideo(tester);
    expect(find.byType(RawImage), findsOneWidget);

    color.value = Colors.black;
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 40));
    await settleVideo(tester);
    expect(find.byType(RawImage), findsNothing);

    fake.streams[0]!.addError(
      PlatformException(code: 'VideoError', message: 'Decoder failed'),
    );
    await settleVideo(tester);
    expect(tester.widget<RawImage>(find.byType(RawImage)).image, same(poster));
    expect(requests, 1);
    await tester.pumpWidget(const SizedBox());
    await settleVideo(tester);
  });

  testWidgets('a failed folder keeps the last clip poster until reset', (
    tester,
  ) async {
    final clip = VideoFolderClip.fromMap({
      'uri': 'content://documents/last-video',
      'name': 'last-video.mp4',
      'modified': 1,
      'size': 512,
    });
    var failed = false;
    Widget folder(VideoFolderClip? current, {bool exhausted = false}) =>
        MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: VideoWallpaperBackground.folder(
            clip: current,
            queueFailed: exhausted,
            enabled: true,
            mode: 'cover',
            memorySaver: true,
            background: const SizedBox(),
            onCompleted: null,
            onFailure: (released) => failed = released,
          ),
        );
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (call) async {
          if (call.method != 'readWallpaperVideoFrame') return false;
          expect(call.arguments['uri'], clip.uri.toString());
          return base64Decode(_posterPng);
        });
    fake.reject = true;
    await tester.pumpWidget(folder(clip));
    await settleVideo(tester);
    expect(failed, isTrue);
    final poster = tester.widget<RawImage>(find.byType(RawImage)).image;

    await tester.pumpWidget(folder(null, exhausted: true));
    await settleVideo(tester);
    expect(tester.widget<RawImage>(find.byType(RawImage)).image, same(poster));
    await tester.pumpWidget(folder(null));
    await settleVideo(tester);
    expect(find.byType(RawImage), findsNothing);
    await tester.pumpWidget(const SizedBox());
    await settleVideo(tester);
  });

  testWidgets('a rendered green frame is recorded without a player error', (
    tester,
  ) async {
    fake.viewBuilder = (_) => const ColoredBox(color: Color(0xFF00FF00));
    await tester.pumpWidget(background(true));
    await settleVideo(tester);
    await tester.pump(const Duration(seconds: 1));
    await settleVideo(tester);

    final events = DiagnosticsStore.instance.snapshot(extended: true)[
        'backgroundVideoPlayback']! as List;
    expect(events, contains(isA<Map>().having((e) => e['requestedEngine'],
        'requested player', 'exoPlayer').having((e) => e['actualEngine'],
        'actual player', 'exoPlayer')));
    expect(events, contains(isA<Map>().having((e) => e['phase'],
        'phase', 'sample').having((e) => (e['frame'] as Map)['greenPercent'],
        'green pixels', 100)));
    expect(DiagnosticsStore.instance.snapshot(), isNot(contains('backgroundVideoPlayback')));
    await tester.pumpWidget(const SizedBox());
    await settleVideo(tester);
  });

  testWidgets('validation waits for release and the old wallpaper can resume', (
    tester,
  ) async {
    final videoImport = WallpaperVideoImport();
    addTearDown(videoImport.dispose);
    final disposal = Completer<void>();
    fake.firstDisposal = disposal.future;
    await tester.pumpWidget(background(true, videoImport: videoImport));
    await settleVideo(tester);
    expect(fake.calls, contains('play'));

    var canValidate = false;
    final pending = videoImport.begin().then((_) => canValidate = true);
    await settleVideo(tester);
    expect(fake.calls, contains('dispose'));
    expect(canValidate, isFalse);
    expect(fake.streams, hasLength(1));

    disposal.complete();
    await settleVideo(tester);
    await pending;
    expect(canValidate, isTrue);
    expect(fake.streams, hasLength(1));

    // No new file was committed, so keep the original wallpaper.
    videoImport.end();
    await settleVideo(tester);
    expect(fake.streams, hasLength(2));
    expect(fake.calls.last, 'play');
    await tester.pumpWidget(const SizedBox());
    await settleVideo(tester);
  });

  testWidgets(
    'silent loop pauses when hidden and on lifecycle, disposes decoder',
    (tester) async {
      await tester.pumpWidget(background(true));
      await settleVideo(tester);
      expect(fake.calls, containsAll(['volume:0.0', 'loop:true', 'play']));
      expect(fake.preventsSleep, false);
      await tester.pumpWidget(background(false));
      await settleVideo(tester);
      expect(fake.calls.last, 'pause');
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      await tester.pump();
      expect(fake.calls.last, 'pause');
      await tester.pumpWidget(background(true, mode: 'blurred'));
      await settleVideo(tester);
      expect(fake.calls.last, 'play');
      expect(find.byType(ImageFiltered), findsOneWidget);
      await tester.pumpWidget(background(true, mode: 'blurred', economy: true));
      await settleVideo(tester);
      expect(find.byType(ImageFiltered), findsNothing);
      expect(fake.streams.length, 1);
      await tester.pumpWidget(const SizedBox());
      await settleVideo(tester);
      await tester.runAsync(
        () async => Future<void>.delayed(const Duration(milliseconds: 30)),
      );
      expect(fake.calls, contains('dispose'));
    },
  );

  testWidgets(
    'folder repeats the same file and disposes before opening a changed file',
    (tester) async {
      final clip = VideoFolderClip.fromMap({
        'uri': Uri.file(File('test.mp4').absolute.path).toString(),
        'name': 'test.mp4',
        'modified': 1,
        'size': 512,
      });
      var completions = 0;
      Widget folder(VideoFolderClip selected, {bool timed = false}) => MaterialApp(
        home: VideoWallpaperBackground.folder(
          clip: selected,
          enabled: true,
          mode: 'cover',
          memorySaver: false,
          background: const SizedBox(),
          onCompleted: timed ? null : () => completions++,
          onFailure: (_) => fail('Expected playable video'),
        ),
      );
      await tester.pumpWidget(folder(clip));
      await settleVideo(tester);
      expect(fake.calls, contains('loop:false'));
      final initialCalls = fake.calls.length;
      await tester.pumpWidget(folder(clip, timed: true));
      await settleVideo(tester);
      expect(fake.calls, contains('loop:true'));
      expect(fake.streams, hasLength(1));
      await tester.pumpWidget(folder(clip));
      await settleVideo(tester);
      expect(
        fake.calls.skip(initialCalls).where((call) => call.startsWith('loop:')),
        ['loop:true', 'loop:false'],
      );
      expect(fake.streams, hasLength(1));
      fake.streams[0]!.add(VideoEvent(eventType: VideoEventType.completed));
      fake.streams[0]!.add(VideoEvent(eventType: VideoEventType.completed));
      await settleVideo(tester);
      expect(completions, 1);
      VideoFolderClip sameFile({int modified = 1}) => VideoFolderClip.fromMap({
        'uri': clip.uri.toString(),
        'name': clip.name,
        'modified': modified,
        'size': 512,
      });
      await tester.pumpWidget(folder(sameFile()));
      await settleVideo(tester);
      expect(fake.streams, hasLength(1));
      expect(fake.calls, contains('seek:0'));
      expect(fake.calls, isNot(contains('dispose')));

      final disposal = Completer<void>();
      fake.firstDisposal = disposal.future;
      final incomingColor = ValueNotifier<Color>(Colors.transparent);
      addTearDown(incomingColor.dispose);
      fake.viewBuilder = (id) => id == 0
          ? const ColoredBox(color: Color(0xFF123456))
          : ValueListenableBuilder<Color>(
              valueListenable: incomingColor,
              builder: (_, color, _) => ColoredBox(color: color),
            );
      await tester.pumpWidget(folder(sameFile(modified: 2)));
      await settleVideo(tester);
      expect(find.byType(RawImage), findsOneWidget);
      expect(fake.streams, hasLength(1));
      disposal.complete();
      await settleVideo(tester);
      await tester.pump(const Duration(milliseconds: 40));
      await settleVideo(tester);
      expect(find.byType(RawImage), findsOneWidget);
      incomingColor.value = Colors.black;
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 40));
      await settleVideo(tester);
      await tester.pump(const Duration(milliseconds: 200));
      await settleVideo(tester);
      expect(find.byType(RawImage), findsNothing);
      expect(
        fake.calls.indexOf('dispose'),
        lessThan(fake.calls.lastIndexOf('play')),
      );
      expect(fake.streams, hasLength(2));
      await tester.pumpWidget(const SizedBox());
      await settleVideo(tester);
    },
  );

  testWidgets('blurred copy only exists when contain leaves visible bars', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1920, 1080);
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(background(true, mode: 'blurred'));
    await settleVideo(tester);
    expect(find.byType(ImageFiltered), findsNothing);
    expect(fake.streams.length, 1);
    tester.view.physicalSize = const Size(1600, 1200);
    await tester.pumpAndSettle();
    expect(find.byType(ImageFiltered), findsOneWidget);
    expect(fake.streams.length, 1);
    await tester.pumpWidget(const SizedBox());
    await settleVideo(tester);
  });

  testWidgets('fallback is visible during loading and only in uncovered bars', (
    tester,
  ) async {
    const backdrop = ColoredBox(
      key: ValueKey('video-fallback'),
      color: Colors.red,
    );
    fake.delay = true;
    await tester.pumpWidget(background(true, backdrop: backdrop));
    await tester.pump();
    expect(find.byKey(const ValueKey('video-fallback')), findsOneWidget);
    fake.complete(0);
    await settleVideo(tester);
    expect(find.byKey(const ValueKey('video-fallback')), findsNothing);
    await tester.pumpWidget(
      background(true, mode: 'contain', backdrop: backdrop),
    );
    await settleVideo(tester);
    expect(find.byKey(const ValueKey('video-fallback')), findsOneWidget);
    await tester.pumpWidget(
      background(true, mode: 'blurred', backdrop: backdrop),
    );
    await settleVideo(tester);
    expect(find.byKey(const ValueKey('video-fallback')), findsNothing);
    await tester.pumpWidget(
      background(true, mode: 'blurred', economy: true, backdrop: backdrop),
    );
    await settleVideo(tester);
    expect(find.byKey(const ValueKey('video-fallback')), findsOneWidget);
    expect(fake.streams.length, 1);
    await tester.pumpWidget(const SizedBox());
    await settleVideo(tester);
  });

  testWidgets(
    'decoder failure reports the codec problem and releases the player',
    (tester) async {
      fake.reject = true;
      await tester.pumpWidget(background(true));
      await settleVideo(tester);
      await tester.runAsync(
        () async => Future<void>.delayed(const Duration(milliseconds: 30)),
      );
      final l = AppLocalizations.of(
        tester.element(find.byType(VideoWallpaperBackground)),
      )!;
      expect(find.text(l.backgroundVideoCodecError), findsOneWidget);
      expect(fake.calls, contains('dispose'));
      expect(fake.calls, isNot(contains('play')));
      await tester.pumpWidget(const SizedBox());
      await settleVideo(tester);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('playback error records the player description once', (
    tester,
  ) async {
    await tester.pumpWidget(background(true));
    await settleVideo(tester);
    fake.streams[0]!.addError(
      PlatformException(
        code: 'VideoError',
        message: 'OMX.amlogic.avc.decoder: playback failed',
      ),
    );
    await settleVideo(tester);
    final failures = DiagnosticsStore.instance.snapshot(extended: true)['failures'] as List;
    expect(
      failures.where((e) => e['operation'] == 'dart.backgroundVideoPlayback'),
      hasLength(1),
    );
    final failure = failures.firstWhere(
      (e) => e['operation'] == 'dart.backgroundVideoPlayback',
    );
    expect(failure['details']['stage'], 'videoPlay');
    expect(failure['details']['visible'], true);
    expect(failure['errorDetails'], contains('OMX.amlogic.avc.decoder'));
    await tester.pumpWidget(const SizedBox());
    await settleVideo(tester);
  });

  testWidgets('initialization timeout records its own reason', (tester) async {
    fake.delay = true;
    await tester.pumpWidget(background(true));
    await tester.pump(const Duration(seconds: 21));
    await settleVideo(tester);
    final failure =
        (DiagnosticsStore.instance.snapshot(extended: true)['failures'] as List).first;
    expect(failure['details']['stage'], 'videoInitialize');
    expect(failure['details']['reason'], 'video_timeout');
    await tester.pumpWidget(const SizedBox());
    await settleVideo(tester);
  });

  testWidgets('late initialization after page closes cannot start playback', (
    tester,
  ) async {
    fake.delay = true;
    await tester.pumpWidget(background(true));
    await tester.pump();
    await tester.pumpWidget(const SizedBox());
    // The disposed player no longer consumes initialization events.
    await settleVideo(tester);
    expect(fake.calls, isNot(contains('play')));
    expect(tester.takeException(), isNull);
  });

  for (final duringPlayback in [false, true]) {
    testWidgets(
      'recovery recreates silent player; playback failure=$duringPlayback',
      (tester) async {
        if (!duringPlayback) fake.failuresRemaining = 1;
        var requests = 0;
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
            .setMockMethodCallHandler(channel, (call) async {
              if (call.method == 'readWallpaperVideoFrame') return null;
              expect(call.method, 'enableBackgroundVideoCompatibility');
              expect(fake.calls.where((c) => c == 'dispose'), hasLength(1));
              requests++;
              return true;
            });
        await tester.pumpWidget(background(true));
        await settleVideo(tester);
        if (duringPlayback) {
          fake.streams[0]!.addError(
            PlatformException(code: 'VideoError', message: 'Decoder failed'),
          );
          await settleVideo(tester);
        }
        expect(requests, 1);
        expect(fake.streams, hasLength(2));
        expect(fake.calls, containsAll(['volume:0.0', 'loop:true', 'play']));
        final l = AppLocalizations.of(
          tester.element(find.byType(VideoWallpaperBackground)),
        )!;
        expect(find.text(l.backgroundVideoCodecError), findsNothing);
        await tester.pumpWidget(background(false));
        await settleVideo(tester);
        expect(fake.calls.last, 'pause');
        await tester.pumpWidget(const SizedBox());
        await settleVideo(tester);
        expect(fake.calls.where((c) => c == 'dispose'), hasLength(2));
        expect(tester.takeException(), isNull);
      },
    );
  }

  testWidgets(
    'failed fallback stops after two attempts and displays one error',
    (tester) async {
      fake.reject = true;
      var requests = 0;
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, (call) async {
            if (call.method == 'readWallpaperVideoFrame') return null;
            requests++;
            return true;
          });
      await tester.pumpWidget(background(true));
      await settleVideo(tester);
      expect(requests, 1);
      expect(fake.streams, hasLength(2));
      final l = AppLocalizations.of(
        tester.element(find.byType(VideoWallpaperBackground)),
      )!;
      expect(find.text(l.backgroundVideoCodecError), findsOneWidget);
      await tester.pumpWidget(const SizedBox());
      await settleVideo(tester);
      expect(fake.calls.where((c) => c == 'dispose'), hasLength(2));
    },
  );

  testWidgets('unmount while enabling fallback cannot create a new player', (
    tester,
  ) async {
    fake.reject = true;
    final response = Completer<bool>();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (call) async {
          if (call.method == 'readWallpaperVideoFrame') return null;
          return response.future;
        });
    await tester.pumpWidget(background(true));
    await settleVideo(tester);
    await tester.pumpWidget(const SizedBox());
    response.complete(true);
    await settleVideo(tester);
    expect(fake.streams, hasLength(1));
    expect(fake.calls.where((c) => c == 'dispose'), hasLength(1));
    expect(tester.takeException(), isNull);
  });

  testWidgets('Home hidden during recovery stays paused after fallback', (
    tester,
  ) async {
    fake.failuresRemaining = 1;
    final response = Completer<bool>();
    var requested = false;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (call) async {
          if (call.method == 'readWallpaperVideoFrame') return null;
          requested = true;
          return response.future;
        });
    await tester.pumpWidget(background(true));
    await settleVideo(tester);
    expect(requested, isTrue);
    await tester.pumpWidget(background(false));
    response.complete(true);
    await settleVideo(tester);
    expect(fake.streams, hasLength(2));
    expect(fake.calls, isNot(contains('play')));
    expect(fake.calls.last, 'pause');
    await tester.pumpWidget(const SizedBox());
    await settleVideo(tester);
    expect(fake.calls.where((c) => c == 'dispose'), hasLength(2));
  });
}
