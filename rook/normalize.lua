-- normalize.lua – String normalization for move notation.
-- Provides helpers to trim, collapse whitespace, and standardize
-- directional characters and separators used in puzzle move sequences.

local M = {}

-- Mapping of directional aliases to canonical single-character forms.
local DIRECTION_MAP = {
    up = 'U', down = 'D', left = 'L', right = 'R',
    u = 'U', d = 'D', l = 'L', r = 'R',
    ['^'] = 'U', ['v'] = 'D', ['<'] = 'L', ['>'] = 'R',
}

-- Build reverse mapping for single-character canonical directions.
local CANONICAL = { U = true, D = true, L = true, R = true }

--- Normalize a move notation string.
-- Trims surrounding whitespace, collapses multiple spaces,
-- converts directional aliases to canonical uppercase (U/D/L/R),
-- and ensures uniform internal spacing between moves.
-- @param s string: raw move notation (e.g., "Up   D  , L  l")
-- @return string: normalized move string (e.g., "U D L L")
-- @return nil, err: if input is not a string
function M.normalize(s)
    if type(s) ~= 'string' then
        return nil, 'expected string, got ' .. type(s)
    end

    -- Trim leading/trailing whitespace.
    s = s:match('^%s*(.-)%s*$')
    if not s or s == '' then
        return ''
    end

    -- Collapse internal whitespace and commas to single space.
    s = s:gsub('[,;]', ' ')
    s = s:gsub('%s+', ' ')

    -- Split into tokens and normalize each.
    local tokens = {}
    for token in s:gmatch('%S+') do
        local norm = DIRECTION_MAP[token:lower()]
        if norm then
            tokens[#tokens + 1] = norm
        elseif token:len() == 1 and CANONICAL[token:upper()] then
            tokens[#tokens + 1] = token:upper()
        else
            -- Preserve unknown tokens as-is (e.g., 'P' for pause?).
            tokens[#tokens + 1] = token
        end
    end

    return table.concat(tokens, ' ')
end

--- Quick check if a string is already normalized.
-- A normalized move string consists only of uppercase U/D/L/R
-- separated by single spaces, with no leading/trailing whitespace.
-- @param s string: candidate string
-- @return boolean
function M.is_normalized(s)
    if type(s) ~= 'string' then
        return false
    end
    -- Pattern: optional empty or a sequence of U/D/L/R delimited by single spaces.
    return s:match('^[UDLR]( [UDLR])*$') ~= nil or s == ''
end

--- Strip all spaces from a move string, returning compact notation.
-- Useful for hashing or compact output. Ex: "U D L" -> "UDL"
-- @param s string: move notation
-- @return string
function M.compact(s)
    if type(s) ~= 'string' then
        return ''
    end
    return (s:gsub('%s+', ''))
end

return M
