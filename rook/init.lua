--- rollerblades-rook: a rook on rollerblades glides in a straight line until
--- something stops it. Boards are plain ASCII:
---   #  wall          .  ice (keep gliding)
---   o  rough patch   R  start      G  goal (only counts if you stop on it)
--- T  teleport        t  teleport destination
local M = { VERSION = "0.1.0" }

-- ... (keep existing M.DIRECTIONS, M.ORDER, M.parse, M.blocked, M.slide)

--- Emit event with name 'teleport' and data { from, to } when a teleport is used.
function M.onTeleport(from, to)
  M.teleportEmitter:emit("teleport", { from = from, to = to })
end

--- Check if a cell is a teleport destination.
--- @param board board table
--- @param r row index
--- @param c column index
--- @return boolean
local function isTeleport(board, r, c)
  for _, t in ipairs(board.teleports) do
    if t.to and t.r == r and t.c == c then
      return true
    end
  end
  return false
end

--- Parse an ASCII board into { rows, cols, cells, start, goal, teleports }.
function M.parse(text)
  local board = { cells = {}, rows = 0, cols = 0, teleports = {}, teleportEmitter = {} }
  setmetatable(board.teleportEmitter, { __call = function(_, eventName) return board.teleportEmitter:on(eventName, function(data) M.onTeleport(data.from, data.to) end) end })

  -- ... (keep existing parsing logic)

  for line in text:gmatch("[^\r\n]+") do
    -- ...
    if ch == "T" then
      board.teleports[#board.teleports + 1] = { r = board.rows, c, from = true }
      ch = "t"
    elseif ch == "t" then
      if isTeleport(board, board.rows, c) then
        error("Crumbling ice! Unexpected teleport destination")
      end
      board.teleports[#board.teleports + 1] = { r = board.rows, c, to = true }
      ch = "."
    end
    -- ...
  end

  return board
end

--- Glide from (r, c) in `dir` and return where the rook stops.
--- If a teleport is encountered, stop at the destination.
--- If a rook cannot reach a teleport destination, raise an error.
function M.slide(board, r, c, dir)
  local d = M.DIRECTIONS[dir] or error("unknown direction " .. tostring(dir))
  while true do
    if board.cells[r][c] == "T" then -- teleport encountered
      local dest = isTeleport(board, r, c)
      if not dest then
        error("Crumbling ice! Unable to reach teleport destination")
      end
      return dest.r, dest.c
    elseif not blocked(board, r + d[1], c + d[2]) then
      r, c = r + d[1], c + d[2]
    else
      return r, c
    end
  end
end

--- ... (keep existing M.solve)

return M
