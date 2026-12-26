-- rook/scoring.lua

-- Return a module table
local M = {}

--- Calculates the score for a given solution.
-- The score is calculated as the total number of moves plus the inverse of the
-- number of moves. This encourages shorter solutions.
-- @param solution string The solution move notation.
-- @return number The calculated score.
function M.calculate_score(solution)
  local move_count = #solution
  return move_count + 1 / move_count
end

return M
