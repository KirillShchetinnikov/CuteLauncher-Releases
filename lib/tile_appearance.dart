import 'tile_image_geometry.dart';
import 'dart:convert';
import 'dart:math' as math;
import 'app_fonts.dart';
import 'panel_layout.dart';
import 'panel_clock_style.dart';

import 'package:flutter/material.dart';

const tileAppearanceKey = 'tile_appearance';

enum SettingsScrollbarMode { hidden, onScroll, always }

enum SettingsSectionStyle { accentBand, surface }
enum WeatherIconPack { standard, outline, solid, duotone, pixel, geometric, circled }

class TileAppearance {
  // Keep room below the old zero for reducing built-in vertical section insets.
  static const _legacySectionGapOffset = 32;
  static const defaultSectionTitleGap = 8;
  static const maximumPanelHeight = 104;

  static const informationAppearanceKeys = [
    'dateTextColor', 'weatherIconPack', 'weatherTextColor', 'weatherIconColor',
  ];
  final Map<String, dynamic> values;
  final InformationClockBehavior? informationClockBehavior;
  final bool? _tileStyleActive;
  const TileAppearance([this.values = const {}, this.informationClockBehavior])
    : _tileStyleActive = null;
  TileAppearance._withLabels(this.values, this._tileStyleActive, this.informationClockBehavior);

  // Labels can change while the source still controls the surface and focus.
  TileAppearance withContentLabels(TileAppearance labelStyle) =>
      TileAppearance._withLabels({
        ...values,
        'labels': labelStyle.labels,
        'labelPosition': labelStyle.labelPosition,
        'labelSize': labelStyle.labelSize,
        'labelColor': labelStyle.values['labelColor'],
      }, active, informationClockBehavior);
  static String informationAppearanceKey(bool background) =>
      background ? 'backgroundInformationAppearance' : 'panelInformationAppearance';
  Object? _informationValue(String key) {
    final profile = values[informationAppearanceKey(false)];
    return profile is Map && profile.containsKey(key) ? profile[key] : values[key];
  }
  Color? _informationColor(String key) {
    final value = _informationValue(key);
    return value is int ? Color(value) : null;
  }
  TileAppearance forInformation({bool background = false}) => TileAppearance({
    ...values,
    ...?values[informationAppearanceKey(background)] as Map<String, dynamic>?,
  }..remove('panelInformationAppearance')..remove('backgroundInformationAppearance'), informationClockBehavior);
  /// Resolved values for fields that may inherit from the common home style.
  dynamic homeFieldValue(String key) => switch (key) {
    'size' => tileSize,
    'aspectRatio' => aspectRatio,
    'bannerImageMode' => bannerImageMode.name,
    'iconImageMode' => iconImageMode.name,
    'horizontalGap' => horizontalGap,
    'verticalGap' => verticalGap,
    'iconScale' => iconScale,
    'labels' => labels,
    'labelPosition' => labelPosition,
    'labelSize' => labelSize,
    'labelColor' => color('labelColor')?.toARGB32() ?? 0xffffffff,
    'backgroundColor' => color('backgroundColor')?.toARGB32(),
    'opacity' => opacity,
    'shadow' => number('shadow') ?? 0,
    'blurTiles' => blurTiles,
    'contentAppTileStyle' => contentAppTileSectionId ?? contentAppTileStyle,
    'contentUseSourceLabels' => contentUseSourceLabels,
    'sectionTitles' => sectionTitles,
    'sectionTitleSize' => sectionTitleSize,
    'sectionTitleGap' => sectionTitleGap,
    'sectionTitleAligned' => sectionTitleAligned,
    'sectionIcons' => sectionIcons,
    'sectionPadding' => number(key) ?? 0,
    'sectionBackground' => values[key] ?? 0,
    'sectionOpacity' => sectionOpacity,
    'sectionRadius' => sectionRadius,
    _ => values[key],
  };
  String get labels => values['labels'] as String? ?? 'none';
  bool get contentAppTileStyle =>
      values['contentAppTileStyle'] == true || contentAppTileSectionId != null;
  bool get contentUseSourceLabels => values['contentUseSourceLabels'] != false;
  bool get scrollContentLabels => values['scrollContentLabels'] == true;
  bool get loopContentLabels => values['loopContentLabels'] != false;
  int? get contentAppTileSectionId {
    final source = values['contentAppTileStyle'];
    return source is int && source > 0 ? source : null;
  }
  bool get anchored => values['sectionScroll'] != 'free';
  double get sectionPosition => (number('sectionPosition') ?? 0.5).clamp(0, 0.70).toDouble();
  double get sectionGap {
    final spacing = number('sectionSpacing');
    return spacing == null
        ? number('sectionGap') ?? 24
        : (spacing - _legacySectionGapOffset).clamp(0, 96).toDouble();
  }

