-- rook/retry.lua

local M = {}

--- Retry function with exponential backoff for ASCII board parsing.
-- Retries the given function with increasing delays up to a maximum number of attempts.
-- @param fn Function to retry.
-- @param maxAttempts Maximum number of attempts.
-- @param delay Initial delay in seconds.
-- @param moveNotationTable Table to store move notation.
-- @return Result of the function or nil on failure.
function M.retry(fn, maxAttempts, delay, moveNotationTable)
  local attempt = 1
  while attempt <= maxAttempts do
    local result, err = pcall(fn)
    if result then
      table.insert(moveNotationTable, "Attempt " .. attempt .. ": " .. fn)
      return result
    else
      attempt = attempt + 1
      math.randomseed(os.time()) -- Seed for random delay
      local randDelay = math.random(0, delay)
      os.execute("sleep " .. randDelay)
      delay = delay * 2 -- Exponential backoff
      table.insert(moveNotationTable, "Attempt " .. attempt .. ": " .. err)
    end
  end
  return nil
end

--- Calculate and return a scoring value based on the number of attempts and move notation.
-- @param moveNotationTable Table containing move notation.
-- @return Scoring value.
function M.calculateScore(moveNotationTable)
  local score = 0
  for _, move in ipairs(moveNotationTable) do
    if move:match("Attempt") then
      score = score + 1
    end
  end
  return score
end

return M
