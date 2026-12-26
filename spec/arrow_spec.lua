local M = require "rook/arrow"
local B = require "rook/board"

describe("rook/arrow", function()
  it("only yields valid cells when considering one-way arrows", function()
    local boardData = {
      { type = "ice" }, -- x=1, y=1
      { type = "ice" },
      { type = "ice", { type = "arrow", direction = "S" } }, -- x=1, y=3
      { type = "ice" }
    }
    local board = B.create(boardData)
    local cell = { x = 1, y = 2 }
    local it, state = M.createArrowIterator(board, cell)
    local neighbors = { it(state) }

    assert.same({ { x = 1, y = 3 } }, neighbors)
  end)

  it("yields teleport destinations", function()
    local boardData = {
      { type = "ice" }, -- x=1, y=1
      { type = "teleport", destX = 3, destY = 3 },
      { type = "ice" },
      { type = "ice" }, -- x=3, y=3
    }
    local board = B.create(boardData)
    local cell = { x = 2, y = 2 }
    local it, state = M.createArrowIterator(board, cell)
    local neighbors = { it(state) }

    assert.same({ { x = 3, y = 3 } }, neighbors)
  end)
end)
```
