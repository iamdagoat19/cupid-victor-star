local grid = {}

grid.cols, grid.rows = 8, 6
grid.size = 64
grid.x, grid.y = 144, 108

function grid.draw()
  love.graphics.setColor(1, 0.5, 0.1)
  for row = 1, grid.rows do
    for col = 1, grid.cols do
      local x = grid.x + (col - 1) * grid.size
      local y = grid.y + (row - 1)* grid.size
      love.graphics.rectangle("fill", x, y, grid.size - 4, grid.size - 4)
    end
  end
end
function grid.tileAt(px, py)
  local col = math.floor((px - grid.x)/grid.size) + 1
  local row = math.floor((py - grid.y)/grid.size) + 1
  if col >= 1 and col <= grid.cols and row >= 1 and row <= grid.rows then
    return col, row
  end
end

function grid.hl(col, row)
  love.graphics.setColor(1, 1, 1)
  local x = grid.x + (col - 1) * grid.size
  local y = grid.y + (row - 1) * grid.size
  love.graphics.rectangle("fill", x, y, grid.size - 4, grid.size - 4)
end
return grid