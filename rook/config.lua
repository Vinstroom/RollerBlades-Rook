-- rook/config.lua

local M = {}

--- Loads the configuration for slide moves and teleports.
-- @param specTable { table } - The specification table.
-- @return { table } - The configuration table.
function M.load_config(specTable)
  local config = {
    initial_position = specTable.initial_position or {1, 1},
    target_position = specTable.target_position or {1, 1},
    slide_length = specTable.slide_length or 3,
    special_tiles = specTable.special_tiles or {},
  }

  -- Validate and load teleport configuration
  if specTable.teleports then
    for _, teleport in ipairs(specTable.teleports) do
      assert(#teleport == 2, "Teleport must be an array of two positions")
      for _, pos in ipairs(teleport) do
        assert(#pos == 2, "Position must be an array of two coordinates")
      end
      table.insert(config.special_tiles, {type = "teleport", positions = teleport})
    end
  end

  return config
end

return M
