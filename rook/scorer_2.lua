-- rook/scorer.lua

local M = {}

-- Calculate score based on moves and time
function M.calculate_score(level, moves, elapsed_time)
  -- Base score is moves taken
  local base_score = moves

  -- Penalize for time taken (heavier penalty for longer time)
  local time_penalty = elapsed_time / 1000 * 0.3
  local time_score = level.floor_size ^ 2 - time_penalty

  -- Combine base score and time score, favoring time score
  local score = (base_score + time_score) / 2

  return math.floor(score)
end

return M
