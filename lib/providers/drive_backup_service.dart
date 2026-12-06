import '../diagnostics_store.dart';

import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:flutter/widgets.dart';

import '../bridge_result.dart';
import '../cloud_account.dart';

class DriveBackupService extends ChangeNotifier with WidgetsBindingObserver {
  static const scope = 'https://www.googleapis.com/auth/drive.file';
  static const yandexScope = 'cloud_api:disk.app_folder';
  final bool yandex;
  String get accountScope => yandex ? yandexScope : scope;
  BridgeChannel get _channel => BridgeChannel(
    yandex ? 'cutelauncher/yandex_account' : 'cutelauncher/drive_account',
  );
  final String profile;
  final bool previewAuthorization;
  Map<String, Object?>? _pendingAccount;
  bool get hasPendingAccount => _pendingAccount != null;
  Future<T?> _invoke<T>(String method, [Map<String, Object?>? arguments]) =>
      _channel.invokeMethod<T>(method, {...?arguments, 'profile': profile});
  final HttpClient Function() clientFactory;
  String clientId = '', clientSecret = '', code = '', verificationUrl = '';
  String? _refreshToken, _accessToken;
  String? _connectionId;
  DateTime _expires = DateTime(1970);
  bool busy = false, configured = false, failed = false;
  String? failureCode;
  int _generation = 0;
  bool _disposed = false;
  Timer? _pollTimer;
  HttpClient? _client;
  DriveBackupService({
    HttpClient Function()? clientFactory,
    this.profile = 'default',
    this.yandex = false,
    this.previewAuthorization = false,
  }) : clientFactory = clientFactory ?? HttpClient.new {
    WidgetsBinding.instance.addObserver(this);
  }
  void _notify() {
    if (!_disposed) notifyListeners();
  }

  Future<void> refreshAccount() async {
    final generation = _generation;
    final data = await _invoke<Map>('read')
        .timeout(const Duration(seconds: 10));
    if (_disposed || generation != _generation) return;
    var nextId = '', nextSecret = '';
    String? nextRefreshToken;
    if (data != null) {
      nextId = data['clientId'] as String;
      final payload = jsonDecode(data['payload'] as String) as Map;
      nextSecret = payload['clientSecret'] as String;
      if (yandex) _connectionId = payload['connectionId'] as String;
      if (payload['scope'] == accountScope) {
        nextRefreshToken = payload['refreshToken'] as String;
      }
    }
    if (clientId != nextId ||
        clientSecret != nextSecret ||
        _refreshToken != nextRefreshToken) {
      _accessToken = null;
      _expires = DateTime(1970);
    }
    clientId = nextId;
    clientSecret = nextSecret;
    _refreshToken = nextRefreshToken;
    configured = nextRefreshToken != null;
    _notify();
  }

  Future<Map<String, dynamic>> _oauth(
    String endpoint,
    Map<String, String> fields,
  ) async {
    final client = clientFactory()
      ..connectionTimeout = const Duration(seconds: 8);
    _client = client;
    try {
      return await (() async {
        final request = await client.postUrl(
          Uri.https(
            yandex ? 'oauth.yandex.ru' : 'oauth2.googleapis.com',
            endpoint,
          ),
        );
        request.followRedirects = false;
        request.headers.contentType = ContentType(
          'application',
          'x-www-form-urlencoded',
        );
        request.write(
          fields.entries
              .map(
                (e) =>
                    '${Uri.encodeQueryComponent(e.key)}=${Uri.encodeQueryComponent(e.value)}',
              )
              .join('&'),
        );
        final response = await request.close();
        final bytes = <int>[];
        await for (final chunk in response) {
          bytes.addAll(chunk);
          if (bytes.length > 65536) throw const CloudBackupException('size');
        }
        if (response.statusCode >= 300 && response.statusCode < 400) {
          throw CloudBackupException(
            'redirect',
            httpStatus: response.statusCode,
          );
        }
        final result = Map<String, dynamic>.from(
          jsonDecode(utf8.decode(bytes)) as Map,
        );
        final error = result['error'];
        if (error != null &&
            error != 'authorization_pending' &&
            error != 'slow_down') {
          throw CloudBackupException(switch (error) {
            'invalid_client' ||
            'unauthorized_client' ||
            'invalid_request' => 'configuration',
            'access_denied' || 'invalid_grant' => 'authorization',
            'expired_token' => 'expired',
            _ => 'response',
          }, httpStatus: response.statusCode);
        }
        return result;
      })().timeout(const Duration(seconds: 30));
    } finally {
      client.close(force: true);
      if (identical(_client, client)) _client = null;
    }
  }

