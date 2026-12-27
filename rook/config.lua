-- rook/config.lua

local M = {}

--- Loads the configuration for slide moves and BFS/A* solvers.
-- @param specTable { table } - The specification table. Expects keys for solvers:
--   - `bfs` { boolean } - Enable BFS solver.
--   - `astar` { boolean } - Enable A* solver.
--   - `astar_heuristic` { string } - Heuristic function for A* solver ("manhattan" or "euclidean").
-- @return { table } - The configuration table.
function M.load_config(specTable)
  local config = {
    initial_position = specTable.initial_position or {1, 1},
    target_position = specTable.target_position or {1, 1},
    slide_length = specTable.slide_length or 3,
    special_tiles = specTable.special_tiles or {},
    solvers = {
      bfs = specTable.bfs ~= nil and specTable.bfs or true,
      astar = specTable.astar ~= nil and specTable.astar or true,
      astar_heuristic = specTable.astar_heuristic or "manhattan",
    },
  }

  -- Validate and normalize heuristic function
  if not {"manhattan", "euclidean"}[config.solvers.astar_heuristic] then
    config.solvers.astar_heuristic = "manhattan"
  end

  return config
end

return M
