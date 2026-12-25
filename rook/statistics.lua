-- rook/statistics.lua

local M = {}

--- Custom error type for invalid teleport moves
M.TeleportError = {
  is_teleport_error = true,
  __tostring = function(self)
    return "Invalid teleport move"
  end
}

--- Checks if a move is a valid teleport (from teleport room to teleport destination)
-- @param fromRoom table representing the room
-- @param toRoom table representing the room
-- @param teleports table mapping teleport room ids to their destinations
-- @return boolean indicating if the move is valid
function M.is_valid_teleport(fromRoom, toRoom, teleports)
  if not fromRoom.teleport then
    return false
  end
  local teleport_destination = teleports[fromRoom.teleport]
  return teleport_destination and toRoom.id == teleport_destination
end

--- Calculates statistics from a replay, excluding invalid moves and teleport errors
-- @param replay table containing 'moves' field
-- @param teleports table mapping teleport room ids to their destinations
-- @return table with statistics, excluding invalid moves and teleport errors
function M.tally(replay, teleports)
  local stats = { total_moves = 0, unique_moves = {}, invalid_moves = 0, teleport_errors = 0 }
  for _, move in ipairs(replay.moves) do
    local fromRoom, toRoom = move.from, move.to
    if not M.is_valid_teleport(fromRoom, toRoom, teleports) then
      stats.invalid_moves = stats.invalid_moves + 1
      if fromRoom.teleport then
        stats.teleport_errors = stats.teleport_errors + 1
      end
    else
      stats.total_moves = stats.total_moves + 1
      if not stats.unique_moves[move] then
        stats.unique_moves[move] = 0
      end
      stats.unique_moves[move] = stats.unique_moves[move] + 1
    end
  end
  return stats
end

--- Calculates simple statistics for a level based on replay, excluding invalid moves and teleport errors
-- @param level table representing the level
-- @param replay table containing 'moves' field
-- @param teleports table mapping teleport room ids to their destinations
-- @return table with statistics, excluding invalid moves and teleport errors
function M.for_level(level, replay, teleports)
  local stats = M.tally(replay, teleports)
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
