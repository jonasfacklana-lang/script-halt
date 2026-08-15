-- =====================================================
-- ANTI-AFK SYSTEM - AFK Prevention
-- =====================================================

local AntiAFK = {
    initialized = false,
    enabled = false,
    lastAction = 0,
    actionInterval = 30000,
    stats = {actionsPerformed = 0}
}

function AntiAFK.init()
    if AntiAFK.initialized then return true end
    AntiAFK.initialized = true
    _G.CheatUtils.info("AntiAFK initialized")
    return true
end

function AntiAFK.enable()
    AntiAFK.enabled = true
    _G.CheatUtils.info("Anti-AFK ENABLED")
end

function AntiAFK.disable()
    AntiAFK.enabled = false
end

function AntiAFK.update()
    if not AntiAFK.enabled then return end
    
    local currentTime = GetGameTimer()
    if currentTime - AntiAFK.lastAction >= AntiAFK.actionInterval then
        AntiAFK.performAction()
        AntiAFK.lastAction = currentTime
    end
end

function AntiAFK.performAction()
    local ped = PlayerPedId()
    if not DoesEntityExist(ped) then return end
    
    -- Simple movement
    local pos = GetEntityCoords(ped)
    local angle = math.random() * math.pi * 2
    local distance = math.random(1, 2)
    local targetX = pos.x + math.cos(angle) * distance
    local targetY = pos.y + math.sin(angle) * distance
    
    TaskGoToCoordAnyMeans(ped, targetX, targetY, pos.z, 1.0, 0, false, 786603, 0.0)
    Wait(500)
    ClearPedTasks(ped)
    
    AntiAFK.stats.actionsPerformed = AntiAFK.stats.actionsPerformed + 1
end

_G.CheatSystem.registerModule("AntiAFK", AntiAFK)
return AntiAFK
