-- player/move.lua

-- estado
local e = require('estado')

local move = {}

function move.update(dt)
    if love.keyboard.isDown("left") then
        e.quadrado.x = e.quadrado.x - e.quadrado.speed * dt
    end

    if love.keyboard.isDown("right") then
        e.quadrado.x = e.quadrado.x + e.quadrado.speed * dt
    end

    if love.keyboard.isDown("up") then
        e.quadrado.y = e.quadrado.y - e.quadrado.speed * dt
    end

    if love.keyboard.isDown("down") then
        e.quadrado.y = e.quadrado.y + e.quadrado.speed * dt
    end
end

return move