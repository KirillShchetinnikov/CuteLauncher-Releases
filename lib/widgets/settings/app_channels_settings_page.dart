import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:intl/intl.dart' show NumberFormat;
import 'package:provider/provider.dart';

import '../../feed_format.dart';
import '../../l10n/app_localizations.dart';
import '../../providers/app_channels_service.dart';
import '../../providers/settings_service.dart';
import '../action_notice.dart';
import '../launcher_dialog.dart';
import '../menu_header_action.dart';
import '../rename_dialog.dart';
import '../rounded_switch_list_tile.dart';
import 'memory_settings_page.dart';
import 'settings_choice_tile.dart';
import 'settings_help.dart';
import 'settings_page_layout.dart';
import 'settings_section.dart';
import 'settings_slider_tile.dart';
import 'settings_value_stepper.dart';

class AppChannelsSectionSettingsPage extends StatelessWidget {
  const AppChannelsSectionSettingsPage({super.key});

  static final _cardLimits = List<int>.generate(
    SettingsService.maxAppChannelCardLimit -
        SettingsService.minAppChannelCardLimit +
        1,
    (index) => SettingsService.minAppChannelCardLimit + index,
  );

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final limit = context.select(
      (SettingsService settings) => settings.appChannelCardLimit,
    );
    final showAppName = context.select(
      (SettingsService settings) => settings.showAppNameInFeedTitles,
    );
    final (ratingFormat, showGenre) = context.select(
      (SettingsService settings) =>
          (settings.appFeedRatingFormat, settings.showGenreInAppFeeds),
    );
    final exampleScore = NumberFormat(
      '0.0',
      Localizations.localeOf(context).toLanguageTag(),
    ).format(7.4);
    return SettingsPageLayout(
      title: Text(l.appChannelsSectionSettings),
      child: ListView(
        children: [
          SettingsSection(
            children: [
              SettingsSliderTile(
                autofocus: true,
                title: l.maximumItems,
                options: _cardLimits,
                value: limit,
                label: (value) =>
                    MaterialLocalizations.of(context)
                        .formatDecimal(value.toInt()),
                onChanged: (value) => _saveSetting(
                  context,
                  (settings) => settings.setAppChannelCardLimit(value.toInt()),
                ),
              ),
              RoundedSwitchListTile(
                title: Text(l.feedAppNameInTitle),
                value: showAppName,
                onChanged: (value) => _saveSetting(
                  context,
                  (settings) => settings.setShowAppNameInFeedTitles(value),
                ),
              ),
              RoundedSwitchListTile(
                title: Text(l.appFeedShowGenre),
                value: showGenre,
                onChanged: (value) => _saveSetting(
                  context,
                  (settings) => settings.setShowGenreInAppFeeds(value),
                ),
              ),
              SettingsChoiceTile<FeedRatingFormat>(
                title: l.appFeedRatingFormat,
                value: ratingFormat,
                options: FeedRatingFormat.values,
                label: (format) => format.label(exampleScore),
                onChanged: (value) => _saveSetting(
                  context,
                  (settings) => settings.setAppFeedRatingFormat(value),
                ),
              ),
              const PosterMemoryLink(PosterCacheSection.appChannels, fromSection: true),
            ],
          ),
        ],
      ),
    );
  }
}

class AppChannelEditorPage extends StatefulWidget {
  static const routeName = 'app_channel_editor';
  const AppChannelEditorPage({super.key, required this.channelKey});

  final String channelKey;

  @override
  State<AppChannelEditorPage> createState() => _AppChannelEditorPageState();
}

class _AppChannelEditorPageState extends State<AppChannelEditorPage> {
  final _visibilityFocus = FocusNode();
  bool _busy = false;

  @override
  void dispose() {
    _visibilityFocus.dispose();
    super.dispose();
  }

  Future<void> _rename(String currentName) async {
    final title = AppLocalizations.of(context)!.renameAppChannel;
    final name = await showLauncherDialog<String>(
      context: context,
      builder: (_) => RenameDialog(title: title, initialValue: currentName),
    );
    if (!mounted || name == null || name.trim() == currentName) return;
    await _saveSetting(
      context,
      (settings) => settings.setAppChannelName(widget.channelKey, name),
    );
  }

