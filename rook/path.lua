-- rook/path.lua

-- M is the module table
local M = {}

-- Parses a move string into a path table
function M.parse_path(move_string)
  local path, current_x, current_y = {}, 0, 0

  for i = 1, #move_string do
    local dir = move_string:sub(i, i)
    current_x, current_y = current_x + (dir == '>' and 1 or (dir == '<' and -1 or 0)),
                            current_y + (dir == 'v' and 1 or (dir == '^' and -1 or 0))

    table.insert(path, {current_x, current_y})
  end

  return path
end

-- Returns the module table
return M
