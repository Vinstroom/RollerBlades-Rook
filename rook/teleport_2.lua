-- rook/teleport.lua

--- Spread teleport data to neighbors.
--- @param grid M.GRID
--- @param teleports M.TELEPORTS
--- @return void
local function spread_teleports(grid, teleports)
  for _, { x, y, target_x, target_y } in ipairs(teleports) do
    local target = M.destination({ x, y }, { target_x, target_y }, grid)
    if target then
      grid[x][y] = target
      grid[target_x][target_y] = { x, y }
    end
  end
end

--- Check if a position is on a teleport.
--- @param pos M.POSITION
--- @param teleports M.TELEPORTS
--- @return boolean
local function is_teleport(pos, teleports)
  for _, { x, y } in ipairs(teleports) do
    if pos.x == x and pos.y == y then return true end
  end
  return false
end

--- @class M
--- @field GRID table
--- @field POSITION { x: number, y: number }
--- @field TELEPORTS { x: number, y: number, target_x: number, target_y: number }[]

return {
  spread_teleports = spread_teleports,
  is_teleport = is_teleport,
}
