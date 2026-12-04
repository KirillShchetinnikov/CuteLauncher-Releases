import '../home_widget_lifecycle.dart';
import '../diagnostics_store.dart';
import 'dart:convert';
import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import 'service_lifecycle.dart';
import 'foreground_work.dart';

import 'package:flauncher/flauncher_channel.dart';
import 'package:flauncher/models/tv_input.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../tv_inputs_configuration.dart';

class TvInputsService extends ChangeNotifier
    with ServiceLifecycle, WidgetsBindingObserver {
  final FLauncherChannel _channel;
  final ForegroundWork? work;
  final SharedPreferences? preferences;
  final Listenable? settings;
  TvInputsConfiguration _configuration = const TvInputsConfiguration();
  TvInputsConfiguration get configuration => _configuration;
  String? _configurationValue;
  List<TvInput> _rawInputs = [];
  List<TvInput> _inputs = [];
  bool _initialized = false;
  static const _events = EventChannel('me.efesser.flauncher/event_tv_inputs');
  final Stream<dynamic>? changes;
  StreamSubscription<dynamic>? _subscription;
  Timer? _refreshTimer;
  int _generation = 0;
  bool _foreground = true;

  TvInputsService(
    this._channel, {
    this.preferences,
    this.settings,
    this.changes,
    this.work,
  }) {
    _reloadConfiguration();
    settings?.addListener(_reloadConfiguration);
    final binding = WidgetsBinding.instance;
    _foreground = binding.lifecycleState == null || binding.lifecycleState == AppLifecycleState.resumed;
    HomeWidgetLifecycle.addObserver(this);
    if (_foreground) {
      _listen();
      (work?.schedule(this, _refreshSafely) ?? _refreshSafely());
    }
  }

  void _listen() {
    if (isDisposed || !_foreground) return;
    _subscription ??= (changes ?? _events.receiveBroadcastStream()).listen(
      (_) {
        if (isDisposed || !_foreground) return;
        _refreshTimer?.cancel();
        _refreshTimer = Timer(
          const Duration(milliseconds: 100),
          _refreshSafely,
        );
      },
      onError: (Object error) {
        debugPrint('TV input events unavailable: $error');
      },
    );
  }

  Future<void> _refreshSafely() async {
    try {
      await refreshInputs();
    } catch (error, diagnosticStack) {
      DiagnosticsStore.instance.recordException(
        'tvInputsService', error, diagnosticStack,
      );
      debugPrint('Unable to refresh TV inputs: $error');
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (isDisposed) return;
    final foreground = state == AppLifecycleState.resumed;
    if (foreground == _foreground) return;
    _foreground = foreground;
    if (_foreground) {
      _listen();
      (work?.schedule(this, _refreshSafely, maxAge: const Duration(seconds: 5)) ?? _refreshSafely());
    } else {
      _subscription?.cancel();
      _subscription = null;
      _refreshTimer?.cancel();
      work?.cancel(this);
      _generation++;
    }
  }

  void _reloadConfiguration() {
    if (preferences == null) return;
    final value = preferences?.getString(tvInputsConfigurationKey);
    if (value == _configurationValue) return;
    _configurationValue = value;
    _configuration = TvInputsConfiguration.decode(value);
    _inputs = configuration.present(_rawInputs);
    notifyListeners();
  }

  List<TvInput> present(Iterable<TvInput> inputs) =>
      configuration.present(inputs);

  Future<void> configure(TvInputsConfiguration value) async {
    final valid = TvInputsConfiguration.parse(
      jsonDecode(value.encode()) as Map,
    );
    final encoded = valid.encode();
    final prefs = preferences;
    if (prefs != null &&
        !await prefs.setString(tvInputsConfigurationKey, encoded)) {
      throw StateError('Unable to save TV inputs');
    }
    if (isDisposed) return;
    _configuration = valid;
    _configurationValue = encoded;
    _inputs = configuration.present(_rawInputs);
    notifyListeners();
  }

  @override
  void dispose() {
    work?.cancel(this);
    HomeWidgetLifecycle.removeObserver(this);
    _subscription?.cancel();
    _refreshTimer?.cancel();
    settings?.removeListener(_reloadConfiguration);
    super.dispose();
  }

  List<TvInput> get inputs => List.unmodifiable(_inputs);
  bool get hasInputs => _inputs.isNotEmpty;
  bool get initialized => _initialized;

  Future<void> refreshInputs() async {
    if (isDisposed || !_foreground) return;
    final generation = ++_generation;
    bool current() => !isDisposed && _foreground && generation == _generation;
    try {
      final List<Map<dynamic, dynamic>> rawInputs = await _channel.getTvInputs();
      if (!current()) return;
      _reloadConfiguration();
      _rawInputs = rawInputs.map(TvInput.fromMap).toList();
      _inputs = configuration.present(_rawInputs);
      _initialized = true;
      notifyListeners();
    } catch (diagnosticError, diagnosticStack) {
      DiagnosticsStore.instance.recordException(
        'tvInputsService', diagnosticError, diagnosticStack,
      );
      if (current() && !_initialized) {
        _initialized = true;
        notifyListeners();
      }
      rethrow;
    }
  }

  Future<bool> switchInput(String id) async {
    return await _channel.launchTvInput(id);
  }
}
