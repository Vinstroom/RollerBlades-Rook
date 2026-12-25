local M = {}

function M.serializeRook(rook, state)
  -- Serialize rook (x, y) and its current state (empty, wall, teleport, etc.)
  return { rook.x, rook.y, state }
end

function M.deserializeRook(serializedRook)
  -- Deserialize rook (x, y) and its current state (empty, wall, teleport, etc.)
  local x, y, state = unpack(serializedRook)
  return { x = x, y = y, state = state }
end

return M
