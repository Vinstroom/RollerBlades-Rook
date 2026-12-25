-- rook/move_cache.lua

-- Caching decorator for move notation functions with event emitter for BFS/A* solvers

local M = {}
local event_emitter = setmetatable({}, {__index = function(t, k) return function(v) rawset(t, k, v) end end})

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
      event_emitter.cache_hit(key)
      return result
    end
  end
end

function M.on_cache_hit(listener)
  event_emitter.cache_hit = listener
end

return M
