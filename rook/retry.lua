-- rook/retry.lua

local M = {}

--- Retry function with exponential backoff for ASCII board parsing.
-- @param fn Function to retry.
-- @param maxAttempts Maximum number of attempts.
-- @param delay Initial delay in seconds.
-- @return Result of the function or nil on failure.
function M.retry(fn, maxAttempts, delay)
  local attempt = 1
  while attempt <= maxAttempts do
    local result = xpcall(fn, debug.traceback)
    if result then
      return result
    else
      attempt = attempt + 1
      math.randomseed(os.time()) -- Seed for random delay
      local randDelay = math.random(0, delay)
      os.execute("sleep " .. randDelay)
      delay = delay * 2 -- Exponential backoff
    end
  end
  return nil
end

return M
