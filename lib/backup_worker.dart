import 'dart:convert';
import 'dart:io';
import 'dart:isolate';
import 'backup_assets.dart';
import 'backup_sync.dart';
import 'image_limits.dart';

// Top-level entry points deliberately capture only sendable document data,
// never service instances, channels, preferences, or database connections.
Future<Map<String, dynamic>> readBackupJson(String file) => Isolate.run(() async {
  final bytes = await readBoundedImage(File(file).openRead(), limit: maximumBackupBytes);
  return Map<String, dynamic>.from(jsonDecode(utf8.decode(bytes)) as Map);
});

Future<void> writeBackupJson(String file, Object? document) => Isolate.run(() async {
  await File(file).writeAsString(jsonEncode(document), flush: true);
});

Future<void> writeSharedBackupJson(String file, BackupSyncDocument document) =>
    Isolate.run(() async {
      final payload = document.toJson();
      BackupSyncDocument.parse(payload);
      await File(file).writeAsString(jsonEncode(payload), flush: true);
    });

Future<String> fingerprintBackup(Object? document) =>
    Isolate.run(() => backupFingerprint(document));

Future<BackupSyncDocument> captureBackup(Map<String, dynamic> data,
    BackupSyncDocument? baseline, String device, DateTime now, Map<String, int> times) =>
    Isolate.run(() => BackupSyncDocument.capture(data, baseline, device, now, changedTimes: times));

Future<BackupSyncDocument> mergeBackup(
  BackupSyncDocument local,
  Map<String, dynamic> remote,
) => Isolate.run(() => local.merge(BackupSyncDocument.parse(remote)));

Future<BackupSyncDocument> mergeSharedBackup(
  BackupSyncDocument shared,
  BackupSyncDocument local,
) => Isolate.run(
  () => shared
      .merge(BackupSyncDocument.parse(local.toJson()), partial: true)
      .withSharedPolicy(),
);

Future<BackupSyncDocument> mergeSharedIntoLocal(
  BackupSyncDocument local,
  BackupSyncDocument shared,
) => Isolate.run(() => local.merge(shared).preserveLocalGroups(local));

Future<(BackupSyncDocument, Map<String, dynamic>?)> mergeRemoteBackup(
  BackupSyncDocument local,
  Map<String, dynamic> remote,
  bool own,
) => Isolate.run(() {
  final document = BackupSyncDocument.parse(remote);
  return (
    local.merge(document, partial: true),
    own ? document.revisions : null,
  );
});

Future<BackupSyncDocument> resumeBackup(
  BackupSyncDocument local,
  BackupSyncDocument remote,
  Map<String, dynamic> common,
  BackupSyncResumeChoice choice,
  String device,
) => Isolate.run(() => local.resumeWith(remote, common, choice, device));

Future<BackupSyncDocument> preserveBackupGroups(
  BackupSyncDocument merged,
  BackupSyncDocument original,
) => Isolate.run(() => merged.preserveLocalGroups(original));
