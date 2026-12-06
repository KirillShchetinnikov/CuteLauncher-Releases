import 'settings_choice_dialog.dart';
import 'language_font_choice.dart';
import '../../providers/remote_panel_service.dart';
import '../../remote_input_diagnostics.dart';
import '../../tile_appearance.dart';
import 'settings_help.dart';
import 'home_style_setting.dart';
import 'settings_choice_tile.dart';
import 'reset_style_tile.dart';
import 'settings_value_text.dart';

import 'package:flauncher/widgets/launcher_dialog.dart';

import 'settings_page_layout.dart';
import 'settings_section.dart';
import '../../theme/launcher_style.dart';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:flauncher/l10n/app_localizations.dart';

import '../../providers/appearance_service.dart';
import '../../providers/settings_service.dart';
import '../../providers/apps_service.dart';
import '../rounded_switch_list_tile.dart';
import 'focusable_settings_tile.dart';
import 'settings_value_stepper.dart';
import 'settings_percentage_slider.dart';
import 'color_palette_dialog.dart';

class AppearancePage extends StatefulWidget {
  static const routeName = 'appearance_panel';
  final String section;
  final bool remotePanel;
  static const remotePanelRouteName = 'remote_panel_appearance';
  final int? categoryId;
  const AppearancePage({
    super.key,
    this.section = 'tiles',
    this.categoryId,
    this.remotePanel = false,
  }) : assert(!remotePanel || (section == 'panel' && categoryId == null));

  @override
  State<AppearancePage> createState() => _AppearancePageState();
}

