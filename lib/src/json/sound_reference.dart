import 'package:json_annotation/json_annotation.dart';

part 'sound_reference.g.dart';

/// A reference t a sound.
@JsonSerializable()
class SoundReference {
  /// Create an instance.
  const SoundReference({required this.path, required this.volume});

  /// Create an instance from a JSON object.
  factory SoundReference.fromJson(Map<String, dynamic> json) =>
      _$SoundReferenceFromJson(json);

  /// Create an instance from [input].
  factory SoundReference.fromString(String input, {String separator = '|'}) {
    final parts = input.split(separator);
    if (parts.length > 2) {
      throw FormatException(input);
    }
    if (parts.first.isEmpty) {
      throw FormatException(parts.first);
    }
    if (parts.length == 1) {
      return SoundReference(path: parts.single, volume: 0.7);
    }
    final path = parts.first;
    final volume = int.parse(parts.last);
    return SoundReference(path: path, volume: volume / 100);
  }

  /// The path to the sound.
  final String path;

  /// The volume of the referenced sound.
  final double volume;

  /// Convert an instance to JSON.
  Map<String, dynamic> toJson() => _$SoundReferenceToJson(this);

  /// Provide a sensible hash code.
  @override
  int get hashCode => Object.hash(path, volume);

  /// Match sound references on [path] and [volume].
  @override
  bool operator ==(Object other) {
    if (other is SoundReference) {
      return other.path == path && other.volume == volume;
    }
    return super == other;
  }
}
