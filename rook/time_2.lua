-- rook/time.lua

-- Define M
local M = {}

-- Initialize module with empty tables
M.start_times = {}
M.end_times = {}

-- Start timer for a specific scenario
function M.start_timer(scenario)
  M.start_times[scenario] = os.time()
end

-- Stop timer for a specific scenario and return elapsed time in seconds
function M.stop_timer(scenario)
  local start_time = M.start_times[scenario]
  if start_time then
    M.end_times[scenario] = os.time()
    return M.end_times[scenario] - start_time
  else
    return nil -- Timer not started for this scenario
  end
end

-- Reset all timers
function M.reset_timers()
  M.start_times = {}
  M.end_times = {}
end

return M
