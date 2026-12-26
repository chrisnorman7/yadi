/// A position on a body where equipment can be worn or held.
///
/// In JSON (or YAML), a position is either a plain string, which is its
/// [name], or an object with a `name` and an optional list of `required`
/// position IDs:
///
/// ```yaml
/// head: Worn on head
/// wield:
///   name: Wielded
///   required:
///     - left_hand
///     - right_hand
/// ```
class EquipmentPosition {
  /// Create an instance.
  const EquipmentPosition({
    required this.id,
    required this.name,
    this.requiredIds = const [],
  });

  /// Create an instance from [json], which must be either a [String] or a
  /// [Map].
  ///
  /// [FormatException] will be thrown if [json] is invalid.
  factory EquipmentPosition.fromJson(String id, Object? json) {
    if (json is String) {
      return EquipmentPosition(id: id, name: _checkName(id, json));
    }
    if (json is Map) {
      final name = json['name'];
      if (name is! String) {
        throw FormatException('Position "$id" must have a string name.', json);
      }
      final required = json['required'];
      final List<String> requiredIds;
      if (required == null) {
        requiredIds = const [];
      } else if (required is List && required.every((e) => e is String)) {
        requiredIds = List<String>.from(required);
      } else {
        throw FormatException(
          'Position "$id" must have a list of strings for required.',
          json,
        );
      }
      return EquipmentPosition(
        id: id,
        name: _checkName(id, name),
        requiredIds: requiredIds,
      );
    }
    throw FormatException(
      'Position "$id" must be either a string or a map.',
      json,
    );
  }

  /// The unique ID of this position.
  final String id;

  /// The human-readable name of this position.
  final String name;

  /// The IDs of the positions which must be free for this one to be filled.
  final List<String> requiredIds;

  /// Convert this position to JSON.
  ///
  /// Positions with no [requiredIds] are written as a plain string.
  Object toJson() {
    if (requiredIds.isEmpty) {
      return name;
    }
    return {'name': name, 'required': requiredIds};
  }

  static String _checkName(String id, String name) {
    if (name.isEmpty) {
      throw FormatException('Position "$id" must have a name.');
    }
    return name;
  }
}

/// Parse equipment positions from [json], which maps position IDs to either a
/// name or a map (see [EquipmentPosition]).
///
/// The order of [json] is preserved. [FormatException] will be thrown if any
/// position is invalid, or if a position requires an ID which does not exist.
List<EquipmentPosition> equipmentPositionsFromJson(Map<String, dynamic> json) {
  final positions = [
    for (final entry in json.entries)
      EquipmentPosition.fromJson(entry.key, entry.value),
  ];
  for (final position in positions) {
    for (final requiredId in position.requiredIds) {
      if (!json.containsKey(requiredId)) {
        throw FormatException(
          'Position "${position.id}" requires unknown position "$requiredId".',
        );
      }
    }
  }
  return positions;
}

/// Convert [positions] to JSON, in the format read by
/// [equipmentPositionsFromJson].
Map<String, dynamic> equipmentPositionsToJson(
  List<EquipmentPosition> positions,
) => {for (final position in positions) position.id: position.toJson()};
