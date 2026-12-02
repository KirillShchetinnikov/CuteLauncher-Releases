import 'settings_section.dart';
import 'settings_read_only_value.dart';
import 'settings_information.dart';
import 'settings_help.dart';

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../bridge_result.dart';
import '../../l10n/app_localizations.dart';
import 'access_settings_links.dart';
import 'accessibility_page.dart';
import 'focusable_settings_tile.dart';
import 'settings_page_layout.dart';
import 'settings_route.dart';
import 'remote_mappings_page.dart';
import 'volume_keys_page.dart';
import '../rounded_switch_list_tile.dart';

/// Remapper menu, access setup and explicit bounded button diagnostics.
class RemoteButtonsPage extends StatefulWidget {
  static const routeName = 'remote_buttons';
  static const _methods = BridgeChannel('cutelauncher/remote_buttons');
  static final _pendingEntry = <ModalRoute<dynamic>>{};

  static Future<Map<String, dynamic>> _request(String method) async {
    final value = await _methods.invokeMapMethod<String, dynamic>(method)
        .timeout(const Duration(seconds: 5));
    if (value == null) throw const FormatException('Missing remote button status');
    return value;
  }

  static Future<void> open(BuildContext context) async {
    final source = ModalRoute.of(context);
    if (source == null || !source.isCurrent || !_pendingEntry.add(source)) return;
    Map<String, dynamic>? info;
    try {
      info = await RemoteMappingsPage.request('info');
    } on Exception {
      // Open with the retry control if the service did not answer.
    } finally {
      _pendingEntry.remove(source);
    }
    if (!context.mounted || !source.isCurrent) return;
    await Navigator.of(context).pushNamed(routeName, arguments: _RemapperEntry(info ?? {}));
  }

  final String section;
  final Map<String, dynamic>? initialInfo;
  const RemoteButtonsPage({super.key, this.section = 'main', this.initialInfo});
  factory RemoteButtonsPage.fromRoute(RouteSettings settings) =>
      RemoteButtonsPage(initialInfo: (settings.arguments as _RemapperEntry?)?.info);

  @override
  State<RemoteButtonsPage> createState() => _RemoteButtonsPageState();
}

// RouteSettings can appear in diagnostics. Keep private mapping targets out of its text.
class _RemapperEntry {
  const _RemapperEntry(this.info);
  final Map<String, dynamic> info;
}

