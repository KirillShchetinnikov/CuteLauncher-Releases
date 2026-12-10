import 'widgets/settings/backup_account_editor.dart';
import 'app_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'providers/appearance_service.dart';
import 'providers/remote_panel_service.dart';
import 'providers/weather_service.dart';
import 'package:flauncher/theme/launcher_style.dart';
import 'theme/interface_style.dart';
import 'package:flauncher/widgets/action_notice.dart';
/*
 * FLauncher
 * Copyright (C) 2021  Étienne Fesser
 *
 * This program is free software: you can redistribute it and/or modify
 * it under the terms of the GNU General Public License as published by
 * the Free Software Foundation, either version 3 of the License, or
 * (at your option) any later version.
 *
 * This program is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
 * GNU General Public License for more details.
 *
 * You should have received a copy of the GNU General Public License
 * along with this program.  If not, see <https://www.gnu.org/licenses/>.
 */

import 'package:flauncher/actions.dart';
import 'package:flauncher/providers/apps_service.dart';
import 'package:flauncher/providers/settings_service.dart';
import 'package:flauncher/providers/launcher_state.dart';
import 'package:flutter/material.dart';
import 'widgets/recent_apps_panel.dart';
import 'providers/night_mode_service.dart';
import 'package:flutter/services.dart';
import 'package:flauncher/l10n/app_localizations.dart';
import 'package:provider/provider.dart';

import 'flauncher.dart';
import 'providers/new_year_service.dart';
import 'widgets/remote_panel.dart';
import 'widgets/update_notification.dart';
import 'widgets/launcher_dialog.dart';
import 'widgets/settings/settings_panel.dart';
import 'widgets/settings/adb_page.dart';
import 'widgets/settings/accessibility_page.dart';
import 'widgets/settings/applications_panel_page.dart';
import 'dart:async';
import 'home_widget_lifecycle.dart';
import 'diagnostics_store.dart';
import 'diagnostics_report.dart';
import 'widgets/remote_launcher_actions.dart';
import 'bridge_result.dart';
import 'theme/launcher_colors.dart';

void closeAllApps() => unawaited(remotePanelChannel.invokeMethod<void>('close'));

class FLauncherApp extends StatefulWidget
{
  final bool remotePanel;
  final bool recentApps;
  final bool allApps;
  final bool Function()? backgroundOperationBusy;
  const FLauncherApp({super.key, this.remotePanel = false, this.recentApps = false, this.allApps = false,
    this.backgroundOperationBusy});
  @override
  State<FLauncherApp> createState() => _FLauncherAppState();
}

class _FLauncherAppState extends State<FLauncherApp> {
  final _navigatorKey = GlobalKey<NavigatorState>();
  final _launcherKey = GlobalKey<FLauncherState>();
  StreamSubscription<dynamic>? _homeSubscription;
  VoidCallback? _closePanelNotice;
  int _settingsRequest = 0;
  static const _launcherActions = MethodChannel('cutelauncher/remote_mappings');

  void _focusFirstSectionCard(bool moveUp) =>
      _launcherKey.currentState?.focusFirstSectionCard(moveUp: moveUp);

