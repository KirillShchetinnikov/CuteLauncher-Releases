import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:provider/provider.dart';

import '../providers/new_year_service.dart';
import 'adaptive_landscape_background.dart';
import 'wallpaper_precipitation.dart';
import '../adaptive_landscape.dart';
import '../providers/settings_service.dart';

bool holidayShows(BuildContext context, HolidayPart part) =>
    context.select<NewYearService?, bool>((s) => s?.shows(part) ?? false);
const _gold = Color(0xffd5ab73);
const _bulbs = [Color(0xfff47d68), Color(0xffffd477), Color(0xff78d3a6)];
const _beads = [..._bulbs, Color(0xffaacaef)];

class HolidayToy extends StatelessWidget {
  const HolidayToy({super.key, required this.set, required this.slot, required this.size});
  const HolidayToy.tree({super.key, required this.size}) : set = OrnamentSet.wood, slot = 2;
  final OrnamentSet set;
  final int slot;
  final double size;
  @override
  Widget build(BuildContext context) => SizedBox.square(
    dimension: size,
    child: Stack(
      children: [
        Positioned(
          left: -slot * size,
          top: -set.index * size,
          width: 4 * size,
          height: OrnamentSet.collections.length * size,
          child: Image.asset(
            'assets/new_year/toys.webp',
            fit: BoxFit.fill,
            excludeFromSemantics: true,
          ),
        ),
      ],
    ),
  );
}

