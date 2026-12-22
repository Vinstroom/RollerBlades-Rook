local rook = require("rook")

describe("rook", function()
  local board = rook.parse([[
#######
#R...o#
#.#.#.#
#.....#
#.G#..#
#######
]])

  it("glides until a wall", function()
    assert.are.same({ 5, 2 }, { rook.slide(board, 2, 2, "down") })
  end)

  it("stops on a rough patch", function()
    assert.are.same({ 2, 6 }, { rook.slide(board, 2, 2, "right") })
  end)

  it("finds the shortest solution", function()
    assert.are.same({ "down", "right" }, rook.solve(board))
  end)

  it("returns nil when the goal can only be passed through", function()
    assert.is_nil(rook.solve(rook.parse("#####\n#RG.#\n#####")))
  end)
end)
