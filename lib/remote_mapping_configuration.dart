typedef RemoteActionStep = ({String action, String target, num delaySeconds});

const remoteMediaKeyActions = [
  'media_play_pause',
  'media_play',
  'media_pause',
  'media_stop',
  'media_next',
  'media_previous',
  'media_rewind',
  'media_fast_forward',
  'media_record',
];

String? remoteAdbMediaKeyBase(String action) {
  if (!action.endsWith('_adb')) return null;
  final base = action.substring(0, action.length - 4);
  return remoteMediaKeyActions.contains(base) ? base : null;
}

final remotePausePresets = List<num>.unmodifiable([
  0.1, 0.3, 0.5,
  for (var seconds = 1; seconds <= 15; seconds++) seconds,
  for (var seconds = 20; seconds <= 120; seconds += 10) seconds,
]);

class RemoteMapping {
  static const maxSteps = 10;
  final List<RemoteActionStep> following;
  List<RemoteActionStep> get steps => [
    (action: action, target: target, delaySeconds: 0),
    ...following,
  ];
  List<RemoteActionStep> get editorSteps => [
    for (final step in steps) ...[
      if (step.delaySeconds > 0)
        (
          action: 'pause',
          target: step.delaySeconds.toString(),
          delaySeconds: 0,
        ),
      (action: step.action, target: step.target, delaySeconds: 0),
    ],
  ];

  // Older assignments can expand to 19 rows. Keep those pauses on the
  // following command when saving, so all ten original commands still fit.
  static List<RemoteActionStep> storageSteps(List<RemoteActionStep> rows) {
    if (rows.length <= maxSteps) return rows;
    final result = <RemoteActionStep>[];
    for (var i = 0; i < rows.length; i++) {
      final row = rows[i];
      if (result.isNotEmpty &&
          row.action == 'pause' &&
          i + 1 < rows.length &&
          rows[i + 1].action != 'pause') {
        final next = rows[++i];
        result.add((
          action: next.action,
          target: next.target,
          delaySeconds: num.parse(row.target),
        ));
      } else {
        result.add(row);
      }
    }
    return result;
  }

  final int keyCode;
  final bool enabled;
  final String action, target, trigger, name;
  String get slot => '$keyCode:$trigger';
  const RemoteMapping({
    required this.keyCode,
    this.enabled = true,
    this.following = const [],
    this.action = 'home',
    this.target = '',
    this.trigger = 'press',
    this.name = '',
  });
  factory RemoteMapping.fromMap(Map value) => RemoteMapping(
    name: value['name'] as String? ?? '',
    keyCode: value['keyCode'] as int,
    enabled: value['enabled'] as bool,
    action: value['action'] as String,
    target: value['target'] as String,
    following: [
      for (final step in value['following'] as List? ?? const [])
        (
          action: step['action'] as String,
          target: step['target'] as String,
          delaySeconds: step['delaySeconds'] as num,
        ),
    ],
    trigger: value['trigger'] as String? ?? 'press',
  );
  Map<String, dynamic> toMap() => {
    'name': name,
    'keyCode': keyCode,
    'enabled': enabled,
    'action': action,
    'target': target,
    'trigger': trigger,
    if (following.isNotEmpty)
      'following': [
        for (final step in following)
          {
            'action': step.action,
            'target': step.target,
            'delaySeconds': step.delaySeconds,
          },
      ],
  };
  RemoteMapping copyWith({
    bool? enabled,
    String? action,
    String? target,
    String? trigger,
  }) => RemoteMapping(
    keyCode: keyCode,
    following: following,
    name: name,
    enabled: enabled ?? this.enabled,
    action: action ?? this.action,
    target: target ?? this.target,
    trigger: trigger ?? this.trigger,
  );
}

String normalizeRemoteAdbScript(String source) => source
    .replaceFirst(RegExp(r'^\uFEFF'), '')
    .replaceAll(RegExp(r'\r\n?'), '\n')
    .replaceFirst(RegExp(r'^[ \t]*adb[ \t]+shell(?:[ \t]+|\n|$)'), '');

