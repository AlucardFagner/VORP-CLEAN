-- lista de pontos de spawn em memória para esta instância de execução
local spawnPoints = {}

-- indicador para habilitar/desabilitar o auto-spawn
local autoSpawnEnabled = false
local autoSpawnCallback

-- suporte para mapas controlados pelo mapmanager
AddEventHandler('getMapDirectives', function(add)
    -- chama o callback remoto
    add('spawnpoint', function(state, model)
        -- retorna outro callback para receber coordenadas e opções ([spawnpoint 'model' { opcoes/coordenadas }])
        return function(opts)
            local x, y, z, heading

            local s, e = pcall(function()
                -- verifica se as coordenadas vieram por chave (mapa) ou índice (array)
                if opts.x then
                    x = opts.x
                    y = opts.y
                    z = opts.z
                else
                    x = opts[1]
                    y = opts[2]
                    z = opts[3]
                end

                x = x + 0.0001
                y = y + 0.0001
                z = z + 0.0001

                -- obtém o heading e força para número decimal (ou usa 0 como padrão)
                heading = opts.heading and (opts.heading + 0.01) or 0

                -- adiciona o ponto de spawn
                addSpawnPoint({
                    x = x, y = y, z = z,
                    heading = heading,
                    model = model
                })

                -- recalcula o hash do modelo para armazenamento
                if not tonumber(model) then
                    model = GetHashKey(model, _r)
                end

                -- guarda os dados no estado para permitir remoção posterior
                state.add('xyz', { x, y, z })
                state.add('model', model)
            end)

            if not s then
                Citizen.Trace(e .. "\n")
            end
        end
        -- callback de exclusão na sequência
    end, function(state, arg)
        -- percorre os pontos para localizar o que corresponde ao estado salvo
        for i, sp in ipairs(spawnPoints) do
            -- se encontrou correspondência...
            if sp.x == state.xyz[1] and sp.y == state.xyz[2] and sp.z == state.xyz[3] and sp.model == state.model then
                -- remove o ponto encontrado
                table.remove(spawnPoints, i)
                return
            end
        end
    end)
end)


-- carrega um conjunto de pontos de spawn a partir de uma string JSON
function loadSpawns(spawnString)
    -- decodifica a string JSON
    local data = json.decode(spawnString)

    -- valida se existe o campo obrigatório 'spawns'
    if not data.spawns then
        error("no 'spawns' in JSON data")
    end

    -- percorre os spawns
    for i, spawn in ipairs(data.spawns) do
        -- e adiciona à lista, validando durante o processo
        addSpawnPoint(spawn)
    end
end

local spawnNum = 1

function addSpawnPoint(spawn)
    -- valida a posição do spawn
    if not tonumber(spawn.x) or not tonumber(spawn.y) or not tonumber(spawn.z) then
        error("invalid spawn position")
    end

    -- valida heading
    if not tonumber(spawn.heading) then
        error("invalid spawn heading")
    end

    -- modelo (tenta inteiro primeiro; caso contrário, calcula hash)
    local model = spawn.model

    if not tonumber(spawn.model) then
        model = GetHashKey(spawn.model)
    end

    -- valida se o hash representa um modelo existente
    if not IsModelInCdimage(model) then
        error("invalid spawn model")
    end

    -- validação opcional para ped
    -- não utilizada no RedM/FiveM base atual
    --[[if not IsThisModelAPed(model) then
        error("this model ain't a ped!")
    end]]

    -- sobrescreve o modelo caso tenha sido convertido para hash
    spawn.model = model

    -- adiciona um índice interno único
    spawn.idx = spawnNum
    spawnNum = spawnNum + 1

    -- tudo certo: adiciona o spawn à lista
    table.insert(spawnPoints, spawn)

    return spawn.idx
end

-- remove um ponto de spawn
function removeSpawnPoint(spawn)
    for i = 1, #spawnPoints do
        if spawnPoints[i].idx == spawn then
            table.remove(spawnPoints, i)
            return
        end
    end
end

-- altera o estado do auto-spawn
function setAutoSpawn(enabled)
    autoSpawnEnabled = enabled
end

-- define um callback para executar no lugar do spawn nativo durante auto-spawn
function setAutoSpawnCallback(cb)
    autoSpawnCallback = cb
    autoSpawnEnabled = true
end

-- função baseada na implementação original dos scripts da Rockstar
local function freezePlayer(id, freeze)
    local player = id
    SetPlayerControl(player, not freeze, false)

    local ped = GetPlayerPed(player)

    if not freeze then
        if not IsEntityVisible(ped) then
            SetEntityVisible(ped, true)
        end

        if not IsPedInAnyVehicle(ped) then
            SetEntityCollision(ped, true)
        end

        FreezeEntityPosition(ped, false)
        --SetCharNeverTargetted(ped, false)
        SetPlayerInvincible(player, false)
    else
        if IsEntityVisible(ped) then
            SetEntityVisible(ped, false)
        end

        SetEntityCollision(ped, false)
        FreezeEntityPosition(ped, true)
        --SetCharNeverTargetted(ped, true)
        SetPlayerInvincible(player, true)
        --RemovePtfxFromPed(ped)

        if not IsPedFatallyInjured(ped) then
            ClearPedTasksImmediately(ped)
        end
    end
end

