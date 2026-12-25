-- rook/config.lua

local M = {}

--- Loads the configuration for slide moves.
-- @param specTable { table } - The specification table.
-- @return { table } - The configuration table.
function M.load_config(specTable)
  local config = {
    initial_position = specTable.initial_position or {1, 1},
    target_position = specTable.target_position or {1, 1},
    slide_length = specTable.slide_length or 3,
    special_tiles = specTable.special_tiles or {},
  }

  -- More configurations can be added here as needed.

  return config
end

return M
