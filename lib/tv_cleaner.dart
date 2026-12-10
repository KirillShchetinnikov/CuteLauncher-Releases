import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';

import 'bridge_result.dart';
import 'diagnostics_report.dart';
import 'document_files.dart';

final _packageId = RegExp(r'^[A-Za-z][A-Za-z0-9_]*(\.[A-Za-z0-9_]+)+$');
bool cleanerPackageId(String value) =>
    value.length <= 220 && (value == 'android' || _packageId.hasMatch(value));

/// Files contain identifiers, never shell commands. Unknown JSON formats fail closed.
List<String> parseDisableList(String source) {
  if (utf8.encode(source).length > 256 * 1024) {
    throw const FormatException('List too large');
  }
  source = source.replaceFirst(RegExp('^\uFEFF'), '').trim();
  Iterable<dynamic> values;
  if (source.startsWith('{')) {
    final decoded = jsonDecode(source);
    if (decoded is! Map ||
        decoded['schemaVersion'] != 1 ||
        decoded['reportType'] != 'tvDisableList' ||
        decoded['packages'] is! List) {
      throw const FormatException('Invalid list schema');
    }
    values = decoded['packages'] as List;
  } else {
    values = const LineSplitter()
        .convert(source)
        .map((line) => line.split('#').first.trim())
        .where((line) => line.isNotEmpty);
  }
  final packages = <String>{};
  for (final value in values) {
    if (value is! String || !cleanerPackageId(value)) {
      throw const FormatException('Expected package identifiers');
    }
    packages.add(value);
  }
  if (packages.isEmpty || packages.length > 500) {
    throw const FormatException('Invalid package count');
  }
  return packages.toList()..sort();
}

Map<String, Object?> disabledList(Map<String, dynamic> report) => {
  'schemaVersion': 1,
  'reportType': 'tvDisableList',
  'capturedAt': DateTime.now().toUtc().toIso8601String(),
  'identity': report['identity'],
  'verification': 'observedOnly',
  'reportPurpose': 'disabledApplicationsReport',
  'baselineCreatedAt': report['baselineCreatedAt'],
  'managerChangedCount': report['pendingRestore'],
  'applications': (report['packages'] as List)
      .whereType<Map>()
      .where(
        (row) =>
            row['enabled'] == false ||
            [2, 3, 4].contains(row['enabledSetting']),
      )
      .map((row) => Map<String, dynamic>.from(row))
      .toList(),
  'packages':
      (report['packages'] as List)
          .whereType<Map>()
          .where(
            (row) =>
                row['enabled'] == false ||
                [2, 3, 4].contains(row['enabledSetting']),
          )
          .map((row) => row['package'] as String)
          .toList()
        ..sort(),
};

enum CleanerAppKind { user, preinstalled, system }

CleanerAppKind cleanerAppKind(Map app, Map? description) {
  if (app['system'] == false) return CleanerAppKind.user;
  return description?['category'] == 'preinstalled'
      ? CleanerAppKind.preinstalled
      : CleanerAppKind.system;
}

class TvCleanerClient {
  final Future<Directory> Function() _inventoryDirectory;
  TvCleanerClient({Future<Directory> Function()? inventoryDirectory})
    : _inventoryDirectory =
          inventoryDirectory ?? getApplicationSupportDirectory;

  Future<File> _inventoryFile() async =>
      File('${(await _inventoryDirectory()).path}/tv-cleaner-inventory.json');

  /// Display cache only; never used as a recovery journal or mutation authority.
  Future<Map<String, dynamic>?> loadInventory() async {
    try {
      final file = await _inventoryFile();
      if (!await file.exists() || await file.length() > 4 * 1024 * 1024) {
        return null;
      }
      final value = jsonDecode(await file.readAsString());
      if (value is! Map<String, dynamic> ||
          value['schemaVersion'] != 1 ||
          value['reportType'] != 'tvCleanerInventory' ||
          value['status'] != 'success' ||
          value['identity'] is! Map ||
          value['identity']['fingerprint'] is! String ||
          value['packages'] is! List ||
          (value['packages'] as List).isEmpty ||
          (value['packages'] as List).length > 2000 ||
          value['snapshotSaved'] is! bool ||
          value['pendingRestore'] is! int ||
          value['snapshot'] is! String ||
          !(value['packages'] as List).every(
            (app) =>
                app is Map &&
                app['package'] is String &&
                cleanerPackageId(app['package']) &&
                app['name'] is String &&
                app['enabled'] is bool &&
                app['system'] is bool &&
                app['protected'] is bool,
          )) {
        return null;
      }
      return value;
    } catch (_) {
      return null;
    }
  }

