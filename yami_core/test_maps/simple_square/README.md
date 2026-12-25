# Simple square test map

The `simple_square` game map is a tree of two surfaces. The outer `walls`
surface (terrain `wall`, impassable) spans `(0, 0)` to `(15, 12)`. Its child,
the `square` surface (terrain `brick`, walkable), is offset by `(1, 1)` and
spans `(1, 1)` to `(14, 11)`, leaving a wall one tile thick on every side. The
player starts at `(5, 5)`; the map uses the `normal` weather system.

Sound paths are imaginary placeholders for testing and no audio assets are
included. Replace them or provide matching assets to use audio playback.

Load `game_maps/*.yaml` as game maps, `maps/*.yaml` as surfaces,
`terrains/*.yaml` as terrains, and `weather/*.yaml` as weather systems with
`YamiContext.fromYaml`. IDs come from the filenames.
