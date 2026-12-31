local cupid = require("cupid")
local grid = require("grid")
local route = require("route")
local moves = require("moves")
local monster = require("monster")
local enemy = require("enemy")

function love.load()
  route.clear(monster.col, monster.row)
end

function love.update(dt)
  if  monster.update(dt) then
    route.clear(monster.col, monster.row)
  end
end

local function restart()
  monster.col, monster.row, monster.hp = 1, 3,10
  enemy.col, enemy.row, enemy.hp = 6, 3, 10
  route.clear(monster.col, monster.row)  
end

function love.keypressed(key)
  if key == "r" and not monster.busy() then restart() return end
  if enemy.hp == 0 or monster.hp == 0 then return end
  if monster.busy() then return end
  local move = moves[tonumber(key)]
  if key == "return" then
    monster.go(route.tiles)
  elseif move then
    route.place(move)
  end
end

function love.mousepressed(px, py, button)
  if enemy.hp == 0 or monster.hp == 0 then return end
  if monster.busy() then return end
  if button == 1 then
    local col, row = grid.tileAt(px, py)
    if col then route.add(col, row) end
  elseif button == 2 then
    route.clear(monster.col, monster.row)
  end
end

function love.draw()
  love.graphics.clear(0.55, 0.5, 0.6)
  grid.draw()
  for i, tile in ipairs(route.tiles) do
    grid.hl(tile.col, tile.row)
  end
  love.graphics.setColor(0, 0, 0)
    for _, tile in ipairs(route.tiles) do
      if tile.move then
        local x = grid.x + (tile.col - 1) * grid.size
        local y = grid.y + (tile.row - 1) * grid.size
        love.graphics.print(tile.move.name, x + 4, y + 40)
        end
      end
    love.graphics.print("Energy: " .. route.energy - route.used(), 20, 20)
  local x = grid.x + (monster.col - 1) * grid.size + 30
  local y = grid.y + (monster.row - 1) * grid.size + 30
  love.graphics.setColor(0.2, 0.3, 0.8)
  love.graphics.circle("fill", x, y, 20)
  love.graphics.print(monster.action or "", x - 15, y - 45)

  local ex = grid.x + (enemy.col - 1) * grid.size + 30
  local ey = grid.y + (enemy.row - 1) * grid.size + 30
  love.graphics.setColor(0.7, 0.1, 0.1)
  if enemy.hp > 0 then love.graphics.circle("fill", ex, ey, 20) end
  love.graphics.print("Enemy HP: " .. enemy.hp, 20, 40)
  love.graphics.print("Your HP: " .. monster.hp, 20, 60)
  if enemy.hp == 0 then
    love.graphics.print("You win!!", 360, 60)

  elseif monster.hp == 0 then
    love.graphics.print("You lose!!!", 360, 60)
  end
end

--to check--- faahhhh ddddd idk iis my name,, my job is to make gams, also ps. i am a worm
