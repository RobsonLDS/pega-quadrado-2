local e = require("estado")

local shake = {}
local q = e.quadrado

function shake.update(dt)
  if q.shakeTime > 0 then
    q.shakeTime = q.shakeTime - dt
    if q.shakeTime < 0 then
      q.shakeTime = 0
    end
  end
end

function shake.getOffset()
  if q.shakeTime > 0 then
    local s = q.shakeStrength
    return love.math.random(-s, s), love.math.random(-s, s)
  end
  return 0, 0
end

return shake
