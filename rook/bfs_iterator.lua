-- rook/bfs_iterator.lua

local M = {}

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
