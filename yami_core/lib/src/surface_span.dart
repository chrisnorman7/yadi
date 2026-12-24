import 'dart:math';

import 'package:yami_core/yami_core.dart';

/// Holds [start] and [end] coordinates for a [surface].
class SurfaceSpan {
  /// Create an instance.
  const SurfaceSpan({required this.surface, required this.start});

  /// The surface whose coordinates are used.
  final Surface surface;

  /// The starting coordinates of the [surface].
  final Point<int> start;

  /// The end coordinates for the [surface].
  Point<int> get end => Point(start.x + surface.maxX, start.y + surface.maxY);

  /// Returns `true` if [surface] spans [coordinates], `false` otherwise.
  bool spansCoordinates(Point<int> coordinates) =>
      coordinates.x >= start.x &&
      coordinates.x <= end.x &&
      coordinates.y >= start.y &&
      coordinates.y <= end.y;

  /// Get a span for the given [childSurface].
  ///
  /// If [childSurface] is not a child of [surface], then [StateError] will be
  /// thrown.
  SurfaceSpan getChildSpan(Surface childSurface) {
    final child = surface.children.firstWhere((c) => c.id == childSurface.id);
    return SurfaceSpan(
      surface: childSurface,
      start: Point(start.x + child.x, start.y + child.y),
    );
  }
}
