local enemy = require("enemy")
local monster = {col = 1, row = 3, hp = 10}
local path, step, timer

function monster.go(tiles)
  path, step, timer = tiles, 1, 0
end

function monster.busy()
  return path ~= nil
end

function monster.update(dt)
  if not path then return end
  timer = timer + dt
  if timer < 0.5 then return end
  timer = 0
local tile = path[step]
  if tile then
    monster.col, monster.row = tile.col, tile.row
    monster.action = tile.move and tile.move.name
    if tile.move then enemy.hit(tile.move, monster.col, monster.row) end
    enemy.step(monster)
    if monster.hp == 0 then step = #path + 1 end
    step = step + 1
  else
    path, monster.action = nil, nil

    return true
  end
end

return monster
