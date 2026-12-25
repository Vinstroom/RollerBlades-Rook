-- rook/normalizer.lua

--- Normalize a string by lowercasing, removing leading/trailing whitespace, and replacing multiple spaces with a single space.
---@param s string
---@return string
local function normalize(s)
  return s:lower():trim():gsub(" +", " ")
end

--- Normalize and return all strings in a table.
---@param t table
---@return table
local function normalize_all(t)
  local normalized = {}
  for _, v in ipairs(t) do
    table.insert(normalized, normalize(v))
  end
  return normalized
end

return {
  normalize = normalize,
  normalize_all = normalize_all,
}
