import 'package:flauncher/panel_layout.dart';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flauncher/providers/appearance_service.dart';
import 'package:flauncher/tile_appearance.dart';
import 'package:flauncher/settings_import.dart';
import 'package:flauncher/category_appearance.dart';
import 'package:flauncher/models/category.dart';

void main() {
  test('home widgets share the decoded appearance until a source setting changes', () async {
    SharedPreferences.setMockInitialValues({
      tileAppearanceKey: '{"size":144,"panelButtonsOrder":["settings"]}',
    });
    final prefs = await SharedPreferences.getInstance();
    final service = AppearanceService(prefs);
    addTearDown(service.dispose);
    final first = service.appearance;
    expect(service.appearance, same(first));
    expect(first.tileSize, 144);
    expect(() => (first.values['panelButtonsOrder'] as List).clear(), throwsUnsupportedError);
    await prefs.setBool('show_category_titles', false);
    expect(service.appearance.sectionTitles, isFalse);
    await prefs.setString(tileAppearanceKey, '{"size":96}');
    expect(service.appearance.tileSize, 96);
    expect(first.tileSize, 144);
  });

  test('content sections opt into app tiles independently and keep local previews', () async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final service = AppearanceService(prefs);
    addTearDown(service.dispose);
    const watch = ContinueWatchingSection.sectionId;
    const feeds = 11;
    const mode = 'contentAppTileStyle';
    expect(service.tilesFor(watch).contentAppTileStyle, isFalse);
    expect(service.tilesFor(feeds).contentAppTileStyle, isFalse);
    await service.set('size', 96);
    await service.set('aspectRatio', 1);
    await service.setCategoryTile(feeds, 'size', 144);
    await service.setCategoryTile(feeds, 'sectionTitleSize', 30);
    await service.setCategoryTile(feeds, mode, true);
    expect(service.tilesFor(feeds).contentAppTileStyle, isTrue);
    expect(service.tilesFor(feeds).tileSize, 96);
    expect(service.tilesFor(feeds).aspectRatio, 1);
    expect(service.tilesFor(feeds).sectionTitleSize, 30);
    expect(service.tilesFor(watch).contentAppTileStyle, isFalse);

    final imported = compatibleSettings({
      categoryAppearanceKey: prefs.getString(categoryAppearanceKey),
    }, {});
    expect(CategoryAppearance.decode(imported[categoryAppearanceKey])['$feeds']['tiles'][mode], isTrue);
    final source = Category(id: 12, name: 'Apps');
    await service.setCategoryTile(source.id, 'size', 176);
    await service.setCategoryTile(source.id, 'sectionTitleSize', 32);
    await service.setCategoryTile(feeds, mode, source.id);
    expect(service.tilesFor(feeds, contentSource: source).tileSize, 176);
    expect(service.tilesFor(feeds, contentSource: source).sectionTitleSize, 30);
    expect(service.tilesFor(feeds).tileSize, 96);
    final linkedImport = compatibleSettings({
      categoryAppearanceKey: prefs.getString(categoryAppearanceKey),
    }, {});
    expect(
      CategoryAppearance.decode(linkedImport[categoryAppearanceKey])['$feeds']['tiles'][mode],
      source.id,
    );
    await service.setCategoryTile(feeds, mode, false);
    expect(service.tilesFor(feeds).tileSize, 144);
    expect(service.tilesFor(feeds).contentAppTileStyle, isFalse);

    await service.setCategoryTile(watch, mode, true);
    await service.resetFields([mode], categoryId: watch);
    expect(service.tilesFor(watch).contentAppTileStyle, isFalse);
  });

  test('linked content can keep its own label settings across source changes and import', () async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final service = AppearanceService(prefs);
    addTearDown(service.dispose);
    const feeds = 11;
    const watch = ContinueWatchingSection.sectionId;
    final source = Category(id: 12, name: 'Apps');
    const inheritance = 'contentUseSourceLabels';
    const mode = 'contentAppTileStyle';
    await service.setCategoryTile(source.id, 'size', 176);
    await service.setCategoryTile(source.id, 'labels', 'selected');
    await service.setCategoryTile(source.id, 'labelSize', 20);
    await service.setCategoryTile(feeds, 'labelSize', 16);
    await service.setCategoryTile(feeds, mode, source.id);
    TileAppearance resolved() => service.tilesFor(feeds, contentSource: source);
    expect(resolved().contentUseSourceLabels, isTrue);
    expect(resolved().labels, 'selected');
    expect(resolved().labelSize, 20);

    await service.setCategoryTile(feeds, inheritance, false);
    expect(resolved().tileSize, 176);
    expect(resolved().labels, 'all');
    expect(resolved().labelPosition, 'below');
    expect(resolved().labelSize, 16);
    await service.setCategoryTile(feeds, 'labels', 'none');
    expect(resolved().labels, 'none');
    await service.setCategoryTile(feeds, 'labels', 'all');
    await service.setCategoryTile(feeds, 'labelPosition', 'inside');
    await service.setCategoryTile(feeds, 'labelSize', 12);
    await service.setCategoryTile(feeds, 'labelColor', 0xff000000);
    await service.set('labelSize', 14);
    expect(resolved().labelSize, 12);
    expect(resolved().labelPosition, 'inside');
    expect(resolved().color('labelColor'), Colors.black);
    expect(service.tilesFor(watch).contentUseSourceLabels, isTrue);

    final imported = compatibleSettings({
      categoryAppearanceKey: prefs.getString(categoryAppearanceKey),
    }, {});
    final importedTiles = CategoryAppearance.decode(imported[categoryAppearanceKey])['$feeds']['tiles'];
    expect(importedTiles[inheritance], isFalse);
    expect(importedTiles['labelPosition'], 'inside');
    await service.setCategoryTile(feeds, inheritance, true);
    expect(resolved().labels, 'selected');
    expect(resolved().labelSize, 20);
    await service.setCategoryTile(feeds, inheritance, false);
    await service.setCategoryTile(feeds, mode, true);
    expect(service.tilesFor(feeds).labelPosition, 'inside');
    expect(service.tilesFor(feeds).labelSize, 12);
  });

  test('Watch Next inherits feed styling, saves its own overrides and resets legacy size', () async {
    SharedPreferences.setMockInitialValues({
      legacyWatchNextCardSizeKey: 'compact',
    });
    final prefs = await SharedPreferences.getInstance();
    final service = AppearanceService(prefs);
    addTearDown(service.dispose);
    const watchNext = ContinueWatchingSection.sectionId;
    const feeds = 11;
    await service.set('size', 144);
    expect(service.tilesFor(watchNext).tileSize, 112);
    expect(service.tilesFor(feeds).tileSize, 144);

    await service.setCategoryTile(watchNext, 'horizontalGap', 24);
    await service.setCategoryTile(feeds, 'horizontalGap', 32);
    await service.set('sectionTitleSize', 31);
    expect(service.tilesFor(watchNext).sectionTitleSize, 31);
    expect(service.tilesFor(watchNext).horizontalGap, 24);
    expect(service.tilesFor(feeds).horizontalGap, 32);
    final serialized = prefs.getString(categoryAppearanceKey)!;
    final imported = compatibleSettings({categoryAppearanceKey: serialized}, {});
    expect(CategoryAppearance.decode(imported[categoryAppearanceKey])['$watchNext']['tiles'],
        {'size': 112, 'horizontalGap': 24});

    await service.resetFields(['size', 'horizontalGap'], categoryId: watchNext);
    await service.set('size', 160);
    expect(service.tilesFor(watchNext).tileSize, 160);
    expect(service.tilesFor(watchNext).horizontalGap, service.appearance.horizontalGap);
    expect(service.tilesFor(feeds).horizontalGap, 32);
  });

  test('group styles validate, survive import and reset to surface', () async {
    expect(
      const TileAppearance().settingsSectionStyle,
      SettingsSectionStyle.surface,
    );
    expect(
      TileAppearance.validValues({'settingsSectionStyle': 'line'}),
      isEmpty,
    );
    expect(TileAppearance.validValues({'settingsSectionStyle': 3}), isEmpty);
    for (final style in SettingsSectionStyle.values) {
      final data = jsonEncode({
        'settingsSectionStyle': style.name,
        'settingsOpacity': .6,
      });
      final restored = TileAppearance.merge('{}', data);
      expect(TileAppearance.decode(restored).settingsSectionStyle, style);
      SharedPreferences.setMockInitialValues({tileAppearanceKey: restored});
      final service = AppearanceService(await SharedPreferences.getInstance());
      await service.resetFields(['settingsSectionStyle']);
      expect(
        service.appearance.settingsSectionStyle,
        SettingsSectionStyle.surface,
      );
      expect(service.appearance.number('settingsOpacity'), .6);
      service.dispose();
    }
  });

  test('legacy scrollbar choices restore and reset with the settings style', () async {
    const legacy = '{"settingsScrollbarAlwaysVisible":false}';
    expect(TileAppearance.decode(legacy).settingsScrollbarMode, SettingsScrollbarMode.onScroll);
    expect(
      TileAppearance.decode('{"settingsScrollbarAlwaysVisible":true}').settingsScrollbarMode,
      SettingsScrollbarMode.always,
    );
    expect(
      TileAppearance.decode('{"settingsScrollbarAlwaysVisible":true,"settingsScrollbarMode":"hidden"}').settingsScrollbarMode,
      SettingsScrollbarMode.hidden,
    );
    final restored = TileAppearance.merge('{"settingsScrollbarMode":"always"}', legacy);
    expect(TileAppearance.decode(restored).settingsScrollbarMode, SettingsScrollbarMode.onScroll);
    SharedPreferences.setMockInitialValues({tileAppearanceKey: restored});
    final service = AppearanceService(await SharedPreferences.getInstance());
    addTearDown(service.dispose);
    await service.resetFields(['settingsScrollbarMode']);
    expect(service.appearance.settingsScrollbarMode, SettingsScrollbarMode.onScroll);
  });

  test('fresh and reset appearance fills banners and fits icons', () async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final service = AppearanceService(prefs);
    addTearDown(service.dispose);
    expect(service.appearance.bannerImageMode.name, 'cover');
    expect(service.appearance.iconImageMode.name, 'contain');
    await service.setCategory(1, 'layout', 'rows');
    expect(service.tilesFor(1).bannerImageMode.name, 'cover');
    await service.set('bannerImageMode', 'contain');
    final restored = AppearanceService(prefs);
    expect(restored.appearance.bannerImageMode.name, 'contain');
    expect(restored.tilesFor(1).bannerImageMode.name, 'contain');
    restored.dispose();
    await service.reset();
    expect(service.appearance.bannerImageMode.name, 'cover');
    expect(service.appearance.iconImageMode.name, 'contain');
  });

  test('old appearance without image modes fits icons and preserves local choices', () async {
    final oldCommon = jsonEncode({'radius': 100, 'size': 160});
    final oldCategories = jsonEncode({
      '1': {'useGlobalTiles': false, 'tiles': {'radius': 32}},
      '2': {'useGlobalTiles': false, 'tiles': {'iconImageMode': 'cover', 'bannerImageMode': 'edgeColor'}},
    });
    SharedPreferences.setMockInitialValues({
      tileAppearanceKey: oldCommon,
      categoryAppearanceKey: oldCategories,
    });
    final prefs = await SharedPreferences.getInstance();
    final service = AppearanceService(prefs);
    addTearDown(service.dispose);
    expect(service.appearance.bannerImageMode.name, 'cover');
    expect(service.appearance.iconImageMode.name, 'contain');
    expect(service.tilesFor(1).bannerImageMode.name, 'cover');
    expect(service.tilesFor(1).iconImageMode.name, 'contain');
    expect(service.tilesFor(1).number('radius'), 32);
    expect(service.tilesFor(2).iconImageMode.name, 'cover');
    expect(service.tilesFor(2).bannerImageMode.name, 'edgeColor');
    expect(prefs.getString(tileAppearanceKey), oldCommon);
    expect(prefs.getString(categoryAppearanceKey), oldCategories);
    // A new manual choice survives the next launch too.
    await service.set('iconImageMode', 'cover');
    final restored = AppearanceService(prefs);
    addTearDown(restored.dispose);
    expect(restored.appearance.iconImageMode.name, 'cover');
    expect(restored.tilesFor(1).iconImageMode.name, 'cover');
    expect(restored.appearance.bannerImageMode.name, 'cover');
  });

  test('legacy banner choice remains explicit while unspecified icons fit', () {
    final old = TileAppearance.decode('{"fillBanner":false}');
    expect(old.bannerImageMode.name, 'contain');
    expect(old.iconImageMode.name, 'contain');
    final explicit = TileAppearance.decode('{"bannerImageMode":"contain","iconImageMode":"contain"}');
    expect(explicit.bannerImageMode.name, 'contain');
    expect(explicit.iconImageMode.name, 'contain');
    final imported = compatibleSettings({tileAppearanceKey: '{"radius":100}'}, {});
    expect(TileAppearance.decode(imported[tileAppearanceKey]).iconImageMode.name, 'contain');
  });

  test('shared image settings migrate into independent global and local fields', () async {
    for (final mode in ['contain', 'cover', 'edgeColor', 'icon']) {
      SharedPreferences.setMockInitialValues({
        tileAppearanceKey: jsonEncode({'imageMode': mode}),
        categoryAppearanceKey: jsonEncode({'1': {'useGlobalTiles': false, 'tiles': {'imageMode': mode}}}),
      });
      final prefs = await SharedPreferences.getInstance();
      final service = AppearanceService(prefs);
      final expectedIcon = mode == 'icon' ? 'edgeColor' : mode;
      expect(service.appearance.bannerImageMode.name, mode);
      expect(service.appearance.iconImageMode.name, expectedIcon);
      expect(service.tilesFor(1).bannerImageMode.name, mode);
      expect(service.tilesFor(1).iconImageMode.name, expectedIcon);
      expect(service.category(1).tiles.containsKey('imageMode'), false);
      expect(service.appearance.active, false);
      final imported = compatibleSettings({
        tileAppearanceKey: prefs.getString(tileAppearanceKey),
        categoryAppearanceKey: prefs.getString(categoryAppearanceKey),
      }, {});
      expect(TileAppearance.decode(imported[tileAppearanceKey]).iconImageMode.name, expectedIcon);
      expect(CategoryAppearance.decode(imported[categoryAppearanceKey])['1']['tiles']['bannerImageMode'], mode);
      service.dispose();
    }
    final legacy = TileAppearance.decode('{"fillBanner":true}');
    expect(legacy.bannerImageMode.name, 'cover');
    expect(legacy.iconImageMode.name, 'contain');
    final explicit = TileAppearance.validValues({'imageMode': 'icon', 'bannerImageMode': 'cover', 'iconImageMode': 'contain'});
    expect(explicit, {'bannerImageMode': 'cover', 'iconImageMode': 'contain'});
    expect(TileAppearance.validValues({'imageMode': 'unknown', 'iconImageMode': 'icon'}), isEmpty);
    expect(CategoryAppearance.validValues({'tiles': {'iconImageMode': 'icon'}})['tiles'], isEmpty);
  });

  test('banner and icon modes save, inherit and reset independently after migration', () async {
    SharedPreferences.setMockInitialValues({tileAppearanceKey: '{"imageMode":"cover"}'});
    final prefs = await SharedPreferences.getInstance();
    final service = AppearanceService(prefs);
    addTearDown(service.dispose);
    await service.set('bannerImageMode', 'edgeColor');
    expect(service.appearance.iconImageMode.name, 'cover');
    await service.set('iconImageMode', 'contain');
    expect(service.appearance.bannerImageMode.name, 'edgeColor');
    await service.setCategory(1, 'layout', 'rows');
    await service.setCategoryTile(1, 'bannerImageMode', 'icon');
    expect(service.category(1).tiles.containsKey('iconImageMode'), false);
    await service.set('iconImageMode', 'cover');
    expect(service.tilesFor(1).bannerImageMode.name, 'icon');
    expect(service.tilesFor(1).iconImageMode.name, 'cover');
    await service.setCategoryTile(1, 'iconImageMode', 'edgeColor');
    await service.setCategoryTile(1, 'iconImageMode', 'icon');
    expect(service.tilesFor(1).iconImageMode.name, 'edgeColor');
    await service.resetFields(['bannerImageMode'], categoryId: 1);
    expect(service.tilesFor(1).bannerImageMode.name, 'edgeColor');
    expect(service.tilesFor(1).iconImageMode.name, 'edgeColor');
    await service.resetFields(['bannerImageMode']);
    expect(service.appearance.bannerImageMode.name, 'cover');
    expect(service.appearance.iconImageMode.name, 'cover');
    final restored = AppearanceService(prefs);
    expect(restored.tilesFor(1).iconImageMode.name, 'edgeColor');
    expect(restored.appearance.values.containsKey('imageMode'), false);
    restored.dispose();
    await service.inheritField(1, 'iconImageMode');
    expect(service.tilesFor(1).iconImageMode.name, 'cover');
    await service.reset();
    expect(service.appearance.bannerImageMode.name, 'cover');
    expect(service.appearance.iconImageMode.name, 'contain');
    expect(service.category(1).layout, 'rows');
  });

  test('returning each local field to the common value resumes live inheritance', () async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final service = AppearanceService(prefs);
    addTearDown(service.dispose);
    final fields = <String, (dynamic, dynamic)>{
      'size': (128, 160), 'aspectRatio': (16 / 9, 1),
      'bannerImageMode': ('cover', 'icon'),
      'iconImageMode': ('contain', 'edgeColor'),
      'radius': (null, 32), 'horizontalGap': (16, 20), 'verticalGap': (16, 20),
      'iconScale': (1, .5), 'labels': ('none', 'all'),
      'labelPosition': ('below', 'inside'), 'labelSize': (12, 16),
      'labelColor': (null, 0xff000000), 'backgroundColor': (null, 0xff000000),
      'opacity': (1, .5), 'shadow': (0, 8), 'blurTiles': (false, true),
      'sectionTitles': (true, false), 'sectionIcons': (false, true),
      'sectionBackground': (0, 0xff123456),
      'sectionOpacity': (1, .35), 'sectionRadius': (0, 32),
    };
    var id = 1;
    for (final entry in fields.entries) {
      final key = entry.key;
      final (common, custom) = entry.value;
      await service.setCategory(id, 'layout', 'row');
      await service.setCategoryTile(id, key, custom);
      expect(service.category(id).tiles.containsKey(key), isTrue, reason: key);
      await service.setCategoryTile(id, key, common);
      expect(service.category(id).tiles.containsKey(key), isFalse, reason: key);
      await service.set(key, custom);
      expect(service.tilesFor(id).homeFieldValue(key), service.appearance.homeFieldValue(key), reason: key);
      final restored = AppearanceService(prefs);
      expect(restored.tilesFor(id).homeFieldValue(key), service.appearance.homeFieldValue(key), reason: key);
      restored.dispose();
      await service.set(key, common);
      id++;
    }
    await service.setCategoryTile(1, 'labelColor', 0xffffffff);
    expect(service.category(1).tiles.containsKey('labelColor'), isFalse);
  });

  test('matching explicit common values clears legacy fields and preserves other overrides', () async {
    SharedPreferences.setMockInitialValues({categoryAppearanceKey: jsonEncode({
      '1': {'background': 0xff123456, 'padding': 16, 'layout': 'rows', 'rows': 3,
        'useGlobalTiles': false, 'tiles': {'size': 160, 'opacity': .5}},
    })});
    final service = AppearanceService(await SharedPreferences.getInstance());
    addTearDown(service.dispose);
    await service.set('size', 192);
    await service.set('sectionBackground', 0xffabcdef);
    await service.setCategoryTile(1, 'size', 192);
    await service.setCategoryTile(1, 'sectionBackground', 0xffabcdef);
    await service.setCategoryTile(1, 'sectionPadding', 0);
    expect(service.category(1).tiles, {'opacity': .5});
    expect(service.category(1).values.containsKey('background'), isFalse);
    expect(service.category(1).values.containsKey('padding'), isFalse);
    expect(service.category(1).rows, 3);
    await service.set('size', 208);
    await service.set('sectionBackground', 0xff112233);
    expect(service.tilesFor(1).tileSize, 208);
    expect(service.tilesFor(1).values['sectionBackground'], 0xff112233);
    expect(service.tilesFor(1).opacity, .5);
  });

  test('tape row count saves layout and rows together and survives reload', () async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final service = AppearanceService(prefs);
    addTearDown(service.dispose);
    await service.setCategoryTile(1, 'radius', 24);
    var notifications = 0;
    service.addListener(() {
      notifications++;
      expect(service.category(1).rows, 4);
      expect(service.category(1).layout, 'rows');
    });
    await service.setTapeRows(1, 4);
    expect(notifications, 1);
    final restored = AppearanceService(prefs);
    addTearDown(restored.dispose);
    expect(restored.category(1).rows, 4);
    expect(restored.tilesFor(1).number('radius'), 24);
    await restored.setTapeRows(1, 1);
    expect(restored.category(1).layout, 'row');
    expect(restored.category(1).rows, 1);
    expect(restored.category(2).values, isEmpty);
  });
  test('focus, animation and inactive opacity are global even with saved local overrides', () async {
    final saved = jsonEncode({'1': {'useGlobalTiles': false, 'tiles': {
      'focusEffect': 'scale', 'focusScale': 1.4, 'focusShadow': true,
      'focusLift': .2, 'focusBorderColor': 0xff112233,
      'focusBorderStyle': 'solid', 'focusPulse': true, 'focusTransition': true,
      'animateReordering': true, 'inactiveOpacity': .8, 'size': 144,
    }}});
    SharedPreferences.setMockInitialValues({categoryAppearanceKey: saved});
    final service = AppearanceService(await SharedPreferences.getInstance());
    addTearDown(service.dispose);
    await service.set('focusEffect', 'border');
    await service.set('animateReordering', false);
    await service.set('inactiveOpacity', .3);
    for (final id in [1, 2]) {
      expect(service.tilesFor(id).values['focusEffect'], 'border');
      expect(service.tilesFor(id).animateReordering, isFalse);
      expect(service.tilesFor(id).number('inactiveOpacity'), .3);
    }
    expect(service.tilesFor(1).tileSize, 144);
    final imported = compatibleSettings({categoryAppearanceKey: saved}, {});
    final local = CategoryAppearance.decode(imported[categoryAppearanceKey])['1']['tiles'] as Map;
    expect(local.keys, ['size']);
    await service.setCategoryTile(1, 'focusEffect', 'scale');
    expect(service.tilesFor(1).values['focusEffect'], 'border');
  });
  test('category padding ignores former global value and keeps local values', () async {
    SharedPreferences.setMockInitialValues({tileAppearanceKey: '{"sectionPadding":32}'});
    final service = AppearanceService(await SharedPreferences.getInstance());
    addTearDown(service.dispose);
    expect(service.tilesFor(1).number('sectionPadding'), isNull);
    await service.setCategoryTile(1, 'sectionPadding', 12);
    expect(service.tilesFor(1).number('sectionPadding'), 12);
    expect(service.tilesFor(2).number('sectionPadding'), isNull);
    await service.resetFields(['sectionPadding'], categoryId: 1);
    expect(service.tilesFor(1).number('sectionPadding'), isNull);
    await service.setCategory(1, 'padding', 8);
    expect(service.tilesFor(1).number('sectionPadding'), 8);
  });
  test('removed section memory is ignored when loading and importing settings', () {
    expect(TileAppearance.decode('{"rememberSection":true}').values, isEmpty);
    final imported = compatibleSettings(
      {tileAppearanceKey: '{"rememberSection":true}'}, {},
    );
    expect(TileAppearance.decode(imported[tileAppearanceKey]).values, isEmpty);
  });

  test('section position caps saved and imported values at 70 percent', () {
    expect(const TileAppearance().sectionPosition, 0.5);
    for (final value in [0, 0.5, 0.70, 0.8, 1]) {
      final expected = value.clamp(0, 0.70);
      expect(TileAppearance({'sectionPosition': value}).sectionPosition, expected);
      expect(TileAppearance.decode(jsonEncode({'sectionPosition': value})).sectionPosition, expected);
      final imported = compatibleSettings(
        {tileAppearanceKey: jsonEncode({'sectionPosition': value})}, {},
      );
      expect(TileAppearance.decode(imported[tileAppearanceKey]).sectionPosition, expected);
    }
  });

  test('section spacing preserves legacy and default distances', () async {
    const legacy = '{"sectionGap":0}';
    SharedPreferences.setMockInitialValues({tileAppearanceKey: legacy});
    final prefs = await SharedPreferences.getInstance();
    final service = AppearanceService(prefs);
    addTearDown(service.dispose);

    expect(const TileAppearance().sectionGap, 24);
    expect(const TileAppearance().sectionSpacing, 56);
    for (final gap in [0, 14.5, 96]) {
      final appearance = TileAppearance.decode(jsonEncode({'sectionGap': gap}));
      expect(appearance.sectionSpacing, gap + 32);
      expect(appearance.sectionGap, gap);
      expect(appearance.compactSectionInset(32, focusReserve: 2), 32);
    }
    expect(service.appearance.sectionGap, 0);
    expect(service.appearance.sectionSpacing, 32);
    expect(prefs.getString(tileAppearanceKey), legacy);
    await service.set('sectionSpacing', 0);
    expect(service.appearance.sectionSpacing, 0);
    expect(service.appearance.active, isFalse);
    expect(service.appearance.compactSectionInset(32, focusReserve: 2), 16);
    expect(service.appearance.compactSectionInset(32, focusReserve: 24), 24);
    expect(service.appearance.compactSectionInset(32, focusReserve: 40), 32);
    final saved = prefs.getString(tileAppearanceKey)!;
    final imported = compatibleSettings({tileAppearanceKey: saved}, {});
    final restored = TileAppearance.decode(imported[tileAppearanceKey]);
    expect(restored.sectionGap, 0);
    expect(restored.sectionSpacing, 0);
    expect(TileAppearance.decode(TileAppearance.merge(saved, legacy)).sectionSpacing, 32);
    expect(TileAppearance.decode('{"sectionSpacing":-4}').sectionSpacing, 56);
    await service.resetFields(['sectionSpacing', 'sectionGap']);
    expect(service.appearance.sectionSpacing, 56);
    expect(service.appearance.sectionGap, 24);
  });

  test('section reset preserves other styles, category overrides and zero gaps through import', () async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final service = AppearanceService(prefs);
    addTearDown(service.dispose);
    await service.setCategoryTile(1, 'horizontalGap', 0);
    await service.set('horizontalGap', 0);
    await service.set('verticalGap', 0);
    await service.set('noticeOpacity', .4);
    await service.set('settingsTextSize', 24);
    final imported = compatibleSettings(
      {tileAppearanceKey: prefs.getString(tileAppearanceKey)}, {});
    expect(TileAppearance.decode(imported[tileAppearanceKey]).horizontalGap, 0);
    expect(TileAppearance.decode(imported[tileAppearanceKey]).verticalGap, 0);
    await service.resetFields(['noticeOpacity']);
    expect(service.appearance.number('noticeOpacity'), .8);
    expect(service.appearance.number('settingsTextSize'), 24);
    expect(service.category(1).tiles['horizontalGap'], 0);
    await service.resetFields(['horizontalGap', 'verticalGap']);
    expect(service.appearance.horizontalGap, 6);
    expect(service.appearance.verticalGap, 6);
    expect(service.category(1).tiles['horizontalGap'], 0);
    expect(TileAppearance({'noticeWidth': 500, 'settingsTextSize': 20}).active, false);
    expect(TileAppearance.validValues({'noticeWidth': 9999, 'settingsOpacity': -1}), isEmpty);
  });

  test('category tile sizes are independent and survive global toggling and import', () async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final service = AppearanceService(prefs);
    addTearDown(service.dispose);
    await service.set('size', 128);
    await service.setUseGlobalTiles(1, false);
    await service.setCategoryTile(1, 'size', 80);
    await service.set('size', 160);
    expect(service.tilesFor(1).tileSize, 80);
    expect(service.tilesFor(2).tileSize, 160);
    await service.setUseGlobalTiles(1, true);
    expect(service.tilesFor(1).tileSize, 160);
    await service.setUseGlobalTiles(1, false);
    expect(service.tilesFor(1).tileSize, 80);
    final imported = compatibleSettings(
      {categoryAppearanceKey: prefs.getString(categoryAppearanceKey)},
      {categoryAppearanceKey: '{}'},
    );
    expect(CategoryAppearance.decode(imported[categoryAppearanceKey])['1']['tiles']['size'], 80);
    expect(service.category(1).useGlobalTiles, isFalse);
    await service.setCategoryTile(1, 'size', 1000);
    expect(service.tilesFor(1).tileSize, 80);
  });
  test(
    'appearance import preserves absent and invalid fields individually',
    () {
      final current = jsonEncode({
        'radius': 16,
        'opacity': 0.5,
        'iconScale': 0.8,
      });
      final result = compatibleSettings(
        {
          tileAppearanceKey: jsonEncode({
            'radius': -1,
            'opacity': 0,
            'iconScale': 'large',
            'labelSize': 16,
          }),
        },
        {tileAppearanceKey: current},
      );
      final appearance = TileAppearance.decode(result[tileAppearanceKey]);
      expect(appearance.number('radius'), 16);
      expect(appearance.opacity, 0);
      expect(appearance.iconScale, 0.8);
      expect(appearance.labelSize, 16);
      expect(
        compatibleSettings(
          {tileAppearanceKey: 'invalid'},
          {tileAppearanceKey: current},
        )[tileAppearanceKey],
        current,
      );
    },
  );

  test(
    'reset removes appearance only and preserves categories and other settings',
    () async {
      SharedPreferences.setMockInitialValues({
        'app_banner_shape': 'capsule',
        'show_app_names_below_icons': false,
        'unrelated': 'retained',
      });
      final prefs = await SharedPreferences.getInstance();
      final service = AppearanceService(prefs);
      try {
        await service.set('radius', 32);
        await service.set('opacity', 0.25);
        expect(service.appearance.opacity, 0.25);
        await service.reset();
        expect(service.appearance.interfaceStyle, 'standard');
        expect(service.appearance.labels, 'none');
        expect(service.appearance.number('radius'), 16);
        expect(service.appearance.opacity, 1);
        expect(prefs.getString('app_banner_shape'), 'capsule');
        expect(prefs.getBool('show_app_names_below_icons'), isFalse);
        expect(prefs.getString('unrelated'), 'retained');
      } finally {
        service.dispose();
      }
    },
  );

  test('bounds prevent extreme geometry and unknown settings', () {
    expect(
      TileAppearance.validValues({
        'radius': double.infinity,
        'horizontalGap': -1,
        'iconScale': 5,
        'labelSize': 200,
        'blurTiles': 'true',
        'unknown': 1,
      }),
      isEmpty,
    );
    expect(TileAppearance.decode('{"size":"large"}').columns(1), 1);
    expect(TileAppearance.decode('{"size":"compact"}').columns(12), 12);
  });

  test('panel settings survive persistence and backup without enabling tile overrides', () async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final service = AppearanceService(prefs);
    addTearDown(service.dispose);
    for (final entry in {
      'panelTextSize': 24,
      'panelFont': 'monospace',
      'panelTextBackground': false,
      'panelTextBackgroundColor': 0xff14532d,
      'panelTextColor': 0xff80cbc4,
      'panelSwapSides': true,
      'panelOpacity': 0,
      'panelTextBackgroundOpacity': .37,
      'panelButtonsOrder': [
        'network',
        'settings',
        'traffic',
        'inputs',
        'notifications',
        'systemSettings',
      ],
      'blurPanel': true,
    }.entries) {
      await service.set(entry.key, entry.value);
    }
    expect(service.appearance.active, isFalse);
    final imported = compatibleSettings({
      tileAppearanceKey: prefs.getString(tileAppearanceKey)!,
    }, {});
    final restored = TileAppearance.decode(imported[tileAppearanceKey]);
    expect(restored.values, service.appearance.values);
    expect(restored.panelItemBackground, Colors.transparent);
    expect(restored.panelTextStyle.fontFamily, 'PanelMono');
    await service.set('panelStyle', 'shared');
    await service.set('labelSize', 14);
    await service.set('labelColor', 0xff000000);
    await service.set('blurTiles', false);
    expect(service.appearance.panelTextSize, 24);
    expect(service.appearance.panelTextColor, const Color(0xff80cbc4));
    expect(service.appearance.blurPanel, isTrue);
    await service.set('panelStyle', 'independent');
    expect(service.appearance.panelTextSize, 24);
    expect(service.appearance.blurPanel, isTrue);
    expect(
      TileAppearance.validValues({
        'panelTextSize': 25,
        'panelFont': 'unknown',
        'panelTextColor': -1,
        'panelSwapSides': 1,
        'panelTextBackgroundOpacity': 1.01,
      }),
      isEmpty,
    );
  });
  test('side order survives backup, accepts mixed objects and ignores old swap', () async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final service = AppearanceService(prefs);
    addTearDown(service.dispose);
    await service.setPanelOrder(['time', 'network'], ['settings', 'date']);
    final imported = compatibleSettings({
      tileAppearanceKey: prefs.getString(tileAppearanceKey)!,
    }, {});
    final restored = TileAppearance.decode(imported[tileAppearanceKey]);
    expect(restored.panelLayout.left.take(2), ['time', 'network']);
    expect(restored.panelLayout.right.take(2), ['settings', 'date']);
    expect({...restored.panelLayout.left, ...restored.panelLayout.right}.length, PanelLayout.ids.length);
    expect(restored.panelLayout.left, isNot(contains('settings')));
    expect(TileAppearance.decode('{"panelSwapSides":true}').values, isEmpty);
    await service.setPanelOrder([], [...TileAppearance.panelButtons, ...TileAppearance.panelInfo]);
    expect(AppearanceService(prefs).appearance.panelLayout.left, isEmpty);
  });

  test(
    'order removes duplicates and unknown objects, appends missing objects',
    () {
      final appearance = TileAppearance.decode(
        '{"panelButtonsOrder":["inputs","inputs","unknown",42,"settings"]}',
      );
      expect(appearance.panelOrder('panelButtonsOrder'), [
        'inputs',
        'settings',
        'systemSettings',
        'notifications',
        'sleepTimer',
        'nightMode',
        'nas',
        'usb',
        'network',
        'vpn',
        'traffic',
        'networkSpeed',
        'system',
        'quickActions',
      ]);
      expect(appearance.panelOrder('panelInfoOrder'), [
        'audio',
        'remoteBattery',
        'weather',
        'date',
        'time',
      ]);
    },
  );
  test(
    'item opacity affects background only and legacy shared style is ignored',
    () {
      final appearance = TileAppearance.decode(
        '{"panelStyle":"shared","labelSize":12,"panelTextSize":22,"panelTextBackgroundOpacity":0.37}',
      );
      expect(appearance.panelTextSize, 22);
      expect(appearance.panelItemBackground.a, closeTo(.37, .005));
      expect(appearance.panelTextColor.a, 1);
      expect(appearance.values.containsKey('panelStyle'), isFalse);
    },
  );
}
