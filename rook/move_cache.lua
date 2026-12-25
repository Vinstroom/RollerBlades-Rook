-- rook/move_cache.lua

-- Caching decorator for move notation functions

local M = {}

function M.cache(func)
  local cache = setmetatable({}, {__mode = "kv"})
  return function(...)
    local key = table.concat({tostring(...)}, ",")
    local result = cache[key]
    if result then
      return result
    else
      result = func(...)
      cache[key] = result
      return result
    end
  end
end

return M
