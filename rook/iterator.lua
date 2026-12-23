local M = {}

-- Creates an iterator that yields the next move path of the rook
-- @param board The game board
-- @param startX, startY the starting position of the rook
-- @param endX, endY the ending position of the rook
-- @param ignoreObstacles (optional) boolean to ignore obstacles while finding path
function M.pathIterator(board, startX, startY, endX, endY, ignoreObstacles)
  local visited = {}
  local queue = {}
  local memo = {}

  -- Helper function to check if a position is valid and has not been visited
  local isValid = function(x, y)
    if x < 1 or x > #board[1] or y < 1 or y > #board then
      return false
    end
    if visited[x .. y] then
      return false
    end
    return true
  end

  -- Memoized function to find the path to a given position
  local function findPath(x, y, path)
    if memo[x .. y] then
      return memo[x .. y]
    end

    if x == endX and y == endY then
      memo[x .. y] = path
      return path
    end

    visited[x .. y] = true

    local directions = { {0, 1}, {0, -1}, {1, 0}, {-1, 0} }

    for _, direction in ipairs(directions) do
      local newX, newY = x + direction[1], y + direction[2]

      if isValid(newX, newY) and ((ignoreObstacles or board[newX][newY] ~= '*') or (board[newX][newY] == '*')) then
        local newPath = { table.unpack(path), x - 1, y - 1, newX - 1, newY - 1 }
        local result = findPath(newX, newY, newPath)

        if result then
          table.insert(queue, { newX, newY, result })
        end
      end
    end

    table.sort(queue, function(a, b)
      return #a[3] < #b[3]
    end)

    memo[x .. y] = nil
  end

  findPath(startX, startY, {})

  return function()
    if #queue == 0 then
      return nil
    end

    local currentX, currentY, path = queue[1][1], queue[1][2], queue[1][3]
    table.remove(queue, 1)
    visited[currentX .. currentY] = nil
    memo[currentX .. currentY] = nil
    return path
  end
end

return M