  Future<void> saveInventory(Map<String, dynamic> report) async {
    final file = await _inventoryFile();
    await file.parent.create(recursive: true);
    final temporary = File('${file.path}.tmp');
    await temporary.writeAsString(jsonEncode(report), flush: true);
    await temporary.rename(file.path);
  }

  Future<void> clearInventory() async {
    final file = await _inventoryFile();
    if (await file.exists()) await file.delete();
  }

  Future<Map<String, dynamic>> catalog(String path) async =>
      jsonDecode(await rootBundle.loadString(path)) as Map<String, dynamic>;
  static const channel = BridgeChannel('cutelauncher/adb');
  Future<Map<String, dynamic>> call(
    String action, {
    List<String>? packages,
    bool? enable,
    String? stateId,
    String? stateName,
    String? listName,
    String? listScope,
  }) async {
    final info = await channel.invokeMapMethod<String, dynamic>('info');
    final result = await channel.invokeMapMethod<String, dynamic>('action', {
      'action': action,
      'port': info?['port'] ?? 5555,
      'tls': false,
      'packages': ?packages,
      'enable': ?enable,
      'stateId': ?stateId,
      'stateName': ?stateName,
      'listName': ?listName,
      'listScope': ?listScope,
    });
    if (result == null) throw const FormatException('Missing result');
    return result;
  }

  String importedFileName = '';
  Future<String?> importFile({Future<Map?> Function()? picker}) async {
    importedFileName = '';
    final selected = picker != null
        ? await picker()
        : await const BridgeChannel('me.efesser.flauncher/method')
              .invokeMethod<Map>('pickCleanerListDocument');
    if (selected == null) return null;
    importedFileName = selected['name'] as String? ?? '';
    final path = selected['path'] as String;
    final file = File(path);
    try {
      if (await file.length() > 256 * 1024) {
        throw const FormatException('List too large');
      }
      return await file.readAsString();
    } finally {
      await file.delete();
    }
  }

  Future<String?> export(
    Map<String, dynamic> value,
    String kind, {
    DocumentExporter? exporter,
  }) async {
    if (!['apps', 'disabled', 'restore', 'state'].contains(kind)) {
      throw ArgumentError.value(kind);
    }
    if (kind != 'state') {
      return saveDiagnosticsReport(value, kind: kind, exporter: exporter);
    }
    final dir = await (await getTemporaryDirectory()).createTemp('tv-cleaner-');
    try {
      final file = File('${dir.path}/report.json');
      await file.writeAsString(
        const JsonEncoder.withIndent('  ').convert(value),
      );
      return await (exporter ?? DocumentFiles.saveDiagnostics)(
        file,
        name:
            'cutelauncher_${kind}_${DateTime.now().millisecondsSinceEpoch}.json',
      );
    } finally {
      await dir.delete(recursive: true);
    }
  }

  /// Only GitHub data; bounded responses, HTTPS, no redirects, credentials or scripts.
  Future<String> github(Uri uri) async {
    if (uri.scheme != 'https' ||
        !['api.github.com', 'raw.githubusercontent.com'].contains(uri.host) ||
        uri.userInfo.isNotEmpty ||
        uri.port != 443) {
      throw ArgumentError('Invalid source');
    }
    final client = HttpClient()
      ..connectionTimeout = const Duration(seconds: 10);
    try {
      return await (() async {
        final request = await client.getUrl(uri);
        request.followRedirects = false;
        request.headers.set('User-Agent', 'CuteLauncher-TV-Catalog');
        final response = await request.close();
        if (response.statusCode != 200) {
          throw const HttpException('Catalog unavailable');
        }
        final bytes = <int>[];
        await for (final chunk in response) {
          bytes.addAll(chunk);
          if (bytes.length > 256 * 1024) {
            throw const FormatException('Catalog too large');
          }
        }
        return utf8.decode(bytes);
      })().timeout(const Duration(seconds: 20));
    } finally {
      client.close(force: true);
    }
  }
}
