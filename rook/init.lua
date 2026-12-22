--- rollerblades-rook: a rook on rollerblades glides in a straight line until
--- something stops it. Boards are plain ASCII:
---   #  wall          .  ice (keep gliding)
---   o  rough patch   R  start      G  goal (only counts if you stop on it)
local M = { VERSION = "0.1.0" }

M.DIRECTIONS = {
  up = { -1, 0 }, down = { 1, 0 }, left = { 0, -1 }, right = { 0, 1 },
}
M.ORDER = { "up", "down", "left", "right" }

--- Parse an ASCII board into { rows, cols, cells, start, goal }.
function M.parse(text)
  local board = { cells = {}, rows = 0, cols = 0 }
  for line in text:gmatch("[^\r\n]+") do
    board.rows = board.rows + 1
    local row = {}
    for c = 1, #line do
      local ch = line:sub(c, c)
      if ch == "R" then board.start = { board.rows, c }; ch = "." end
      if ch == "G" then board.goal = { board.rows, c }; ch = "." end
      if not ch:match("^[#.o]$") then
        error(("unknown tile %q at %d:%d"):format(ch, board.rows, c))
      end
      row[c] = ch
    end
    board.cols = math.max(board.cols, #line)
    board.cells[board.rows] = row
  end
  assert(board.start, "board has no start (R)")
  assert(board.goal, "board has no goal (G)")
  return board
end

local function blocked(board, r, c)
  local row = board.cells[r]
  return not row or not row[c] or row[c] == "#"
end

--- Glide from (r, c) in `dir` and return where the rook stops.
function M.slide(board, r, c, dir)
  local d = M.DIRECTIONS[dir] or error("unknown direction " .. tostring(dir))
  while not blocked(board, r + d[1], c + d[2]) do
    r, c = r + d[1], c + d[2]
    if board.cells[r][c] == "o" then break end
  end
  return r, c
end

--- Shortest list of directions from start to a stop on the goal, or nil.
function M.solve(board)
  local key = function(r, c) return r * (board.cols + 1) + c end
  local sr, sc = board.start[1], board.start[2]
  local seen = { [key(sr, sc)] = { moves = {} } }
  local queue, head = { { sr, sc } }, 1
  while queue[head] do
    local r, c = queue[head][1], queue[head][2]
    head = head + 1
    local moves = seen[key(r, c)].moves
    if r == board.goal[1] and c == board.goal[2] then return moves end
    for _, dir in ipairs(M.ORDER) do
      local nr, nc = M.slide(board, r, c, dir)
      if not seen[key(nr, nc)] then
        local next_moves = { table.unpack(moves) }
        next_moves[#next_moves + 1] = dir
        seen[key(nr, nc)] = { moves = next_moves }
        queue[#queue + 1] = { nr, nc }
      end
    end
  end
  return nil
end

return M
