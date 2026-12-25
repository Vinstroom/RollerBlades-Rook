local M = {}

-- Caching decorator for move notation
function M.cached_notation(func)
  local cache = setmetatable({}, { __mode = 'k' })

  return function(self, ...)
    local key = table.concat({ ... }, '|')
    if not cache[key] then
      cache[key] = func(self, ...)
    end
    return cache[key]
  end
end

return M