bool remoteAdbScriptValid(String script) =>
    script.trim().isNotEmpty &&
    script.length <= 4096 &&
    !RegExp(r'[\x00-\x08\x0b-\x1f\x7f-\x9f]').hasMatch(script);

String? remoteWebhookFromText(String source) {
  final value = source
      .replaceFirst(RegExp(r'^\uFEFF'), '')
      .replaceAll(RegExp(r'[\r\n\u0085\u2028\u2029]'), '')
      .trim();
  return remoteWebhookValid(value) ? value : null;
}

bool remoteWebhookValid(String value) {
  if (value.length > 4096 ||
      RegExp(r"\s").hasMatch(value) ||
      value.codeUnits.any((code) => code < 32 || code == 127)) {
    return false;
  }
  final uri = Uri.tryParse(value);
  if (uri == null ||
      uri.host.isEmpty ||
      uri.userInfo.isNotEmpty ||
      uri.hasFragment ||
      uri.path.isEmpty ||
      uri.port == 0 ||
      uri.port > 65535) {
    return false;
  }
  if (uri.scheme == 'https') return true;
  if (uri.scheme != 'http') return false;
  final host = uri.host.toLowerCase();
  if (host == 'localhost' || host.endsWith('.local') || host.endsWith('.lan')) {
    return true;
  }
  final parts = host.split('.').map(int.tryParse).toList();
  if (parts.length != 4 ||
      parts.any((value) => value == null || value < 0 || value > 255)) {
    return false;
  }
  return parts[0] == 10 ||
      parts[0] == 127 ||
      parts[0] == 192 && parts[1] == 168 ||
      parts[0] == 172 && (parts[1] ?? 0) >= 16 && (parts[1] ?? 0) <= 31;
}

class RemoteMappingConfiguration {
  final bool enabled;
  final List<RemoteMapping> bindings;
  final String volumeMode;
  final int volumePauseSeconds;
  const RemoteMappingConfiguration({
    this.enabled = false,
    this.bindings = const [],
    this.volumeMode = 'auto',
    this.volumePauseSeconds = 5,
  });
  RemoteMappingConfiguration copyWith({
    bool? enabled,
    String? volumeMode,
    int? volumePauseSeconds,
  }) => RemoteMappingConfiguration(
    enabled: enabled ?? this.enabled,
    bindings: bindings,
    volumeMode: volumeMode ?? this.volumeMode,
    volumePauseSeconds: volumePauseSeconds ?? this.volumePauseSeconds,
  );
  factory RemoteMappingConfiguration.fromMap(Map value) =>
      RemoteMappingConfiguration(
        enabled: value['enabled'] as bool,
        volumeMode: value['volumeMode'] as String? ?? 'auto',
        volumePauseSeconds: value['volumePauseSeconds'] as int? ?? 5,
        bindings: List.unmodifiable(
          (value['bindings'] as List).map(
            (entry) => RemoteMapping.fromMap(entry as Map),
          ),
        ),
      );
  Map<String, dynamic> toMap() => {
    'enabled': enabled,
    'bindings': bindings.map((value) => value.toMap()).toList(),
    'volumeMode': volumeMode,
    'volumePauseSeconds': volumePauseSeconds,
  };
  RemoteMappingConfiguration replace(RemoteMapping value) =>
      RemoteMappingConfiguration(
        enabled: enabled,
        volumeMode: volumeMode,
        volumePauseSeconds: volumePauseSeconds,
        bindings: [
          for (final old in bindings)
            if (old.slot != value.slot) old,
          value,
        ],
      );
  RemoteMappingConfiguration remove(int keyCode, [String trigger = 'press']) =>
      RemoteMappingConfiguration(
        enabled: enabled,
        volumeMode: volumeMode,
        volumePauseSeconds: volumePauseSeconds,
        bindings: bindings
            .where((value) => value.slot != '$keyCode:$trigger')
            .toList(),
      );
}
