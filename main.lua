local cupid = require("cupid")
local grid = require("grid")

function love.draw()
  love.graphics.clear(0.55, 0.5, 0.6)
  grid.draw()
end
