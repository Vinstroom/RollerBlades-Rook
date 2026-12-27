-- rook/parser.lua

local M = {}

--- Parse ASCII board string into a 2D table.
-- Strips trailing whitespace from each line, ignores empty lines.
-- @param boardStr string The ASCII board string.
-- @return table The parsed 2D board table.
function M.parse(boardStr)
  local board = {}
  for line in boardStr:gmatch("([^\r\n]+)") do
    local trimmed = line:match("^%s*(.-)%s*$")
    if trimmed and #trimmed > 0 then
      table.insert(board, {})
      for char in trimmed:gmatch(".") do
        table.insert(board[#board], char)
      end
    end
  end
  return board
end

--- Normalize a move notation string to a standard format.
-- Converts variations like "R1C2>R1C5" or "R1C2 -> R1C5" to "R1C2->R1C5".
-- Also handles reversed notation (dest->src).
-- @param notation string The raw move notation string.
-- @return string|nil The normalized notation, or nil if invalid.
function M.normalizeMove(notation)
  if type(notation) ~= "string" then
    return nil
  end

  -- Remove whitespace around arrows and dashes
  local normalized = notation:gsub("%s*%-%s*>%s*", "->"):gsub("%s*%>%s*", "->")
  normalized = normalized:gsub("%s+", "")

  -- Match pattern: RC->RC (e.g., R1C2->R1C5)
  local pattern = "^(R%d+C%d+)%-%>(R%d+C%d+)$"
  local src, dst = normalized:match(pattern)
  if src and dst then
    -- Ensure src comes first alphabetically (or by some consistent rule)
    -- Simple: keep as-is, user specified direction matters for move semantics
    return src .. "->" .. dst
  end

  -- Try reversed: dst->src
  src, dst = normalized:match("^(R%d+C%d+)%-%>(R%d+C%d+)$")
  if src and dst then
    return src .. "->" .. dst
  end

  return nil
end

--- Convert a board coordinate to move notation format.
-- @param row number The row (1-indexed).
-- @param col number The column (1-indexed).
-- @return string The coordinate string like "R1C2".
function M.coordToNotation(row, col)
  return string.format("R%dC%d", row, col)
end

return M
