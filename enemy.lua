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

function enemy.next(col, row, target)
  local dc, dr = target.col - col, target.row - row
  if math.abs(dc) + math.abs(dr) >  1 then
    if math.abs(dc) > math.abs(dr) then
      col = col + sign(dc)
    else
      row = row + sign(dr)
    end
  end
  return col, row
end

function enemy.step(target)
  if enemy.hp <= 0 then return end
  local dist = math.abs(target.col - enemy.col) + math.abs(target.row - enemy.row)
  if dist > 1 then
    enemy.col, enemy.row = enemy.next(enemy.col, enemy.row, target)
  elseif target.action ~= "Guard" then
    target.hp = math.max(target.hp - enemy.damage, 0)
  end
end

return enemy