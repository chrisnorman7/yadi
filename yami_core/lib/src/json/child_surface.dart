import 'package:json_annotation/json_annotation.dart';
import 'package:yami_core/src/json/_json.dart';

part 'child_surface.g.dart';

/// A class which holds information about a child [Surface].
@JsonSerializable()
class ChildSurface {
  /// Create an instance.
  const ChildSurface({required this.id, this.x = 0, this.y = 0});

  /// Create an instance from a JSON object.
  factory ChildSurface.fromJson(Map<String, dynamic> json) =>
      _$ChildSurfaceFromJson(json);

  /// The ID of the child [Surface].
  final String id;

  /// The x coordinate of the child [Surface].
  final int x;

  /// The y coordinate of the child [Surface].
  final int y;

  /// Convert an instance to JSON.
  Map<String, dynamic> toJson() => _$ChildSurfaceToJson(this);
}
