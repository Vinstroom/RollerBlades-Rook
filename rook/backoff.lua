local M = {}

local function sleep(ms)
    os.execute("sleep " .. ms .. "ms")
end

function M.parseWithRetry(parseFunc, boardStr)
    for attempt = 1, 3 do
        local parsedBoard, err = parseFunc(boardStr)
        if not err then
            return parsedBoard
        end
        print("Parse attempt " .. attempt .. " failed: " .. err)
        print("Retrying in 500ms...")
        sleep(500)
    end
    return nil, "Failed to parse board after 3 attempts"
end

return M
