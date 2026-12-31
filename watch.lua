local sprites = require("sprites")
local watch = { open = true, index = 1}

watch.spin = 0

watch.list = {
  {name = "Malvik", hp = 10, energy = 8, color = {0.2, 0.3, 0.8}, moves = {1, 2, 3}, sprite = sprites.new("sprites/m1.png", 5, 7)},
  {name = "Militron", hp = 16, energy = 6, color = {0.1, 0.5, 0.2}, moves = {1, 4, 3}, sprite = sprites.new("sprites/m2.png", 5, 7)},
  {name = "Sweeper", hp = 7, energy = 11, color = {0.9, 0.8, 0.1}, moves = {2, 3}, sprite = sprites.new("sprites/m3.png", 5, 7)},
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
  if m.sprite then sprites.draw(m.sprite, 368, 220, 2) end
  love.graphics.setColor(1, 1, 1)
  love.graphics.print(m.name, 368, 285)
  love.graphics.print("HP " .. m.hp .. " EN " .. m.energy, 365, 305)
  love.graphics.print("Turn: arrows or scroll. Summon: tap", 290, 450)

  for i, other in ipairs(watch.list) do
    local angle = -math.pi/2 + (i - watch.index) * math.pi * 2 / #watch.list + watch.spin
    love.graphics.setColor(other.color)
    love.graphics.circle("fill", 400 + math.cos(angle) * 100, 300 + math.sin(angle) * 100, 12)
  end
end

function watch.update(dt)
  watch.spin = watch.spin - watch.spin * math.min(dt * 10, 1)
end

return watch
