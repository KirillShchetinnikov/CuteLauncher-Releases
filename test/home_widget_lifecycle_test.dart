import 'package:flauncher/home_widget_lifecycle.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

class _Observer with WidgetsBindingObserver {
  final states = <AppLifecycleState>[];

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) => states.add(state);
}

void main() {
  testWidgets('only coalesces HOME while the same launcher stayed visible', (
    tester,
  ) async {
    final binding = tester.binding;
    final host = Object();
    final observer = _Observer();
    final raw = _Observer();
    binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    binding.addObserver(raw);
    HomeWidgetLifecycle.attachHome(host);
    HomeWidgetLifecycle.addObserver(observer);
    addTearDown(() {
      HomeWidgetLifecycle.removeObserver(observer);
      HomeWidgetLifecycle.detachHome(host);
      binding.removeObserver(raw);
    });

    for (var i = 0; i < 3; i++) {
      binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
      HomeWidgetLifecycle.homeIntent();
      binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    }
    expect(observer.states, isEmpty);
    expect(raw.states, hasLength(6));

    // A system dialog returning focus still delivers its permission recheck.
    binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    expect(observer.states, [
      AppLifecycleState.inactive,
      AppLifecycleState.resumed,
    ]);

    observer.states.clear();
    raw.states.clear();
    for (final state in [
      AppLifecycleState.inactive,
      AppLifecycleState.hidden,
      AppLifecycleState.paused,
      AppLifecycleState.hidden,
      AppLifecycleState.inactive,
    ]) {
      binding.handleAppLifecycleStateChanged(state);
    }
    HomeWidgetLifecycle.homeIntent();
    binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    expect(observer.states, raw.states);
    expect(observer.states, contains(AppLifecycleState.paused));

    final newcomer = _Observer();
    binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    HomeWidgetLifecycle.addObserver(newcomer);
    HomeWidgetLifecycle.addObserver(newcomer);
    HomeWidgetLifecycle.homeIntent();
    binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    expect(newcomer.states, [AppLifecycleState.resumed]);
    HomeWidgetLifecycle.removeObserver(newcomer);
    binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    expect(newcomer.states, [AppLifecycleState.resumed]);
  });
}
