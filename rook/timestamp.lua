-- rook/timestamp.lua

-- rook/timestamp: Timestamp utilities for RollerBlades-Rook.

local M = {}

-- Generate a unique timestamp as a string.
function M.generate()
  local os_time = os.time()
  return string.format("%04d%02d%02d%02d%02d%02d",
    os_time % 2000, (os_time % 10000 - os_time % 100) / 100,
    os_time % 100, os_time % 60, (os_time % 3600 - os_time % 60) / 60,
    (os_time % 86400 - os_time % 3600) / 3600)
end

-- Parse a timestamp string back into a table representing the time.
function M.parse(timestamp_str)
  local year, month, day, hour, min, sec = timestamp_str:match("(%d+)%d%d(%d%d)%d%d(%d%d)%d%d(%d%d)%d%d(%d%d)")
  return {year = tonumber(year), month = tonumber(month), day = tonumber(day),
    hour = tonumber(hour), min = tonumber(min), sec = tonumber(sec)}
end

return M
