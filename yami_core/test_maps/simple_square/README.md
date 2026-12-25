# Simple square test map

The `simple_square` game map is a 12-by-12 square with a walkable brick
interior at coordinates `(1, 1)` through `(10, 10)` and impassable walls
around its perimeter. The player starts at `(5, 5)`; the map uses the
`normal` weather system.

Sound paths are imaginary placeholders for testing and no audio assets are
included. Replace them or provide matching assets to use audio playback.

Load `game_maps/*.yaml` as game maps, `maps/*.yaml` as surfaces,
`terrains/*.yaml` as terrains, and `weather/*.yaml` as weather systems with
`YamiContext.fromYaml`. IDs come from the filenames.