  double get sectionSpacing =>
      number('sectionSpacing') ?? sectionGap + _legacySectionGapOffset;

  double compactSectionInset(
    double inset, {
    required double focusReserve,
    double paintReserve = 0,
  }) {
    final compact = 1 - (sectionSpacing / _legacySectionGapOffset).clamp(0, 1);
    final removable = (inset - focusReserve)
        .clamp(0, math.min(inset, _legacySectionGapOffset / 2));
    // Keep the adjustable spacing above the minimum needed to paint the tile.
    return math.max(inset - removable, paintReserve) + (1 - compact) * removable;
  }

  double contentRowTopInset({
    required double focusGrowth,
    required double lift,
    bool centered = false,
  }) => compactSectionInset(
    math.max(8.0, focusGrowth + lift + 2),
    focusReserve: (centered ? focusGrowth / 2 : focusGrowth) + lift + 2,
  );

  double get sectionOpacity => number('sectionOpacity') ?? 1;
  bool get sectionFadeInactiveFeeds => values['sectionFadeInactiveFeeds'] == true;
  double get sectionRadius => number('sectionRadius') ?? 0;
  BoxDecoration sectionDecoration({Color? fallbackColor}) {
    final background = color('sectionBackground') ?? fallbackColor;
    return BoxDecoration(
      color: background?.withValues(alpha: background.a * sectionOpacity),
      borderRadius: BorderRadius.circular(sectionRadius),
    );
  }
  bool get sectionTitles => values['sectionTitles'] != false;
  double get sectionTitleSize => number('sectionTitleSize') ?? 24;
  double get sectionTitleGap =>
      number('sectionTitleGap') ?? defaultSectionTitleGap.toDouble();
  bool get sectionTitleAligned => values['sectionTitleAligned'] == true;
  bool get sectionIcons => values['sectionIcons'] == true;
  bool get active => _tileStyleActive ??
      values.keys.any((key) =>
          !const {'bannerImageMode', 'iconImageMode', 'imageMode', 'fillBanner',
            'animateReordering', 'smoothRowScroll', 'smoothSectionScroll', 'rowScrollSpeed', 'sectionScrollSpeed',
            'labels', 'hideAbove', 'inactiveOpacity', 'blurPanel',
            'focusAlignment', 'backgroundInformationAppearance',
            'contentAppTileStyle', 'contentUseSourceLabels',
            'scrollContentLabels', 'loopContentLabels'}.contains(key) &&
          !informationAppearanceKeys.contains(key) &&
          !key.startsWith('section') && !key.startsWith('panel') &&
          !key.startsWith('settings') && !key.startsWith('notice'));
  double? number(String key) => (values[key] as num?)?.toDouble();
  double get opacity => number('opacity') ?? 1;
  double get labelSize => number('labelSize') ?? 12;
  double get iconScale => number('iconScale') ?? 1;
  double get horizontalGap => number('horizontalGap') ?? 16;
  double get verticalGap => number('verticalGap') ?? 16;
  double get aspectRatio => number('aspectRatio') ?? 16 / 9;
  TileImageMode get bannerImageMode => switch (values['bannerImageMode']) {
    'cover' => TileImageMode.cover, 'edgeColor' => TileImageMode.edgeColor,
    'icon' => TileImageMode.icon, 'contain' => TileImageMode.contain,
    _ => TileImageMode.cover,
  };
  TileImageMode get iconImageMode => switch (values['iconImageMode']) {
    'cover' => TileImageMode.cover, 'edgeColor' => TileImageMode.edgeColor,
    _ => TileImageMode.contain,
  };
  Color? color(String key) =>
      values[key] is int ? (key == 'sectionBackground' ? Color(values[key] as int) : Color(values[key] as int).withAlpha(255)) : null;
  TextStyle get labelStyle {
    final foreground = color('labelColor') ?? Colors.white;
    return TextStyle(
      fontSize: labelSize,
      color: foreground,
      shadows: [
        Shadow(
          color: foreground.computeLuminance() > 0.5
              ? Colors.black
              : Colors.white,
          blurRadius: 3,
        ),
      ],
    );
  }

