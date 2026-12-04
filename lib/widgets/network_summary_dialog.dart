import '../home_widget_lifecycle.dart';
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../providers/network_service.dart';
import '../l10n/app_localizations.dart';
import 'launcher_dialog.dart';
import 'menu_header.dart';
import 'menu_header_action.dart';
import 'side_panel_dialog.dart';
import 'settings/settings_panel_style.dart';
import 'panel_tooltip.dart';

/// Owns polling only for the lifetime of the visible network summary.
class NetworkSummaryDialog extends StatefulWidget {
  final NetworkService service;
  final Rect anchor;
  const NetworkSummaryDialog({
    super.key,
    required this.service,
    required this.anchor,
  });

  @override
  State<NetworkSummaryDialog> createState() => _NetworkSummaryDialogState();
}

class _NetworkSummaryDialogState extends State<NetworkSummaryDialog>
    with WidgetsBindingObserver {
  Timer? _timer;
  final _scrollController = ScrollController();
  Map<String, dynamic>? _snapshot;
  double? _rx, _tx;
  bool _busy = false, _failed = false;
  int _generation = 0;

  @override
  void initState() {
    super.initState();
    HomeWidgetLifecycle.addObserver(this);
    _start();
  }

  void _start() {
    _refresh();
    _timer = Timer.periodic(const Duration(seconds: 3), (_) => _refresh());
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _timer?.cancel();
    _generation++;
    _busy = false;
    _snapshot = null;
    _rx = _tx = null;
    if (state == AppLifecycleState.resumed) _start();
  }

  Future<void> _refresh() async {
    if (_busy) return;
    _busy = true;
    final generation = _generation;
    try {
      final next = await widget.service.getSummary();
      if (!mounted || generation != _generation) return;
      final previous = _snapshot;
      double? rate(String key) {
        final before = previous?[key] as int?;
        final after = next[key] as int?;
        final elapsed =
            (next['elapsedMs'] as int? ?? 0) -
            (previous?['elapsedMs'] as int? ?? 0);
        if (before == null ||
            after == null ||
            before < 0 ||
            after < before ||
            elapsed <= 0 ||
            previous?['networkType'] != next['networkType']) {
          return null;
        }
        return (after - before) / elapsed * 1000 / 1024;
      }

      setState(() {
        _rx = rate('rxBytes');
        _tx = rate('txBytes');
        _snapshot = next;
        _failed = false;
      });
    } catch (_) {
      if (mounted && generation == _generation) {
        setState(() {
          _failed = true;
          _snapshot = null;
          _rx = _tx = null;
        });
      }
    } finally {
      if (generation == _generation) _busy = false;
    }
  }

  @override
  void dispose() {
    _generation++;
    _timer?.cancel();
    _scrollController.dispose();
    HomeWidgetLifecycle.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Focus(
    canRequestFocus: false,
    onKeyEvent: (_, event) {
      if ((event is! KeyDownEvent && event is! KeyRepeatEvent) ||
          !_scrollController.hasClients) {
        return KeyEventResult.ignored;
      }
      final direction = event.logicalKey == LogicalKeyboardKey.arrowDown
          ? 1
          : event.logicalKey == LogicalKeyboardKey.arrowUp
          ? -1
          : 0;
      final position = _scrollController.position;
      if (direction == 0 || position.maxScrollExtent == 0) {
        return KeyEventResult.ignored;
      }
      _scrollController.jumpTo(
        (position.pixels + direction * 60).clamp(
          position.minScrollExtent,
          position.maxScrollExtent,
        ),
      );
      return KeyEventResult.handled;
    },
    child: SettingsPanelStyle(builder: _buildPanel),
  );

  Widget _buildPanel(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final data = _snapshot;
    final addresses = (data?['addresses'] as String? ?? '')
        .split('\n').map((address) => address.trim())
        .where((address) => address.isNotEmpty);
    final ipv4 = addresses.where((address) => !address.contains(':')).toList();
    final ipv6 = addresses.where((address) => address.contains(':')).toList();
    final type = data?['networkType'];
    final frequency = data?['frequency'] as int?;
    final channel = _wifiChannel(frequency);
    final connected = type is int && type >= 0 && type < 4;
    final internet = data?['internetAccess'] == true;
    final connection = switch (type) {
      0 => l.networkMobile,
      1 => 'Wi-Fi',
      2 => 'VPN',
      3 => 'Ethernet',
      _ => l.networkDisconnected,
    };
    final icon = switch (type) {
      0 => Icons.cell_tower,
      1 => Icons.wifi,
      2 => Icons.vpn_key,
      3 => Icons.lan_outlined,
      _ => Icons.link_off,
    };
    final metrics = <Widget>[
      if (type == 1) ...[
        _metric(
          context,
          Icons.wifi,
          l.networkSignal,
          data?['rssi'] == null ? l.networkUnavailable : "${data!['rssi']} dBm",
        ),
        _metric(
          context,
          Icons.speed,
          l.networkLinkSpeed,
          data?['linkSpeed'] == null
              ? l.networkUnavailable
              : "${data!['linkSpeed']} ${l.networkMbps}",
        ),
        if (frequency != null)
          _metric(
            context,
            Icons.router_outlined,
            l.networkFrequency,
            '$frequency MHz',
          ),
        if (channel != null)
          _metric(context, Icons.tag, l.networkWifiChannel, '$channel'),
      ],
    ];
    return Stack(
      children: [
        const Positioned.fill(child: LauncherPanelBackdrop()),
        Positioned.fill(
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => Navigator.of(context).pop(),
          ),
        ),
        SidePanelDialog(
          anchor: widget.anchor,
          width: 380,
          child: SingleChildScrollView(
            controller: _scrollController,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(8, 0, 8, 8),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  MenuHeader(
                    title: Text(l.networkSummary),
                    actions: [
                      MenuHeaderAction(
                        autofocus: true,
                        tooltip: l.networkSystemSettings,
                        icon: const Icon(Icons.settings_outlined),
                        onPressed: widget.service.openWifiSettings,
                      ),
                    ],
                  ),
                  const Divider(),
                  if (_failed)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      child: Text(l.networkReadFailed),
                    )
                  else if (data == null)
                    const LinearProgressIndicator()
                  else ...[
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: theme.colorScheme.onSurface.withValues(
                                alpha: .08,
                              ),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(icon, size: 28),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  type == 1
                                      ? data['ssid'] as String? ?? 'Wi-Fi'
                                      : connection,
                                  style: theme.textTheme.titleMedium,
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  !connected
                                      ? l.networkDisconnected
                                      : internet
                                      ? l.networkConnected
                                      : l.networkOffline,
                                ),
                              ],
                            ),
                          ),
                          if (data['vpnActive'] == true)
                            const Padding(
                              padding: EdgeInsetsDirectional.only(start: 8),
                              child: PanelTooltip(
                                message: 'VPN',
                                child: Icon(Icons.vpn_key_outlined),
                              ),
                            ),
                        ],
                      ),
                    ),
                    if (metrics.isNotEmpty) _grid(context, metrics),
                    const SizedBox(height: 12),
                    Text(
                      l.networkTrafficRate,
                      style: theme.textTheme.labelMedium,
                    ),
                    const SizedBox(height: 8),
                    _grid(context, [
                      _metric(
                        context,
                        Icons.south,
                        l.networkReceive,
                        _rx == null
                            ? '—'
                            : '${_rx!.toStringAsFixed(1)} ${l.networkKbps}',
                      ),
                      _metric(
                        context,
                        Icons.north,
                        l.networkSend,
                        _tx == null
                            ? '—'
                            : '${_tx!.toStringAsFixed(1)} ${l.networkKbps}',
                      ),
                    ]),
                    for (final group in [('IPv4', ipv4), ('IPv6', ipv6)])
                      if (group.$2.isNotEmpty) ...[
                        const SizedBox(height: 12),
                        Text(group.$1, style: theme.textTheme.labelMedium),
                        const SizedBox(height: 4),
                        Text(group.$2.join('\n')),
                      ],
                  ],
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _grid(BuildContext context, List<Widget> children) => LayoutBuilder(
    builder: (context, constraints) {
      final twoColumns =
          constraints.maxWidth >= 280 &&
          MediaQuery.textScalerOf(context).scale(16) <= 22;
      if (!twoColumns) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (var i = 0; i < children.length; i++) ...[
              if (i > 0) const SizedBox(height: 8),
              children[i],
            ],
          ],
        );
      }
      return Column(
        children: [
          for (var i = 0; i < children.length; i += 2) ...[
            if (i > 0) const SizedBox(height: 8),
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(child: children[i]),
                  const SizedBox(width: 8),
                  Expanded(
                    child: i + 1 < children.length
                        ? children[i + 1]
                        : const SizedBox(),
                  ),
                ],
              ),
            ),
          ],
        ],
      );
    },
  );

  Widget _metric(
    BuildContext context,
    IconData icon,
    String label,
    String value,
  ) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: theme.colorScheme.onSurface.withValues(alpha: .06),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, size: 18),
              const SizedBox(width: 6),
              Expanded(child: Text(label, style: theme.textTheme.labelMedium)),
            ],
          ),
          const SizedBox(height: 6),
          Text(value, style: theme.textTheme.titleMedium),
        ],
      ),
    );
  }
}

// Convert the current Wi-Fi frequency without requiring a newer Android API.
int? _wifiChannel(int? frequency) {
  if (frequency == null) return null;
  return switch (frequency) {
    2484 => 14,
    5935 => 2,
    >= 2412 && <= 2472 when (frequency - 2412) % 5 == 0 =>
      (frequency - 2407) ~/ 5,
    >= 5160 && <= 5885 when frequency % 5 == 0 => (frequency - 5000) ~/ 5,
    >= 5955 && <= 7115 when (frequency - 5955) % 20 == 0 =>
      (frequency - 5950) ~/ 5,
    >= 58320 && <= 69120 when (frequency - 58320) % 2160 == 0 =>
      ((frequency - 58320) ~/ 2160) + 1,
    _ => null,
  };
}
