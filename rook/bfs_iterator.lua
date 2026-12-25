-- rook/bfs_iterator.lua

local M = {}

-- Emit an event when a node is visited
local function visit_event(node)
  -- Implement event emission logic here (e.g., using a global event emitter)
  print('Visited node: ' .. node)
end

-- Returns an iterator for BFS traversal of a graph using adjacency list representation
function M.new(adj_list, start)
  local to_visit = {start}
  local visited = {}
  local path = {}

  return function()
    if #to_visit > 0 then
      local current = table.remove(to_visit, 1)
      if not visited[current] then
        visited[current] = true
        visit_event(current) -- Emit visit event
        for _, neighbor in ipairs(adj_list[current]) do
          to_visit[#to_visit + 1] = neighbor
        end
        table.insert(path, current)
      else
        local result = {table.unpack(path)}
        path = {}
        return result
      end
    else
      return nil
    end
  end
end

return M
