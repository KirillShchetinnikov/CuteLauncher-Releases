import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../flauncher_channel.dart';
import '../l10n/app_localizations.dart';
import '../providers/new_year_service.dart';
import '../providers/settings_service.dart';

class NewYearMidnight extends StatelessWidget {
  const NewYearMidnight({super.key});

  @override
  Widget build(BuildContext context) {
    final holiday = context.watch<NewYearService?>();
    if (holiday == null ||
        !holiday.active ||
        ModalRoute.isCurrentOf(context) == false) {
      return const SizedBox.shrink();
    }
    final reduced =
        !holiday.enabled(HolidayPart.animation) ||
        MediaQuery.disableAnimationsOf(context) ||
        (context.select<SettingsService?, bool>(
          (s) => s?.memorySaverEnabled ?? false,
        ));
    return _MidnightScene(holiday: holiday, reduced: reduced);
  }
}

class _MidnightScene extends StatefulWidget {
  const _MidnightScene({required this.holiday, required this.reduced});
  final NewYearService holiday;
  final bool reduced;

  @override
  State<_MidnightScene> createState() => _MidnightSceneState();
}

class _MidnightSceneState extends State<_MidnightScene>
    with WidgetsBindingObserver, SingleTickerProviderStateMixin {
  late final sparks = AnimationController(
    vsync: this,
    duration: _flight + NewYearService.celebration,
  );
  static const _shadows = [
    Shadow(color: Color(0xcc201525), blurRadius: 6, offset: Offset(0, 2)),
  ];
  static const _flight = Duration(seconds: 2);
  bool sounding = false;

  void sound(String cue) {
    if (cue == 'stop' && !sounding) return;
    sounding = cue != 'stop';
    unawaited(FLauncherChannel().newYearSound(cue));
  }

  void animateAt(Duration elapsed) {
    if (widget.reduced || elapsed.isNegative) {
      sparks.stop();
      return;
    }
    final value = (elapsed.inMicroseconds / sparks.duration!.inMicroseconds)
        .clamp(0.0, 1.0);
    if (!sparks.isAnimating || (sparks.value - value).abs() > .02) {
      sparks.forward(from: value);
    }
  }

  Timer? wake;
  DateTime? armedMidnight, demoMidnight, celebrating;
  int? seconds;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    sync();
  }

  @override
  void didUpdateWidget(_MidnightScene oldWidget) {
    super.didUpdateWidget(oldWidget);
    sync();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) => setState(sync);

  void schedule(Duration delay) {
    wake = Timer(delay, () => setState(sync));
  }

  void sync() {
    wake?.cancel();
    final previousSeconds = seconds;
    final previousTarget = armedMidnight;
    seconds = null;
    final service = widget.holiday;
    final preview = service.takeMidnightPreview();
    if (WidgetsBinding.instance.lifecycleState != AppLifecycleState.resumed ||
        !service.active) {
      armedMidnight = demoMidnight = celebrating = null;
      sound('stop');
      sparks.stop();
      return;
    }
    final now = service.localNow;
    if (preview != null && preview.isAfter(now)) {
      demoMidnight = preview;
      celebrating = null;
    }
    final target =
        demoMidnight ??
        (now.month == 1 && now.day == 1
            ? DateTime(now.year)
            : DateTime(now.year + 1));
    final until = target.difference(now);
    // A cold start or a return after midnight must never replay a missed event.
    final elapsed = -until;
    if (elapsed >= Duration.zero &&
        elapsed < NewYearService.celebration &&
        (celebrating == target ||
            (armedMidnight == target &&
                (demoMidnight != null || !service.celebrated(target.year))))) {
      if (celebrating != target) {
        if (demoMidnight == null) {
          unawaited(service.markCelebrated(target.year));
        }
        sparks
            .stop(); // Align the opening flash with the greeting's first frame.
        sound('finale');
      }
      celebrating = target;
      animateAt(_flight + elapsed);
      schedule(NewYearService.celebration - elapsed);
      return;
    }
    celebrating = armedMidnight = null;
    if (until <= Duration.zero ||
        until > NewYearService.countdown ||
        (demoMidnight == null && service.celebrated(target.year))) {
      sparks.stop();
      sound('stop');
    }
    if (until <= Duration.zero) {
      demoMidnight = null;
      return;
    }
    if (demoMidnight == null &&
        (now.month != 12 || now.day != 31 || service.celebrated(target.year))) {
      return;
    }
    if (until > NewYearService.countdown) {
      schedule(until - NewYearService.countdown);
      return;
    }
    armedMidnight = target;
    seconds = (until.inMicroseconds / Duration.microsecondsPerSecond).ceil();
    if (previousSeconds != seconds || previousTarget != target) sound('tick');
    animateAt(_flight - until);
    schedule(until - Duration(seconds: seconds! - 1));
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    wake?.cancel();
    sound('stop');
    sparks.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (seconds == null && celebrating == null) return const SizedBox.shrink();
    final greeting = celebrating != null;
    return IgnorePointer(
      child: RepaintBoundary(
        child: Stack(
          fit: StackFit.expand,
          children: [
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  colors: [
                    Color(0xe01a1520),
                    Color(0x881a1520),
                    Color(0x331a1520),
                  ],
                  stops: [0, .48, 1],
                  radius: .8,
                ),
              ),
            ),
            if (!widget.reduced && (greeting || seconds! <= _flight.inSeconds))
              CustomPaint(painter: _Fireworks(sparks)),
            Center(
              child: FractionallySizedBox(
                widthFactor: .88,
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (!greeting)
                        Text(
                          AppLocalizations.of(context)!.newYearCountdownTitle,
                          style: const TextStyle(
                            inherit: false,
                            decoration: TextDecoration.none,
                            fontFamily: 'Medeo Serif',
                            fontSize: 32,
                            height: 1.3,
                            color: Color(0xffffefd5),
                            shadows: _shadows,
                          ),
                        ),
                      ShaderMask(
                        blendMode: BlendMode.srcIn,
                        shaderCallback: (bounds) => LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: !greeting && seconds! <= 3
                              ? const [
                                  Color(0xfffff2ba),
                                  Color(0xffffb46e),
                                  Color(0xffff8279),
                                ]
                              : const [
                                  Color(0xfffffae5),
                                  Color(0xffffdf93),
                                  Color(0xffedb45a),
                                ],
                        ).createShader(bounds),
                        child: Text(
                          greeting
                              ? AppLocalizations.of(context)!.newYearWish
                              : '$seconds',
                          style: TextStyle(
                            inherit: false,
                            decoration: TextDecoration.none,
                            fontFamily: 'Medeo Serif',
                            fontFamilyFallback: const ['serif'],
                            fontSize: greeting ? 72 : 136,
                            height: 1.15,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Fireworks extends CustomPainter {
  _Fireworks(this.progress) : super(repaint: progress);
  final Animation<double> progress;
  // Coordinates use the whole screen; radii use its short edge on every TV.
  static const gold = Color(0xffffcc69),
      jade = Color(0xff76ecc2),
      rose = Color(0xffff859f),
      ice = Color(0xff9adfff),
      lilac = Color(0xffc7a2ff);
  static const shells = [
    (.50, .24, 0.0, .28, gold),
    (.14, .32, .46, .14, rose),
    (.85, .30, .78, .17, ice),
    (.29, .15, 1.16, .13, jade),
    (.73, .18, 1.48, .14, lilac),
    (.09, .60, 1.86, .13, gold),
    (.90, .56, 2.1, .15, rose),
    (.38, .27, 2.45, .14, ice),
    (.67, .23, 2.72, .17, gold),
    (.18, .44, 3.04, .18, lilac),
    (.81, .41, 3.28, .18, jade),
    (.36, .13, 3.62, .14, rose),
    (.61, .15, 3.88, .16, ice),
    (.12, .28, 4.14, .20, gold),
    (.86, .26, 4.38, .19, lilac),
    (.50, .20, 4.58, .22, gold),
  ];
  static final directions = List.generate(64, (i) {
    final angle = 2 * math.pi * i / 64;
    return Offset(math.cos(angle), math.sin(angle));
  }, growable: false);

  @override
  void paint(Canvas canvas, Size size) {
    final seconds =
        progress.value *
            (_MidnightSceneState._flight + NewYearService.celebration)
                .inMilliseconds /
            1000 -
        _MidnightSceneState._flight.inSeconds;
    final scale = size.shortestSide;
    final ink = Paint()..strokeCap = StrokeCap.round;
    if (seconds < 0) {
      final flight = 1 + seconds / _MidnightSceneState._flight.inSeconds;
      Offset position(double t) => Offset(
        size.width * (.5 + .11 * (1 - t)),
        size.height * (.24 + .80 * math.pow(1 - t, 1.55)),
      );
      final head = position(flight);
      for (var i = 1; i <= 16; i++) {
        final tail = position(math.max(0, flight - i * .006));
        final fade = 1 - i / 17;
        ink.color = gold.withValues(alpha: fade * .9);
        ink.strokeWidth = scale * (.001 + .004 * fade);
        canvas.drawLine(
          position(math.max(0, flight - (i - 1) * .006)),
          tail,
          ink,
        );
        if (i.isOdd) {
          canvas.drawCircle(
            tail + Offset(math.sin(i * 4 + flight * 12) * scale * .009, 0),
            scale * .0025 * fade,
            ink,
          );
        }
      }
      canvas.drawCircle(
        head,
        .012 * scale,
        ink..color = gold.withValues(alpha: .25),
      );
      canvas.drawCircle(
        head,
        .0045 * scale,
        ink..color = const Color(0xfffff5ce),
      );
      return;
    }
    for (var index = 0; index < shells.length; index++) {
      final (x, y, start, radius, color) = shells[index];
      final life = index == 0 ? 2.2 : 1.42;
      final t = (seconds - start) / life;
      if (t < 0 || t >= 1) continue;
      final origin = Offset(size.width * x, size.height * y);
      if (t < .18) {
        final flash = 1 - t / .18;
        final r = scale * radius * (.07 + .22 * (1 - flash));
        canvas.drawCircle(
          origin,
          r,
          ink..color = color.withValues(alpha: flash * .42),
        );
        canvas.drawCircle(
          origin,
          r * .4,
          ink..color = const Color(0xfffff4d0).withValues(alpha: flash),
        );
      }
      final expansion = scale * radius * (1 - math.pow(1 - t, 3));
      final stride = index == 0 ? 1 : 2;
      for (var ray = 0; ray < directions.length; ray += stride) {
        final d = directions[(ray + 3 * index) % directions.length];
        final inner = (ray ~/ stride).isOdd;
        final length = (inner ? .60 : .90) + .10 * math.sin(ray * 4.3);
        final arm = d * (length * expansion);
        final gravity = scale * (index % 3 == 0 ? .16 : .072) * t * t;
        final tip = origin + arm + Offset(0, gravity);
        final sparkColor = inner
            ? Color.lerp(color, const Color(0xffffedd0), .62)!
            : color;
        final fade =
            (1 - t) * (t < .5 ? 1 : .72 + .28 * math.cos(ray + t * 28));
        ink.color = sparkColor.withValues(alpha: fade);
        ink.strokeWidth = scale * (index == 0 ? .0036 : .0029) * (1 - .5 * t);
        final middle =
            origin + arm * (.66 + .15 * t) + Offset(0, gravity * .42);
        canvas.drawLine(middle, tip, ink);
        if (!inner) {
          ink.strokeWidth *= .65;
          ink.color = color.withValues(alpha: fade * .55);
          canvas.drawLine(
            origin + arm * .39 + Offset(0, gravity * .12),
            middle,
            ink,
          );
          final drift = Offset(-d.dy, d.dx) * (scale * .013 * t);
          final ember = origin + arm * .84 + Offset(0, gravity * .66);
          canvas.drawCircle(ember + drift, scale * .0025, ink);
          canvas.drawCircle(ember - drift, scale * .0018, ink);
          canvas.drawCircle(
            tip,
            scale * .0026 * (1 - .45 * t),
            ink..color = const Color(0xfffff3cc).withValues(alpha: fade),
          );
        }
      }
    }
  }

  @override
  bool shouldRepaint(_Fireworks oldDelegate) =>
      oldDelegate.progress != progress;
}
