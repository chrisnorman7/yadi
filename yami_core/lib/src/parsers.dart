/// Parse a [Duration] instance from [input].
Duration parseDuration(String input) {
  final pattern = RegExp(r'^(\d+)(d|h|ms|m|s|us)$');
  final values = <String, int>{};

  for (final part in input.trim().split(RegExp(r'\s+'))) {
    final match = pattern.firstMatch(part);

    if (match == null) {
      throw FormatException('Invalid duration component: $part', input);
    }

    final value = int.parse(match.group(1)!);
    final unit = match.group(2)!;

    if (values.containsKey(unit)) {
      throw FormatException('Duplicate duration unit: $unit', input);
    }

    values[unit] = value;
  }

  return Duration(
    days: values['d'] ?? 0,
    hours: values['h'] ?? 0,
    minutes: values['m'] ?? 0,
    seconds: values['s'] ?? 0,
    milliseconds: values['ms'] ?? 0,
    microseconds: values['us'] ?? 0,
  );
}

/// Dump [duration] to a string which can be read by [parseDuration].
///
/// Components which are zero are omitted, so `Duration(minutes: 1, seconds:
/// 30)` becomes `1m 30s`. [Duration.zero] is dumped as `0s`.
///
/// Negative durations cannot be represented, so [ArgumentError] will be thrown
/// if [duration] is negative.
String dumpDuration(Duration duration) {
  if (duration.isNegative) {
    throw ArgumentError.value(
      duration,
      'duration',
      'Negative durations cannot be dumped.',
    );
  }
  final parts = <String>[];
  void add(int value, String unit) {
    if (value != 0) {
      parts.add('$value$unit');
    }
  }

  add(duration.inDays, 'd');
  add(duration.inHours.remainder(Duration.hoursPerDay), 'h');
  add(duration.inMinutes.remainder(Duration.minutesPerHour), 'm');
  add(duration.inSeconds.remainder(Duration.secondsPerMinute), 's');
  add(duration.inMilliseconds.remainder(Duration.millisecondsPerSecond), 'ms');
  add(
    duration.inMicroseconds.remainder(Duration.microsecondsPerMillisecond),
    'us',
  );
  return parts.isEmpty ? '0s' : parts.join(' ');
}
