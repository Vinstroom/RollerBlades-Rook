# RollerBlades-Rook

A sliding-puzzle engine in Lua. The rook is wearing rollerblades: pick a
direction and it glides in a straight line until something stops it. Landing
*exactly* on the goal is the whole game — rolling past it doesn't count.

```
#######
#R...o#      R  rook (start)     #  wall
#.#.#.#      G  goal             o  rough patch, stops the rook
#.....#      .  ice
#.G#..#
#######      solution: down, right
```

## Usage

```lua
local rook = require("rook")

local board = rook.parse(io.open("levels/first-glide.txt"):read("a"))
print(table.concat(rook.solve(board), " "))  --> down right
print(rook.slide(board, 2, 2, "right"))       --> 2  6  (stopped by the rough patch)
```

## Roadmap

- Level generator with difficulty scoring (solution length, dead ends, branching)
- Extra tiles: one-way arrows, teleport pairs, crumbling ice
- Move notation and replay files
- ASCII and terminal renderers

## Development

Lua 5.4, no runtime dependencies. Specs use [busted](https://lunarmodules.github.io/busted/):

```sh
luarocks install busted
busted --lpath="./?/init.lua;./?.lua" spec
```

## License

MIT
