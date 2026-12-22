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
