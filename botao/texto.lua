-- botao/set_texto.lua

local e = require("estado")
local idioma = require("idioma.manager")

local texto = {}

function texto.draw()

    -- texto
    local texto = idioma.manager(e.idioma)

    -- fonte padrão já funciona
    local font = love.graphics.getFont()

    -- largura do texto
    local textWidth = font:getWidth(texto)

    -- posição (canto superior direito)
    local x = love.graphics.getWidth() - textWidth - 10
    local y = 10

    -- desenha
    love.graphics.print(texto, x, y)
end

return hover