class HolidayHomeLayer extends StatelessWidget {
  const HolidayHomeLayer({super.key});
  @override
  Widget build(BuildContext context) {
    final s = context.watch<NewYearService?>();
    if (s == null || !s.active) return const SizedBox.shrink();
    final adaptive = context.select<SettingsService?, bool>(
      (settings) => settings?.backgroundSource == 'landscape',
    );
    final snow = !adaptive && s.enabled(HolidayPart.snow) &&
        !(wallpaperWeatherEnabled(context) && hasWallpaperPrecipitation(context));
    final lights = s.enabled(HolidayPart.garland) && s.path == GarlandPath.top;
    return IgnorePointer(
      child: ExcludeSemantics(
        child: LayoutBuilder(
          builder: (_, box) {
            final w = box.maxWidth, h = box.maxHeight;
            Widget image(String file, double height) => Image.asset(
              'assets/new_year/$file.webp',
              height: height,
              fit: BoxFit.contain,
              filterQuality: FilterQuality.low,
            );
            const positions = [
              (.041, .22, 46),
              (.095, .276, 53),
              (.149, .195, 41),
              (.202, .245, 44),
              (.799, .24, 47),
              (.854, .195, 43),
              (.91, .278, 46),
              (.966, .211, 48),
            ];
            return Stack(
              fit: StackFit.expand,
              children: [
                if (s.enabled(HolidayPart.gifts)) ...[
                  Positioned(
                    left: 0,
                    bottom: 0,
                    child: image('gifts_left', h * .5),
                  ),
                  Positioned(
                    right: 0,
                    bottom: 0,
                    child: image('gifts_right', h * .5),
                  ),
                ],
                if (snow || lights || s.enabled(HolidayPart.toys))
                  _HolidayLayer(
                    scene: _Surface.home,
                    first: lights,
                    second: snow,
                    underlay: !s.enabled(HolidayPart.toys)
                        ? null
                        : (frame) => Stack(
                            fit: StackFit.expand,
                            children: [
                              for (var i = 0; i < positions.length; i++)
                                _hangingToy(
                                  frame,
                                  i,
                                  s.displayedSet(i >= 4),
                                  w * positions[i].$1,
                                  h * positions[i].$2,
                                  h * positions[i].$3 / 540,
                                ),
                            ],
                          ),
                  ),
                if (s.enabled(HolidayPart.spruce)) ...[
                  Positioned(
                    left: -w * .012,
                    top: -h * .035,
                    child: image('spruce', h * .214),
                  ),
                  Positioned(
                    right: -w * .015,
                    top: -h * .025,
                    child: Transform.flip(
                      flipX: true,
                      child: image('spruce', h * .185),
                    ),
                  ),
                ],
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _hangingToy(
    ValueNotifier<double> frame,
    int index,
    OrnamentSet set,
    double x,
    double y,
    double size,
  ) {
    // Suspension eyes in the atlas's 200 px cells, in sheet order.
    const loops = [
      [(100, 21), (100, 26), (100, 16), (100, 11)],
      [(100, 14), (100, 12), (100, 13), (97, 15)],
      [(104, 15), (102, 14), (118, 11), (99, 16)],
      [(102, 14), (101, 13), (103, 13), (101, 13)],
      [(94, 51), (100, 38), (100, 14), (100, 34)],
      [(103, 15), (89, 13), (100, 13), (101, 15)],
    ];
    final slot = index % 4;
    final (eyeX, eyeY) = loops[set.index][slot];
    final top = y - size / 2;
    final hook = (eyeX / 200 - .5) * size;
    return Positioned(
      left: x - size / 2,
      top: 0,
      width: size,
      height: top + size,
      child: ValueListenableBuilder<double>(
        valueListenable: frame,
        child: RepaintBoundary(
          child: Stack(
            children: [
              Positioned(
                left: size / 2 + hook - .425,
                top: 0,
                height: top + size * eyeY / 200,
                width: .85,
                child: const ColoredBox(color: Color(0xffdbcba8)),
              ),
              Positioned(
                left: 0,
                top: top,
                child: HolidayToy(set: set, slot: slot, size: size),
              ),
            ],
          ),
        ),
        builder: (_, seconds, child) => Transform.rotate(
          alignment: Alignment.topCenter,
          origin: Offset(hook, 0),
          angle: seconds == 0
              ? 0
              : .038 *
                    math.sin(
                      seconds * 2 * math.pi / (5.0 + .45 * (index % 4)) +
                          .83 * index,
                    ),
          child: child,
        ),
      ),
    );
  }
}

class HolidayRibbon extends StatelessWidget {
  const HolidayRibbon({super.key, required this.child});
  final Widget child;
  @override
  Widget build(BuildContext context) {
    final color = context.select<NewYearService?, HolidayWidgetColor?>(
      (s) => s != null && s.shows(HolidayPart.ribbon) ? s.ribbonColor : null,
    );
    if (color == null) return child;
    return ClipPath(
      clipper: const _RibbonClip(),
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: switch (color) {
              HolidayWidgetColor.red => const [Color(0xff9b4252), Color(0xff642d40)],
              HolidayWidgetColor.green => const [Color(0xff397455), Color(0xff204936)],
              HolidayWidgetColor.blue => const [Color(0xff416999), Color(0xff293f65)],
            },
          ),
          border: const Border.symmetric(horizontal: BorderSide(color: _gold)),
        ),
        child: Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(7, 1, 16, 1),
          child: child,
        ),
      ),
    );
  }
}

class _RibbonClip extends CustomClipper<Path> {
  const _RibbonClip();
  @override
  Path getClip(Size s) => Path()
    ..moveTo(0, 0)
    ..lineTo(s.width, 0)
    ..lineTo(s.width - 7, s.height / 2)
    ..lineTo(s.width, s.height)
    ..lineTo(0, s.height)
    ..close();
  @override
  bool shouldReclip(_RibbonClip old) => false;
}

class HolidayGiftWrap extends StatelessWidget {
  const HolidayGiftWrap({super.key, required this.style, required this.child})
    : assert(style != HolidayTileStyle.tinsel);
  final HolidayTileStyle style;
  final Widget child;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (_, bounds) {
      final image = Image.asset(
        'assets/new_year/tile_${style.name}.webp',
        fit: BoxFit.fill,
        excludeFromSemantics: true,
        filterQuality: FilterQuality.low,
      );
      // Keep corner ornaments proportional on both banners and portrait posters.
      final unit = math.min(bounds.maxWidth, bounds.maxHeight * 16 / 9);
      return Stack(
        fit: StackFit.expand,
        children: [
          child,
          ...switch (style) {
            HolidayTileStyle.velvet => [
              Positioned(left: 0, top: 0, width: unit * .35,
                child: AspectRatio(aspectRatio: 384 / 274, child: image)),
            ],
            HolidayTileStyle.gift => [Positioned.fill(child: image)],
            HolidayTileStyle.frost => [
              for (final opposite in [false, true])
                Positioned(
                  left: opposite ? null : 0, top: opposite ? null : 0,
                  right: opposite ? 0 : null, bottom: opposite ? 0 : null,
                  width: unit * .43,
                  child: RotatedBox(quarterTurns: opposite ? 2 : 0,
                    child: AspectRatio(aspectRatio: 384 / 266, child: image)),
                ),
            ],
            HolidayTileStyle.pendant => [
              Positioned(right: 0, top: 0, width: unit * .23,
                child: AspectRatio(aspectRatio: 363 / 384, child: image)),
            ],
            HolidayTileStyle.tinsel => const <Widget>[],
          },
        ],
      );
    },
  );
}

class HolidayTinsel extends StatelessWidget {
  const HolidayTinsel({super.key, required this.color});
  final Color color;
  @override
  Widget build(BuildContext context) {
    final hue = HSLColor.fromColor(color).hue;
    return IgnorePointer(
      child: Image.asset(
        'assets/new_year/tinsel.webp',
        fit: BoxFit.fill,
        excludeFromSemantics: true,
        filterQuality: FilterQuality.low,
        color: HSLColor.fromAHSL(1, (hue + 180) % 360, .76, .76).toColor(),
        colorBlendMode: BlendMode.modulate,
      ),
    );
  }
}

class HolidayPanelFrame extends StatelessWidget {
  const HolidayPanelFrame({super.key, required this.child});
  final Widget child;
  @override
  Widget build(BuildContext context) {
    final beads = holidayShows(context, HolidayPart.beads),
        balls = holidayShows(context, HolidayPart.corner);
    if (!beads && !balls) return child;
    return Stack(
      fit: StackFit.passthrough,
      children: [
        child,
        Positioned.fill(
          child: IgnorePointer(
            child: _HolidayLayer(
              scene: _Surface.panel,
              first: beads,
              second: balls,
              animate: beads,
            ),
          ),
        ),
      ],
    );
  }
}

class HolidayDivider extends StatelessWidget {
  const HolidayDivider({super.key});
  @override
  Widget build(BuildContext context) =>
      holidayShows(context, HolidayPart.divider)
      ? SizedBox(
          height: DividerTheme.of(context).space ?? 16,
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.asset(
                'assets/new_year/divider.webp',
                fit: BoxFit.fill,
                excludeFromSemantics: true,
              ),
              const _HolidayLayer(scene: _Surface.divider),
            ],
          ),
        )
      : const Divider();
}

