-- rook/moves.lua

--- Normalize a move string to upper case and remove spaces.
---
---@param moves string
---@return string
local function normalizeMoves(moves)
  return moves:upper():gsub("%s", "")
end

--- Format a move string, with additional detail for crumbling ice (CI) moves.
---
---@param moves string
---@param board table|nil The game board, for checking CI moves
---@return string
local function formatMoves(moves, board)
  local formattedMoves = moves:upper():gsub("%s", "")

  -- Add crumbling ice details (CI:X) if board is provided and move is on CI tile
  if board then
    for move in formattedMoves:gmatch("(%a)") do
      local x, y = board:findMove(move)
      if board:xIsCrumbling(x, y) then
        formattedMoves = formattedMoves:gsub(move, move .. ":C")
      end
    end
  end

  return formattedMoves
end

return {
  normalizeMoves = normalizeMoves,
  formatMoves = formatMoves
}
