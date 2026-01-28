-- main.lua
-- teste de quadrado,
-- desenhar um quadrado que se move
-- desenhar outro quadrado com um texto no meio que dá o shake e os efeitos de animação

-- estado
local e = require('estado')
local player = require('player')

local font
local fontMini

-- inicia as variaveis do projeto
function love.load()
    print('Loading...')
    print('Carregou!')

    font = love.graphics.newFont(24)
    fontMini = love.graphics.newFont(12)
end

function love.update(dt)
    player.update(dt)
end

function love.draw()
    local q = e.quadrado
    local ox, oy = player.shake.getOffset()

    --botao.draw()

    love.graphics.rectangle(
        q.modo,
        q.x + ox,
        q.y + oy,
        q.width,
        q.height
    )

    -- texto do titulo
    local texto = "Meu Jogo"

    love.graphics.setFont(font)

    local x = love.graphics.getWidth() - font:getWidth(texto) - 10
    local y = 10
    love.graphics.rectangle('line', x + ox, y + oy, font:getWidth(texto), font:getHeight(texto))
    love.graphics.print(texto, x, y)

    love.graphics.setFont(fontMini)
    love.graphics.print("x: " .. x .. " y: " .. y, 10, 10)
    love.graphics.print("q.x: " .. q.x .. " q.y: " .. q.y, 10, 22)
end