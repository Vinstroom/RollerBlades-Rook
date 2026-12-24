local M = require "rook.init"

describe("rook.init module", function()
  describe("loadDifficultyConfig", function()
    it("loads default values when config is not provided", function()
      local config = M.loadDifficultyConfig()
      assert(config.wallPenalty == 10)
      assert(config.roughPenalty == 5)
      assert(config.teleportPenalty == 3)
      assert(config.crumbleBonus == 0)
      assert(config.maxScore == 1000)
      assert(config.minScore == 0)
    end)

    it("uses provided config values when present", function()
      local cfg = { wallPenalty = 50, roughPenalty = 20 }
      local config = M.loadDifficultyConfig(cfg)
      assert(config.wallPenalty == 50)
      assert(config.roughPenalty == 20)
      assert(config.teleportPenalty == 3)
      assert(config.crumbleBonus == 0)
      assert(config.maxScore == 1000)
      assert(config.minScore == 0)
    end)
  end)

  describe("isCrumbling", function()
    it("returns false for invalid board", function()
      assert(not M.isCrumbling(nil, 1, 1))
      assert(not M.isCrumbling({ cells = {} }, 1, 1))
      assert(not M.isCrumbling({ cells = { {} } }, 1, 1))
    end)

    it("returns true for crumbling ice", function()
      local board = { cells = { { "~.", "~" } } }
      assert(M.isCrumbling(board, 1, 1))
    end)
  end)

  describe("parse", function()
    it("parses board with teleports", function()
      local text = [[
#~###
TtTt
##T##
TtTt
~###~
      ]]
      local board, config = M.parse(text)
      assert(#board.teleports == 4)
      assert(config.wallPenalty == 10)
    end)
  end)

  describe("slide", function()
    it("stops at teleport destination", function()
      local text = [[
#~###
T  T
##T##
T  T
~###~
      ]]
      local board, config = M.parse(text)
      local r, c, penalty = M.slide(board, 2, 2, "right", config)
      assert(r == 2 and c == 4 and penalty == 9)
    end)
  end)
end)