  @override
  void initState() {
    super.initState();
    if (widget.remotePanel) return;
    HomeWidgetLifecycle.attachHome(this);
    _launcherActions.setMethodCallHandler((call) => handleRemoteLauncherAction(
      call.method,
      providerContext: context,
      noticeContext: () => _navigatorKey.currentState?.overlay?.context,
    ));
    _homeSubscription = const EventChannel('me.efesser.flauncher/event_home')
        .receiveBroadcastStream().listen((event) async {
      if (!mounted) return;
      if (event is Map && event['releaseHiddenHome'] is int) {
        // Settings, pickers and diagnostic recordings own state in this engine.
        final navigator = _navigatorKey.currentState;
        if (WidgetsBinding.instance.lifecycleState != AppLifecycleState.paused ||
            navigator?.canPop() == true ||
            diagnosticsReportBusy ||
            diagnosticsStartPending ||
            DiagnosticsStore.instance.recording.value != DiagnosticRecordingState.idle ||
            !context.read<SettingsService>().memorySaverEnabled) {
          return;
        }
        await const BridgeChannel('me.efesser.flauncher/method').invokeResult<void>(
          'releaseHiddenHome', {'token': event['releaseHiddenHome'],
            'busy': navigator == null || widget.backgroundOperationBusy?.call() == true},
        );
        return;
      }
      if (event == 'wall_clock_changed') {
        context.read<NewYearService?>()?.refreshClock();
        return;
      }
      if (event == 'adb_root_warning') {
        WidgetsBinding.instance.ensureVisualUpdate();
        await WidgetsBinding.instance.endOfFrame;
        final noticeContext = _navigatorKey.currentState?.overlay?.context;
        if (noticeContext == null ||
            !noticeContext.mounted ||
            WidgetsBinding.instance.lifecycleState != AppLifecycleState.resumed) {
          return;
        }
        const adb = MethodChannel('cutelauncher/adb');
        try {
          if (await adb.invokeMethod<bool>('takeRootWarning') == true &&
              noticeContext.mounted) {
            showActionNotice(
              noticeContext,
              AppLocalizations.of(noticeContext)!.adbRootWarning,
            );
          }
        } on PlatformException catch (error) {
          debugPrint('ADB root warning unavailable: ${error.code}');
        }
        return;
      }
      if (event == 'open_adb_settings' || event == 'open_accessibility_settings') {
        final request = ++_settingsRequest;
        WidgetsBinding.instance.ensureVisualUpdate();
        await WidgetsBinding.instance.endOfFrame;
        if (!mounted || request != _settingsRequest) return;
        final settingsContext = _navigatorKey.currentState?.overlay?.context;
        if (settingsContext == null || !settingsContext.mounted) return;
        await showLauncherDialog<void>(
          context: settingsContext,
          styleDialog: false,
          barrierColor: Colors.transparent,
          builder: (_) => SettingsPanel(initialRoute: event == 'open_adb_settings'
              ? AdbPage.connectionRouteName
              : AccessibilityPage.routeName),
        );
        return;
      }
      if (event == 'remote_panel_blocked') {
        final noticeContext = _navigatorKey.currentState?.overlay?.context;
        if (noticeContext == null || !noticeContext.mounted) return;
        _closePanelNotice?.call();
        _closePanelNotice = showActionNotice(
          noticeContext,
          AppLocalizations.of(noticeContext)!.remotePanelDisabledInLauncher,
          error: true,
        );
        return;
      }
      if (event == 'preferences_changed' || event == 'all_apps_closed') {
        final prefs = await SharedPreferences.getInstance();
        await prefs.reload();
        if (!mounted) return;
        context.read<SettingsService>().reload();
        if (event == 'all_apps_closed') {
          final apps = context.read<AppsService>();
          try {
            await apps.initialLoad;
            if (mounted) await apps.refreshState();
          } catch (error) {
            debugPrint('Unable to reload applications after closing the panel: $error');
          }
          return;
        }
        context.read<AppearanceService>().reload();
        context.read<RemotePanelService>().reload();
        unawaited(context.read<NightModeService>().refreshSystem());
        unawaited(context.read<WeatherService>().reloadConfiguration());
        return;
      }
      if (event != true) return;
      final guard=BackupAccountEditor.confirmHomeExit;
      if(guard!=null&&!await guard())return;
      if(!mounted)return;
      HomeWidgetLifecycle.homeIntent();
      ++_settingsRequest;
      context.read<SettingsService>().landscapeDemo.value = null;
      _navigatorKey.currentState?.popUntil((route) => route.isFirst);
      _launcherKey.currentState?.returnHome();
    }, onError: (Object error) => debugPrint('Home event unavailable: $error'));
  }

