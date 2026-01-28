-- player/hover.lua
local e = require("estado")

local hover = {}

function hover.update()
  local q = e.quadrado
  local mx, my = love.mouse.getPosition()

    -- calculo para testar se o mouse esta hover
  local isHover = mx >= q.x and mx <= q.x + q.width and my >= q.y and my <= q.y + q.height

  -- dispara o shake APENAS na entrada
  if isHover and not q.hovered then
    q.shakeTime = q.shakeDuration
  end

  q.hovered = isHover
end

return hover