package = "rollerblades-rook"
version = "dev-1"
source = { url = "git+https://github.com/Vinstroom/RollerBlades-Rook.git" }
description = {
   summary = "Sliding-puzzle engine: a rook on rollerblades glides until it hits something.",
   license = "MIT",
}
dependencies = { "lua >= 5.4" }
test_dependencies = { "busted" }
build = {
   type = "builtin",
   modules = {
      ["rook"] = "rook/init.lua",
   },
}
