-- rook/move_notation.lua

local M = {}

M.State = {
    IDLE = 1,
    MOVING = 2,
    NOTATING = 3,
}

M.new = function(self)
    local state = { currentState = M.State.IDLE }
    return setmetatable(state, self)
end

function M:transition(newState)
    self.currentState = newState
end

function M:is Idle()
    return self.currentState == M.State.IDLE
end

function M:isMoving()
    return self.currentState == M.State.MOVING
end

function M:isNotating()
    return self.currentState == M.State.NOTATING
end

return M
