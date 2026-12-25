-- normalize.lua – String normalization for move notation.
-- Provides helpers to trim, collapse whitespace, and standardize
-- directional characters and separators used in puzzle move sequences.
-- Also includes a retry/backoff helper for teleport-related operations.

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

--- Retry a function with exponential backoff, returning the result.
-- Designed for teleport-related operations that may have transient
-- failures (e.g., resolving a teleport target when the board state
-- changes). The function is retried if it returns nil, err.
-- Default: up to 5 retries, initial delay 0.1s, max delay 2s.
-- @param fn function: the function to retry; must return (result, err)
-- @param opts table|nil: optional overrides { retries, base_delay, max_delay }
-- @return result, err: final result or nil and error message
function M.retry_with_backoff(fn, opts)
    opts = opts or {}
    local max_retries = opts.retries or 5
    local base_delay = opts.base_delay or 0.1
    local max_delay = opts.max_delay or 2.0
    local last_err

    for attempt = 0, max_retries do
        local ok, result_or_err = pcall(fn)
        if ok then
            -- fn returned successfully; check if it's a success or nil+err
            if result_or_err ~= nil then
                return result_or_err
            end
            -- result was nil; could be an error condition from fn
            -- assume fn returns nil, err_message on failure
            -- We need to get the second return value from fn
            -- Re-run to capture both returns
            local res, err = fn()
            if res ~= nil then
                return res
            end
            last_err = err or 'unknown error'
        else
            -- pcall caught an error: result_or_err is the error message
            last_err = tostring(result_or_err)
        end

        if attempt < max_retries then
            -- Calculate delay: exponential backoff with jitter
            local delay = math.min(base_delay * (2 ^ attempt), max_delay)
            -- Add a small random jitter (0-10% of delay)
            delay = delay * (0.9 + 0.2 * math.random())
            -- Use socket.sleep or a simple busy-wait; prefer os.execute for portability
            -- Since we cannot use external rocks, use a simple loop
            local start = os.clock()
            while os.clock() - start < delay do
                -- busy wait
            end
        end
    end

    return nil, 'retry exhausted: ' .. (last_err or 'unknown error')
end

return M
