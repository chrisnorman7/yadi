import 'package:json_annotation/json_annotation.dart';
import 'package:yami_core/src/parsers.dart';

/// Converts a [Duration] to and from JSON, using [parseDuration] and
/// [dumpDuration].
class DurationConverter implements JsonConverter<Duration, String> {
  /// Create an instance.
  const DurationConverter();

  /// Parse [json] with [parseDuration].
  @override
  Duration fromJson(String json) => parseDuration(json);

  /// Dump [object] with [dumpDuration].
  @override
  String toJson(Duration object) => dumpDuration(object);
}

/// Converts a map of [Duration] values to and from JSON, using
/// [parseDuration] and [dumpDuration].
class DurationMapConverter
    implements JsonConverter<Map<String, Duration>, Map<String, dynamic>> {
  /// Create an instance.
  const DurationMapConverter();

  /// Parse the values of [json] with [parseDuration].
  @override
  Map<String, Duration> fromJson(Map<String, dynamic> json) =>
      json.map((key, value) => MapEntry(key, parseDuration(value as String)));

  /// Dump the values of [object] with [dumpDuration].
  @override
  Map<String, dynamic> toJson(Map<String, Duration> object) =>
      object.map((key, value) => MapEntry(key, dumpDuration(value)));
}
