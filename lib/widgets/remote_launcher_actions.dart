import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../diagnostics_report.dart';
import '../diagnostics_store.dart';
import '../l10n/app_localizations.dart';
import '../providers/update_service.dart';
import 'action_notice.dart';
import 'settings/diagnostics_page.dart';
import 'settings/updates_page.dart';

Future<Map<String, String>> handleRemoteLauncherAction(
  String action, {
  required BuildContext providerContext,
  required BuildContext? Function() noticeContext,
}) async {
  final binding = WidgetsBinding.instance;
  if (noticeContext() == null || action == 'launcher_update') {
    binding.ensureVisualUpdate();
    await binding.endOfFrame;
  }
  final context = noticeContext();
  if (context == null || !context.mounted || !providerContext.mounted) {
    return {'status': 'unavailable'};
  }
  final l = AppLocalizations.of(context)!;

  Map<String, String> result(
    String status, [
    String? message,
    bool error = false,
  ]) {
    if (message == null) return {'status': status};
    if (context.mounted &&
        binding.lifecycleState == AppLifecycleState.resumed) {
      showActionNotice(context, message, error: error);
      return {'status': status};
    }
    return {'status': status, 'notice': message};
  }

  switch (action) {
    case 'diagnostics_toggle':
      if (diagnosticsReportBusy || diagnosticsStartPending) return result('busy');
      final state = DiagnosticsStore.instance.recording.value;
      String? savedPath;
      if (state != DiagnosticRecordingState.idle) {
        try {
          savedPath = await finishAndSaveDiagnostics(
            () => collectLauncherDiagnostics(providerContext, extended: true),
          );
          if (savedPath == null) return result('idle');
          if (state == DiagnosticRecordingState.recording) {
            return result('success', l.fileBrowserSavedTo(savedPath));
          }
        } catch (_) {
          return result('blocked', l.diagnosticsSaveFailed, true);
        }
      }
      try {
        await startDiagnosticsRecording();
        final active = l.diagnosticsRecordingActive;
        return result(
          'success',
          savedPath == null ? active : '${l.fileBrowserSavedTo(savedPath)}\n$active',
        );
      } catch (_) {
        return result('blocked', l.diagnosticsRecordingFailed, true);
      }
    case 'launcher_update':
      final service = providerContext.read<UpdateService?>();
      if (service == null) return result('unavailable');
      if (!service.initialized) await service.startup;
      if (!context.mounted || service.isDisposed) return result('idle');
      if (service.fromPlay) return result('blocked', l.updatePlayOnly);
      final install = service.release != null;
      final existingCheck = service.activeCheck;
      if (existingCheck != null) {
        await showUpdateProgress(context, service, existingCheck);
        if (!context.mounted || service.isDisposed) return result('idle');
      }
      if (service.busy) return result('busy');
      if (install && service.release != null) {
        await showUpdateProgress(
          context,
          service,
          service.downloadAndInstall(),
        );
        if (service.installStatus == 'permission') {
          return result('blocked', l.updatePermission);
        }
        if (service.failed) {
          return result('blocked', updateFailureMessage(l, service), true);
        }
        return result('success');
      }
      if (existingCheck == null) {
        await showUpdateProgress(
          context,
          service,
          service.check(force: true, notify: false),
        );
      }
      if (service.failed || !service.checked) {
        return result('blocked', l.updateCheckFailed, true);
      }
      final version = service.availableVersion;
      return result(
        'success',
        version == null
            ? l.updateNoRelease
            : l.remoteMappingUpdateFound(displayAppVersion(version)),
      );
    default:
      throw MissingPluginException('Unknown launcher action');
  }
}