  Color get labelBackground =>
      (color('labelColor') ?? Colors.white).computeLuminance() > 0.5
      ? Colors.black.withValues(alpha: 0.70)
      : Colors.white.withValues(alpha: 0.85);
  String get labelPosition => values['labelPosition'] as String? ?? 'below';
  String get focusEffect => values['focusEffect'] == 'shadow' ? 'border' : values['focusEffect'] as String? ?? 'scale';
  double get focusStrength => number('focusStrength') ?? 0.1;
  double get focusScale => focusEffect == 'scale' ? (number('focusScale') ?? focusStrength) : 0;
  bool get showFocusShadow => values['focusShadow'] == true;
  bool get animateReordering => values['animateReordering'] != false;
  bool get smoothRowScroll => values['smoothRowScroll'] != false;
  bool get smoothSectionScroll => values['smoothSectionScroll'] != false;
  static const scrollSpeeds = [0.5, 1.0, 1.5, 2.0];
  double get rowScrollSpeed => number('rowScrollSpeed') ?? 1;
  double get sectionScrollSpeed => number('sectionScrollSpeed') ?? 1;
  double get focusLift => (number('focusLift') ?? 10).clamp(0, 25).toDouble();
  String focusBorderStyle({bool legacyHidden = false}) =>
      values['focusBorderStyle'] as String? ?? (legacyHidden ? 'none' : 'outline');
  bool get dynamicFocusColor => values['focusBorderColor'] == 'dynamic';
  bool get blurTiles => values['blurTiles'] == true;
  bool get blurPanel => values['blurPanel'] == true;
  bool get dateCalendar => values['panelDateCalendar'] == true;
  String get informationAction => values['panelInformationAction'] as String? ??
      (values.containsKey('panelDateCalendar') ? (dateCalendar ? 'calendar' : 'none') : 'both');
  int get forecastDays => (number('panelForecastDays') ?? 5).toInt();
  bool get detailedForecast => values['panelForecastView'] == 'list';
  WeatherIconPack get weatherIconPack => switch (_informationValue('weatherIconPack')) {
    'standard' => WeatherIconPack.standard,
    'outline' => WeatherIconPack.outline,
    'solid' => WeatherIconPack.solid,
    'duotone' => WeatherIconPack.duotone,
    'pixel' => WeatherIconPack.pixel,
    'geometric' => WeatherIconPack.geometric,
    'circled' => WeatherIconPack.circled,
    _ => WeatherIconPack.outline,
  };
  Color? get weatherTextColor => _informationColor('weatherTextColor');
  Color? get weatherIconColor => _informationColor('weatherIconColor');
  TextStyle weatherTextStyle(TextStyle base) =>
      weatherTextColor == null ? base : base.copyWith(color: weatherTextColor);
  Color? get dateTextColor => _informationColor('dateTextColor');
  TextStyle dateTextStyle(TextStyle base) =>
      PanelClockStyle.withTextColor(base, dateTextColor);
  bool get panelWrapNavigation => values['panelWrapNavigation'] == true;
  bool get settingsWrapNavigation => values['settingsWrapNavigation'] == true;
  bool get combinedInformation => values['panelCombinedInformation'] == true;
  bool get informationOnBackground => values['panelInformationPlacement'] == 'background';
  String informationPlacement(String id, {required bool visible}) {
    final placements = values['panelInformationPlacements'];
    if (placements is Map && placements[id] is String) return placements[id] as String;
    return !visible ? 'hidden' : informationOnBackground ? 'background' : 'panel';
  }
  PanelClockStyle get backgroundInformationStyle => PanelClockStyle(
    PanelClockStyle.validValues(values['panelBackgroundInformationStyle'] ?? values['panelInformationStyle'], combined: true));
  double get backgroundInformationSize => number('panelBackgroundInformationSize') ?? 96;
  bool get backgroundInformationAboveLandscape => values['panelBackgroundInformationAboveLandscape'] == true;
  bool get backgroundInformationAboveWeather => values['panelBackgroundInformationAboveWeather'] == true;
  static const defaultBackgroundInformationOrder = ['date', 'weather', 'time'];
  static List<String> cleanBackgroundInformationOrder(dynamic value) => [
    ...{if (value is List) ...value.whereType<String>().where(defaultBackgroundInformationOrder.contains)},
    ...defaultBackgroundInformationOrder.where((id) => value is! List || !value.contains(id)),
  ];
  List<String> get backgroundInformationOrder =>
      cleanBackgroundInformationOrder(values['panelBackgroundInformationOrder']);
  // The legacy field placed the block and also aligned its contents.
  String get backgroundInformationPosition => values['panelBackgroundInformationAlignment'] as String? ?? 'center';
  String get backgroundInformationAlignment => values['panelBackgroundInformationContentAlignment'] as String? ?? backgroundInformationPosition;
  double get backgroundInformationOffset => number('panelBackgroundInformationOffset') ?? 0;
  double get backgroundInformationVerticalOffset => number('panelBackgroundInformationVerticalOffset') ?? 0;
  SettingsScrollbarMode get settingsScrollbarMode =>
      switch (values['settingsScrollbarMode']) {
        'hidden' => SettingsScrollbarMode.hidden,
        'onScroll' => SettingsScrollbarMode.onScroll,
        _ => SettingsScrollbarMode.always,
      };
  String get interfaceStyle => values['settingsInterfaceStyle'] as String? ?? 'standard';
  SettingsSectionStyle get settingsSectionStyle =>
      values['settingsSectionStyle'] == 'accentBand'
          ? SettingsSectionStyle.accentBand
          : SettingsSectionStyle.surface;
  String get interfaceFont => values['settingsInterfaceFont'] as String? ??
      (interfaceStyle == 'standard' ? 'system' : 'outfit');
  PanelClockStyle get clockStyle => PanelClockStyle(PanelClockStyle.validValues(values['panelClockStyle']));
  PanelClockStyle get informationStyle => PanelClockStyle.panel(
    PanelClockStyle.validValues(values['panelInformationStyle'] ?? values['panelClockStyle'], combined: true));
  PanelClockStyle renderedInformationStyle({bool background = false}) {
    final style = background ? backgroundInformationStyle : informationStyle;
    final behavior = informationClockBehavior;
    if (behavior == null ||
        (behavior.showColon == style.showColon && behavior.animate == style.animate)) {
      return style;
    }
    final values = {...style.values, ...behavior.toMap()};
    return background ? PanelClockStyle(values) : PanelClockStyle.panel(values);
  }
  double get panelHeight => number('panelHeight') ?? kToolbarHeight;
  double get panelTextSize => number('panelTextSize') ?? 18;
  String get panelFont => values['panelFont'] as String? ?? 'sans-serif';
  Color get panelTextColor => color('panelTextColor') ?? Colors.white;
  double get panelTextBackgroundOpacity =>
      number('panelTextBackgroundOpacity') ?? 1;
  Color get panelItemBackground => values['panelTextBackground'] == false
      ? Colors.transparent
      : (color('panelTextBackgroundColor') ?? const Color(0xff242935))
            .withValues(alpha: panelTextBackgroundOpacity);

