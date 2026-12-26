-- rook/teleport_cache.lua

local M = {}

-- A decorator/wrapper for rook/teleport modules to cache teleport results.
--@param teleportModule (table) The wrapped teleport module.
--@return (table) The caching wrapper.
function M.wrap(teleportModule)
  local cache = {}
  localMT = { __index = cache }

  local function newCache()
    return setmetatable({}, localMT)
  end

  local function get Teleport(key)
    return cache[key]
  end

  local function set Teleport(key, value)
    cache[key] = value
  end

  local function has Teleport(key)
    return cache[key] ~= nil
  end

  local function clear Teleport()
    cache = newCache()
  end

  local function canTeleport(teleportModule, board, rookPos, targetPos)
    local key = string.format("%s-%s", rookPos, targetPos)
    if has(key) then
      return get(key)
    end
    local result = teleportModule.canTeleport(board, rookPos, targetPos)
    set(key, result)
    return result
  end

  local function teleport(teleportModule, board, rookPos, targetPos)
    local key = string.format("%s-%s", rookPos, targetPos)
    if has(key) then
      return get(key)
    end
    local result = teleportModule.teleport(board, rookPos, targetPos)
    set(key, result)
    return result
  end

  return {
    canTeleport = canTeleport,
    teleport = teleport,
    clear = clear,
  }
end

return M
