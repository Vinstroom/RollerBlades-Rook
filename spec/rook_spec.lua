describe("rook module", function()
  local rook, M

  before_each(function()
    rook, M = require("rook")
  end)

  describe(".parse()", function()
    it("parses a board with a single teleport", function()
      local text = [[
#o...#.o
To.#
R...
  ]]
      local board, difficulty = M.parse(text)
      assert.are.same({ { 0, 2 }, { 1, 1 } }, { M.R, M.C })
      assert.are.same({ 1, 2 }, { M.T_FROM_ROW, M.T_FROM_COL })
      assert.are.same({ 2, 1 }, { M.T_TO_ROW, M.T_TO_COL })
      assert.are.same({ { 1 }, { 3 } }, { board.rows, board.cols })
      assert.are.same(10, difficulty.wallPenalty)
      assert.are.same(5, difficulty.roughPenalty)
    end)

    it("parses a board with multiple teleports", function()
      local text = [[
#o...#...#o#
T....#o...#
....T...t#
o....#.T..#
R...#
  ]]
      local board, difficulty = M.parse(text)
      assert.are.same({ { 1, 3 }, { 2, 4 }, { 3, 7 }, { 4, 3 } }, { M.T_FROM_ROW, M.T_FROM_COL })
      assert.are.same({ { 2, 5 }, { 4, 9 }, { 3, 9 }, { 4, 6 } }, { M.T_TO_ROW, M.T_TO_COL })
      assert.are.same({ 5, 9 }, { board.rows, board.cols })
    end)
  end)

  describe(".slide()", function()
    it("falls into a hole", function()
      local board = {
        cells = { { "#", "o", "#" }, { "#", ".", "#" }, { "R", ".", "#" } },
        rows = 3,
        cols = 3,
        teleports = {},
      }
      local difficulty = { wallPenalty = 10, roughPenalty = 5, teleportPenalty = 0 }
      local r, c, penalty = M.slide(board, 1, 2, "SOUTH", difficulty)
      assert.are.same(2, r)
      assert.are.same(2, c)
      assert.are.same(10, penalty)
    end)

    it("stops on a wall", function()
      local board = {
        cells = { { "#", "o", "#" }, { "#", ".", "#" }, { "#", "R", "o" } },
        rows = 3,
        cols = 3,
        teleports = {},
      }
      local difficulty = { wallPenalty = 10, roughPenalty = 5, teleportPenalty = 0 }
      local r, c, penalty = M.slide(board, 1, 2, "SOUTH", difficulty)
      assert.are.same(2, r)
      assert.are.same(2, c)
      assert.are.same(0, penalty)
    end)

    it("uses a teleport", function()
      local board = {
        cells = { { "#", "o", "#" }, { "T", ".", "#" }, { "R", ".", "#" } },
        rows = 3,
        cols = 3,
        teleports = { { 1, 1, from = true }, { 2, 2, to = true } },
      }
      local difficulty = { wallPenalty = 10, roughPenalty = 5, teleportPenalty = 3 }
      local r, c, penalty = M.slide(board, 1, 2, "SOUTH", difficulty)
      assert.are.same(2, r)
      assert.are.same(2, c)
      assert.are.same(3, penalty)
    end)
  end)
end)
