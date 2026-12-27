-- rook/config.lua

local M = {}

-- Default configuration
M.defaults = {
  width = 5,
  height = 5,
  start_x = 1,
  start_y = 1,
  end_x = 3,
  end_y = 3,
  allow_diagonal = false,
  special_tiles = {}
}

-- Load configuration from a given table, with defaults
function M.load(config)
  return {
    width = config.width or M.defaults.width,
    height = config.height or M.defaults.height,
    start_x = config.start_x or M.defaults.start_x,
    start_y = config.start_y or M.defaults.start_y,
    end_x = config.end_x or M.defaults.end_x,
    end_y = config.end_y or M.defaults.end_y,
    allow_diagonal = config.allow_diagonal == nil and M.defaults.allow_diagonal or config.allow_diagonal,
    special_tiles = config.special_tiles or M.defaults.special_tiles
  }
end

-- Return the module table
return M
