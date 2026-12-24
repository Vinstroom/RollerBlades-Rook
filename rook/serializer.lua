-- rook/serializer.lua

local M = {}

-- Define special tile types
local SPECIAL_TILES = {
    [">"] = "one_way_right",
    ["<"] = "one_way_left",
    ["^"] = "one_way_up",
    ["v"] = "one_way_down",
    ["T"] = "teleport",
    ["X"] = "crumbling_ice",
}

-- Reverse mapping for display
local TILE_SYMBOLS = {}
for k, v in pairs(SPECIAL_TILES) do
    TILE_SYMBOLS[v] = k
end

-- Scoring weights for special tiles
local SCORE_WEIGHTS = {
    one_way_right = 3,
    one_way_left = 3,
    one_way_up = 3,
    one_way_down = 3,
    teleport = 5,
    crumbling_ice = 4,
}

-- Serialize board to string
function M.serialize(board)
    local parts = {}
    for _, row in ipairs(board) do
        for _, tile in ipairs(row) do
            local tileChar = tile
            if type(tile) == "table" then
                tileChar = tile[1] or "."
            end
            parts[#parts + 1] = SPECIAL_TILES[tileChar] or tileChar
        end
    end
    return table.concat(parts, ",")
end

-- Deserialize string to board
function M.deserialize(str)
    if not str or str == "" then
        return {}
    end

    local board = {}
    local i = 1
    local len = #str

    while i <= len do
        local tile = str:sub(i, i)
        if tile == "," then
            i = i + 1
        elseif SPECIAL_TILES[tile] then
            board[#board + 1] = { tile, SPECIAL_TILES[tile] }
            i = i + 1
        elseif tile == "." or tile == "#" or tile == " " then
            board[#board + 1] = { tile }
            i = i + 1
        else
            -- Unknown character, treat as empty floor
            board[#board + 1] = { "." }
            i = i + 1
        end
    end

    return board
end

-- Check if board has crumbling ice
function M.hasCrumblingIce(board)
    if not board then
        return false
    end

    for _, row in ipairs(board) do
        for _, tile in ipairs(row) do
            if type(tile) == "table" and tile[2] == "crumbling_ice" then
                return true
            end
            if type(tile) == "string" and tile == "X" then
                return true
            end
        end
    end
    return false
end

-- Score a board based on special tile density and types
-- Returns a numeric score where higher = more complex
function M.scoreBoard(board)
    if not board or #board == 0 then
        return 0
    end

    local score = 0
    local totalTiles = 0
    local specialCount = 0

    for _, row in ipairs(board) do
        for _, tile in ipairs(row) do
            totalTiles = totalTiles + 1
            local tileType

            if type(tile) == "table" then
                tileType = tile[2]
            elseif type(tile) == "string" then
                tileType = SPECIAL_TILES[tile]
            end

            if tileType then
                specialCount = specialCount + 1
                score = score + (SCORE_WEIGHTS[tileType] or 1)
            end
        end
    end

    -- Normalize by board size and add density bonus
    if totalTiles > 0 then
        local density = specialCount / totalTiles
        score = score + (density * 10)
    end

    return math.floor(score)
end

-- Get a human-readable description of board complexity
function M.describeDifficulty(score)
    if not score or score < 0 then
        return "unknown"
    elseif score <= 5 then
        return "easy"
    elseif score <= 15 then
        return "medium"
    elseif score <= 30 then
        return "hard"
    else
        return "expert"
    end
end

return M