  @override
  void dispose() {
    if (!widget.remotePanel) _launcherActions.setMethodCallHandler(null);
    _homeSubscription?.cancel();
    HomeWidgetLifecycle.detachHome(this);
    super.dispose();
  }
  static const PrioritizedIntents _backIntents = PrioritizedIntents(orderedIntents: [
    DismissIntent(),
    BackIntent()
  ]);

  @override
  Widget build(BuildContext context) {
    if (!widget.remotePanel) {
      final appsService = context.read<AppsService>();
      context.read<LauncherState>().refresh(appsService);
    }

    return Selector2<SettingsService, AppearanceService?, (Color, Locale?, String, String)>(
      selector: (_, settings, appearance) => (settings.accentColor, settings.appLocale,
        appearance?.appearance.interfaceStyle ?? 'standard',
        appearance?.appearance.interfaceFont ?? 'system'),
      builder: (context, tuple, _) {
        final accentColor = tuple.$1;
        final appLocale = tuple.$2;
        final skin = InterfaceSkin(interfaceStyleFrom(tuple.$3));
        final geometry = const LauncherStyle().copyWith(
          rowRadius: skin.radius,
          topButtonRadius: skin.standard ? 16 : skin.radius,
          panelRadius: skin.standard ? 28 : skin.radius + 8,
          dialogRadius: skin.standard ? 24 : skin.radius + 4,
          tileRadius: skin.radius,
        );

        return MaterialApp(
      debugShowCheckedModeBanner: false,
      builder: (context, child) => LanguageFontTheme(font: tuple.$4, child: Consumer<NightModeService?>(
        builder: (context, night, _) => NightModeFilter(
          service: night,
          panelInActivity: widget.allApps,
          child: ActionNoticeHost(
            avoidPanels: !widget.remotePanel,
            child: widget.remotePanel
                ? child ?? const SizedBox.shrink()
                : UpdateNotification(child: child ?? const SizedBox.shrink()),
          ),
        ),
      )),
      navigatorKey: _navigatorKey,
      locale: appLocale,
      scrollBehavior: const MaterialScrollBehavior().copyWith(
        overscroll: false,
      ),
      shortcuts: {
        ...WidgetsApp.defaultShortcuts,
        const SingleActivator(LogicalKeyboardKey.escape): _backIntents,
        const SingleActivator(LogicalKeyboardKey.gameButtonB): _backIntents,
        const SingleActivator(LogicalKeyboardKey.select): const ActivateIntent(),
        const SingleActivator(LogicalKeyboardKey.enter): const ActivateIntent(),
        const SingleActivator(LogicalKeyboardKey.numpadEnter): const ActivateIntent(),
        const SingleActivator(LogicalKeyboardKey.gameButtonA): const ActivateIntent(),
        const SingleActivator(LogicalKeyboardKey.gameButtonSelect): const ActivateIntent(),
      },
      actions: {
        ...WidgetsApp.defaultActions,
        BackIntent: widget.remotePanel
            ? CallbackAction<BackIntent>(onInvoke: (_) {
                _navigatorKey.currentState?.maybePop();
                return null;
              })
            : BackAction(context, onFirstSectionCard: _focusFirstSectionCard),
        DirectionalFocusIntent: SoundFeedbackDirectionalFocusAction(context)
      },
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      title: 'CuteLauncher',
        theme: skin.apply(ThemeData(
          extensions: [geometry, skin],
          fontFamily: null,
          useMaterial3: true,
          brightness: Brightness.dark,
          // Use ColorScheme based on accent color
          colorScheme: ColorScheme.fromSeed(
            seedColor: accentColor,
            brightness: Brightness.dark,
            primary: accentColor,
            onPrimary: LauncherColors.onAccent(accentColor),
            secondary: accentColor,
            tertiary: accentColor,
            surface: const Color(0xFF1C2029),
            onSurface: const Color(0xFFF4F5F8),
            onSurfaceVariant: const Color(0xFFB9BFCD),
          ),
          cardColor: const Color(0xFF242935),
          canvasColor: const Color(0xFF1C2029),
          scaffoldBackgroundColor: const Color(0xFF11141B),
          textTheme: Typography.material2018().white.copyWith(
            titleLarge: const TextStyle(fontSize: 24, height: 1.2, fontWeight: FontWeight.w600, letterSpacing: -0.4, color: Color(0xFFF4F5F8)),
            titleMedium: const TextStyle(fontSize: 18, height: 1.3, fontWeight: FontWeight.w500, color: Color(0xFFF4F5F8)),
            bodyLarge: const TextStyle(fontSize: 16, height: 1.35, color: Color(0xFFF4F5F8)),
            bodyMedium: const TextStyle(fontSize: 15, height: 1.3, color: Color(0xFFF4F5F8)),
            bodySmall: const TextStyle(fontSize: 13, height: 1.3, color: Color(0xFFB9BFCD)),
          ),
          dividerTheme: const DividerThemeData(color: Color(0xFF343A47), thickness: 0.5, space: 24),
          splashFactory: NoSplash.splashFactory,
          highlightColor: Colors.transparent,
          splashColor: Colors.transparent,
          textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: Colors.white, // Revert to white for settings list
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(geometry.rowRadius)),
                splashFactory: NoSplash.splashFactory,
              )
          ),
          dialogTheme: DialogThemeData(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(geometry.dialogRadius)),
            backgroundColor: const Color(0xFF1C2029),
            surfaceTintColor: Colors.transparent,
            titleTextStyle: Typography.material2018().white.titleLarge,
            contentTextStyle: Typography.material2018().white.bodyMedium,
          ),
          appBarTheme: const AppBarTheme(elevation: 0, backgroundColor: Colors.transparent),
          typography: Typography.material2018(),
          inputDecorationTheme: InputDecorationTheme(
            focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: accentColor)),
            labelStyle: Typography.material2018().white.bodyMedium,
          ),
          textSelectionTheme: TextSelectionThemeData(
            cursorColor: accentColor,
            selectionColor: accentColor.withValues(alpha: 0.4),
            selectionHandleColor: accentColor,
          ),
          progressIndicatorTheme: ProgressIndicatorThemeData(color: accentColor),
          sliderTheme: SliderThemeData(
            activeTrackColor: accentColor,
            thumbColor: accentColor,
            inactiveTrackColor: accentColor.withValues(alpha: 0.3),
          ),
          toggleButtonsTheme: ToggleButtonsThemeData(
            selectedColor: accentColor,
            fillColor: accentColor.withValues(alpha: 0.1),
          ),
          switchTheme: SwitchThemeData(
            thumbColor: WidgetStateProperty.resolveWith((states) {
              if (states.contains(WidgetState.selected)) return accentColor;
              return null;
            }),
            trackColor: WidgetStateProperty.resolveWith((states) {
              if (states.contains(WidgetState.selected)) return accentColor.withValues(alpha: 0.5);
              return null;
            }),
          ), tabBarTheme: TabBarThemeData(indicatorColor: accentColor),
        )),
      home: widget.allApps
          ? const SettingsPanel(
              initialRoute: ApplicationsPanelPage.routeName,
              onClose: closeAllApps,
            )
          : widget.recentApps ? const RecentAppsPanel() : widget.remotePanel ? const RemotePanel() : Builder(
        builder: (context) => PopScope(
          canPop: false,
          child: FLauncher(key: _launcherKey),
          onPopInvokedWithResult: (didPop, result) {
            LauncherState launcherState = context.read<LauncherState>();
            launcherState.handleBackNavigation(context, onFirstSectionCard: _focusFirstSectionCard);
          }
        )
      ),
      );
    });
  }
}
