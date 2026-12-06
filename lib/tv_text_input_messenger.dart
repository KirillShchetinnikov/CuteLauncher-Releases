import 'package:flutter/services.dart';

/// Flutter can request the keyboard for both focus and selection in one turn.
class TvTextInputMessenger extends BinaryMessenger {
  TvTextInputMessenger(this.delegate);

  final BinaryMessenger delegate;
  static const _channel = SystemChannels.textInput;
  static final _showLength = _channel.codec
      .encodeMethodCall(const MethodCall('TextInput.show'))
      .lengthInBytes;
  Future<ByteData?>? _show;

  @override
  Future<ByteData?>? send(String channel, ByteData? message) {
    if (channel == _channel.name &&
        message != null &&
        (_show != null || message.lengthInBytes == _showLength)) {
      switch (_channel.codec.decodeMethodCall(message).method) {
        case 'TextInput.show':
          return _show ??= _afterFocus(channel, message);
        case 'TextInput.hide':
        case 'TextInput.clearClient':
        case 'TextInput.setClient':
        case 'TextInput.setPlatformViewClient':
          _show = null;
      }
    }
    return delegate.send(channel, message);
  }

  Future<ByteData?> _afterFocus(String channel, ByteData message) {
    // Let this focus change attach the TV editor before asking Android to show it.
    late final Future<ByteData?> pending;
    pending = Future<ByteData?>.microtask(() {
      if (!identical(_show, pending)) return null;
      _show = null;
      return delegate.send(channel, message);
    });
    return pending;
  }

  @override
  void setMessageHandler(String channel, MessageHandler? handler) =>
      delegate.setMessageHandler(channel, handler);

  @override
  Future<void> handlePlatformMessage(
    String channel,
    ByteData? data,
    PlatformMessageResponseCallback? callback,
  ) => delegate.handlePlatformMessage(channel, data, callback); // ignore: deprecated_member_use
}