class HolidayPanelGroup extends StatelessWidget {
  const HolidayPanelGroup({super.key, required this.child});
  final Widget child;
  @override
  Widget build(BuildContext context) {
    final path = context.select<NewYearService?, GarlandPath?>(
      (s) => s?.shows(HolidayPart.garland) == true ? s!.path : null,
    );
    if (path != GarlandPath.frames) return child;
    return Stack(
      clipBehavior: Clip.none,
      children: [
        child,
        const Positioned.fill(
          child: IgnorePointer(
            child: _HolidayLayer(scene: _Surface.outline),
          ),
        ),
      ],
    );
  }
}

enum _Surface { home, panel, divider, outline }

class _HolidayLayer extends StatefulWidget {
  const _HolidayLayer({
    required this.scene,
    this.first = true,
    this.second = false,
    this.animate = true,
    this.underlay,
  });
  final _Surface scene;
  final bool first, second, animate;
  final Widget Function(ValueNotifier<double>)? underlay;
  @override
  State<_HolidayLayer> createState() => _HolidayLayerState();
}

class _HolidayLayerState extends State<_HolidayLayer>
    with SingleTickerProviderStateMixin, WidgetsBindingObserver {
  final frame = ValueNotifier<double>(0);
  Timer? timer;
  Ticker? _homeTicker;
  double _startSeconds = 0;
  static final clock = Stopwatch()..start();
  late final snowfall = FallingPrecipitation();
  bool tickerEnabled = true;
  bool enabled = false;
  bool foreground = true;
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    foreground = isSceneVisible(WidgetsBinding.instance.lifecycleState);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    enabled =
        (context.watch<NewYearService?>()?.shows(HolidayPart.animation) ??
            false) &&
        !(context.watch<SettingsService?>()?.memorySaverEnabled ?? false) &&
        !MediaQuery.disableAnimationsOf(context);
    tickerEnabled = TickerMode.valuesOf(context).enabled;
    schedule();
  }

  @override
  void didUpdateWidget(_HolidayLayer old) {
    super.didUpdateWidget(old);
    schedule();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final visible = isSceneVisible(state);
    if (foreground == visible) return;
    foreground = visible;
    schedule();
  }

  void schedule() {
    final active = enabled && widget.animate && foreground && tickerEnabled;
    final home = widget.scene == _Surface.home;
    if (!active || !home) _homeTicker?.stop();
    if (!active || home) {
      timer?.cancel();
      timer = null;
    }
    if (!active) {
      if (!enabled || !widget.animate) frame.value = 0;
      return;
    }
    if (timer != null || _homeTicker?.isActive == true) return;
    _startSeconds = frame.value == 0 ? clock.elapsedMicroseconds / 1e6 : frame.value;
    if (home) {
      _homeTicker ??= createTicker((elapsed) {
        frame.value = _startSeconds + elapsed.inMicroseconds / Duration.microsecondsPerSecond;
      });
      _homeTicker!.start();
    } else {
      // Settings garlands only vary in brightness and keep their low rate.
      timer = Timer.periodic(const Duration(milliseconds: 100), (timer) {
        frame.value = _startSeconds + timer.tick / 10;
      });
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _homeTicker?.dispose();
    timer?.cancel();
    frame.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final effect = RepaintBoundary(
      child: CustomPaint(
        foregroundPainter: widget.scene == _Surface.home && widget.second
            ? LandscapeEffectsPainter(
                const LandscapeConfiguration(clouds: false, motion: true),
                LandscapeWeather.snow,
                LandscapePhase.day,
                frame,
                detail: const (code: 600, wind: null),
                particles: snowfall,
                animateWeather: enabled && widget.animate,
              )
            : null,
        painter: _HolidayPainter(
          widget.scene,
          widget.first,
          widget.second,
          enabled && widget.animate,
          frame,
        ),
      ),
    );
    final underlay = widget.underlay;
    return underlay == null
        ? effect
        : Stack(fit: StackFit.expand, children: [underlay(frame), effect]);
  }
}

