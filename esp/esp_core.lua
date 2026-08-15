-- =====================================================
-- ESP CORE - ESP Base System
-- =====================================================

local ESPCore = {
    initialized = false,
    enabled = false,
    maxDistance = 500,
    entities = {}
}

function ESPCore.init()
    if ESPCore.initialized then return true end
    ESPCore.initialized = true
    _G.CheatUtils.info("ESPCore initialized")
    return true
end

function ESPCore.enable()
    ESPCore.enabled = true
end

function ESPCore.disable()
    ESPCore.enabled = false
end

function ESPCore.setMaxDistance(distance)
    ESPCore.maxDistance = _G.CheatUtils.clamp(distance, 50, 2000)
end

function ESPCore.isInRange(entity)
    if not DoesEntityExist(entity) then return false end
    
    local playerPos = GetEntityCoords(PlayerPedId())
    local entityPos = GetEntityCoords(entity)
    local distance = #(playerPos - entityPos)
    
    return distance <= ESPCore.maxDistance
end

function ESPCore.update()
    if not ESPCore.enabled then return end
    
    ESPCore.entities = {}
    local playerPed = PlayerPedId()
    
    -- Collect nearby entities
    local players = GetActivePlayers()
    for _, playerId in ipairs(players) do
        if playerId ~= PlayerId() then
            local ped = GetPlayerPed(playerId)
            if DoesEntityExist(ped) and ESPCore.isInRange(ped) then
                table.insert(ESPCore.entities, {
                    type = "player",
                    entity = ped,
                    playerId = playerId,
                    name = GetPlayerName(playerId)
                })
            end
        end
    end
end

_G.CheatSystem.registerModule("ESPCore", ESPCore)
return ESPCore
