import 'settings_information.dart';
import 'settings_read_only_value.dart';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/appearance_service.dart';
import '../../providers/apps_service.dart';
import '../../models/category.dart';
import '../../section_names.dart';
import '../../home_layout.dart';
import '../../l10n/app_localizations.dart';
import 'settings_page_layout.dart';
import 'settings_choice_tile.dart';
import 'settings_value_stepper.dart';
import 'focusable_settings_tile.dart';
import 'settings_route.dart';
import 'appearance_page.dart';
import 'section_style_page.dart';
import 'reset_style_tile.dart';
import 'app_channels_appearance_page.dart';

class CategoryAppearancePage extends StatelessWidget {
  final int categoryId;
  const CategoryAppearancePage({super.key, required this.categoryId});
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final service = context.watch<AppearanceService>();
    final style = service.category(categoryId);
    final category = context
        .watch<AppsService?>()
        ?.categories
        .where((c) => c.id == categoryId)
        .firstOrNull;
    if (category?.isAppChannels == true) {
      return AppChannelsAppearancePage(categoryId: categoryId);
    }
    final mode = style.resolvedLayout(
      category == null || category.type == CategoryType.row,
    );
    final columns = style.resolvedColumns(
      legacyRow: category == null || category.type == CategoryType.row,
      legacyColumns: category?.columnsCount ?? 6,
    );
    final tiles = service.tilesFor(categoryId);
    final geometry = HomeLayout(
      mode: mode,
      count: category?.applications.length ?? 1,
      availableWidth:
          MediaQuery.sizeOf(context).width -
          48 -
          2 * (tiles.number('sectionPadding') ?? style.padding),
      style: tiles,
      requestedRows: style.rows,
      requestedColumns: columns,
      labelHeight: tiles.labels == 'all' && tiles.labelPosition == 'below'
          ? MediaQuery.textScalerOf(context).scale(tiles.labelSize) * 1.4 + 8
          : 0,
    );
    final autoCount = HomeLayout(
      mode: mode,
      count: geometry.count,
      availableWidth:
          MediaQuery.sizeOf(context).width -
          48 -
          2 * (tiles.number('sectionPadding') ?? style.padding),
      style: tiles,
    ).columns;
    Widget page(String title, Widget child) => FocusableSettingsTile(
      leading: const Icon(Icons.grid_view),
      title: Text(title),
      onPressed: () =>
          Navigator.of(context)
              .push(SettingsRoute<void>(builder: (_) => child)),
    );
    return SettingsPageLayout(
      title: Text(category == null
          ? l.categoryAppearance
          : '${l.categoryAppearance} · ${localizedSectionName(category.name, l)}'),
      child: ListView(
        children: [
          ...SectionStylePage.controls(
            context,
            categoryId: categoryId,
            includeReset: false,
            layoutControls: [
              SectionLayoutTile(
                autofocus: true,
                mode: mode,
                onChanged: (v) => service.setCategory(categoryId, 'layout', v),
              ),
              SettingsValueStepper(
                applyOnKeyUp: true,
                useSlider: false,
                title: l.homeCardCount,
                value: columns,
                options: [for (var n = 0; n <= 12; n++) n],
                label: (v) => v == 0 ? '${l.homeAuto} — $autoCount' : '$v',
                onChanged: (v) => service.setCategory(
                  categoryId,
                  'columns',
                  (v as num).toInt(),
                ),
              ),
              SettingsReadOnlyValue(
                label: columns > 0 ? l.homeCalculatedSize : l.tileSize,
                value: '${geometry.width.round()} × ${geometry.height.round()}',
                wrapLines: true,
              ),
              if (geometry.gapX < tiles.horizontalGap)
                SettingsMessage(text: l.homeGapLimited(geometry.gapX.round())),
              if (mode != 'grid')
                SettingsValueStepper(
                  applyOnKeyUp: true,
                  title: l.tileRowCount,
                  value: mode == 'row' ? 1 : style.rows.clamp(1, 6),
                  options: const [1, 2, 3, 4, 5, 6],
                  label: (v) => '$v',
                  onChanged: (v) =>
                      service.setTapeRows(categoryId, (v as num).toInt()),
                ),
              if (mode == 'grid')
                SettingsValueStepper(
                  applyOnKeyUp: true,
                  title: l.categoryMaxRows,
                  value: style.maxRows.clamp(0, 6),
                  options: const [0, 1, 2, 3, 4, 5, 6],
                  label: (v) => v == 0 ? l.categoryAllRows : '$v',
                  onChanged: (v) =>
                      service.setCategory(categoryId, 'maxRows', v),
                ),
              if (mode == 'grid' && style.maxRows > 0)
                SettingsReadOnlyValue(
                  label: l.homeVisibleRowsLabel,
                  value: '${geometry.visibleRows(style.maxRows)}',
                  wrapLines: true,
                ),
              page(l.tilesAndLabels, AppearancePage(categoryId: categoryId)),
            ],
          ),
          ResetStyleTile(
            title: l.homeResetLayout,
            hint: l.homeResetLayoutHint,
            onReset: () =>
                service.resetCategoryLayout(categoryId, grid: mode == 'grid'),
          ),
        ],
      ),
    );
  }
}

class SectionLayoutTile extends StatelessWidget {
  const SectionLayoutTile({
    super.key,
    required this.mode,
    required this.onChanged,
    this.autofocus = false,
  });

  final String mode;
  final ValueChanged<String> onChanged;
  final bool autofocus;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final layout = mode == 'grid' ? 'grid' : 'row';
    return SettingsChoiceTile<String>(
      autofocus: autofocus,
      title: l.layout,
      value: layout,
      options: const ['row', 'grid'],
      label: (value) => value == 'grid' ? l.homeLayoutGrid : l.homeLayoutRow,
      onChanged: (value) {
        // Keeping the current layout also keeps legacy grids and multi-row tapes.
        if (value != layout) onChanged(value);
      },
    );
  }
}
