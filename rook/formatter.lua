-- rook/formatter.lua

local M = {}

local function format_move(dx, dy)
    local sign = function(n) return n > 0 and '+' or '' end
    return string.format("(%s%d, %s%d)", sign(dx), math.abs(dx), sign(dy), math.abs(dy))
end

local function format_moves(moves)
    return table.concat(moves, " -> ", 1, #moves - 1) .. " -> " .. format_move(unpack(moves[#moves]))
end

M.format_moves = format_moves

return M