function loadScene(x, y, z)
	if not NewLoadSceneStart then
		return
	end

    NewLoadSceneStart(x, y, z, 0.0, 0.0, 0.0, 20.0, 0)

    while IsNewLoadSceneActive() do
        networkTimer = GetNetworkTimer()

        NetworkUpdateLoadScene()
    end
end

-- trava para evitar tentativas simultâneas de spawn
local spawnLock = false

-- cria o spawn do jogador atual em um índice específico (ou aleatório, se não informado)
function spawnPlayer(spawnIdx, cb)
    if spawnLock then
        return
    end

    spawnLock = true

    Citizen.CreateThread(function()
        -- se nenhum spawn foi informado, escolhe um aleatório
        if not spawnIdx then
            spawnIdx = GetRandomIntInRange(1, #spawnPoints + 1)
        end

        -- busca os dados do spawn no array
        local spawn

        if type(spawnIdx) == 'table' then
            spawn = spawnIdx

            -- previne erros ao receber spawn como tabela
            spawn.x = spawn.x + 0.00
            spawn.y = spawn.y + 0.00
            spawn.z = spawn.z + 0.00

            spawn.heading = spawn.heading and (spawn.heading + 0.00) or 0
        else
            spawn = spawnPoints[spawnIdx]
        end

        if not spawn.skipFade then
            DoScreenFadeOut(500)

            while not IsScreenFadedOut() do
                Citizen.Wait(0)
            end
        end

        -- valida o índice de spawn
        if not spawn then
            Citizen.Trace("tried to spawn at an invalid spawn index\n")

            spawnLock = false

            return
        end

        -- congela o jogador local
        freezePlayer(PlayerId(), true)

        -- se o spawn definiu um modelo
        if spawn.model then
            RequestModel(spawn.model)

            -- carrega o modelo deste spawn
            while not HasModelLoaded(spawn.model) do
                RequestModel(spawn.model)

                Wait(0)
            end

            -- altera o modelo do jogador
            SetPlayerModel(PlayerId(), spawn.model)

            -- libera o modelo do jogador da memória
            SetModelAsNoLongerNeeded(spawn.model)
            
            -- ajustes específicos do modelo de jogador no RDR3
            if N_0x283978a15512b2fe then
				N_0x283978a15512b2fe(PlayerPedId(), true)
            end
        end

        -- pré-carrega colisões na coordenada do spawn
        RequestCollisionAtCoord(spawn.x, spawn.y, spawn.z)

        -- efetua o spawn do jogador
        local ped = PlayerPedId()

        -- em alguns jogos é necessário também definir coordenadas manualmente
        SetEntityCoordsNoOffset(ped, spawn.x, spawn.y, spawn.z, false, false, false, true)

        NetworkResurrectLocalPlayer(spawn.x, spawn.y, spawn.z, spawn.heading, true, true, false)

        -- limpeza pós-spawn (estilo lógica de jogo)
        ClearPedTasksImmediately(ped)
        --SetEntityHealth(ped, 300) -- TODO: allow configuration of this?
        RemoveAllPedWeapons(ped) -- TODO: make configurable (V behavior?)
        ClearPlayerWantedLevel(PlayerId())

        -- flag legada mantida para compatibilidade
        --SetCharWillFlyThroughWindscreen(ped, false)

        -- define direção inicial da câmera principal
        --SetGameCamHeading(spawn.heading)
        --CamRestoreJumpcut(GetGameCam())

        -- carrega a cena; o streaming pode depender disso
        --ForceLoadingScreen(true)
        --loadScene(spawn.x, spawn.y, spawn.z)
        --ForceLoadingScreen(false)

        local time = GetGameTimer()

        while (not HasCollisionLoadedAroundEntity(ped) and (GetGameTimer() - time) < 5000) do
            Citizen.Wait(0)
        end

        ShutdownLoadingScreen()

        if IsScreenFadedOut() then
            DoScreenFadeIn(500)

            while not IsScreenFadedIn() do
                Citizen.Wait(0)
            end
        end

        -- e descongela o jogador
        freezePlayer(PlayerId(), false)

        TriggerEvent('playerSpawned', spawn)

        if cb then
            cb(spawn)
        end

        spawnLock = false
    end)
end

-- thread de monitoramento para respawn automático
local respawnForced
local diedAt

Citizen.CreateThread(function()
    -- loop principal de monitoramento
    while true do
        Citizen.Wait(50)

        local playerPed = PlayerPedId()

        if playerPed and playerPed ~= -1 then
            -- verifica se o auto-spawn deve ser executado
            if autoSpawnEnabled then
                if NetworkIsPlayerActive(PlayerId()) then
                    if (diedAt and (math.abs(GetTimeDifference(GetGameTimer(), diedAt)) > 2000)) or respawnForced then
                        if autoSpawnCallback then
                            autoSpawnCallback()
                        else
                            spawnPlayer()
                        end

                        respawnForced = false
                    end
                end
            end

            if IsEntityDead(playerPed) then
                if not diedAt then
                    diedAt = GetGameTimer()
                end
            else
                diedAt = nil
            end
        end
    end
end)

function forceRespawn()
    spawnLock = false
    respawnForced = true
end

exports('spawnPlayer', spawnPlayer)
exports('addSpawnPoint', addSpawnPoint)
exports('removeSpawnPoint', removeSpawnPoint)
exports('loadSpawns', loadSpawns)
exports('setAutoSpawn', setAutoSpawn)
exports('setAutoSpawnCallback', setAutoSpawnCallback)
exports('forceRespawn', forceRespawn)