  Future<void> connect(String id, String secret) async {
    cancel();
    _pendingAccount = null;
    id = id.trim();
    secret = secret.trim();
    failed = false;
    failureCode = null;
    if (id.isEmpty ||
        id.length > 256 ||
        secret.isEmpty ||
        secret.length > 256) {
      failed = true;
      failureCode = 'configuration';
      _notify();
      throw const CloudBackupException('configuration');
    }
    final generation = _generation;
    busy = true;
    failed = false;
    _notify();
    try {
      final result = await _oauth('/device/code', {
        'client_id': id,
        'scope': accountScope,
      });
      if (_disposed || generation != _generation) return;
      if (result['device_code'] is! String ||
          result['user_code'] is! String ||
          result['verification_url'] is! String ||
          result['expires_in'] is! int) {
        throw const CloudBackupException('response');
      }
      code = result['user_code'] as String;
      verificationUrl = result['verification_url'] as String;
      if (yandex && verificationUrl != 'https://oauth.yandex.ru/device') {
        throw const CloudBackupException('response');
      }
      final deadline = DateTime.now().add(
        Duration(seconds: (result['expires_in'] as int).clamp(1, 3600)),
      );
      _notify();
      _poll(
        id,
        secret,
        result['device_code'] as String,
        deadline,
        Duration(seconds: ((result['interval'] as int?) ?? 5).clamp(5, 60)),
        generation,
      );
    } catch (error, stack) {
      DiagnosticsStore.instance.recordException('driveConnect', error, stack);
      if (!_disposed && generation == _generation) {
        busy = false;
        code = '';
        verificationUrl = '';
        failed = true;
        failureCode = _failureCode(error);
        _notify();
      }
      rethrow;
    }
  }

  void _poll(
    String id,
    String secret,
    String deviceCode,
    DateTime deadline,
    Duration delay,
    int generation,
  ) {
    _pollTimer = Timer(delay, () async {
      if (_disposed || generation != _generation) return;
      try {
        if (DateTime.now().isAfter(deadline)) {
          throw const CloudBackupException('expired');
        }
        final result = await _oauth('/token', {
          'client_id': id,
          'client_secret': secret,
          (yandex ? 'code' : 'device_code'): deviceCode,
          'grant_type': yandex
              ? 'device_code'
              : 'urn:ietf:params:oauth:grant-type:device_code',
        });
        if (_disposed || generation != _generation) return;
        if (result['error'] == 'authorization_pending' ||
            result['error'] == 'slow_down') {
          _poll(
            id,
            secret,
            deviceCode,
            deadline,
            result['error'] == 'slow_down'
                ? delay + const Duration(seconds: 5)
                : delay,
            generation,
          );
          return;
        }
        if (yandex &&
            result['scope'] is String &&
            !(result['scope'] as String).split(' ').contains(accountScope)) {
          throw const CloudBackupException('authorization');
        }
        if (result['refresh_token'] is! String ||
            result['access_token'] is! String) {
          throw const CloudBackupException('response');
        }
        final connectionId = yandex
            ? List.generate(
                16,
                (_) => Random.secure()
                    .nextInt(256)
                    .toRadixString(16)
                    .padLeft(2, '0'),
              ).join()
            : null;
        final account = <String, Object?>{
          'clientId': id,
          'payload': jsonEncode({
            'clientSecret': secret,
            'refreshToken': result['refresh_token'],
            'scope': accountScope,
            if (yandex) 'connectionId': connectionId,
          }),
        };
        if (previewAuthorization) {
          _pendingAccount = account;
        } else if (await _invoke<bool>('save', account) != true) {
          throw const CloudBackupException('storage');
        }
        if (_disposed || generation != _generation) return;
        _connectionId = connectionId;
        clientId = id;
        clientSecret = secret;
        _refreshToken = result['refresh_token'] as String;
        _accessToken = result['access_token'] as String;
        _expires = DateTime.now().add(
          Duration(seconds: (result['expires_in'] as int?) ?? 3600),
        );
        configured = true;
        busy = false;
        code = '';
        verificationUrl = '';
        _notify();
      } catch (error, stack) {
        DiagnosticsStore.instance.recordException('driveConnect', error, stack);
        if (!_disposed && generation == _generation) {
          busy = false;
          failed = true;
          failureCode = _failureCode(error);
          code = '';
          verificationUrl = '';
          _notify();
        }
      }
    });
  }

