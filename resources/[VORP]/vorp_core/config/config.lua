--=============================================
--            VORP CONFIGURAÇÃO COMPARTILHADA --
--=============================================

Lang = "English"
Config = Config or {}

Config = {
    autoUpdateDB          = true,  -- Habilita atualizações automáticas do banco de dados.

    ReportCrashes         = true,  -- Reporta falhas para https://monitor.gtp-dev.com. Faça login para criar sua API KEY. Ao fazer isso, você ajudará a comunidade a melhorar a estabilidade do servidor e corrigir falhas mais rapidamente.

    API_KEY               = "",    -- Chave de API para reportar falhas. Obtenha sua chave em https://monitor.gtp-dev.com. Para permitir mais requisições, faça uma doação no site.

    -- (SE VOCÊ TIVER WHITELIST ATIVADA, NÃO ATIVE ISSO)--
    DeleteFromUsersTable  = true,  -- Isso irá deletar da tabela de usuários se o personagem não existir, "otimizando as consultas".
    -----------------------------------------------------

    CanRespawn            = function()  -- Use esta função para adicionar sua própria lógica se o jogador pode ou não renascer.
        -- adicione sua lógica aqui
        return true                     -- não altere
    end,
    --=============================================
    --        CONFIGURAÇÃO INICIAL               --
    --=============================================

    initGold              = 0.0,           -- Quantidade inicial de ouro para novos jogadores.

    initMoney             = 200.0,         -- Quantidade inicial de dinheiro para novos jogadores.

    initRol               = 0.0,           -- Quantidade inicial de moeda de roleplay para novos jogadores.

    initInvCapacity       = 35.0,          -- Peso inicial do inventário do personagem para novos jogadores. Para personagens antigos, altere no banco de dados se não for um servidor novo.

    initXp                = 0,             -- Pontos de experiência iniciais para novos jogadores.

    initJob               = "unemployed",  -- Trabalho padrão para novos jogadores. Recomendado não alterar.

    initJobGrade          = 0,             -- Grau de trabalho padrão para novos jogadores. Recomendado não alterar.

    initGroup             = "user",        -- Grupo padrão para novos jogadores. Recomendado não alterar.

    initJobLabel          = "Unemployed",  -- Rótulo de trabalho padrão para novos jogadores. Recomendado não alterar.

    Whitelist             = false,         -- Ative se não estiver usando o sistema de whitelist do TxAdmin.

    SavePlayersStatus     = false,         -- Futuramente depreciado. Não recomendado usar, pois será removido.

    maxHealth             = 10,            -- Vida máxima dos jogadores. 10 é cheio, 0 é vazio.

    maxStamina            = 10,            -- Estamina máxima dos jogadores. 10 é cheio, 0 é vazio.

    PVP                   = true,          -- Habilita combate entre jogadores.

    PVPToggle             = false,         -- Permite que jogadores alternem seu status de PVP.

    CommandOnOffPVP       = 'pvp',         -- Comando para alternar o status de PVP, requer PVPToggle como true.

    savePlayersTimer      = 10,            -- Intervalo em minutos para salvar automaticamente todos os jogadores no banco de dados.

    showplayerIDwhenfocus = true,          -- Mostra o nome Steam do jogador ao focar nele com o botão direito do mouse se definido como false.

    disableAutoAIM        = true,          -- Desativa a mira automática para jogadores de controle se definido como false.

    DisableCinematicMode  = false,         -- Defina como false para desativar o modo/câmera cinematográfica (ao segurar a tecla "V"). Esteja ciente de que desativar pode quebrar funcionalidades em scripts que usam isso.
    --=============================================
    --          SUPORTE MULTIPERSONAGEM          --
    --=============================================

    SaveDiscordId         = true,  -- Salva o ID do Discord no banco de dados do personagem/usuário ao entrar/sair.

    MaxCharacters         = 5,     -- Número máximo de personagens que um jogador pode criar ao entrar pela primeira vez. Para usuários antigos, altere na tabela de usuários.

    --=============================================
    --           CONFIGURAÇÕES DA UI             --
    --=============================================

    HideOnlyDEADEYE       = true,   -- Oculta apenas o núcleo Dead Eye na interface.

    HidePlayersCore       = false,  -- Oculta os núcleos do jogador na interface.

    HideHorseCores        = false,  -- Oculta os núcleos do cavalo na interface.

    --=============================================
    --      CONFIGURAÇÕES DE WEBHOOKS            --
    --     Consulte commands.config para uso.    --
    --=============================================

    webhookColor          = 16711680,                             -- Cor dos embeds nos webhooks do Discord.

    name                  = "VORP",                               -- Nome exibido nos embeds do webhook.

    logo                  = "https://via.placeholder.com/30x30",  -- URL do logo para embeds do webhook.

    footerLogo            = "https://via.placeholder.com/30x30",  -- Logo do rodapé para embeds do webhook.

    Avatar                = "https://via.placeholder.com/30x30",  -- URL do avatar para embeds do webhook.


    --=============================================
    --           CONFIGURAÇÕES DA UI             --
    --=============================================


    HideUi                  = false,      -- Mostra ou oculta toda a interface de usuário (UI).

    HideGold                = false,      -- Desativa a exibição do Ouro para todos os jogadores.

    HideMoney               = false,      -- Desativa a exibição do Dinheiro para todos os jogadores.

    HideLevel               = false,      -- Desativa a exibição do Nível para todos os jogadores.

    HideID                  = false,      -- Desativa a UI de ID para todos os jogadores.

    HideTokens              = false,      -- Desativa a UI de Token para todos os jogadores.

    HidePVP                 = false,      -- Desativa a interface de PVP para todos os jogadores.

    UIPosition              = 'TopRight', -- Define a posição da UI na tela. Opções: 'TopRight', 'TopLeft', 'BottomRight', 'BottomLeft', 'MiddleRight', 'TopMiddle', 'BottomMiddle'.

    UILayout                = 'Column',   -- Define o layout da UI, opções: 'Row' ou 'Column'.

    HideWithRader           = true,       -- A UI se esconde quando o radar (minimapa) está oculto.

    OpenAfterRader          = true,       -- A UI aparece quando o radar (minimapa) reaparece.

    CloseOnDelay            = false,      -- A UI fecha automaticamente após um tempo definido.

    CloseOnDelayMS          = 10000,      -- Tempo em milissegundos antes da UI fechar automaticamente, 10000 equivale a 10 segundos.

    CommandHideIU           = 'hideUi',   -- Comando para ocultar todos os elementos da UI, útil para screenshots.

    CommandToogleUI         = 'toggleUi', -- Comando para alternar a visibilidade dos elementos da UI VORP.

    CommandClearAnim        = 'stopAnim', -- Comando para parar animações se um jogador estiver travado.

    StopAnimCooldown        = 5,          -- Tempo de recarga para reutilizar o comando de parar animações. (Segundos)

    --=============================================
    --         CONFIGURAÇÕES DO MAPA             --
    --=============================================

    mapTypeOnFoot           = 3,     -- Tipo de radar ao andar a pé. 0 = Desligado, 1 = Normal, 2 = Expandido, 3 = Simples (bússola).

    mapTypeOnMount          = 3,     -- Tipo de radar ao andar a cavalo. Mesmas opções do modo a pé.

    enableTypeRadar         = false, -- Habilita tipos de radar personalizados se true, caso contrário, jogadores usam as configurações do jogo.

    Loadinscreen            = true,  -- Habilita telas de carregamento durante o spawn e respawn.

    LoadinScreenTimer       = 10000, -- Duração das telas de carregamento em milissegundos.

    LoadingScreenPlayerInfo = false, -- Mostra informações do jogador na tela de carregamento (nome, sobrenome e trabalho).

    --=============================================
    --         CONFIGURAÇÕES DE RESPAWN          --
    --=============================================

    HealthOnRespawn         = 500,                                  -- Vida do jogador após renascer no hospital (máx. 500).

    HealthOnResurrection    = 100,                                  -- Vida do jogador após ser ressuscitado (máx. 500).

    RagdollOnResurrection   = true,                                 -- Habilita ragdoll e efeitos de reviver ao ressuscitar.

    HealthRecharge          = { enable = true, multiplier = 0.37 }, -- Auto-recuperação de vida, com multiplicador de velocidade.

    StaminaRecharge         = { enable = true, multiplier = 0.4 },  -- Auto-recuperação de estamina, com multiplicador de velocidade.

    RespawnTime             = 10,                                   -- Tempo em segundos antes que um jogador possa renascer.

    RespawnKey              = 0xDFF812F9,                           -- Código da tecla para renascer (padrão é 'E').

    RespawnKeyTime          = 5000,                                 -- Tempo em milissegundos para segurar a tecla de respawn.

    CombatLogDeath          = true,                                 -- Jogadores que deslogam em combate renascem mortos ao invés de vivos.

    UseControlsCamera       = false,                                -- Permite que jogadores mortos ou carregados movam a câmera com WASD (consome recursos).

    UseDeathHandler         = true,                                 -- Mantém o tratamento padrão de morte, a menos que você tenha um sistema personalizado.

    Hospitals               = {                                     -- Pontos de spawn para jogadores que renascem em hospitais.
        Valentine = {
            name = "Valentine",
            pos = vector4(-283.83, 806.4, 119.38, 321.76), -- Coordenadas Vector4: x, y, z, direção.
        },
        SaintDenis = {
            name = "Saint Denis",
            pos = vector4(2721.4562, -1446.0975, 46.2303, 321.76),
        },
        Armadillo = {
            name = "Armadillo",
            pos = vector4(-3742.5, -2600.9, -13.23, 321.76),
        },
        Blackwater = {
            name = "Black water",
            pos = vector4(-723.9527, -1242.8358, 44.7341, 321.76),
        },
        Rhodes = {
            name = "Rhodes",
            pos = vector4(1229.0, -1306.1, 76.9, 321.76),
        },
    },
    ActiveEagleEye          = true,  -- Habilita ou desabilita o recurso Eagle Eye.

    ActiveDeadEye           = false, -- Habilita ou desabilita o recurso Dead Eye.

    --=============================================
    --      CONFIGURAÇÕES DO SISTEMA DE BAN      --
    --=============================================

    DateTimeFormat          = "%d/%m/%y %H:%M:%S", -- Formato para exibir data e hora nas notificações de banimento.

    TimeZone                = " CET",              -- Defina o fuso horário do seu servidor.

    TimeZoneDifference      = 1,                   -- Diferença de tempo em relação ao UTC, usada no sistema de banimento.

    --===========================================
    --    INTEGRAÇÃO COM DISCORD RICH PRESENCE --
    --===========================================
    appid                   = nil,                        -- ID do aplicativo Discord. Substitua pelo ID do seu aplicativo.

    biglogo                 = "LOGOname",                 -- Nome do asset de imagem para o ícone grande no rich presence.

    biglogodesc             = " Redm Server Connect: ",   -- Descrição exibida ao passar o mouse sobre o ícone grande.

    smalllogo               = "smallboy name",            -- Nome do asset de imagem para o ícone pequeno no rich presence. Opcional.

    smalllogodesc           = "Join us for a good time ", -- Descrição exibida ao passar o mouse sobre o ícone pequeno.

    richpresencebutton      = "Join Discord",             -- Texto exibido no botão do rich presence.

    shownameandid           = true,                       -- Exibe o nome Steam e ID do jogador.

    Buttons                 = {                           -- Configuração dos botões exibidos no Discord rich presence.
        {
            text = 'Join Discord!',                       -- Texto exibido no primeiro botão.
            -- URL para onde o primeiro botão direciona. Substitua pelo link do seu Discord.
            url = 'https://discord.gg/vorpcore'

        },
        {
            text = 'Website', -- Texto exibido no segundo botão.
            -- URL para onde o segundo botão direciona. Preencha com a URL do seu site.
            url = ''          -- Exemplo para botão do Rich Presence
        }
    },
    --=============================================

}
