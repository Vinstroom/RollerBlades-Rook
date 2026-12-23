local M = {}

local scoring = require('rook.scoring')

describe('Scoring module', function()
  describe('getDifficultyScore', function()
    it('should return 0 for empty move history', function()
      assert.are.equals(0, scoring.getDifficultyScore{})
    end)

    it('should calculate the sum of all moves', function()
      local moveHistory = {'L', 'R', 'U', 'D', 'LU'}
      assert.are.equals(5, scoring.getDifficultyScore(moveHistory))
    end)
  end)

  describe('normalizeScore', function()
    it('should divide by 10 and round to the nearest integer', function()
      assert.are.equals('2', scoring.normalizeScore(20))
      assert.are.equals('3', scoring.normalizeScore(35))
    end)

    it('should replace scores over 999 with "EXTREME"', function()
      assert.are.equals('EXTREME', scoring.normalizeScore(1000))
      assert.are.equals('EXTREME', scoring.normalizeScore(5000))
    end)
  end)
end)

return M
