import 'package:yami_core/yami_core.dart';

/// A tile on a [GameMap].
class GameMapTile {
  /// Create an instance.
  const GameMapTile({required this.surfaces});

  /// The list of surface spans which cover the coordinates of this tile.
  final List<SurfaceSpan> surfaces;
}
