--- rollerblades-rook: a rook on rollerblades glides in a straight line until
--- something stops it. Boards are plain ASCII:
---   #  wall          .  ice (keep gliding)
---   o  rough patch   R  start      G  goal (only counts if you stop on it)
--- T  teleport        t  teleport destination
---   ~  crumbling ice (collapses after one visit)
local M = { VERSION = "0.1.0" }

-- ... (keep existing M.DIRECTIONS, M.ORDER, M.parse, M.blocked, M.slide)

--- Load and return difficulty scoring configuration from a table.
--- @param config table: the configuration table (default: M.DIFFICULTY)
--- @return table: the loaded configuration
local function loadDifficultyConfig(config)
  local difficultyConfig = {
    wallPenalty = config.wallPenalty or 10,
    roughPenalty = config.roughPenalty or 5,
    teleportPenalty = config.teleportPenalty or 3,
    crumbleBonus = config.crumbleBonus or 0,
    maxScore = config.maxScore or 1000,
    minScore = config.minScore or 0,
  }
  return difficultyConfig
end

--- Emit event with name 'teleport' and data { from, to } when a teleport is used.
function M.onTeleport(from, to)
  M.teleportEmitter:emit("teleport", { from = from, to = to })
end

--- Check if a tile is crumbling ice ('~'), which collapses after one visit.
--- @param board table: the parsed board
--- @param r integer: row index (1-based)
--- @param c integer: column index (1-based)
--- @return boolean: true if the tile is crumbling ice
function M.isCrumbling(board, r, c)
  if not board or not board.cells then
    return false
  end
  local row = board.cells[r]
  if not row then
    return false
  end
  local cell = row[c]
  return cell == "~"
end

--- Parse an ASCII board into { rows, cols, cells, start, goal, teleports }.
function M.parse(text, difficultyConfig)
  local board = { cells = {}, rows = 0, cols = 0, teleports = {}, teleportEmitter = {} }
  setmetatable(board.teleportEmitter, { __call = function(_, eventName) return board.teleportEmitter:on(eventName, function(data) M.onTeleport(data.from, data.to) end) end })

  -- ... (keep existing parsing logic)

  for line in text:gmatch("[^\r\n]+") do
    -- ...
  end

  return board, loadDifficultyConfig(difficultyConfig or M.DIFFICULTY)
end

--- Glide from (r, c) in `dir` and return where the rook stops.
--- If a teleport is encountered, stop at the destination.
--- Also, accumulate penalties based on the tiles encountered.
function M.slide(board, r, c, dir, difficultyConfig)
  local d = M.DIRECTIONS[dir] or error("unknown direction " .. tostring(dir))
  local penalty = 0
  while true do
    if board.cells[r][c] == "T" then -- teleport encountered
      for _, t in ipairs(board.teleports) do
        if t.from and r == t.r and c == t.c then
          for _, dt in ipairs(board.teleports) do
            if dt.to and dt.r == t.r and dt.c == t.c then
              return dt.r, dt.c, penalty + difficultyConfig.teleportPenalty * #board.teleports
            end
          end
        end
      end
    elseif not blocked(board, r + d[1], c + d[2]) then
      r, c = r + d[1], c + d[2]
    else
      if board.cells[r][c] == "#" then
        penalty = penalty + difficultyConfig.wallPenalty
      elseif board.cells[r][c] == "o" then
        penalty = penalty + difficultyConfig.roughPenalty
      elseif board.cells[r][c] == "~" and M.isCrumbling(board, r, c) then
        penalty = penalty + (-difficultyConfig.crumbleBonus)
      end
      return r, c, penalty
    end
  end
end

--- ... (keep existing M.solve)

--- Calculate the score for a given move based on penalties and bonuses.
--- @param move table: the move data { r, c, penalty }
--- @param difficultyConfig table: the difficulty configuration
--- @return integer: the score for the move
function M.scoreMove(move, difficultyConfig)
  local score = difficultyConfig.maxScore - move.penalty
  return math.max(score, difficultyConfig.minScore)
end

--- The default difficulty scoring configuration.
M.DIFFICULTY = {
  wallPenalty = 10,
  roughPenalty = 5,
  teleportPenalty = 3,
  crumbleBonus = 0,
  maxScore = 1000,
  minScore = 0,
}

return M
