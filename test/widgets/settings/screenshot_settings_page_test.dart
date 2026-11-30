import 'dart:async';

import 'package:flauncher/l10n/app_localizations.dart';
import 'package:flauncher/providers/settings_service.dart';
import 'package:flauncher/widgets/action_notice.dart';
import 'package:flauncher/widgets/settings/local_file_browser.dart';
import 'package:flauncher/widgets/settings/screenshot_settings_page.dart';
import 'package:flauncher/widgets/settings/settings_choice_tile.dart';
import 'package:flauncher/widgets/settings/settings_destinations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets(
    'screenshot settings preserve the folder and delay across visits',
    (tester) async {
      const screenshotChannel = MethodChannel('cutelauncher/remote_mappings');
      const filesChannel = MethodChannel('me.efesser.flauncher/method');
      const downloads = '/sdcard/Download';
      const pictures = '/sdcard/Download/My screenshots';
      var configuration = <String, Object>{'folder': downloads, 'delay': 0};
      final captures = <Completer<void>>[];
      final fileCalls = <String>[];
      final messenger =
          TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
      messenger.setMockMethodCallHandler(screenshotChannel, (call) async {
        if (call.method == 'takeScreenshot') {
          final capture = Completer<void>();
          captures.add(capture);
          await capture.future;
          return null;
        }
        if (call.method == 'saveScreenshotSettings') {
          final update = Map<String, Object>.from(call.arguments as Map);
          if ((update['folder'] as String).startsWith('/data')) {
            throw PlatformException(code: 'invalid_argument');
          }
          configuration = update;
        } else {
          expect(call.method, 'screenshotInfo');
        }
        return configuration;
      });
      messenger.setMockMethodCallHandler(filesChannel, (call) async {
        if (call.method == 'setNotificationPopupPresentation') return null;
        fileCalls.add(call.method);
        if (call.method == 'requestFileStorage') return true;
        expect(call.method, 'browseLocalFiles');
        final args = call.arguments as Map;
        expect(args['kind'], 'folder');
        final path = args['path'] as String;
        return {
          'path': path,
          'uri': Uri.file(path, windows: false).toString(),
          'parent': path == pictures ? downloads : '',
          'folders': [
            if (path == downloads) {'name': 'My screenshots', 'path': pictures},
          ],
          'files': [],
        };
      });
      addTearDown(() {
        messenger.setMockMethodCallHandler(screenshotChannel, null);
        messenger.setMockMethodCallHandler(filesChannel, null);
      });
      SharedPreferences.setMockInitialValues({});
      final settings = SettingsService(await SharedPreferences.getInstance());
      addTearDown(settings.dispose);
      await settings.setFileManagerPreference(FileManagerPreference.external);
      await tester.pumpWidget(
        ChangeNotifierProvider.value(
          value: settings,
          child: const MaterialApp(
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            builder: _noticeHost,
            home: Scaffold(
              body: Center(
                child: SizedBox(width: 340, child: LauncherFunctionsPage()),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      final l = AppLocalizations.of(
        tester.element(find.byType(LauncherFunctionsPage)),
      )!;
      Future<void> tap(String label) async {
        await tester.tap(find.text(label));
        await tester.pumpAndSettle();
      }

      await tap(l.remoteMappingScreenshot);
      expect(find.text(downloads), findsOneWidget);
      // Entry puts the direct action in focus even without a mapped key.
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      expect(captures, hasLength(1));
      captures.single.completeError(PlatformException(code: 'unavailable'));
      await tester.pumpAndSettle();
      expect(find.text(l.screenshotCaptureFailed), findsOneWidget);
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pump();
      expect(captures, hasLength(2));
      captures.last.complete();
      await tester.pumpAndSettle();
      expect(find.text(l.memorySeconds(0)), findsOneWidget);
      final tile = tester.widget<SettingsChoiceTile<int>>(
        find.byType(SettingsChoiceTile<int>),
      );
      expect(tile.options, [0, 1, 2, 3, 5, 10, 15, 30]);
      await tap(l.screenshotDelay);
      await tester.ensureVisible(find.text(l.memorySeconds(15)));
      await tap(l.memorySeconds(15));
      expect(configuration['delay'], 15);

      await tap(l.slideshowBrowseFolders);
      expect(find.byType(LocalFileBrowser), findsOneWidget);
      expect(fileCalls, ['requestFileStorage', 'browseLocalFiles']);
      await tap('My screenshots');
      await tap(l.slideshowUseFolder);
      expect(configuration, {'folder': pictures, 'delay': 15});

      await tap(l.slideshowEnterFolderPath);
      await tester.enterText(find.byType(TextField), '/data/app');
      await tap(
        MaterialLocalizations.of(tester.element(find.byType(TextField)))
            .okButtonLabel,
      );
      expect(find.text(l.slideshowFolderUnavailable), findsOneWidget);
      expect(configuration['folder'], pictures);

      await tap(l.slideshowEnterFolderPath);
      await tester.enterText(find.byType(TextField), '/sdcard/Pictures');
      await tap(
        MaterialLocalizations.of(tester.element(find.byType(TextField)))
            .okButtonLabel,
      );
      expect(configuration, {'folder': '/sdcard/Pictures', 'delay': 15});
      expect(find.text('/sdcard/Pictures'), findsOneWidget);
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(find.byType(ScreenshotSettingsPage), findsNothing);
      await tap(l.remoteMappingScreenshot);
      expect(find.text('/sdcard/Pictures'), findsOneWidget);
      expect(find.text(l.memorySeconds(15)), findsOneWidget);
      await tester.pump(const Duration(seconds: 6));
      await tester.pumpAndSettle();
    },
  );
}

Widget _noticeHost(BuildContext context, Widget? child) =>
    ActionNoticeHost(child: child!);
