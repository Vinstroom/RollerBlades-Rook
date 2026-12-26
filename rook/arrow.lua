-- rook/arrow.lua

local M = {}

-- Creates an iterator that yields neighboring cells of the given cell with consideration to one-way arrows.
-- @param board - the game board
-- @param cell - the starting cell
-- @param prevCell - optional, the previous cell used to determine the direction of one-way arrows
-- @param state - optional, state table for replays and terminal renderers. If provided, 'current' field should indicate if the iterator is currently being used for a move (true) or a replay/render (false).
function M.createArrowIterator(board, cell, prevCell, state)
  local arrows = { board.getCellData(cell) }
  local neighbors = {}

  -- Find neighboring cells considering one-way arrows and state
  local function findNeighbors()
    for _, a in ipairs(arrows) do
      if a.type == 'arrow' then
        local x, y = cell.x, cell.y
        if a.direction == 'N' then y = y - 1
        elseif a.direction == 'E' then x = x + 1
        elseif a.direction == 'S' then y = y + 1
        elseif a.direction == 'W' then x = x - 1
        end
        if board.isValid(x, y) and (state.current or (not prevCell and not a.directional)) then
          neighbors[#neighbors + 1] = { x = x, y = y }
        end
      elseif a.type == 'teleport' then
        neighbors[#neighbors + 1] = board.getTile(a.destX, a.destY)
      end
    end
    return next(neighbors) and neighbors or nil
  end

  return findNeighbors, state
end

return M
