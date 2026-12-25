-- rook/statistics.lua

local M = {}

--- Tallies move statistics from a replay
-- @param replay table containing 'moves' field
-- @return table with statistics
function M.tally(replay)
  local stats = { total_moves = 0, unique_moves = {} }
  for _, move in ipairs(replay.moves) do
    stats.total_moves = stats.total_moves + 1
    if not stats.unique_moves[move] then
      stats.unique_moves[move] = 0
    end
    stats.unique_moves[move] = stats.unique_moves[move] + 1
  end
  return stats
end

--- Calculates simple statistics for a level based on replay
-- @param level table representing the level
-- @param replay table containing 'moves' field
-- @return table with statistics
function M.for_level(level, replay)
  local stats = M.tally(replay)
  local unique_rooms = {}
  for _, room in ipairs(level) do
    unique_rooms[room.id] = true
  end
  return {
    unique_rooms = #unique_rooms,
    total_unique_moves = #stats.unique_moves,
    ...stats
  }
end

return M