class _RemoteButtonsPageState extends State<RemoteButtonsPage>
    with WidgetsBindingObserver {
  StreamSubscription<dynamic>? _subscription;
  Map<String, dynamic>? _info;
  bool _busy = false, _failed = false;


  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    if (widget.section == 'diagnostics') {
      _subscription = const EventChannel('cutelauncher/remote_button_events')
          .receiveBroadcastStream()
          .listen(
            _update,
            onError: (Object _) {
              if (mounted) setState(() => _failed = true);
            },
          );
    }
    final initial = widget.initialInfo;
    if (initial == null) {
      _call('info');
    } else if (initial.isEmpty) {
      _failed = true;
    } else {
      _info = initial;
    }
  }

  void _update(dynamic value) {
    if (!mounted || value is! Map) return;
    setState(() {
      _info = Map<String, dynamic>.from(value);
      _failed = false;
    });
  }

  Future<void> _call(String method, [Object? arguments]) async {
    if (_busy) return;
    setState(() => _busy = true);
    try {
      final value = widget.section == 'main'
          ? await RemoteMappingsPage.request(method, arguments)
          : await RemoteButtonsPage._request(method);
      _update(value);
    } catch (_) {
      if (mounted) setState(() => _failed = true);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // Observation continues for at most 120 seconds when an OEM button opens an app.
    // Re-read the bounded native history on return, including its expired status.
    if (state == AppLifecycleState.resumed &&
        (widget.section != 'main' || ModalRoute.of(context)?.isCurrent != false)) {
      _call('info');
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    // Detach the screen; the explicit native session keeps its 120-second deadline.
    _subscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.section == 'access') return const AccessibilityPage();
    final l = AppLocalizations.of(context)!;
    final info = _info;
    final active = info?['active'] == true;
    final ready = info?['permission'] == true && info?['connected'] == true;
    final events = (info?['events'] as List? ?? const []).whereType<Map>();
    final reportPath = info?['reportPath']?.toString() ?? '';
    final access = FocusableSettingsTile(
      title: Text(l.accessibility),
      trailing: Text(info == null ? '—' : info['permission'] == true ? l.granted : l.permissionRequired),
      leading: const Icon(Icons.accessibility),
      onPressed: () => AccessibilitySettingsLink.open(context, onReturn: () => _call('info')),
    );
    return SettingsPageLayout(
      footer: widget.section == 'diagnostics'
          ? SettingsControlHint(text: l.remoteButtonsControlsHint)
          : null,
      title: Text(
        widget.section == 'diagnostics'
            ? l.remoteButtonsTest
            : l.remoteButtonsTitle,
      ),
      child: ListView(
        children: [
          if (widget.section == 'main' && (info != null || _failed)) ...[
            if (_failed) SettingsLoadRetry(busy: _busy, onRetry: () => _call('info')),
            SettingsSection(title: l.remoteBindings, children: [
              RoundedSwitchListTile(
                title: Text(l.remoteMappingsEnabled),
                value: info?['enabled'] == true,
                enabled: info != null,
                busy: _busy,
                onChanged: (enabled) => _call('setEnabled', enabled),
              ),
              FocusableSettingsTile(
                title: Text(l.remoteBindings),
                leading: const Icon(Icons.settings_remote_outlined),
                enabled: info != null && !_failed,
                busy: _busy,
                onPressed: () => Navigator.of(context).push(SettingsRoute(
                  builder: (_) => RemoteMappingsPage(initialInfo: info, onChanged: _update),
                )),
              ),
              RoundedSwitchListTile(
                title: Text(l.remoteSeparateAdbSession),
                value: info?['separateAdbSession'] == true,
                enabled: info != null && !_failed,
                busy: _busy,
                onChanged: (enabled) => _call('setSeparateAdbSession', enabled),
              ),
              access,
            ]),
            SettingsSection(title: l.repairsAndDiagnosticsGroup, children: [
            FocusableSettingsTile(
              title: Text(l.volumeKeysTitle),
              leading: const Icon(Icons.volume_up_outlined),
              onPressed: () async {
                await Navigator.of(context).push(SettingsRoute(builder: (_) => const VolumeKeysPage()));
                if (mounted) await _call('info');
              },
            ),
            FocusableSettingsTile(
              title: Text(l.remoteButtonsTest),
              leading: const Icon(Icons.settings_remote),
              onPressed: () => Navigator.of(context).push(
                SettingsRoute(
                  builder: (_) =>
                      const RemoteButtonsPage(section: 'diagnostics'),
                ),
              ),
            ),
            ]),
          ],
          if (widget.section == 'diagnostics') ...[
            if (!ready && info != null)
              AccessibilitySettingsLink(onReturn: () => _call('info')),
            FocusableSettingsTile(
              key: const ValueKey('remote-buttons-capture'),
              enabled: (active || ready),
              busy: _busy,
              title: Text(active ? l.remoteButtonsStop : l.remoteButtonsStart),
              leading: Icon(
                active ? Icons.stop_circle_outlined : Icons.settings_remote,
              ),
              onPressed: () => _call(active ? 'stop' : 'start'),
            ),
            if (reportPath.isNotEmpty)
              SettingsReadOnlyValue(
                label: l.settingsReportFile,
                value: reportPath,
                textDirection: TextDirection.ltr,
              ),
            SettingsHelp(
              title: l.remoteButtonsTest,
              text: '${l.remoteButtonsHint}\n\n${l.remoteButtonsEmpty}',
            ),
            if (_failed)
              SettingsMessage(
                text: l.memoryUnavailable,
                kind: SettingsMessageKind.error,
              ),
            const Divider(),
            if (events.isEmpty)
              SettingsEmptyState(
                text: l.remoteButtonsNoEvents,
                icon: Icons.settings_remote_outlined,
              ),
            for (final event in events.toList().reversed)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Text(
                  '#${event['id']}  ${event['keyName']} (${event['keyCode']})\n'
                  '${event['action'] == 0
                      ? 'DOWN'
                      : event['action'] == 1
                      ? 'UP'
                      : 'MULTIPLE'}'
                  ' · repeat=${event['repeat']} · ${event['elapsedMs']} ms'
                  ' · scan=${event['scanCode']} · device=${event['deviceId']}'
                  ' · source=${event['source']} · cancelled=${event['cancelled']}',
                  style: Theme.of(context).textTheme.bodySmall,
                  textDirection: TextDirection.ltr,
                ),
              ),
          ],
        ],
      ),
    );
  }
}
