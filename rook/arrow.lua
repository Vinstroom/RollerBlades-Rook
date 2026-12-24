-- rook/arrow.lua

local M = {}

-- Creates an iterator that yields neighboring cells of the given cell with consideration to one-way arrows.
-- @param board - the game board
-- @param cell - the starting cell
-- @param prevCell - optional, the previous cell used to determine the direction of one-way arrows
function M.createArrowIterator(board, cell, prevCell)
  local arrows = { board.getCellData(cell) }

  -- Find neighboring cells
  local function findNeighbors()
    for _, a in ipairs(arrows) do
      if a.type == 'arrow' then
        local x, y = cell.x, cell.y
        if a.direction == 'N' then y = y - 1
        elseif a.direction == 'E' then x = x + 1
        elseif a.direction == 'S' then y = y + 1
        elseif a.direction == 'W' then x = x - 1
        end
        if board.isValid(x, y) then
          if prevCell and a.direction == (prevCell.x - cell.x > 0 and 'E' or prevCell.x - cell.x < 0 and 'W' or prevCell.y - cell.y > 0 and 'S' or 'N') then
            return { x = x, y = y }
          elseif not prevCell then
            return { x = x, y = y }
          end
        end
      elseif a.type == 'teleport' then
        return board.getTile(a.destX, a.destY)
      end
    end
  end

  return findNeighbors
end

return M
