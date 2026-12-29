local grid = {}

grid.cols, grid.rows = 8, 6
grid.size = 64
grid.x, grid.y = 144, 108

function grid.draw()
  love.graphics.setColor(2, 0.5, 0.3)
  for row = 1, grid.rows do
    for col = 1, grid.cols do
      local x = grid.x + (col - 1) * grid.size
      local y = grid.y + (row - 1)* grid.size
      love.graphics.rectangle("fill", x, y, grid.size - 4, grid.size - 4)
    end
  end
end

return grid