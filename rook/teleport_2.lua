-- rook/teleport_2.lua

--- Returns the current date and time as a string.
--- @return string
local function get_current_time()
  local t = os.date("*t")
  return string.format("%04d-%02d-%02d %02d:%02d:%02d", t.year, t.month, t.day, t.hour, t.min, t.sec)
end

--- Spread teleport data to neighbors with timestamp.
--- @param grid M.GRID
--- @param teleports M.TELEPORTS
--- @param timestamps M.TIMESTAMPS
--- @return void
local function spread_teleports(grid, teleports, timestamps)
  for _, { x, y, target_x, target_y, timestamp } in ipairs(teleports) do
    local target = M.destination({ x, y }, { target_x, target_y }, grid)
    if target then
      grid[x][y] = { target, timestamp }
      grid[target_x][target_y] = { x, y, timestamp }
      timestamps[x][y] = timestamp
      timestamps[target_x][target_y] = timestamp
    end
  end
end

--- Is a position on a teleport and has a valid timestamp.
--- @param pos M.POSITION
--- @param teleports M.TELEPORTS
--- @param timestamps M.TIMESTAMPS
--- @return boolean
local function is_valid_teleport(pos, teleports, timestamps)
  for _, { x, y, timestamp } in ipairs(teleports) do
    if pos.x == x and pos.y == y and (not timestamps[x][y] or timestamps[x][y] == timestamp) then
      return true
    end
  end
  return false
end

--- @class M
--- @field GRID table
--- @field POSITION { x: number, y: number }
--- @field TELEPORTS { x: number, y: number, target_x: number, target_y: number, timestamp: number }[]
--- @field TIMESTAMPS table

return {
  get_current_time = get_current_time,
  spread_teleports = spread_teleports,
  is_valid_teleport = is_valid_teleport,
}