class _AppearancePageState extends State<AppearancePage> {
  String get section => widget.section;
  int? get categoryId => widget.categoryId;
  AppearanceService? _service;
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _service = context.read<AppearanceService>();
    if (section == 'focus') {
      final size = MediaQuery.sizeOf(context);
      final style = LauncherStyle.of(context);
      final edge = style.settingsWidth + style.panelMargin * 2 + 20;
      final right = context.watch<SettingsService>().settingsMenuOnRight;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          _service!.beginFocusPreview(
            Rect.fromLTRB(
              right ? 0 : edge,
              0,
              right ? size.width - edge : size.width,
              size.height,
            ),
            categoryId: categoryId,
          );
        }
      });
    }
  }

  @override
  void dispose() {
    if (section == 'focus') _service?.endFocusPreview();
    super.dispose();
  }

  Future<void> _set(AppearanceService service, String key, dynamic value) {
    if (widget.remotePanel) {
      return context.read<RemotePanelService>().setAppearance(key, value);
    }
    Future<void> write() => categoryId == null
        ? service.set(key, value)
        : service.setCategoryTile(categoryId!, key, value);
    if (!RemoteInputDiagnostics.traces(key)) return write();
    Object? current() {
      final appearance = _appearance(service);
      return key == 'focusScale' ? appearance.focusScale : appearance.homeFieldValue(key);
    }
    final before = current();
    final section = categoryId != null;
    RemoteInputDiagnostics.setting(
      'settingRequested', key, before, value, section: section,
    );
    return write().then((_) {
      if (!mounted) return;
      RemoteInputDiagnostics.setting(
        'settingSaved', key, before, current(),
        section: section,
      );
    });
  }

  TileAppearance _appearance(AppearanceService service) => widget.remotePanel
      ? context.read<RemotePanelService>().ownAppearance
      : categoryId == null
      ? service.appearance
      : service.tilesFor(categoryId!);

  Widget _iconPackTile(BuildContext context, SettingsService settings, AppLocalizations l) {
    final selected = settings.appIconPack ?? '';
    final name = selected.isEmpty ? l.systemDefault
        : context.select<AppsService?, String?>((apps) => apps?.getApp(selected)?.displayName) ?? selected;
    return FocusableSettingsTile(
      title: Text(l.appIconPack),
      trailing: Text(name),
      onPressed: () async {
        final apps = context.read<AppsService>();
        late final packs = apps.getIconPacks();
        final choice = await showLauncherDialog<String>(
          context: context,
          builder: (dialog) => FutureBuilder<Map<String, String>>(
            future: packs,
            builder: (_, snapshot) {
              if (snapshot.connectionState != ConnectionState.done) {
                return LauncherAlertDialog(title: Text(l.appIconPack), content: Text(l.loading));
              }
              final names = snapshot.data ?? const <String, String>{};
              final options = names.keys.toList()..sort((a, b) => names[a]!.compareTo(names[b]!));
              return SettingsChoiceDialog<String>(
                title: Text(l.appIconPack),
                value: selected,
                options: ['', ...options],
                optionBuilder: (key) => Text(names[key] ?? l.systemDefault),
                onSelected: (key) => Navigator.pop(dialog, key),
                actions: options.isEmpty ? [Text(snapshot.hasError ? l.appError : l.appIconPackHint)] : null,
              );
            },
          ),
        );
        if (choice != null && context.mounted) await settings.setAppIconPack(choice);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final service = context.watch<AppearanceService>();
    final settings = context.watch<SettingsService>();
    final panel = widget.remotePanel
        ? context.watch<RemotePanelService>()
        : null;
    final appearance = _appearance(service);
    final categoryName = categoryId == null
        ? null
        : context
              .watch<AppsService?>()
              ?.categories
              .where((category) => category.id == categoryId)
              .firstOrNull
              ?.name;
    return SettingsPageLayout(
      title: Text(
        (section == 'panel'
                ? (widget.remotePanel
                      ? l.appearanceSettings
                      : l.panelAppearanceSettings)
                : section == 'focus'
                ? l.highlightAndAnimation
                : l.tilesAndLabels) +
            (categoryName == null ? '' : ' · $categoryName'),
        style: Theme.of(context).textTheme.titleLarge,
      ),
      child: ListView(
        children: [
          if (section != 'panel')
            SettingsHelp(title: l.homeInherited, text: l.homeStylePartial),
          if (section == 'tiles') ...[
            SettingsSection(
              key: const ValueKey('sizeAndLayout'),
              title: l.sizeAndLayout,
              children: [
                _choice(context, service, l.tileSize, 'size', [
                  for (var n = 64; n <= 256; n += 8) n,
                ], autofocus: true),
                _choice(
                  context,
                  service,
                  l.tileProportions,
                  'aspectRatio',
                  [1, 4 / 3, 16 / 9],
                  labels: {1: '1:1', 4 / 3: '4:3', 16 / 9: '16:9'},
                ),
                _choice(context, service, l.tileCornerRadius, 'radius', [
                  null,
                  0,
                  8,
                  16,
                  32,
                  100,
                ], autofocus: false),
                _choice(
                  context,
                  service,
                  l.tileHorizontalGap,
                  'horizontalGap',
                  [for (var n = 0; n <= 48; n += 2) n],
                ),
                _choice(context, service, l.tileVerticalGap, 'verticalGap', [
                  for (var n = 0; n <= 48; n += 2) n,
                ]),
                SettingsHelp(title: l.sizeAndLayout, text: l.homeStyleAutoOnly),
              ],
            ),
            SettingsSection(
              key: const ValueKey('tileImageMode'),
              title: l.tileImageMode,
              children: [
                _choice(
                  context,
                  service,
                  l.tileBannerImageMode,
                  'bannerImageMode',
                  ['contain', 'cover', 'edgeColor', 'icon'],
                  labels: {
                    'contain': l.tileImageContain,
                    'cover': l.tileImageCover,
                    'edgeColor': l.tileImageEdgeColor,
                    'icon': l.tileImageIcon,
                  },
                ),
                _choice(
                  context,
                  service,
                  l.tileIconImageMode,
                  'iconImageMode',
                  ['contain', 'cover', 'edgeColor'],
                  labels: {
                    'contain': l.tileImageContain,
                    'cover': l.tileImageCover,
                    'edgeColor': l.tileImageEdgeColor,
                  },
                ),
                SettingsHelp(title: l.tileImageMode, text: l.tileImageModeHelp),
                if (categoryId == null) _iconPackTile(context, settings, l),
                _choice(context, service, l.tileIconScale, 'iconScale', [
                  0.5,
                  0.65,
                  0.8,
                  1,
                ], percentage: true),
                SettingsHelp(title: l.tileIconScale, text: l.homeStyleIconHint),
              ],
            ),
            SettingsSection(
              key: const ValueKey('labelsGroup'),
              title: l.labelsGroup,
              children: [
                HomeStyleSetting(
                  categoryId: categoryId,
                  field: 'labels',
                  builder: (enabled) => SettingsChoiceTile<String>(
                    enabled: enabled,
                    title: l.homeLabelMode,
                    value: appearance.labels,
                    options: const ['none', 'selected', 'all'],
                    label: (v) => {
                      'none': l.homeLabelNone,
                      'selected': l.homeLabelSelected,
                      'all': l.homeLabelAll,
                    }[v]!,
                    onChanged: (v) => _set(service, 'labels', v),
                  ),
                ),
                _choice(
                  context,
                  service,
                  l.tileLabelPosition,
                  'labelPosition',
                  ['below', 'inside'],
                  labels: {
                    'below': l.tileLabelBelow,
                    'inside': l.tileLabelInside,
                  },
                ),
                _choice(context, service, l.tileLabelSize, 'labelSize', [
                  10,
                  12,
                  14,
                  16,
                  20,
                ]),
                _choice(context, service, l.tileLabelColor, 'labelColor', [
                  null,
                  0xffffffff,
                  0xff000000,
                  0xffffd54f,
                  0xff80cbc4,
                ], color: true),
              ],
            ),
            SettingsSection(
              key: const ValueKey('surfaceGroup'),
              title: l.surfaceGroup,
              children: [
                _choice(
                  context,
                  service,
                  l.tileBackgroundColor,
                  'backgroundColor',
                  [
                    null,
                    0xff000000,
                    0xff27272a,
                    0xfffafafa,
                    0xff1e3a8a,
                    0xff14532d,
                  ],
                  color: true,
                ),
                _scoped(
                  'opacity',
                  (enabled) => SettingsValueStepper(
                    applyOnKeyUp: true,
                    title: l.styleTransparency,
                    value: appearance.opacity,
                    options: const [1, 0.75, 0.5, 0.25, 0],
                    label: (v) => '${((1 - (v as num)) * 100).round()}%',
                    enabled: enabled,
                    onChanged: (v) => _set(service, 'opacity', v),
                  ),
                ),
                _choice(context, service, l.tileShadow, 'shadow', [
                  0,
                  2,
                  8,
                  16,
                ]),
                HomeStyleSetting(
                  categoryId: categoryId,
                  field: 'blurTiles',
                  builder: (enabled) => RoundedSwitchListTile(
                    enabled: enabled,
                    value: appearance.blurTiles,
                    onChanged: (v) => _set(service, 'blurTiles', v),
                    title: Text(l.tileBlur),
                  ),
                ),
                SettingsHelp(
                  title: l.surfaceGroup,
                  text: [
                    l.blurPerformanceHint,
                    if (settings.memorySaverEnabled) l.homeStyleShadowHint,
                  ].join('\n\n'),
                ),
              ],
            ),
          ],
          if (section == 'focus') ...[
            SettingsSection(
              key: const ValueKey('settingsGroupFocusShape'),
              title: l.settingsGroupFocusShape,
              children: [
                _choice(
                  context,
                  service,
                  l.tileFocusEffect,
                  'focusEffect',
                  ['scale', 'border', 'lift'],
                  autofocus: true,
                  labels: {
                    'scale': l.tileFocusScale,
                    'border': l.tileFocusBorder,
                    'lift': l.tileFocusLift,
                  },
                ),
                _choice(
                  context,
                  service,
                  l.tileFocusEnlargement,
                  'focusScale',
                  [for (var n = 0; n <= 50; n += 5) n / 100],
                  percentage: true,
                ),
                _choice(context, service, l.tileFocusLiftHeight, 'focusLift', [
                  for (var n = 0; n <= 25; n += 5) n,
                ]),
                HomeStyleSetting(
                  categoryId: categoryId,
                  field: 'focusShadow',
                  builder: (enabled) => RoundedSwitchListTile(
                    enabled: enabled,
                    value: appearance.showFocusShadow,
                    onChanged: (value) => _set(service, 'focusShadow', value),
                    title: Text(l.tileShowFocusShadow),
                  ),
                ),
              ],
            ),
            SettingsSection(
              key: const ValueKey('settingsGroupBorder'),
              title: l.settingsGroupBorder,
              children: [
                _choice(
                  context,
                  service,
                  l.tileFocusBorderColor,
                  'focusBorderColor',
                  ['accent', 'dynamic'],
                  labels: {
                    'accent': l.tileFocusAccentColor,
                    'dynamic': l.tileFocusDynamicColor,
                  },
                ),
                _choice(
                  context,
                  service,
                  l.tileFocusBorderStyle,
                  'focusBorderStyle',
                  ['outline', 'glow', 'none'],
                  labels: {
                    'outline': l.tileFocusOutline,
                    'glow': l.tileFocusGlow,
                    'none': l.tileFocusNoBorder,
                  },
                ),
                HomeStyleSetting(
                  categoryId: categoryId,
                  field: 'focusPulse',
                  builder: (enabled) => RoundedSwitchListTile(
                    enabled: enabled,
                    value:
                        appearance.values['focusPulse'] as bool? ??
                        settings.appHighlightAnimationEnabled,
                    onChanged: (v) => _set(service, 'focusPulse', v),
                    title: Text(l.appCardHighlightAnimation),
                  ),
                ),
              ],
            ),
            SettingsSection(
              key: const ValueKey('settingsGroupMotion'),
              title: l.settingsGroupMotion,
              children: [
                HomeStyleSetting(
                  categoryId: categoryId,
                  field: 'focusTransition',
                  builder: (enabled) => RoundedSwitchListTile(
                    enabled: enabled,
                    value:
                        appearance.values['focusTransition'] as bool? ??
                        settings.appSelectorTransitionAnimationEnabled,
                    onChanged: (v) => _set(service, 'focusTransition', v),
                    title: Text(l.appSelectorTransitionAnimation),
                  ),
                ),
                HomeStyleSetting(
                  categoryId: categoryId,
                  field: 'animateReordering',
                  builder: (enabled) => RoundedSwitchListTile(
                    enabled: enabled,
                    value: appearance.animateReordering,
                    onChanged: (value) =>
                        _set(service, 'animateReordering', value),
                    title: Text(l.animateTileReordering),
                  ),
                ),
                if (categoryId == null) ...[
                  RoundedSwitchListTile(
                    value: appearance.smoothRowScroll,
                    onChanged: (v) => _set(service, 'smoothRowScroll', v),
                    title: Text(l.smoothRowScroll),
                  ),
                  _scrollSpeed(l.rowScrollSpeed, 'rowScrollSpeed',
                      appearance.rowScrollSpeed, appearance.smoothRowScroll, service),
                  RoundedSwitchListTile(
                    value: appearance.smoothSectionScroll,
                    onChanged: (v) => _set(service, 'smoothSectionScroll', v),
                    title: Text(l.smoothSectionScroll),
                  ),
                  _scrollSpeed(l.sectionScrollSpeed, 'sectionScrollSpeed',
                      appearance.sectionScrollSpeed, appearance.smoothSectionScroll, service),
                ],
              ],
            ),
          ],
          if (section == 'panel') ...[
            if (panel != null)
              RoundedSwitchListTile(
                autofocus: true,
                title: Text(l.remotePanelInheritAppearance),
                value: panel.inheritAppearance,
                onChanged: (value) => panel.set('inheritAppearance', value),
              ),
            if (panel == null || !panel.inheritAppearance) ...[
              ..._section(l.panelBackground, [
                _choice(
                  context,
                  service,
                  l.panelBackground,
                  'panelColor',
                  [
                    0xff000000,
                    0xff242935,
                    0xfffafafa,
                    0xff1e3a8a,
                    0xff14532d,
                    0xff7f1d1d,
                    0xff581c87,
                    0xff78350f,
                  ],
                  color: true,
                  autofocus: !widget.remotePanel,
                ),
                SettingsPercentageSlider(
                  applyOnKeyUp: true,
                  key: const Key('panel-transparency'),
                  title: l.styleTransparency,
                  value: 1 - (appearance.number('panelOpacity') ?? 0),
                  onChanged: (v) => panel?.setAppearance('panelOpacity', 1 - v) ??
                      _set(service, 'panelOpacity', 1 - v),
                ),
              ]),
              ..._section(l.panelTextBackground, [
                RoundedSwitchListTile(
                  value: appearance.values['panelTextBackground'] != false,
                  onChanged: (v) => _set(service, 'panelTextBackground', v),
                  title: Text(l.panelTextBackground),
                ),
                if (appearance.values['panelTextBackground'] != false)
                  _choice(
                    context,
                    service,
                    l.panelTextBackgroundColor,
                    'panelTextBackgroundColor',
                    [
                      0xff242935,
                      0xff000000,
                      0xfffafafa,
                      0xff1e3a8a,
                      0xff14532d,
                      0xff7f1d1d,
                      0xff581c87,
                      0xff78350f,
                    ],
                    color: true,
                  ),
                if (appearance.values['panelTextBackground'] != false)
                  SettingsPercentageSlider(
                    applyOnKeyUp: true,
                    key: const Key('panel-text-transparency'),
                    title: l.panelTextBackgroundTransparency,
                    value: 1 - appearance.panelTextBackgroundOpacity,
                    onChanged: (v) =>
                        panel?.setAppearance('panelTextBackgroundOpacity', 1 - v) ??
                        _set(service, 'panelTextBackgroundOpacity', 1 - v),
                  ),
              ]),
              ..._section(l.panelTextAndButtonsGroup, [
                _choice(context, service, l.panelTextColor, 'panelTextColor', [
                  0xffffffff,
                  0xff000000,
                  0xffffd54f,
                  0xff80cbc4,
                  0xff90caf9,
                  0xfff48fb1,
                ], color: true),
                _choice(context, service, l.panelTextSize, 'panelTextSize', [
                  10,
                  12,
                  14,
                  16,
                  18,
                  20,
                  22,
                  24,
                ]),
                LanguageFontChoice(
                  title: l.panelFont,
                  value: appearance.panelFont,
                  panel: true,
                  onChanged: (v) => _set(service, 'panelFont', v),
                ),
              ]),
              ..._section(l.generalSettings, [
                if (!widget.remotePanel)
                  _choice(context, service, l.panelHeight, 'panelHeight', [
                    for (var height = kToolbarHeight.toInt();
                        height <= TileAppearance.maximumPanelHeight;
                        height += 4)
                      height,
                  ]),
                if (!widget.remotePanel)
                  RoundedSwitchListTile(
                    value: settings.autoHideAppBarEnabled,
                    onChanged: settings.setAutoHideAppBarEnabled,
                    title: Text(l.autoHideTopPanel),
                  ),
                RoundedSwitchListTile(
                  value: service.appearance.panelWrapNavigation,
                  onChanged: (v) => service.set('panelWrapNavigation', v),
                  title: Text(l.panelWrapNavigation),
                ),
                SettingsHelp(
                  title: l.panelWrapNavigation,
                  text: l.panelWrapNavigationHelp,
                ),
                if (!widget.remotePanel)
                  RoundedSwitchListTile(
                    value: appearance.blurPanel,
                    enabled: !settings.memorySaverEnabled,
                    onChanged: (v) => _set(service, 'blurPanel', v),
                    title: Text(l.panelBlur),
                  ),
                if (!widget.remotePanel)
                  SettingsHelp(title: l.panelBlur, text: l.blurPerformanceHint),
              ]),
            ],
          ],
          ResetStyleTile(
            title: categoryId == null ? null : l.homeOwnReset,
            hint: categoryId == null ? null : l.homeResetTilesHint,
            onReset: () async {
              if (widget.remotePanel) {
                await context.read<RemotePanelService>().resetAppearance();
                return;
              }
              final keys = section == 'focus'
                  ? [
                      'focusEffect',
                      'focusStrength',
                      'focusScale',
                      'focusLift',
                      'focusShadow',
                      'focusBorderColor',
                      'focusBorderStyle',
                      'focusPulse',
                      'focusTransition',
                      'animateReordering',
                      'smoothRowScroll',
                      'smoothSectionScroll',
                      'rowScrollSpeed',
                      'sectionScrollSpeed',
                    ]
                  : section == 'panel'
                  ? [
                      'panelColor',
                      'panelOpacity',
                      'panelTextBackground',
                      'panelTextBackgroundColor',
                      'panelTextBackgroundOpacity',
                      'panelTextColor',
                      'panelTextSize',
                      'panelHeight',
                      'panelFont',
                      'blurPanel',
                      'panelWrapNavigation',
                    ]
                  : [
                      'size',
                      'aspectRatio',
                      'bannerImageMode',
                      'iconImageMode',
                      'radius',
                      'horizontalGap',
                      'verticalGap',
                      'iconScale',
                      'labels',
                      'labelPosition',
                      'labelSize',
                      'labelColor',
                      'backgroundColor',
                      'opacity',
                      'shadow',
                      'blurTiles',
                    ];
              await service.resetFields(keys, categoryId: categoryId);
              if (categoryId == null) {
                await settings.resetAppearanceSection(section);
              }
            },
          ),
        ],
      ),
    );
  }

  Widget _scoped(String field, Widget Function(bool) builder) =>
      section == 'panel'
      ? builder(true)
      : HomeStyleSetting(
          categoryId: categoryId,
          field: field,
          builder: builder,
        );

  List<Widget> _section(String title, List<Widget> children) =>
      widget.remotePanel &&
          title == AppLocalizations.of(context)!.generalSettings
      ? children
      : [SettingsSection(title: title, children: children)];

  Widget _scrollSpeed(String title, String field, double value, bool enabled,
      AppearanceService service) {
    final numbers = NumberFormat.decimalPattern(Localizations.localeOf(context).toString());
    return SettingsValueStepper(
      title: title, value: value, options: TileAppearance.scrollSpeeds,
      label: (speed) => '×${numbers.format(speed)}',
      enabled: enabled, applyOnKeyUp: true,
      onChanged: (speed) => _set(service, field, speed),
    );
  }

  Widget _choice(
    BuildContext context,
    AppearanceService service,
    String title,
    String key,
    List<dynamic> options, {
    bool autofocus = false,
    bool enabled = true,
    bool color = false,
    bool percentage = false,
    Map<dynamic, String> labels = const {},
  }) {
    final l = AppLocalizations.of(context)!;
    final current =
        _appearance(service).values[key] ??
        {
          'shadow': 0,
          'horizontalGap': 16,
          'verticalGap': 16,
          'labelSize': 12,
          'iconScale': 1,
          'size': 128,
          'aspectRatio': 16 / 9,
          'bannerImageMode': 'cover',
          'iconImageMode': 'contain',
          'labelPosition': 'below',
          'focusEffect': 'scale',
          'focusStrength': 0.1,
          'focusScale':
              (categoryId == null
                      ? service.appearance
                      : service.tilesFor(categoryId!))
                  .number('focusStrength') ??
              .1,
          'focusLift': 10,
          'focusBorderColor': 'accent',
          'focusBorderStyle': service.appearance.focusBorderStyle(
            legacyHidden: context
                .read<SettingsService>()
                .hideHighlightOutlineOnHomescreen,
          ),
          'panelOpacity': 0,
          'panelColor': 0xff000000,
          'panelTextColor': 0xffffffff,
          'panelTextSize': 18,
          'panelHeight': kToolbarHeight,
          'panelFont': 'sans-serif',
          'panelTextBackgroundColor': 0xff242935,
        }[key];
    String label(dynamic value) =>
        labels[value] ??
        switch (value) {
          null => l.defaultOption,
          num n when percentage => '${(n * 100).round()}%',
          num n => formatSettingsNumber(n),
          _ => '$value',
        };
    Widget valueWidget(dynamic value) => color && value is int
        ? Container(
            width: 36,
            height: 24,
            decoration: BoxDecoration(
              color: Color(value),
              border: Border.all(
                color: Theme.of(context).colorScheme.outlineVariant,
              ),
              borderRadius: BorderRadius.circular(4),
            ),
          )
        : Text(label(value));
    if (!color && options.every((value) => value == null || value is num)) {
      final panel = widget.remotePanel ? context.read<RemotePanelService>() : null;
      return _scoped(
        key,
        (applicable) => SettingsValueStepper(
          applyOnKeyUp: true,
          title: title,
          options: options,
          value: current,
          label: label,
          autofocus: autofocus,
          enabled: enabled && applicable,
          onChanged: (value) => panel?.setAppearance(key, value) ??
              _set(service, key, value),
        ),
      );
    }
    return _scoped(
      key,
      (applicable) => FocusableSettingsTile(
        autofocus: autofocus,
        enabled: enabled && applicable,
        title: Text(title),
        trailing: valueWidget(current),
        onPressed: () async {
          if (color) {
            final selected = await showLauncherDialog<(int?,)>(
              context: context,
              builder: (_) => ColorPaletteDialog(
                title: title,
                current: current as int?,
                allowDefault: options.contains(null),
                forPanel: section == 'panel',
              ),
            );
            if (selected != null) await _set(service, key, selected.$1);
            return;
          }
          final selected = await showLauncherDialog<(dynamic,)>(
            context: context,
            builder: (context) => SettingsChoiceDialog<dynamic>(
              title: Text(title),
              value: current,
              options: options,
              optionBuilder: valueWidget,
              onSelected: (value) => Navigator.pop(context, (value,)),
            ),
          );
          if (selected != null) await _set(service, key, selected.$1);
        },
      ),
    );
  }
}
