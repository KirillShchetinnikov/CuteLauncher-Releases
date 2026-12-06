import 'dart:async';

import 'package:flauncher/l10n/app_localizations.dart';
import 'package:flauncher/widgets/app_name_dialog.dart';
import 'package:flauncher/widgets/remote_text_input.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/tv_text_input.dart';

void main() {
  testWidgets('closing or switching clients cancels only the pending show', (
    tester,
  ) async {
    final channel = useTvTextInput(tester);
    final calls = tester.testTextInput.log;
    await Future.wait([
      channel.invokeMethod<void>('TextInput.show'),
      channel.invokeMethod<void>('TextInput.hide'),
    ]);
    expect(calls.map((call) => call.method), ['TextInput.hide']);
    calls.clear();
    await Future.wait([
      channel.invokeMethod<void>('TextInput.show'),
      channel.invokeMethod<void>('TextInput.setClient', [
        2,
        <String, dynamic>{},
      ]),
      channel.invokeMethod<void>('TextInput.show'),
      channel.invokeMethod<void>('TextInput.show'),
    ]);
    expect(calls.map((call) => call.method), [
      'TextInput.setClient',
      'TextInput.show',
    ]);
  });

  testWidgets('opening the app name editor requests the keyboard once', (
    tester,
  ) async {
    useTvTextInput(tester);
    await tester.pumpWidget(
      const MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: Scaffold(
          body: AppNameDialog(initialName: 'TV', canRestoreSystemName: false),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(
      tester.testTextInput.log.where((c) => c.method == 'TextInput.show'),
      hasLength(1),
    );
    final initial = tester.testTextInput.log
        .firstWhere((c) => c.method == 'TextInput.setEditingState')
        .arguments as Map;
    expect([initial['selectionBase'], initial['selectionExtent']], [2, 2]);
    final field = tester.widget<EditableText>(find.byType(EditableText));
    expect(
      field.controller.selection,
      const TextSelection.collapsed(offset: 2),
    );
  });

  testWidgets(
    'floating IME receives remote keys and hidden IME restores traversal',
    (tester) async {
      final events = StreamController<bool>(sync: true);
      final editor = FocusNode();
      final save = FocusNode();
      final focusChanges = <bool>[];
      final keyboardChanges = <bool>[];
      addTearDown(() {
        editor.dispose();
        save.dispose();
        events.close();
      });
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Column(
              children: [
                RemoteTextInput(
                  imeVisibility: events.stream,
                  onEditorFocusChanged: focusChanges.add,
                  onKeyboardVisibilityChanged: keyboardChanges.add,
                  child: TextField(focusNode: editor, autofocus: true),
                ),
                TextButton(
                  focusNode: save,
                  onPressed: () {},
                  child: const Text('Save'),
                ),
              ],
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(focusChanges, [true]);
      Future<void> visibility(bool value) async {
        events.add(value);
        await tester.pump();
      }

      await visibility(true);
      expect(keyboardChanges, [true]);
      expect(tester.view.viewInsets.bottom, 0);
      for (final key in [
        LogicalKeyboardKey.arrowDown,
        LogicalKeyboardKey.arrowUp,
        LogicalKeyboardKey.arrowLeft,
        LogicalKeyboardKey.arrowRight,
        LogicalKeyboardKey.select,
        LogicalKeyboardKey.enter,
      ]) {
        expect(
          await tester.sendKeyEvent(key),
          isFalse,
          reason: '$key must reach Android',
        );
        await tester.pump();
        expect(editor.hasFocus, isTrue);
        expect(save.hasFocus, isFalse);
      }
      await visibility(false);
      await visibility(false);
      expect(keyboardChanges, [true, false]);
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pump();
      expect(save.hasFocus, isTrue);
      expect(focusChanges, [true, false]);
      editor.requestFocus();
      await tester.pump();
      expect(focusChanges, [true, false, true]);
      await tester.pumpWidget(const SizedBox());
      expect(focusChanges.last, isFalse);
    },
  );
}
