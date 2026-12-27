-- rook/level_generator.lua

-- LevelGenerator module provides self-contained methods for generating levels with
-- specified width, height, and difficulty.
local M = {}

-- Enums for level difficulty
M.Difficulty = {
  EASY = 1,
  MEDIUM = 2,
  HARD = 3,
}

-- Generate a new level with the given dimensions and difficulty.
function M.generate(width, height, difficulty)
  -- Initialize the level as a 2D array of empty tiles.
  local level = {}
  for y = 1, height do
    level[y] = {}
    for x = 1, width do
      level[y][x] = ' '
    end
  end

  -- Place the rook, goal, and generate obstacles based on the selected difficulty.
  -- (Implementation left to the contributor.)

  return level
end

return M
