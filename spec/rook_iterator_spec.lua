describe("rook/iterator", function()
  local M = require("rook.iterator")

  -- Helper function to create a simple board with dimensions 5x5
  local function createBoard()
    return {
      {"#", "#", "#", "#", "#"},
      {"#", " ", " ", " ", "#"},
      {"#", " ", "*", " ", "#"},
      {"#", " ", " ", " ", "#"},
      {"#", "#", "#", "#", "#"}
    }
  end

  it("yields path from start to end", function()
    local board = createBoard()
    local it = M.pathIterator(board, 2, 2, 3, 2, true)

    assert.equal({2, 1, 3, 1}, it())
    assert.equal({3, 1, 3, 2}, it())
    assert.is_nil(it())
  end)

  it("ignores obstacles when asked", function()
    local board = createBoard()
    local it = M.pathIterator(board, 2, 2, 4, 2, true)

    assert.equal({2, 1, 3, 1}, it())
    assert.equal({3, 1, 4, 1}, it())
    assert.equal({4, 1, 4, 2}, it())
    assert.is_nil(it())
  end)

  it("doesn't yield path if it doesn't exist", function()
    local board = createBoard()
    local it = M.pathIterator(board, 2, 2, 6, 2, true)

    assert.is_nil(it())
  end)

  it("returns nil when there are no more paths", function()
    local board = createBoard()
    local it = M.pathIterator(board, 2, 2, 3, 2, true)

    assert.equal({2, 1, 3, 1}, it())
    assert.is_nil(it())
  end)
end)
