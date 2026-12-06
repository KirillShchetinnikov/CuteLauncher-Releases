import 'package:flauncher/tv_text_input_messenger.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

MethodChannel useTvTextInput(WidgetTester tester) {
  const channel = SystemChannels.textInput;
  final tvChannel = OptionalMethodChannel(
    channel.name,
    channel.codec,
    TvTextInputMessenger(tester.binding.defaultBinaryMessenger),
  );
  TextInput.setChannel(tvChannel);
  addTearDown(() => TextInput.setChannel(channel));
  return tvChannel;
}
