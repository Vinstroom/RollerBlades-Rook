require "busted.init"

local M = require "rook/state_machine"

describe("StateMachine", function()
  local sm

  before_each(function()
    sm = M.new("initial", { ["initial"] = function(_, event) return event .. "_next" end })
  end)

  it("creates a new state machine with the initial state", function()
    assert.are.same(sm:getState(), "initial")
  end)

  it("transitions to the next state based on the current state and event", function()
    local nextState = sm:transition("event")
    assert.are.same(nextState, "event_next")
  end)

  it("returns nil if no transition is possible", function()
    sm.state = "final"
    local nextState = sm:transition("event")
    assert.is_nil(nextState)
  end)
end)