class _HolidayPainter extends CustomPainter {
  _HolidayPainter(this.scene, this.first, this.second, this.motion, this.frame)
    : super(repaint: frame);
  final _Surface scene;
  final bool first, second, motion;
  final ValueNotifier<double> frame;
  @override
  void paint(Canvas c, Size s) {
    if (s.isEmpty) return;
    final p = Paint()..isAntiAlias = true;
    final t = frame.value;
    void light(Offset spot, int index, {bool grouped = false}) {
      final phase = (t / 1.6 - index % 3) % 3;
      final level = !motion
          ? .65
          : grouped
          ? (phase <= .55
                ? 1.0
                : phase < 1
                ? (.5 + .5 * math.cos(math.pi * (phase - .55) / .45))
                : phase > 2.55
                ? (.5 - .5 * math.cos(math.pi * (phase - 2.55) / .45))
                : 0.0)
          : (.50 + .45 * math.cos(t * .8 - index * .52));
      final color = (grouped ? _bulbs : _beads)[index % (grouped ? 3 : 4)];
      p.style = PaintingStyle.fill;
      c.drawCircle(
        spot,
        3 + level * 3,
        p..color = color.withValues(alpha: .06 + .14 * level),
      );
      c.drawCircle(
        spot,
        2,
        p
          ..color = Color.lerp(
            color.withValues(alpha: .65),
            Colors.white,
            .36 * level,
          )!,
      );
    }

    void strand(Path path, double interval, {bool grouped = false}) {
      p
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1
        ..color = _gold.withValues(alpha: .85);
      c.drawPath(path, p);
      for (final metric in path.computeMetrics()) {
        final count = math.max(1, (metric.length / interval).round());
        for (var i = 0; i < count; i++) {
          final pos = metric
              .getTangentForOffset(metric.length * (i + .5) / count)
              ?.position;
          if (pos != null) light(pos, i, grouped: grouped);
        }
      }
    }

    final w = s.width, h = s.height;
    switch (scene) {
      case _Surface.home:
        c.save();
        c.scale(w / 960, h / 540);
        if (first) {
          final wire = Path()..moveTo(-30, -7);
          for (var i = 1; i <= 64; i++) {
            final f = i / 64;
            wire.lineTo(-30 + 1020 * f, -7 + 77 * math.sin(math.pi * f));
          }
          p
            ..style = PaintingStyle.stroke
            ..color = const Color(0xff344138)
            ..strokeWidth = 1.6;
          c.drawPath(wire, p);
          for (var i = 0; i < 32; i++) {
            final f = (i + .5) / 32,
                x = -30 + 1020 * f,
                y = -7 + 77 * math.sin(math.pi * f),
                stem = 4.0 + 3 * (i % 3);
            p
              ..strokeWidth = 1
              ..color = const Color(0xff394638);
            c.drawLine(Offset(x, y), Offset(x + 1, y + stem), p);
            light(Offset(x + 1, y + stem), i, grouped: true);
          }
        }
        c.restore();
      case _Surface.panel:
        if (first && w > 20 && h > 20) {
          strand(
            Path()..addRRect(
              RRect.fromRectAndRadius(
                (Offset.zero & s).deflate(5),
                const Radius.circular(16),
              ),
            ),
            25,
          );
        }
        if (second) {
          for (var i = 0; i < 3; i++) {
            final x = w - 14 - i * 12, y = 13.0 + (i % 2) * 6;
            c.drawLine(
              Offset(x, 4),
              Offset(x, y),
              p
                ..color = _gold
                ..strokeWidth = .7,
            );
            c.drawCircle(
              Offset(x, y),
              3.0 + i % 2,
              p
                ..style = PaintingStyle.fill
                ..color = _beads[i],
            );
            c.drawCircle(Offset(x - 1, y - 1), .8, p..color = Colors.white);
          }
        }
      case _Surface.divider:
        for (var i = 0; i < 12; i++) {
          light(Offset(w * (i + .5) / 12, h * .52), i);
        }
      case _Surface.outline:
        strand(
          Path()..addRRect(
            RRect.fromRectAndRadius(
              (Offset.zero & s).inflate(1),
              Radius.circular(h / 2),
            ),
          ),
          26,
          grouped: true,
        );
    }
  }

