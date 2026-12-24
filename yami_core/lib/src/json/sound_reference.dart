const _separator = '|';

/// A reference to a sound.
class SoundReference {
  /// Create an instance.
  const SoundReference({required this.path, required this.volume});

  /// Create an instance from a JSON object.
  factory SoundReference.fromJson(String input) {
    final parts = input.split(_separator);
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
  String toJson() {
    final v = (volume * 100).floor();
    return '$path$v';
  }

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