  static const panelButtons = PanelLayout.buttons;
  static const panelInfo = PanelLayout.information;
  PanelLayout get panelLayout => PanelLayout(values['panelButtonsOrder'], values['panelInfoOrder']);
  List<String> panelOrder(String key) => key == 'panelButtonsOrder'
      ? panelLayout.left : panelLayout.right;

  TextStyle get panelTextStyle => TextStyle(
    fontSize: panelTextSize,
    fontFamily: panelFont == 'system' ? 'Roboto' : AppFonts.families[panelFont] ?? 'PanelSans',
    fontWeight: FontWeight.w400,
    color: panelTextColor,
  );
  TextStyle panelTextStyleFor(Locale locale) => AppFonts.localize(panelTextStyle, locale);
  double get tileSize => number('size') ?? 128;
  double get focusAlignment => number('focusAlignment') ?? 0.5;
  int columns(int base, {double? width}) =>
      number('size') == null || width == null
      ? base
      : ((width - 32 + horizontalGap) /
                (tileSize * aspectRatio + horizontalGap))
            .floor()
            .clamp(1, 12);

  static Map<String, dynamic> validValues(dynamic input) {
    if (input is! Map) return {};
    final result = <String, dynamic>{};
    const ranges = {
      'size': (64, 256),
      'sectionPosition': (0, 1), 'sectionGap': (0, 96),
      'sectionSpacing': (0, _legacySectionGapOffset + 96),
      'sectionPadding': (0, 64), 'inactiveOpacity': (0, 1),
      'sectionOpacity': (0, 1), 'sectionRadius': (0, 64),
      'sectionTitleSize': (12, 40), 'sectionTitleGap': (0, defaultSectionTitleGap),
      'radius': (0, 100),
      'horizontalGap': (0, 48),
      'verticalGap': (0, 48),
      'settingsOpacity': (0, 1),
      'settingsTextSize': (12, 24),
      'noticeOpacity': (0, 1),
      'noticeTextSize': (12, 24),
      'noticeWidth': (240, 600),
      'opacity': (0, 1),
      'shadow': (0, 16),
      'labelSize': (10, 20),
      'iconScale': (0.5, 1),
      'focusStrength': (0, 0.15),
      'focusScale': (0, 0.5),
      // Accept the old range when loading settings/backups, then cap below.
      'focusLift': (0, 50),
      'focusAlignment': (0, 1),
      'panelOpacity': (0, 1),
      'panelHeight': (kToolbarHeight, maximumPanelHeight),
      'panelTextBackgroundOpacity': (0, 1),
      'panelTextSize': (10, 24),
      'panelBackgroundInformationSize': (1, 4096),
      'panelBackgroundInformationOffset': (-100, 100),
      'panelBackgroundInformationVerticalOffset': (0, 100),
    };
    const choices = {
      'bannerImageMode': ['contain', 'cover', 'edgeColor', 'icon'],
      'iconImageMode': ['contain', 'cover', 'edgeColor'],
      'panelInformationPlacement': ['panel', 'background'],
      'panelBackgroundInformationAlignment': ['left', 'center', 'right'],
      'panelBackgroundInformationContentAlignment': ['left', 'center', 'right'],
      'panelInformationAction': ['weather', 'calendar', 'both', 'none'],
      'panelForecastView': ['cards', 'list'],
      'weatherIconPack': ['standard', 'outline', 'solid', 'duotone', 'pixel', 'geometric', 'circled'],
      'noticeCorner': ['bottomRight', 'bottomLeft', 'topRight', 'topLeft'],
      'labelPosition': ['below', 'inside'],
      'labels': ['none', 'selected', 'all'], 'sectionScroll': ['free', 'anchored'],
      'focusEffect': ['scale', 'border', 'lift'],
      'focusBorderColor': ['accent', 'dynamic'],
      'focusBorderStyle': ['outline', 'glow', 'none'],
      'panelFont': AppFonts.panelIds,
      'settingsInterfaceStyle': ['standard', 'glass', 'soft', 'outline', 'calm'],
      'settingsInterfaceFont': AppFonts.interfaceIds,
      'settingsScrollbarMode': ['hidden', 'onScroll', 'always'],
      'settingsSectionStyle': ['accentBand', 'surface'],
    };
    for (final entry in input.entries) {
      final key = entry.key;
      final value = entry.value;
      if (key is! String) continue;
      if (['panelInformationAppearance', 'backgroundInformationAppearance'].contains(key) && value is Map) {
        result[key] = validValues({for (final field in informationAppearanceKeys)
          if (value.containsKey(field)) field: value[field]});
        continue;
      }
      if (key == 'panelBackgroundInformationOrder' && value is List) {
        result[key] = cleanBackgroundInformationOrder(value);
        continue;
      }
      if (key == 'panelForecastDays' && value is int && [3, 5, 7].contains(value)) {
        result[key] = value;
        continue;
      }
      if (key == 'panelInformationPlacements' && value is Map) {
        result[key] = <String, String>{
          for (final id in ['time', 'date', 'weather'])
            if (['hidden', 'panel', 'background'].contains(value[id])) id: value[id] as String,
        };
        continue;
      }
      if (['panelClockStyle', 'panelInformationStyle', 'panelBackgroundInformationStyle'].contains(key) && value is Map) {
        result[key] = PanelClockStyle.validValues(value, combined: key != 'panelClockStyle');
        continue;
      }
      if (key == 'focusEffect' && value == 'shadow') {
        result[key] = 'border';
        continue;
      }
      if ((key == 'panelButtonsOrder' || key == 'panelInfoOrder') &&
          value is List) {
        result[key] = PanelLayout.clean(value);
      }
      if (value == null &&
          [
            'radius',
            'backgroundColor',
            'sectionBackground',
            'labelColor',
            'shadow',
            'panelColor',
            'weatherTextColor',
            'weatherIconColor',
            'dateTextColor',
          ].contains(key)) {
        result[key] = null;
        continue;
      }
      if (ranges.containsKey(key) &&
          value is num &&
          value.isFinite &&
          value >= ranges[key]!.$1 &&
          value <= ranges[key]!.$2) {
        result[key] = key == 'focusLift' ? value.clamp(0, 25)
            : key == 'sectionPosition' ? value.clamp(0, 0.70) : value;
      }
      if (choices.containsKey(key) && choices[key]!.contains(value)) {
        result[key] = value;
      }
      if ([
            'backgroundColor',
            'sectionBackground',
            'labelColor',
            'panelColor',
            'panelTextColor',
            'weatherTextColor',
            'weatherIconColor',
            'dateTextColor',
            'panelTextBackgroundColor',
            'settingsColor',
            'settingsTextColor',
            'noticeColor',
            'noticeTextColor',
          ].contains(key) &&
          value is int &&
          value >= 0 &&
          value <= 0xffffffff) {
        result[key] = value;
      }
      if (key == 'contentAppTileStyle' && value is int && value > 0) {
        result[key] = value;
      }
      if (key == 'aspectRatio' &&
          value is num &&
          [1, 4 / 3, 16 / 9].contains(value)) {
        result[key] = value;
      }
      if ((key == 'rowScrollSpeed' || key == 'sectionScrollSpeed') &&
          scrollSpeeds.contains(value)) {
        result[key] = value;
      }
      if ([
            'sectionTitles', 'sectionTitleAligned', 'sectionIcons', 'hideAbove',
            'sectionFadeInactiveFeeds',
            'focusPulse', 'focusTransition', 'animateReordering', 'smoothRowScroll', 'smoothSectionScroll',
            'focusShadow',
            'blurTiles', 'contentAppTileStyle', 'contentUseSourceLabels',
            'scrollContentLabels', 'loopContentLabels',
            'blurPanel',
            'settingsScrollbarAlwaysVisible',
            'panelTextBackground',
            'panelDateCalendar',
            'panelCombinedInformation',
            'panelBackgroundInformationAboveLandscape',
            'panelBackgroundInformationAboveWeather',
            'panelWrapNavigation',
            'settingsWrapNavigation',
          ].contains(key) &&
          value is bool) {
        result[key] = value;
      }
    }
    // Old shared settings become two explicit values. New banner-only edits
    // never manufacture an icon override or shadow its live inheritance.
    if (['contain', 'cover', 'edgeColor', 'icon'].contains(input['imageMode'])) {
      final shared = input['imageMode'] as String;
      result.putIfAbsent('bannerImageMode', () => shared);
      result.putIfAbsent('iconImageMode', () => shared == 'icon' ? 'edgeColor' : shared);
    } else if (input['fillBanner'] is bool) {
      result.putIfAbsent('bannerImageMode', () => input['fillBanner'] == true ? 'cover' : 'contain');
    }
    return result;
  }

  static TileAppearance decode(String? source) {
    try {
      final values = validValues(jsonDecode(source ?? '{}'));
      return TileAppearance(Map.unmodifiable(_migrateScrollbar(values)));
    } catch (_) {
      return const TileAppearance();
    }
  }

  static String merge(String current, String incoming) {
    final previous = decode(current).values;
    dynamic input;
    try {
      input = jsonDecode(incoming);
    } catch (_) {
      return current;
    }
    final imported = _migrateScrollbar(validValues(input));
    final merged = {...previous, ...imported};
    if (imported.containsKey('sectionGap') && !imported.containsKey('sectionSpacing')) {
      merged.remove('sectionSpacing');
    }
    return jsonEncode(merged);
  }

  static Map<String, dynamic> _migrateScrollbar(Map<String, dynamic> values) {
    // Keep the old field valid on the wire, but resolve it before merging.
    final legacy = values.remove('settingsScrollbarAlwaysVisible');
    if (legacy is bool) {
      values.putIfAbsent(
        'settingsScrollbarMode',
        () => legacy ? 'always' : 'onScroll',
      );
    }
    return values;
  }
}
