-- player/init.lua
local player = {}

-- traz todas as tabelas de player para este documento
player.move = require("player.move")
player.hover = require("player.hover")
player.shake = require("player.shake")

-- criar um metodo geral para executar todas as funcoes de UPDATE de uma só vez
function player.update(dt)
  player.move.update(dt)
  player.hover.update()
  player.shake.update(dt)
end

return player