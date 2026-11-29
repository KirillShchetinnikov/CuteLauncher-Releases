import 'settings_section.dart';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/appearance_service.dart';
import '../../providers/apps_service.dart';
import '../../l10n/app_localizations.dart';
import '../../models/category.dart';
import '../../section_icons.dart';
import '../rounded_switch_list_tile.dart';
import '../section_heading_icon.dart';
import 'settings_page_layout.dart';
import 'settings_value_stepper.dart';
import 'settings_choice_tile.dart';
import 'settings_choice_dialog.dart';
import 'home_style_setting.dart';
import 'settings_help.dart';
import 'reset_style_tile.dart';
import 'color_palette_dialog.dart';
import 'focusable_settings_tile.dart';
import '../launcher_dialog.dart';

class SectionStylePage extends StatelessWidget {
  final int? categoryId;
  const SectionStylePage({super.key, this.categoryId});
  static List<Widget> controls(
    BuildContext context, {
    int? categoryId,
    bool includeReset = true,
    List<Widget> layoutControls = const [],
  }) {
    final l = AppLocalizations.of(context)!;
    final s = context.watch<AppearanceService>();
    final a = categoryId == null ? s.appearance : s.tilesFor(categoryId);
    void set(String k, dynamic v) {
      if (categoryId == null) {
        s.set(k, v);
      } else {
        s.setCategoryTile(categoryId, k, v);
      }
    }

    Widget inherited(String k, Widget Function(bool) builder) =>
        HomeStyleSetting(categoryId: categoryId, field: k, builder: builder);
    Widget toggle(String k, String title, bool value) => inherited(
      k,
      (enabled) => RoundedSwitchListTile(
        enabled: enabled,
        title: Text(title),
        value: value,
        onChanged: (v) => set(k, v),
      ),
    );
    Widget number(String k, String title, num value, List<num> options) =>
        inherited(
          k,
          (enabled) => SettingsValueStepper(
            enabled: enabled,
            title: title,
            value: value,
            options: options,
            label: (v) => k == 'inactiveOpacity' || k == 'sectionOpacity'
                ? '${((1 - (v as num)) * 100).round()}%'
                : '$v',
            onChanged: (v) => set(k, v),
          ),
        );
    return [
      SettingsHelp(title: l.homeInherited, text: l.homeStylePartial),
      if (categoryId == null || layoutControls.isNotEmpty)
        SettingsSection(
          key: const ValueKey('settingsGroupLayout'),
          title: l.settingsGroupLayout,
          children: [
            ...layoutControls,
            if (categoryId == null) ...[
              SettingsChoiceTile<String>(
                title: l.homeScrollMode,
                value: a.anchored ? 'anchored' : 'free',
                options: const ['free', 'anchored'],
                label: (v) => v == 'free' ? l.homeFree : l.homeAnchored,
                onChanged: (v) => set('sectionScroll', v),
              ),
              if (a.anchored)
                SettingsValueStepper(
                  title: l.homeSectionPosition,
                  value: a.sectionPosition,
                  options: [for (var n = 0; n <= 14; n++) n / 20],
                  label: (v) => '${((v as num) * 100).round()}%',
                  onChanged: (v) => set('sectionPosition', v),
                ),
            ],
            if (categoryId != null)
              SettingsValueStepper(
                title: l.categoryPadding,
                value: a.number('sectionPadding') ?? 0,
                options: [for (var n = 0; n <= 64; n += 4) n],
                label: (v) => '$v',
                onChanged: (v) => set('sectionPadding', v),
              ),
            if (categoryId == null)
              number('sectionSpacing', l.homeSectionGap, a.sectionSpacing, [
                for (var n = 0; n <= 128; n += 4) n,
              ]),
          ],
        )
      else ...[
        SettingsValueStepper(
          title: l.categoryPadding,
          value: a.number('sectionPadding') ?? 0,
          options: [for (var n = 0; n <= 64; n += 4) n],
          label: (v) => '$v',
          onChanged: (v) => set('sectionPadding', v),
        ),
      ],
      SettingsSection(
        key: const ValueKey('settingsGroupHeadings'),
        title: l.settingsGroupHeadings,
        children: [
          toggle('sectionTitles', l.showSectionTitles, a.sectionTitles),
          number('sectionTitleSize', l.sectionTitleSize, a.sectionTitleSize, [
            for (var n = 12; n <= 40; n++) n,
          ]),
          number('sectionTitleGap', l.sectionTitleGap, a.sectionTitleGap.round(), [
            for (var n = 0; n <= 8; n++) n,
          ]),
          toggle('sectionIcons', l.homeSectionIcons, a.sectionIcons),
          if (categoryId != null)
            _SectionIconChoice(
              categoryId: categoryId,
              titleVisible: a.sectionTitles,
            ),
          toggle(
            'sectionTitleAligned',
            l.alignSectionTitles,
            a.sectionTitleAligned,
          ),
        ],
      ),
      SettingsSection(
        key: const ValueKey('surfaceGroup'),
        title: l.surfaceGroup,
        children: [
          inherited(
            'sectionBackground',
            (enabled) => FocusableSettingsTile(
              enabled: enabled,
              title: Text(l.categoryBackground),
              trailing: (a.values['sectionBackground'] as int? ?? 0) == 0
                  ? Text(l.categoryTransparent)
                  : Container(
                      width: 36,
                      height: 24,
                      color: Color(a.values['sectionBackground'] as int),
                    ),
              onPressed: () async {
                final selected = await showLauncherDialog<(int?,)>(
                  context: context,
                  builder: (_) => ColorPaletteDialog(
                    title: l.categoryBackground,
                    current: a.values['sectionBackground'] as int?,
                    allowDefault: true,
                    defaultLabel: l.categoryTransparent,
                  ),
                );
                if (selected != null) {
                  set('sectionBackground', selected.$1 ?? 0);
                }
              },
            ),
          ),
          number('sectionOpacity', l.styleTransparency, a.sectionOpacity, [
            for (var n = 100; n >= 0; n--) n / 100,
          ]),
          number('sectionRadius', l.tileCornerRadius, a.sectionRadius, [
            for (var n = 0; n <= 64; n++) n,
          ]),
          if (categoryId == null) ...[
            number(
              'inactiveOpacity',
              l.homeInactiveTransparency,
              a.number('inactiveOpacity') ?? 1,
              [for (var n = 10; n >= 0; n--) n / 10],
            ),
            RoundedSwitchListTile(
              title: Text(l.homeFadeInactiveFeeds),
              value: a.sectionFadeInactiveFeeds,
              onChanged: (value) => set('sectionFadeInactiveFeeds', value),
            ),
          ],
        ],
      ),
      if (includeReset)
        ResetStyleTile(
          title: categoryId == null ? null : l.resetSectionToGlobal,
          hint: categoryId == null ? null : l.resetSectionToGlobalHint,
          onReset: () => s.resetFields([
            'sectionTitles',
            'sectionTitleSize',
            'sectionTitleGap',
            'sectionTitleAligned',
            'sectionIcons',
            if (categoryId != null) 'sectionPadding',
            'sectionBackground',
            'sectionOpacity',
            'sectionRadius',
            if (categoryId == null) ...[
              'inactiveOpacity',
              'sectionFadeInactiveFeeds',
              'sectionGap',
              'sectionSpacing',
              'sectionScroll',
              'sectionPosition',
            ],
          ], categoryId: categoryId),
        ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    return SettingsPageLayout(
      title: Text(l.homeSectionStyle),
      child: ListView(children: controls(context, categoryId: categoryId)),
    );
  }
}

class _SectionIconChoice extends StatelessWidget {
  const _SectionIconChoice({
    required this.categoryId,
    required this.titleVisible,
  });

  final int categoryId;
  final bool titleVisible;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final service = context.watch<AppearanceService>();
    final current = service.category(categoryId).titleIcon;
    final category = context
        .watch<AppsService?>()
        ?.categories
        .where((category) => category.id == categoryId)
        .firstOrNull;
    final defaultIcon = categoryId == ContinueWatchingSection.sectionId
        ? SectionIcon.continueWatching
        : SectionIcon.forCategory(category);
    String label(SectionIcon? icon) => switch (icon) {
      null => l.defaultOption,
      SectionIcon.allApps => l.allApplications,
      SectionIcon.tvApps => l.tvApps,
      SectionIcon.otherApps => l.nonTvApps,
      SectionIcon.favorites => l.favorites,
      SectionIcon.appFeeds => l.appChannelsTitle,
      SectionIcon.continueWatching => l.continueWatching,
      SectionIcon.movies => l.moviesShows,
      SectionIcon.music => l.music,
      SectionIcon.games => l.games,
      SectionIcon.entertainment => l.entertainment,
      SectionIcon.liveTv => l.liveTv,
      SectionIcon.sports => l.sports,
      SectionIcon.news => l.news,
      SectionIcon.tools => l.tools,
      SectionIcon.photos => l.sectionIconPhotos,
      SectionIcon.folder => l.sectionIconFolder,
      SectionIcon.weather => l.weather,
      SectionIcon.reading => l.sectionIconReading,
      SectionIcon.kids => l.sectionIconKids,
      SectionIcon.smartHome => l.sectionIconSmartHome,
      SectionIcon.travel => l.sectionIconTravel,
      SectionIcon.podcasts => l.sectionIconPodcasts,
    };
    return FocusableSettingsTile(
      title: Text(l.sectionTitleIcon),
      enabled: titleVisible,
      leading: SectionHeadingIcon(current ?? defaultIcon),
      trailing: Text(titleVisible ? label(current) : l.homeStyleNeedsTitle),
      onPressed: () async {
        final result = await showLauncherDialog<(SectionIcon?,)>(
          context: context,
          builder: (dialog) => SettingsChoiceDialog<SectionIcon?>(
            title: Text(l.sectionTitleIcon),
            value: current,
            options: const [null, ...SectionIcon.values],
            optionBuilder: (icon) => Text(label(icon)),
            leadingBuilder: (icon) => SectionHeadingIcon(icon ?? defaultIcon),
            onSelected: (icon) => Navigator.pop(dialog, (icon,)),
          ),
        );
        if (context.mounted && result != null) {
          await service.setCategoryTitleIcon(categoryId, result.$1);
        }
      },
    );
  }
}
