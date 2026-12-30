local route = {}

route.tiles = {}
route.max = 5

function route.add(col, row)
  local last = route.tiles[#route.tiles]
  if last then
    local distance = math.abs(col - last.col) + math.abs(row - last.row)
    if distance ~= 1 then return end
  end
  if last and route.used() >= route.energy then return end
    table.insert(route.tiles, {col = col, row = row})
end

function route.clear(col, row)
  route.tiles = {{col = col, row = row}}
end

route.energy = 8
function route.used()
  local total = math.max(#route.tiles -1, 0)
  for _, tile in ipairs(route.tiles) do
    if tile.move then total = total + tile.move.cost end
  end
  return total
end

function route.place(move)
  local tile = route.tiles[#route.tiles]
  if not tile then return end
  local refund = tile.move and tile.move.cost or 0
  if route.used() - refund + move.cost <= route.energy then
    tile.move = move
  end
end

return route
