import 'language_font_choice.dart';
import 'settings_section.dart';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../l10n/app_localizations.dart';
import '../../providers/appearance_service.dart';
import '../../providers/settings_service.dart';
import '../../launcher_defaults.dart';
import '../../tile_appearance.dart';
import '../launcher_dialog.dart';
import '../action_notice.dart';
import '../notice_placement.dart';
import '../rounded_switch_list_tile.dart';
import 'settings_page_layout.dart';
import 'settings_choice_tile.dart';
import 'settings_percentage_slider.dart';
import 'settings_value_stepper.dart';
import 'focusable_settings_tile.dart';
import 'color_palette_dialog.dart';
import 'reset_style_tile.dart';

class SettingsStylePage extends StatefulWidget {
  static const routeName = 'settings_style';
  static const notificationsRouteName = 'notification_style';
  final bool notifications;
  const SettingsStylePage({super.key, this.notifications = false});
  @override
  State<SettingsStylePage> createState() => _SettingsStylePageState();
}

class _SettingsStylePageState extends State<SettingsStylePage> {
  VoidCallback? _closePreview;
  bool _previewScheduled = false;
  bool get notifications => widget.notifications;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!notifications || _previewScheduled) return;
    _previewScheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _closePreview = showActionNotice(
        context,
        AppLocalizations.of(context)!.noticeStylePreview,
        persistent: true,
      );
    });
  }

  @override
  void dispose() {
    final close = _closePreview;
    if (close != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) => close());
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final settings = context.watch<SettingsService>();
    final service = context.watch<AppearanceService>();
    final appearance = service.appearance;
    final prefix = notifications ? 'notice' : 'settings';
    Widget color(String title, String key, Color fallback) =>
        FocusableSettingsTile(
          title: Text(title),
          trailing: Container(
            width: 36,
            height: 24,
            color: appearance.color(key) ?? fallback,
          ),
          onPressed: () async {
            final selected = await showLauncherDialog<(int?,)>(
              context: context,
              builder: (_) => ColorPaletteDialog(
                title: title,
                current: appearance.values[key] as int?,
                allowDefault: true,
              ),
            );
            if (selected != null) {
              if (selected.$1 == null) {
                await service.resetFields([key]);
              } else {
                await service.set(key, selected.$1);
              }
            }
          },
        );
    return SettingsPageLayout(
      title: Text(notifications ? l.notificationStyle : l.settingsStyle),
      child: ListView(
        children: [
          if (!notifications)
            SettingsSection(
              key: const ValueKey('settingsGroupControl'),
              title: l.settingsGroupControl,
              children: [
                if (!notifications)
                  RoundedSwitchListTile(
                    value: settings.appKeyClickEnabled,
                    onChanged: settings.setAppKeyClickEnabled,
                    title: Text(l.appKeyClick),
                  ),
                if (!notifications)
                  RoundedSwitchListTile(
                    value: settings.panelTooltipsEnabled,
                    onChanged: settings.setPanelTooltipsEnabled,
                    title: Text(l.panelTooltips),
                  ),
                RoundedSwitchListTile(
                  value: appearance.settingsWrapNavigation,
                  onChanged: (value) => service.set('settingsWrapNavigation', value),
                  title: Text(l.settingsWrapNavigation),
                ),
                if (!notifications)
                  SettingsChoiceTile<SettingsScrollbarMode>(
                    title: l.settingsScrollbar,
                    value: appearance.settingsScrollbarMode,
                    options: SettingsScrollbarMode.values,
                    valueBelow: true,
                    label: (mode) => switch (mode) {
                      SettingsScrollbarMode.hidden => l.settingsScrollbarHidden,
                      SettingsScrollbarMode.onScroll =>
                        l.settingsScrollbarOnScroll,
                      SettingsScrollbarMode.always => l.settingsScrollbarAlways,
                    },
                    onChanged: (mode) =>
                        service.set('settingsScrollbarMode', mode.name),
                  ),
                if (!notifications)
                  SettingsChoiceTile<bool>(
                    autofocus: true,
                    valueBelow: true,
                    title: l.settingsMenuPosition,
                    value: settings.settingsMenuOnRight,
                    options: const [false, true],
                    label: (right) =>
                        right ? l.settingsMenuRight : l.settingsMenuLeft,
                    onChanged: settings.setSettingsMenuOnRight,
                  ),
              ],
            ),
          if (notifications)
            SettingsSection(
              key: const ValueKey('settingsGroupPositionSize'),
              title: l.settingsGroupPositionSize,
              children: [
                if (notifications)
                  SettingsChoiceTile<NoticeCorner>(
                    autofocus: true,
                    valueBelow: true,
                    title: l.noticePosition,
                    value: NoticeCorner.parse(
                      appearance.values['noticeCorner'],
                    ),
                    options: NoticeCorner.values,
                    label: (corner) => switch (corner) {
                      NoticeCorner.bottomRight => l.noticeBottomRight,
                      NoticeCorner.bottomLeft => l.noticeBottomLeft,
                      NoticeCorner.topRight => l.noticeTopRight,
                      NoticeCorner.topLeft => l.noticeTopLeft,
                    },
                    onChanged: (corner) =>
                        service.set('noticeCorner', corner.name),
                  ),
                if (notifications)
                  SettingsValueStepper(
                    title: l.noticeSize,
                    options: [for (var n = 240; n <= 600; n += 20) n],
                    value: appearance.number('noticeWidth') ?? 360,
                    label: (v) => '${(v as num).round()}',
                    onChanged: (v) => service.set('noticeWidth', v),
                  ),
              ],
            ),
          if (!notifications)
            SettingsSection(
              key: const ValueKey('settingsGroupGroupsBackground'),
              title: l.settingsGroupGroupsBackground,
              children: [
                if (!notifications)
                  SettingsChoiceTile<SettingsSectionStyle>(
                    title: l.settingsSectionStyle,
                    value: appearance.settingsSectionStyle,
                    options: SettingsSectionStyle.values,
                    valueBelow: true,
                    label: (style) => switch (style) {
                      SettingsSectionStyle.accentBand =>
                        l.settingsSectionAccentBand,
                      SettingsSectionStyle.surface => l.settingsSectionSurface,
                    },
                    onChanged: (style) =>
                        service.set('settingsSectionStyle', style.name),
                  ),
                color(
                  l.styleBackgroundColor,
                  '${prefix}Color',
                  Theme.of(context).colorScheme.surface.withAlpha(255),
                ),
                SettingsPercentageSlider(
                  title: l.styleTransparency,
                  value: 1 - (appearance.number('${prefix}Opacity') ?? 1),
                  onChanged: (v) => service.set('${prefix}Opacity', 1 - v),
                ),
              ],
            ),
          if (notifications)
            SettingsSection(
              key: const ValueKey('background'),
              title: l.background,
              children: [
                color(
                  l.styleBackgroundColor,
                  '${prefix}Color',
                  Theme.of(context).colorScheme.surface.withAlpha(255),
                ),
                SettingsPercentageSlider(
                  title: l.styleTransparency,
                  value: 1 - (appearance.number('${prefix}Opacity') ?? 1),
                  onChanged: (v) => service.set('${prefix}Opacity', 1 - v),
                ),
              ],
            ),
          SettingsSection(
            key: const ValueKey('settingsGroupText'),
            title: l.settingsGroupText,
            children: [
              if (!notifications)
                LanguageFontChoice(
                  title: l.interfaceFont,
                  value: appearance.interfaceFont,
                  onChanged: (value) => service.set('settingsInterfaceFont', value),
                ),
              SettingsValueStepper(
                title: l.styleTextSize,
                options: [for (var n = 12; n <= 24; n++) n],
                value: appearance.number('${prefix}TextSize') ?? 16,
                label: (v) => '${(v as num).round()}',
                onChanged: (v) => service.set('${prefix}TextSize', v),
              ),
              color(
                l.styleTextColor,
                '${prefix}TextColor',
                Theme.of(context).colorScheme.onSurface,
              ),
            ],
          ),
          ResetStyleTile(
            onReset: () async {
              await service.resetFields(
                {...appearance.values.keys, ...LauncherDefaults.appearance.keys}
                    .where(
                      (key) =>
                          key.startsWith(prefix) &&
                          !key.startsWith('settingsInterface'),
                    )
                    .toList(),
              );
              if (prefix == 'settings') {
                await settings.resetAppearanceSection('settings');
              }
            },
          ),
        ],
      ),
    );
  }
}
