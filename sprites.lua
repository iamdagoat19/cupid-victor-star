local sprites = {}
function sprites.new(path, frames, fps)
  local s = { image = love.graphics.newImage(path), quads = {}, fps = fps}
  s.image:setFilter("nearest", "nearest")
  for i = 0, frames - 1 do
    s.quads[i +1] = love.graphics.newQuad(i * 32, 0, 32, 32, s.image)
  end
  return s
end

function sprites.draw(s, x, y, scale)
  local frame = math.floor(love.timer.getTime() * s.fps) % #s.quads + 1
  love.graphics.setColor(1, 1, 1)
  love.graphics.draw(s.image, s.quads[frame], x, y, 0, scale, scale)
end

return sprites
