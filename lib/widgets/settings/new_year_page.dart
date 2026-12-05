import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../l10n/app_localizations.dart';
import '../../providers/new_year_service.dart';
import '../../providers/online_wallpaper_service.dart';
import '../../providers/settings_service.dart';
import 'focusable_settings_tile.dart';
import 'online_wallpaper_page.dart';
import 'reset_style_tile.dart';
import 'settings_route.dart';
import '../rounded_switch_list_tile.dart';
import '../new_year_decorations.dart';
import 'settings_choice_tile.dart';
import 'settings_page_layout.dart';
import 'settings_section.dart';
import 'support_developer_tile.dart';

class NewYearPage extends StatelessWidget {
  static const routeName = 'new_year_settings';
  const NewYearPage({super.key});

  @override
  Widget build(BuildContext context) {
    final s = context.watch<NewYearService>();
    final l = AppLocalizations.of(context)!;
    final wallpaperActive = context.select<SettingsService, bool>(
      (s) => s.backgroundSource == newYearWallpaperSource,
    );
    final labels = {
      HolidayPart.animation: l.newYearMotion,
      HolidayPart.widgets: l.newYearWidgets,
      HolidayPart.garland: l.newYearGarland,
      HolidayPart.toys: l.newYearToys,
      HolidayPart.spruce: l.newYearSpruce,
      HolidayPart.gifts: l.newYearGifts,
      HolidayPart.snow: l.newYearSnow,
      HolidayPart.tinsel: l.newYearTinsel,
      HolidayPart.ribbon: l.newYearRibbon,
      HolidayPart.beads: l.newYearBeads,
      HolidayPart.divider: l.newYearDivider,
      HolidayPart.corner: l.newYearCorner,
      HolidayPart.accents: l.newYearAccents,
    };
    String colorLabel(HolidayWidgetColor color) => switch (color) {
      HolidayWidgetColor.red => l.colorRed,
      HolidayWidgetColor.green => l.colorGreen,
      HolidayWidgetColor.blue => l.colorBlue,
    };
    Widget toggle(HolidayPart part) => RoundedSwitchListTile(
      value: s.enabled(part),
      title: Text(labels[part]!),
      onChanged: (v) => s.toggle(part, v),
    );
    Widget tileStyle(String title, HolidayTileStyle value,
        ValueChanged<HolidayTileStyle> onChanged) => SettingsChoiceTile<HolidayTileStyle>(
      title: title,
      value: value,
      options: HolidayTileStyle.values,
      label: (v) => switch (v) {
        HolidayTileStyle.tinsel => l.newYearTileTinsel,
        HolidayTileStyle.velvet => l.newYearVelvet,
        HolidayTileStyle.gift => l.newYearOpenedGift,
        HolidayTileStyle.frost => l.newYearFrostedGlass,
        HolidayTileStyle.pendant => l.newYearTreePendant,
      },
      onChanged: onChanged,
    );
    Widget toySet(bool right) => SettingsChoiceTile<OrnamentSet>(
      title: right ? l.newYearRight : l.newYearLeft,
      value: s.choice(right),
      options: OrnamentSet.values,
      label: (v) => switch (v) {
        OrnamentSet.glass => l.newYearGlass,
        OrnamentSet.crystal => l.newYearCrystal,
        OrnamentSet.forest => l.newYearForest,
        OrnamentSet.sweets => l.newYearSweets,
        OrnamentSet.wood => l.newYearWood,
        OrnamentSet.sky => l.newYearSky,
        OrnamentSet.cycle => l.newYearCycle,
      },
      decorateOption: (v, row) => Row(
        children: [
          if (v != OrnamentSet.cycle)
            ExcludeSemantics(
              child: Row(
                children: [
                  for (var i = 0; i < 4; i++)
                    HolidayToy(set: v, slot: i, size: 19),
                ],
              ),
            ),
          Expanded(child: row),
        ],
      ),
      onChanged: (v) => s.setChoice(right, v),
    );
    return SettingsPageLayout(
      title: Text(l.newYearTitle),
      child: ListView(
        children: [
          SettingsSection(
            title: l.newYearYear,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 8,
                ),
                child: Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: s.awaitingNewYear
                            ? l.newYearUpcomingWish
                            : l.newYearWish,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      TextSpan(text: ' ${l.newYearIntro}'),
                    ],
                  ),
                ),
              ),
              const SupportDeveloperTile(),
              SettingsChoiceTile<HolidayMode>(
                title: l.newYearWhen,
                value: s.mode,
                enabled: !s.forceAlwaysOn,
                options: HolidayMode.values,
                label: (v) =>
                    [l.newYearDates, l.newYearAlways, l.newYearOff][v.index],
                valueBelow: true,
                onChanged: s.setMode,
              ),
            ],
          ),
          SettingsSection(
            title: l.newYearDesktop,
            children: [
              toggle(HolidayPart.animation),
              FocusableSettingsTile(
                title: Text(wallpaperActive ? l.disableNewYearWallpaper : l.enableNewYearWallpaper),
                leading: const Icon(Icons.wallpaper),
                onPressed: () async {
                  final settings = context.read<SettingsService>();
                  await settings.selectWallpaperSource(
                    wallpaperActive ? settings.wallpaperSourceBeforeNewYear : newYearWallpaperSource,
                    context.read<OnlineWallpaperService>(),
                  );
                },
              ),
              FocusableSettingsTile(
                title: Text(l.newYearWallpaperSettings),
                leading: const Icon(Icons.tune),
                enabled: wallpaperActive,
                onPressed: () => Navigator.of(context).push(
                  SettingsRoute<void>(builder: (_) => const OnlineWallpaperPage(newYear: true)),
                ),
              ),
              toggle(HolidayPart.spruce),
              toggle(HolidayPart.toys),
              if (s.enabled(HolidayPart.toys)) ...[toySet(false), toySet(true)],
              toggle(HolidayPart.gifts),
              toggle(HolidayPart.snow),
            ],
          ),
          SettingsSection(
            title: l.newYearWidgetsAndGarland,
            children: [
              toggle(HolidayPart.widgets),
              if (s.enabled(HolidayPart.widgets))
                SettingsChoiceTile<HolidayWidgetColor>(
                  title: l.newYearWidgetColor,
                  value: s.widgetColor,
                  options: HolidayWidgetColor.values,
                  label: colorLabel,
                  onChanged: s.setWidgetColor,
                ),
              toggle(HolidayPart.garland),
              if (s.enabled(HolidayPart.garland))
                SettingsChoiceTile<GarlandPath>(
                  title: l.newYearPath,
                  value: s.path,
                  options: GarlandPath.values,
                  label: (v) => switch (v) {
                    GarlandPath.top => l.newYearTop,
                    GarlandPath.frames => l.newYearFrames,
                  },
                  onChanged: s.setPath,
                ),
            ],
          ),
          SettingsSection(
            title: l.newYearTilesAndSections,
            children: [
              toggle(HolidayPart.tinsel),
              if (s.enabled(HolidayPart.tinsel)) ...[
                tileStyle(l.newYearAppTiles, s.tileStyle, s.setTileStyle),
                tileStyle(l.appChannelsTitle, s.feedTileStyle, s.setFeedTileStyle),
              ],
              toggle(HolidayPart.ribbon),
              if (s.enabled(HolidayPart.ribbon))
                SettingsChoiceTile<HolidayWidgetColor>(
                  title: l.newYearRibbonColor,
                  value: s.ribbonColor,
                  options: const [HolidayWidgetColor.red, HolidayWidgetColor.green, HolidayWidgetColor.blue],
                  label: colorLabel,
                  onChanged: s.setRibbonColor,
                ),
            ],
          ),
          SettingsSection(
            title: l.newYearPanels,
            children: [
              for (final part in [
                HolidayPart.beads,
                HolidayPart.divider,
                HolidayPart.corner,
                HolidayPart.accents,
              ])
                toggle(part),
            ],
          ),
          if (s.forceAlwaysOn)
            FocusableSettingsTile(
              leading: const Icon(Icons.play_arrow),
              title: Text(l.newYearMidnightPreview),
              onPressed: () {
                s.previewMidnight();
                Navigator.of(context, rootNavigator: true).popUntil((route) => route.isFirst);
              },
            ),
          ResetStyleTile(onReset: s.reset),
        ],
      ),
    );
  }
}
