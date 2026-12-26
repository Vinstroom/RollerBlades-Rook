local M = require "rook.parser"

describe("rook.parser", function()
  it("parses a valid ASCII board string into a 2D table", function()
    local boardStr = "....\n..#.\nR..."
    local board = M.parse(boardStr)

    assert.equals({
      { '.', '.', '.', '.' },
      { '.', '.', '#', '.' },
      { 'R', '.', '.', '.' }
    }, board)
  end)

  it("handles empty lines at the end of the board string", function()
    local boardStr = "....\n..#.\nR...\n"
    local board = M.parse(boardStr)

    assert.equals({
      { '.', '.', '.', '.' },
      { '.', '.', '#', '.' },
      { 'R', '.', '.', '.' }
    }, board)
  end)

  it("returns an empty table for an empty board string", function()
    local board = M.parse ""

    assert.is_table(board)
    assert.is_true(#board == 0)
  end)
end)
