describe("rook/bfs_iterator", function()
  local BFSIterator = require("rook.bfs_iterator")

  it("should visit nodes in BFS order", function()
    -- Create a simple graph for testing
    local adj_list = {
      A = {"B", "C"},
      B = {"D", "E"},
      C = {"F"},
      D = {},
      E = {"F"},
      F = {}
    }

    local iter = BFSIterator.new(adj_list, "A")
    local visited = {}

    for node in iter do
      table.insert(visited, node)
    end

    assert.are.same({ "A", "B", "C", "D", "E", "F" }, visited)
  end)

  it("should stop visiting nodes when the queue is empty", function()
    local adj_list = {}
    local iter = BFSIterator.new(adj_list, "A")

    assert.is_nil(iter())
  end)
end)
