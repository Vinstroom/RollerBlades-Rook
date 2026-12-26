-- rook/scorer.lua

--- Move scoring table and algorithms
local M = {}

--- Calculate score for a list of moves
-- @param moves table list of moves in move notation
-- @param config table configuration table
-- @return number score
function M.calculate_score(moves, config)
  -- Initialize score based on config
  local score = config.initial_score or 0

  -- Adjust score based on each move
  for _, move in ipairs(moves) do
    local cost = config.move_costs and config.move_costs[move] or 1
    score = score + cost
  end

  return score
end

--- Score a solution as a percentage
-- @param solution table solution table with 'moves' and 'length' fields
-- @param config table configuration table
-- @return number percentage score (0-100)
function M.solution_percentage(solution, config)
  local moves_score = M.calculate_score(solution.moves, config)
  local length_cost = config.length_cost or 0.1

  local percentage = (config.max_moves - solution.length + 1) * length_cost + moves_score
  return percentage / (config.max_moves * length_cost + config.initial_score)
end

return M
