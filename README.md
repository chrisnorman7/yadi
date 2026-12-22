# YAMI - Yet Another Map Interpreter

## Description

In my ongoing quest to find a mapping system I like, I'm attempting t make a tree-based system. These maps should have weather, which will define things like how footsteps sound on a given terrain, and how far the player moves when they step.

Maps will also be build up of little boxes, which will sit inside each other. For example, you might have a 100 x 100 map, with a wall around the outside. You would start by making the outer wall, which would be a 102 x 102 square which cannot be walked upon, and then place the main map as a 100 x 100 square inside that, which can be walked upon. Inside that smaller map, you can place your other structures.