  @override
  bool shouldRepaint(_HolidayPainter old) =>
      scene != old.scene ||
      first != old.first ||
      second != old.second ||
      motion != old.motion ||
      frame != old.frame;
}

class HolidayWidgetPainter extends CustomPainter {
  const HolidayWidgetPainter(
    this.focused,
    this.accent, {
    this.tone = HolidayWidgetColor.red,
  });
  final bool focused;
  final Color accent;
  final HolidayWidgetColor tone;
  @override
  void paint(Canvas c, Size s) {
    if (s.shortestSide < 4) return;
    final rect = (Offset.zero & s).deflate(1), r = rect.height / 2;
    final p = Paint();
    if (s.width > s.height + 1) {
      final hang = math.min(5.0, s.height * .12);
      final plate = Rect.fromLTRB(rect.left, hang, rect.right, rect.bottom);
      const corner = Radius.circular(8);
      const tip = Radius.circular(3);
      final body = RRect.fromRectAndCorners(
        plate,
        topLeft: corner,
        bottomRight: corner,
        topRight: tip,
        bottomLeft: tip,
      );
      final inset = math.min(14.0, s.width * .15);
      p
        ..color = _gold
        ..strokeWidth = 1;
      for (final x in [inset, s.width - inset]) {
        c.drawLine(Offset(x, 0), Offset(x, hang), p);
      }
      p.shader = LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: tone.shades,
      ).createShader(plate);
      c.drawRRect(body, p);
      p
        ..shader = null
        ..style = PaintingStyle.stroke
        ..strokeWidth = .8
        ..color = Color.lerp(tone.shades.first, _gold, .52)!;
      c.drawRRect(body.deflate(2.4), p);
      c.drawRRect(
        body,
        p
          ..strokeWidth = focused ? 2.5 : 1
          ..color = focused ? accent : const Color(0xffe4c990),
      );
      return;
    }
    final centre = Offset(s.width / 2, s.height / 2);
    final circle = Rect.fromCircle(center: centre, radius: r);
    p
      ..style = PaintingStyle.fill
      ..shader = RadialGradient(
        center: Alignment(-.3, -.6),
        radius: 1.2,
        colors: tone.shades,
      ).createShader(circle);
    c.drawCircle(centre, r, p);
    p
      ..shader = null
      ..style = PaintingStyle.stroke
      ..color = focused ? accent : _gold
      ..strokeWidth = focused ? 2.5 : 1.5;
    c.drawCircle(centre, r, p);
    c.drawCircle(centre, math.max(1, r - 3), p..strokeWidth = .7);
    c.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: Offset(centre.dx, 1), width: 8, height: 4),
        const Radius.circular(1),
      ),
      p
        ..style = PaintingStyle.fill
        ..color = _gold,
    );
  }

  @override
  bool shouldRepaint(HolidayWidgetPainter old) =>
      old.focused != focused ||
      old.accent != accent ||
      old.tone != tone;
}
