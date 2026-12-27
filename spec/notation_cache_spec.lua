local M = {}
local notation_cache = require("rook.notation_cache")

describe("notation_cache", function()
  describe("cached_notation", function()
    it("returns a function", function()
      local dummy = function() end
      local cached = notation_cache.cached_notation(dummy)
      assert.is_function(cached)
    end)

    it("caches the result of the underlying function", function()
      local call_count = 0
      local dummy = function(self, a, b)
        call_count = call_count + 1
        return a .. b
      end
      local cached = notation_cache.cached_notation(dummy)

      local obj = {}
      local first = cached(obj, "hello", "world")
      local second = cached(obj, "hello", "world")

      assert.equals("helloworld", first)
      assert.equals("helloworld", second)
      assert.equals(1, call_count)
    end)

    it("separates caches for different argument sets", function()
      local call_count = 0
      local dummy = function(self, a)
        call_count = call_count + 1
        return a
      end
      local cached = notation_cache.cached_notation(dummy)

      local obj = {}
      cached(obj, "first")
      cached(obj, "second")

      assert.equals(2, call_count)
    end)

    it("uses separate caches for different self objects", function()
      local call_count = 0
      local dummy = function(self, a)
        call_count = call_count + 1
        return a
      end
      local cached = notation_cache.cached_notation(dummy)

      local obj1 = {}
      local obj2 = {}
      cached(obj1, "data")
      cached(obj2, "data")

      assert.equals(2, call_count)
    end)

    it("returns cached result for repeated same arguments on same self", function()
      local call_count = 0
      local dummy = function(self, a, b)
        call_count = call_count + 1
        return a .. b
      end
      local cached = notation_cache.cached_notation(dummy)

      local obj = {}
      cached(obj, "x", "y")
      cached(obj, "x", "y")
      local result = cached(obj, "x", "y")

      assert.equals("xy", result)
      assert.equals(1, call_count)
    end)
  end)
end)

return M
