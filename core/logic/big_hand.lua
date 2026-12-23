local MIN_RUN = 10

local canvases = {}
local runs = {}

local function looksSame(a, b)
  return a.config.card_key == b.config.card_key
    and a.config.center == b.config.center
    and a.seal == b.seal
    and (a.edition or {}).type == (b.edition or {}).type
    and a.debuff == b.debuff
    and a.greyed == b.greyed
    and a.sprite_facing == b.sprite_facing
end

local function isStill(card)
  return card.states.visible
    and not card.highlighted
    and not card.states.hover.is
    and not card.states.focus.is
    and not card.juice
    and not card.vortex
    and (card.dissolve or 0) == 0
    and card.VT.w == card.T.w
    and card ~= G.CONTROLLER.dragging.target
end

local function findRuns(cards)
  runs = {}
  local count, first = 0, 1
  while first <= #cards do
    local last = first
    if isStill(cards[first]) then
      while
        cards[last + 1]
        and isStill(cards[last + 1])
        and looksSame(cards[first], cards[last + 1])
      do
        last = last + 1
      end
    end
    if last - first + 1 >= MIN_RUN then
      count = count + 1
      local run = { first = first, last = last, index = count }
      for i = first, last do
        runs[i] = run
      end
    end
    first = last + 1
  end
end

local function centre(card)
  local parallax = card.layered_parallax or { x = 0, y = 0 }
  return card.VT.x + card.VT.w / 2 + parallax.x,
    card.VT.y + card.VT.h / 2 + parallax.y
end

local function renderCard(run, card)
  local tile = G.TILESCALE * G.TILESIZE
  local w = math.ceil(card.T.w * tile * G.CANV_SCALE * 1.2)
  local h = math.ceil(card.T.h * tile * G.CANV_SCALE * 1.2)
  local canvas = canvases[run.index]
  if not canvas or canvas:getWidth() ~= w or canvas:getHeight() ~= h then
    if canvas then
      canvas:release()
    end
    canvas = love.graphics.newCanvas(w, h, { dpiscale = 1 })
    canvas:setFilter("linear", "linear")
    canvases[run.index] = canvas
  end
  run.canvas = canvas

  local x, y = centre(card)
  local reduced_motion = G.SETTINGS.reduced_motion
  -- The card's tilt depends on where it is on screen, so it can't be shared.
  G.SETTINGS.reduced_motion = true
  love.graphics.push("all")
  love.graphics.setCanvas({ canvas, stencil = true })
  love.graphics.origin()
  love.graphics.translate(w / 2, h / 2)
  love.graphics.rotate(-card.VT.r)
  love.graphics.scale(G.CANV_SCALE / card.VT.scale)
  love.graphics.translate(-x * tile, -y * tile)
  card:draw("shadow")
  love.graphics.clear()
  card:draw("card")
  love.graphics.pop()
  G.SETTINGS.reduced_motion = reduced_motion
end

local function drawRun(run, cards, layer)
  local tile = G.TILESCALE * G.TILESIZE
  local w, h = run.canvas:getDimensions()
  local batch =
    love.graphics.newSpriteBatch(run.canvas, run.last - run.first + 1)
  for i = run.first, run.last do
    local card = cards[i]
    local x, y = centre(card)
    local scale = card.VT.scale / (tile * G.CANV_SCALE)
    if layer == "shadow" then
      x = x - card.shadow_parrallax.x * 0.1
      y = y - card.shadow_parrallax.y * 0.1
      scale = scale * 0.98
    else
      add_to_drawhash(card)
    end
    batch:add(x, y, card.VT.r, scale, scale, w / 2, h / 2)
  end
  love.graphics.push("all")
  love.graphics.scale(tile)
  love.graphics.setBlendMode("alpha", "premultiplied")
  if layer == "shadow" then
    love.graphics.setColor(0, 0, 0, 0.3)
  else
    love.graphics.setColor(1, 1, 1, 1)
  end
  love.graphics.draw(batch)
  love.graphics.pop()
  batch:release()
end

-- Renders a run of identical cards in hand once, then draws that image for all of them in one go.
-- Returns whether card i is drawn this way.
function Saturn.drawIdenticalRun(area, i, layer)
  if area ~= G.hand then
    return false
  end
  if layer == "shadow" and i == 1 then
    findRuns(area.cards)
  end
  local run = runs[i]
  if not run then
    return false
  end
  if i == run.first then
    if layer == "shadow" then
      renderCard(run, area.cards[i])
    end
    if layer == "card" or G.SETTINGS.GRAPHICS.shadows == "On" then
      drawRun(run, area.cards, layer)
    end
  end
  return true
end