  Future<String> authorization() async {
    if (_disposed) throw const CloudBackupException('cancelled');
    if (busy) throw const CloudBackupException('busy');
    if (_accessToken != null &&
        DateTime.now().isBefore(
          _expires.subtract(const Duration(minutes: 1)),
        )) {
      return '${yandex ? 'OAuth' : 'Bearer'} $_accessToken';
    }
    if (_refreshToken == null) await refreshAccount();
    if (!configured) throw const CloudBackupException('configuration');
    final generation = _generation;
    final id = clientId, secret = clientSecret, refreshToken = _refreshToken;
    final result = await _oauth('/token', {
      'client_id': id,
      'client_secret': secret,
      'refresh_token': refreshToken!,
      'grant_type': 'refresh_token',
    });
    if (_disposed ||
        generation != _generation ||
        id != clientId ||
        secret != clientSecret ||
        refreshToken != _refreshToken) {
      throw const CloudBackupException('cancelled');
    }
    if (result['access_token'] is! String) {
      throw const CloudBackupException('authorization');
    }
    if (yandex && result['refresh_token'] is String) {
      final next = result['refresh_token'] as String;
      final rotated = <String, Object?>{
        'clientId': id,
        'payload': jsonEncode({
          'clientSecret': secret,
          'refreshToken': next,
          'scope': accountScope,
          'connectionId': _connectionId,
        }),
      };
      if (hasPendingAccount) {
        _pendingAccount = rotated;
      } else if (await _invoke<bool>('save', rotated) != true) {
        throw const CloudBackupException('storage');
      }
      if (_disposed || generation != _generation) {
        throw const CloudBackupException('cancelled');
      }
      _refreshToken = next;
    }
    _accessToken = result['access_token'] as String;
    _expires = DateTime.now().add(
      Duration(seconds: (result['expires_in'] as int?) ?? 3600),
    );
    return '${yandex ? 'OAuth' : 'Bearer'} $_accessToken';
  }

  static String _failureCode(Object error) => switch (error) {
    CloudBackupException(:final code) => code,
    TimeoutException() => 'timeout',
    SocketException() => 'network',
    _ => 'unknown',
  };
  Future<void> savePendingAccount() async {
    final account = _pendingAccount;
    if (account == null) throw const CloudBackupException('configuration');
    if (await _invoke<bool>('save', account) != true) {
      throw const CloudBackupException('storage');
    }
    _pendingAccount = null;
  }

  void cancel() {
    _generation++;
    if (!previewAuthorization) {
      unawaited(_invoke<bool>('invalidate').catchError((_) => false));
    }
    _pollTimer?.cancel();
    _client?.close(force: true);
    busy = false;
    code = '';
    verificationUrl = '';
    _notify();
  }

  Future<void> disconnect() async {
    cancel();
    if (await _invoke<bool>('disconnect') != true) {
      throw const CloudBackupException('storage');
    }
    configured = false;
    _refreshToken = null;
    _accessToken = null;
    clientId = '';
    clientSecret = '';
    _notify();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.detached) {
      cancel();
    }
  }

  @override
  void dispose() {
    _disposed = true;
    cancel();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }
}
