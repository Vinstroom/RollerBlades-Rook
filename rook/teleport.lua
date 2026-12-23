-- rook/teleport.lua

local M = {}

--- Updates the rook's position after a teleport with a backoff retry mechanism.
--- If the new position is off-board, the rook will retry with a shifting offset.
--- @param rook table representing the rook's position and teleport data
--- @param board table representing the game board
--- @return newX number representing the rook's new x-coordinate
--- @return newY number representing the rook's new y-coordinate
function M.teleportWithBackoff(rook, board)
  local newX, newY, offset = rook.teleport_x - 1, rook.teleport_y - 1, 1

  -- Retry with shifting offset until the new position is within board bounds
  while newX < 1 or newX > #board or newY < 1 or newY > #board[1] do
    newX, newY = rook.x + offset, rook.y + offset
    offset = offset * -1 -- Reverse direction for next retry
  end

  rook.x, rook.y = newX, newY

  return rook.x, rook.y
end

return M
