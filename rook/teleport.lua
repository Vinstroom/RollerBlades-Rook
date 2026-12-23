-- rook/teleport.lua

local M = {}

--- Updates the rook's x, y position after a teleport.
--- @param rook table representing the rook's position and teleport data
--- @param board table representing the game board
--- @return newX number representing the rook's new x-coordinate
--- @return newY number representing the rook's new y-coordinate
function M.teleport(rook, board)
  local newX, newY = rook.teleport_x - 1, rook.teleport_y - 1 -- Adjust for 0-indexing

  -- Check if new position is within board bounds
  if newX >= 1 and newX <= #board and newY >= 1 and newY <= #board[1] then
    rook.x, rook.y = newX, newY
  else
    -- Handle invalid teleport (e.g., off-board)
    -- For now, just reset the rook to its starting position
    rook.x, rook.y = 1, 1
  end

  return rook.x, rook.y
end

return M
