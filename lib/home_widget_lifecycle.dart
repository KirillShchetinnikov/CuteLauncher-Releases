import 'package:flutter/widgets.dart';

/// Android's translucent HOME gateway can take focus without hiding the launcher.
/// Only widget data observers coalesce that round trip. The engine and the rest
/// of the app continue to receive the original lifecycle events.
class HomeWidgetLifecycle with WidgetsBindingObserver {
  HomeWidgetLifecycle._(this._observer, this._previous, this._needsFocusLoss);

  static final _subscriptions =
      Map<WidgetsBindingObserver, HomeWidgetLifecycle>.identity();
  static Object? _host;
  static int _homeRevision = 0;

  static void attachHome(Object host) => _host = host;
  static void detachHome(Object host) {
    if (identical(_host, host)) _host = null;
  }

  static void homeIntent() => _homeRevision++;

  static void addObserver(
    WidgetsBindingObserver observer, {
    bool Function()? needsFocusLoss,
  }) {
    if (_subscriptions.containsKey(observer)) return;
    final binding = WidgetsBinding.instance;
    final subscription = HomeWidgetLifecycle._(
      observer,
      binding.lifecycleState,
      needsFocusLoss,
    );
    _subscriptions[observer] = subscription;
    binding.addObserver(subscription);
  }

  static void removeObserver(WidgetsBindingObserver observer) {
    final subscription = _subscriptions.remove(observer);
    if (subscription != null) {
      WidgetsBinding.instance.removeObserver(subscription);
    }
  }

  final WidgetsBindingObserver _observer;
  final bool Function()? _needsFocusLoss;
  AppLifecycleState? _previous;
  int? _inactiveRevision;

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final previous = _previous;
    _previous = state;
    if (state == AppLifecycleState.inactive &&
        _host != null &&
        !(_needsFocusLoss?.call() ?? false) &&
        (previous == null || previous == AppLifecycleState.resumed)) {
      _inactiveRevision = _homeRevision;
      return;
    }

    final revision = _inactiveRevision;
    _inactiveRevision = null;
    if (revision != null) {
      if (state == AppLifecycleState.resumed && revision != _homeRevision) {
        return;
      }
      _observer.didChangeAppLifecycleState(AppLifecycleState.inactive);
    }
    _observer.didChangeAppLifecycleState(state);
  }
}
