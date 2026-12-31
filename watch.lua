local watch = { open = true, index = 1}

watch.spin = 0

watch.list = {
  {name = "M A", hp = 10, energy = 8, color = {0.2, 0.3, 0.8}, moves = {1, 2, 3}},
  {name = "M B", hp = 16, energy = 6, color = {0.1, 0.5, 0.2}, moves = {1, 4, 3}},
  {name = "M C", hp = 7, energy = 11, color = {0.9, 0.8, 0.1}, moves = {2, 3}},
}

function watch.turn(dir)
  watch.index = (watch.index - 1 + dir) % #watch.list + 1
  watch.spin = watch.spin + dir * math.pi * 2 / #watch.list
end

function watch.current()
  return watch.list[watch.index]
end

function watch.tapped(x, y)
  return (x - 400)^2 + (y - 300)^2 <= 80^2
end

function watch.draw()
  local m = watch.current()
  love.graphics.setColor(0.15, 0.15, 0.18)
  love.graphics.circle("fill", 400, 300, 120)
  love.graphics.setColor(m.color)
  love.graphics.circle("fill", 400, 300, 80)
  love.graphics.setColor(1, 1, 1)
  love.graphics.print(m.name, 368, 285)
  love.graphics.print("HP " .. m.hp .. " EN " .. m.energy, 365, 305)
  love.graphics.print("Turn: arrows or scroll. Summon: tap", 290, 450)
end

  for i, other in ipairs(watch.list) do
    local angle = -math.pi/2 + (i - watch.index) * math.pi * 2 / #watch.list + watch.spin
    love.graphics.setColor(other.color)
    love.graphics.circle("fill", 400 + math.cos(angle) * 100, 300 + math.sin(angle) * 100, 12)
end

function watch.update(dt)
  watch.spin = watch.spin - watch.spin * math.min(dt * 10, 1)
end

return watch
