-- rook/calculator.lua
local M = {}

--- Creates an iterator for replaying a game.
--- @param moves table[]: List of move coordinates.
--- @param board table: Game board.
--- @return fun(): Iterator yielding move, board state.
function M.newReplayIterator(moves, board)
  local index = 1
  local function iterator()
    if index > #moves then
      return nil
    end
    local move = moves[index]
    local nextBoard = M.calculateMove(board, move)
    index = index + 1
    return move, nextBoard
  end
  return iterator
end

--- Calculates the new board state after a move.
--- @param board table: Game board.
--- @param move table: Move coordinates {x, y}.
--- @return table: New board state.
function M.calculateMove(board, move)
  -- Implement move calculation logic here.
  return board
end

return M
