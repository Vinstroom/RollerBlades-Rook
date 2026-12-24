-- spec/teleport_spec.lua

local M = require "rook.teleport"

describe("rook.teleport", function()
  local board

  before_each(function()
    board = {
      { "X", "X", "X" },
      { "X", ".", "X" },
      { "X", "X", "X" },
    }
  end)

  it("teleports off-board with a backoff retry to an on-board position", function()
    local rook = { x = 1, y = 1, teleport_x = 4, teleport_y = 3 }

    local newX, newY = M.teleportWithBackoff(rook, board)

    assert.are.same(3, newX)
    assert.are.same(3, newY)
  end)

  it("teleports on-board with no retry", function()
    local rook = { x = 1, y = 1, teleport_x = 2, teleport_y = 2 }

    local newX, newY = M.teleportWithBackoff(rook, board)

    assert.are.same(2, newX)
    assert.are.same(2, newY)
  end)
end)
