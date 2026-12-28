-- rook/scorer.lua

-- Scoring function for RollerBlades-Rook
-- Returns a score based on the distance of rook moves

local M = {}

-- scoring function
-- @param moves table of move coordinates (x, y)
-- @return integer score based on sum of all distances
M.score = function(moves)
  local score = 0
  for _, move in ipairs(moves) do
    score = score + move[1] + move[2]
  end
  return score
end

return M
