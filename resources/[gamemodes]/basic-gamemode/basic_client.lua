-- ao iniciar o mapa no cliente, habilita auto-spawn e força respawn imediato
AddEventHandler('onClientMapStart', function()
  exports.spawnmanager:setAutoSpawn(true)
  exports.spawnmanager:forceRespawn()
end)
