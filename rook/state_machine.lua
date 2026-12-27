-- rook/state_machine.lua

local M = {}

--- Creates a new state machine with initial state and transition functions.
-- @param initialState The initial state.
-- @param transitions A table of transition functions, indexed by state.
-- @return A new state machine instance.
function M.new(initialState, transitions)
  local sm = setmetatable({}, { __index = { state = initialState } })
  sm.transitions = transitions
  return sm
end

--- Transitions the state machine to the next state based on the current state and event.
-- @param event The event that triggered the transition.
-- @return The next state, or nil if no transition was possible.
function M:transition(event)
  local transitionFunc = self.transitions[self.state]
  if transitionFunc then
    return transitionFunc(self, event)
  end
  return nil
end

--- Returns the current state of the state machine.
-- @return The current state.
function M:getState()
  return self.state
end

return M
