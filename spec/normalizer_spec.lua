describe("rook.normalizer", function()
  local M = require("rook.normalizer")

  it("correctly normalizes a single string", function()
    assert.are.same("hello world", M.normalize("Hello World  "))
    assert.are.same("helloworld", M.normalize("HELLO WORLD   "))
  end)

  it("correctly normalizes all strings in a table", function()
    local t = { "  Hello World  ", "HELLO WORLD   " }
    local expected = { "hello world", "hello world" }
    assert.are.same(expected, M.normalize_all(t))
  end)
end)
