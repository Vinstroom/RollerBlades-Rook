-- rook/parser.lua

local M = {}

--- Parse ASCII board string into a 2D table.
-- @param boardStr string The ASCII board string.
-- @return table The parsed 2D board table.
function M.parse(boardStr)
  local board = {}
  for line in boardStr:gmatch("([^\r\n]+)") do
    table.insert(board, {})
    for char in line:gmatch(".") do
      table.insert(board[#board], char)
    end
  end
  return board
end

return M
