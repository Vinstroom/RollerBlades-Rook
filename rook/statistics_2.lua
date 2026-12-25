-- rook/statistics.lua

-- Public interface
local M = {
    new = new,
}

-- Statistics for slide moves
local Statistics = {}
Statistics.__index = Statistics

function Statistics.new()
    local self = setmetatable({}, Statistics)
    self.slide_count = 0
    self.max_slide_length = 0
    return self
end

function Statistics.slide(self)
    self.slide_count = self.slide_count + 1
    self.max_slide_length = math.max(self.max_slide_length, self.slide_count)
end

function Statistics.reset(self)
    self.slide_count = 0
    self.max_slide_length = 0
end

function Statistics.get_slide_count(self)
    return self.slide_count
end

function Statistics.get_max_slide_length(self)
    return self.max_slide_length
end

return M
