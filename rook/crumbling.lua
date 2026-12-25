FILENAME: rook/crumbling.lua
COMMIT: feat: add event emitter for crumbling ice tile
```lua
local M = {}

M.onCrumbleStart = nil
M.onCrumbleEnd = nil

function M.setOnCrumbleStart(callback)
  M.onCrumbleStart = callback
end

function M.setOnCrumbleEnd(callback)
  M.onCrumbleEnd = callback
end

function M.crumbleStart(x, y)
  if M.onCrumbleStart then
    M.onCrumbleStart(x, y)
  end
end

function M.crumbleEnd(x, y)
  if M.onCrumbleEnd then
    M.onCrumbleEnd(x, y)
  end
end

return M
