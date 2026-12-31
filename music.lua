local music = {}
local tracks, current = {}, nil

function music.load(name, path)
  tracks[name] = love.audio.newSource(path, "stream")
  tracks[name]:setLooping(true)
end

function music.play(name)
  if current == tracks[name] then return end
  if current then current:stop() end
  current = tracks[name]
  current:play()
end

return music