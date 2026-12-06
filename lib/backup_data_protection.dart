import 'dart:io';

import 'package:flutter/services.dart';

/// Raw channel: passwords and private paths must not enter diagnostic arguments.
class BackupDataProtection {
  static const _channel = MethodChannel('cutelauncher/native_sync');
  final String mode;
  final String? type, profile;
  final bool legacy;
  const BackupDataProtection(
    this.mode, {
    this.type,
    this.profile,
    this.legacy = true,
  });
  Map<String, Object?> get _scope => {
    'mode': mode,
    if (type != null) ...{'type': type, 'profile': profile, 'legacy': legacy},
  };
  Future<void> forget() => _channel.invokeMethod('forgetPassword', _scope);
  Future<bool> configured() async {
    try {
      return await _channel.invokeMethod<bool>('passwordInfo', {..._scope}) ??
          false;
    } on MissingPluginException {
      if (Platform.isAndroid) rethrow;
      return false;
    }
  }

  Future<void> setPassword(String password) =>
      _channel.invokeMethod('setPassword', {..._scope, 'password': password});
  Future<void> transform(File file, {required bool encrypt}) async {
    try {
      await _channel.invokeMethod(encrypt ? 'encryptFile' : 'decryptFile', {
        ..._scope,
        'path': file.path,
      });
    } on MissingPluginException {
      if (Platform.isAndroid) rethrow;
      /* Desktop tests use plain backup fixtures. */
    }
  }
}
