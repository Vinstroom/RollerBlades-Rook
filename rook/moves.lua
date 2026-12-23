-- rook/moves.lua

--- Normalize a move string to upper case and remove spaces.
---
---@param moves string
---@return string
local function normalizeMoves(moves)
  return moves:upper():gsub("%s", "")
end

return {
  normalizeMoves = normalizeMoves
}
