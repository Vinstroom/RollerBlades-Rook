-- scoring_2_spec.lua

local M = require "rook/scoring_2"

describe("rook/scoring_2", function()
  it("calculates the score correctly for a simple solution", function()
    local score = M.calculate_score("A1>A2>B1>B2")
    assert.approximately(score, 11.5, 0.01)
  end)

  it("encourages shorter solutions", function()
    local short_score = M.calculate_score("A1>A2")
    local long_score = M.calculate_score("A1>A2>A3>B1>B2>B3>C1>C2>C3")
    assert.True(short_score < long_score)
  end)
end)
