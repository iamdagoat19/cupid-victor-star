local cupid = require("cupid")
local grid = require("grid")
local route = require("route")
local moves = require("moves")
local monster = require("monster")
local enemy = require("enemy")
local sprites = require("sprites")
local watch = require("watch")
local chosen
local enemySprite = sprites.new("sprites/en1.png", 5, 7)
local music = require("music")

function love.load()
  route.clear(monster.col, monster.row)
  music.load("select", "music/select.wav")
  music.load("battle", "music/battle.wav")
end

function love.update(dt)
  music.play(watch.open and "select" or "battle")
  watch.update(dt)
  if  monster.update(dt) then
    route.clear(monster.col, monster.row)
  end
end

local level = 1
local levels = {
  { col = 6, row = 3, hp = 10, damage = 2},
  {col = 8, row = 1, hp = 14, damage = 2 },
  { col = 8, row = 6, hp = 18, damage = 3},
}

local function restart()
  monster.col, monster.row, monster.hp = 1, 3, chosen.hp
  local l = levels[level]
  enemy.col, enemy.row, enemy.hp, enemy.damage = l.col, l.row, l.hp, l.damage
  route.energy = chosen.energy
  route.clear(monster.col, monster.row)
end

local title, muted = true, false
local bigFont = love.graphics.newFont(48)

  local function drawTitle() -- planned on making a shrot fomr, but no
  local normal = love.graphics.getFont()
  love.graphics.setColor(1, 1, 1)
  love.graphics.setFont(bigFont)
  love.graphics.printf("Victor Star", 0, 150, 800, "center")
  love.graphics.setFont(normal)
  love.graphics.printf("Click the tiles to draw. Press 1-3 to add moves. \nR: retry T: watch", 0, 280, 800, "center")
  love.graphics.printf("Press Enter to Start", 0, 400, 800, "center")
  end

local function MBt()
  love.graphics.setColor(0.15, 0.15, 0.18)
  love.graphics.rectangle("fill", 680, 550, 100, 35)
  love.graphics.setColor(1, 1, 1)
  love.graphics.printf(muted and "Music: off" or "Music: on", 680, 560, 100, "center")
end

function love.keypressed(key)
  if  title then
    if key == "return" then title = false end
    return
  end
  if watch.open then
    if key == "left" then watch.turn(-1) end
    if key == "right" then watch.turn(1) end
    return
  end
  if key == "n" and enemy.hp == 0 and level < #levels and not monster.busy() then
    level = level + 1
    watch.open = true
    return
  end

  if key == "t" and not monster.busy() then watch.open = true return end
  if key == "r" and not monster.busy() then restart() return end
  if enemy.hp == 0 or monster.hp == 0 then return end
  if monster.busy() then return end
  local move = moves[chosen.moves[tonumber(key)]]
  if key == "return" then
    monster.go(route.tiles)
  elseif move then
    route.place(move)
  end
end

function love.mousepressed(px, py, button)
  if button == 1 and px >= 680 and px <= 780 and py >= 550 and py <= 585 then
    muted = not muted
    love.audio.setVolume(muted and 0 or 1)
    return
  end
  if title then return end
  if watch.open then
    if button == 1 and watch.tapped(px, py) then
      chosen, watch.open = watch.current(), false
      restart()
    end
    return
  end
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
  if title then drawTitle() MBt() return end
  if watch.open then watch.draw() MBt() return end
  grid.draw() --grid, hl
  for i, tile in ipairs(route.tiles) do
    grid.hl(tile.col, tile.row)
  end
  love.graphics.setColor(0, 0, 0) --4 names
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
  love.graphics.setColor(chosen.color)
  if chosen.sprite then
    sprites.draw(chosen.sprite,  x-32, y-32, 2)
  else
    love.graphics.circle("fill", x, y, 20) --backup
  end
  love.graphics.setColor(chosen.color)
  love.graphics.print(monster.action or "", x - 15, y-45)

  local ex = grid.x + (enemy.col - 1) * grid.size + 30
  local ey = grid.y + (enemy.row - 1) * grid.size + 30
  love.graphics.setColor(0.7, 0.1, 0.1)

  if enemy.hp > 0 then sprites.draw(enemySprite, ex - 32, ey - 32, 2) end
  love.graphics.setColor(0.7, 0.1, 0.1)
  love.graphics.print("Enemy HP: " .. enemy.hp, 20, 40)
  love.graphics.print("Your HP: " .. monster.hp, 20, 60)

  if not monster.busy() and enemy.hp > 0 then
    love.graphics.setColor(0.7, 0.1, 0.1)
    local col, row = enemy.col, enemy.row
    for i, tile in ipairs(route.tiles) do
      col, row = enemy.next(col, row, tile)
      local x = grid.x + (col - 1) * grid.size
      local y = grid.y + (row - 1) * grid.size
      love.graphics.print(i, x+4 + (i - 1)* 9, y + 20)
    end
  end

  love.graphics.setColor(0, 0, 0)
  for i, id in ipairs(chosen.moves) do
    local m = moves[id]
    love.graphics.print(i .. ". " .. m.name .. " (" .. m.cost .. ")", 20, 80 + i * 20)
  end --this is for showing the choices

  love.graphics.setColor(0, 0, 0)
  love.graphics.print("Level " .. level, 700, 20)
  if enemy.hp == 0 and level < #levels then
    love.graphics.print("Press N for the next fight", 320, 80)
  end --level

  if enemy.hp == 0 then
    love.graphics.print("You win!!", 360, 60)
  elseif monster.hp == 0 then
    love.graphics.print("You lose!!!", 360, 60)
  end
  MBt()
end

function love.wheelmoved(x, y)
  if watch.open and y ~= 0 then watch.turn(y > 0 and -1 or 1) end
  if not title and watch.open and y ~= 0 then watch.turn(y > 0 and -1 or 1) end
end

--to check--- faahhhh ddddd idk iis my name,, my job is to make gams, also ps. i am a worm
