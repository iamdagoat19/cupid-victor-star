local cupid = require("cupid")
local grid = require("grid")
local selected

function love.mousepressed(px, py, button, istouch)
  if button == 1 then
    local col, row = grid.tileAt(px, py)
    if col then
      selected = {col = col, row = row}
    end
  end
end

function love.draw()
  love.graphics.clear(0.55, 0.5, 0.6)
  grid.draw()
  if selected then
    grid.hl(selected.col, selected.row)
  end
end