  Future<void> _select(bool enabled) async {
    if (_busy) return;
    setState(() => _busy = true);
    final key = widget.channelKey;
    try {
      await _saveSetting(context, (settings) async {
        final selected = settings.selectedAppChannels.toList()..remove(key);
        if (enabled) selected.add(key);
        await settings.setSelectedAppChannels(selected);
        if (!mounted) return;
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) _revealMovedSwitch(key);
        });
      });
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  void _revealMovedSwitch(String key) {
    final context = FocusManager.instance.primaryFocus?.context;
    if (context == null ||
        context.findAncestorWidgetOfExactType<RoundedSwitchListTile>()?.key !=
            ValueKey(key)) {
      return;
    }
    final scrollable = Scrollable.maybeOf(context);
    final target = context.findRenderObject();
    if (scrollable == null || target == null || !target.attached) return;
    final viewport = RenderAbstractViewport.maybeOf(target);
    if (viewport == null) return;
    final start = viewport.getOffsetToReveal(target, 0).offset;
    Scrollable.ensureVisible(
      context,
      alignmentPolicy: start < scrollable.position.pixels
          ? ScrollPositionAlignmentPolicy.keepVisibleAtStart
          : ScrollPositionAlignmentPolicy.keepVisibleAtEnd,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final settings = context.watch<SettingsService>();
    final key = widget.channelKey;
    final channel = context
        .watch<AppChannelsService>()
        .channels
        .where((channel) => channel.key == key)
        .firstOrNull;
    final name = settings.appChannelName(key) ?? channel?.name;
    final heading = Text(
      name ?? l.appChannelsMissing,
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
    );
    return SettingsPageLayout(
      title: name == null
          ? heading
          : Row(
              children: [
                Expanded(child: heading),
                MenuHeaderAction(
                  tooltip: l.renameAppChannel,
                  icon: const Icon(Icons.edit_outlined),
                  onPressed: () => _rename(name),
                ),
              ],
            ),
      subtitle: name != null && (channel == null || channel.hidden)
          ? Text(l.appChannelsMissing)
          : null,
      initialFocus: _visibilityFocus,
      child: ListView(
        children: [
          RoundedSwitchListTile(
            key: ValueKey(key),
            focusNode: _visibilityFocus,
            title: Text(l.appChannelVisible),
            value: settings.selectedAppChannels.contains(key),
            busy: _busy,
            onChanged: _select,
          ),
          SettingsChoiceTile<bool?>(
            title: l.feedAppNameInTitle,
            value: settings.appNameInFeedTitleOverride(key),
            options: const [null, true, false],
            label: (value) => switch (value) {
              null => l.useGlobalTileSettings,
              true => l.show,
              false => l.hide,
            },
            valueBelow: true,
            onChanged: (value) => _saveSetting(
              context,
              (settings) => settings.setAppNameInFeedTitleOverride(key, value),
            ),
          ),
          SettingsValueStepper(
            key: ValueKey('format:$key'),
            title: l.feedFormat,
            value: settings.appChannelFormat(key),
            options: FeedFormat.values,
            label: (value) => switch (value as FeedFormat) {
              FeedFormat.auto => l.feedFormatAuto,
              FeedFormat.landscape => l.feedFormatLandscape,
              FeedFormat.portrait => l.feedFormatPortrait,
            },
            onChanged: (value) => _saveSetting(
              context,
              (settings) =>
                  settings.setAppChannelFormat(key, value as FeedFormat),
            ),
          ),
          SettingsHelp(title: l.feedFormat, text: l.feedFormatHelp),
        ],
      ),
    );
  }
}

Future<void> _saveSetting(
  BuildContext context,
  Future<void> Function(SettingsService) save,
) async {
  try {
    await save(context.read<SettingsService>());
  } catch (_) {
    if (context.mounted) {
      showActionNotice(
        context,
        AppLocalizations.of(context)!.appChannelsSaveFailed,
        error: true,
      );
    }
  }
}
