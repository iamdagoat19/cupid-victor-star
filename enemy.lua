local enemy = { col = 6, row = 3, hp = 10}

function enemy.hit(move, col, row)
  local distance = math.abs(col - enemy.col) + math.abs(row - enemy.row)
  if distance <= move.range then
    enemy.hp = math.max(enemy.hp - move.damage, 0)
  end
end

local function sign(n)
  if n > 0 then return 1  elseif n < 0 then return -1 end
  return 0
end

function enemy.step(target)
  if enemy.hp <= 0 then return end
  local dc, dr = target.col - enemy.col, target.row -enemy.row
  if math.abs(dc) + math.abs(dr) > 1 then
    if math.abs(dc) > math.abs(dr) then
      enemy.col = enemy.col + sign(dc)
    else
      enemy.row = enemy.row + sign(dr)
    end
  elseif target.action ~= "Guard" then
    target.hp = math.max(target.hp - 2, 0)
  end
end

return enemy