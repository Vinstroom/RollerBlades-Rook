-- rook/cache.lua

--[[
    Cache decorator for replay and terminal renderer functions.
    It saves the return value of a function to a key in a table.
    The cache is cleared after each change in game state.
--]]

local M = {}

-- caching decorator for a function
function M.decorate(cache_key, fn)
    local cache = {}
    return function(...)
        if not game_state.changed then
            return cache[cache_key] or fn(...)
        else
            cache[cache_key] = fn(...)
            game_state.changed = false
            return cache[cache_key]
        end
    end
end

return M
