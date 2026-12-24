-- rook/serializer.lua

local M = {}

-- Define special tile types
local SPECIAL_TILES = {
    [">"] = "one_way_right",
    ["<"] = "one_way_left",
    ["^"] = "one_way_up",
    ["v"] = "one_way_down",
    ["T"] = "teleport"
}

-- Serialize board to string
function M.serialize(board)
    local str = ""
    for _, row in ipairs(board) do
        for _, tile in ipairs(row) do
            if SPECIAL_TILES[tile] then
                str = str .. SPECIAL_TILES[tile] .. ","
            else
                str = str .. tile .. ","
            end
        end
    end
    return str:sub(1, -2) -- Remove trailing comma
end

-- Deserialize string to board
function M.deserialize(str)
    local board, i = {}, 1
    while i <= #str do
        local tile = str:sub(i, i)
        if tile == "," then
            i = i + 1
        elseif SPECIAL_TILES[tile] then
            board[#board + 1] = { tile, SPECIAL_TILES[tile] }
            i = i + 1
        else
            board[#board + 1] = { tile }
            i = i + 1
        end
    end
    return board
end

-- Check if board has crumbling ice
function M.hasCrumblingIce(board)
    for _, row in ipairs(board) do
        for _, tile in ipairs(row) do
            if tile[2] == "crumbling_ice" then
                return true
            end
        end
    end
    return false
end

return M
