local M = {}

-- Creates an iterator that yields the next move path of the rook
-- @param board The game board
-- @param startX, startY the starting position of the rook
-- @param endX, endY the ending position of the rook
-- @param ignoreObstacles (optional) boolean to ignore obstacles while finding path
function M.pathIterator(board, startX, startY, endX, endY, ignoreObstacles)
  local visited = {}
  local queue = { { startX, startY, {} } }

  return function()
    local currentX, currentY, path = queue[1][1], queue[1][2], queue[1][3]

    if #queue == 0 then
      return nil
    end

    table.remove(queue, 1)

    if currentX == endX and currentY == endY then
      return path
    end

    if visited[currentX .. currentY] then
      return nil
    end

    visited[currentX .. currentY] = true

    local directions = { {0, 1}, {0, -1}, {1, 0}, {-1, 0} }

    for _, direction in ipairs(directions) do
      local newX, newY = currentX + direction[1], currentY + direction[2]

      if newX >= 1 and newX <= #board[1] and newY >= 1 and newY <= #board and
        ((ignoreObstacles or board[newX][newY] ~= '*') or (board[newX][newY] == '*')) then
        table.insert(queue, { newX, newY, { table.unpack(path), currentX - 1, currentY - 1, newX - 1, newY - 1 } })
      end
    end

    table.sort(queue, function(a, b)
      return #a[3] < #b[3]
    end)

    return nil
  end
end

return M
