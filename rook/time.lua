-- rook/time.lua

-- Time utility module for RollerBlades-Rook project
local M = {}

-- Convert a Unix timestamp to a string representing a date and time
function M.unix_to_datetime(timestamp)
    local date = os.date("!*t", timestamp)
    return string.format("%04d-%02d-%02d %02d:%02d:%02d", date.year, date.month, date.day, date.hour, date.min, date.sec)
end

-- Calculate the duration between two Unix timestamps
function M.duration-between(ts1, ts2)
    local diff = math.abs(ts1 - ts2)
    local seconds = diff % 60
    local minutes = math.floor(diff / 60) % 60
    local hours = math.floor(diff / 3600)
    return string.format("%02d:%02d:%02d", hours, minutes, seconds)
end

return M
