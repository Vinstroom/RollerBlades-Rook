local calc = require("rook.calculator")

describe("calculator", function()
  describe("add", function()
    it("adds two positive integers", function()
      assert.are_equal(5, calc.add(2, 3))
    end)

    it("adds a positive and a negative integer", function()
      assert.are_equal(1, calc.add(4, -3))
    end)

    it("adds two zeros", function()
      assert.are_equal(0, calc.add(0, 0))
    end)
  end)

  describe("subtract", function()
    it("subtracts two positive integers", function()
      assert.are_equal(2, calc.subtract(5, 3))
    end)

    it("subtracts a negative number", function()
      assert.are_equal(7, calc.subtract(5, -2))
    end)
  end)

  describe("multiply", function()
    it("multiplies two positive integers", function()
      assert.are_equal(12, calc.multiply(3, 4))
    end)

    it("multiplies by zero", function()
      assert.are_equal(0, calc.multiply(5, 0))
    end)
  end)

  describe("divide", function()
    it("divides two positive integers", function()
      assert.are_equal(3, calc.divide(9, 3))
    end)

    it("handles non-integer division", function()
      assert.are_equal(2.5, calc.divide(5, 2))
    end)
  end)
end)
