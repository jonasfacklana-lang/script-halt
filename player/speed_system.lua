-- =====================================================
-- SPEED SYSTEM - Advanced Speed Modifications
-- =====================================================

local SpeedSystem = {
    initialized = false,
    enabled = false,
    multiplier = 1.5,
    maxSpeed = 10.0,
    minSpeed = 0.1
}

function SpeedSystem.init()
    if SpeedSystem.initialized then return true end
    SpeedSystem.initialized = true
    _G.CheatUtils.info("SpeedSystem initialized")
    return true
end

function SpeedSystem.enable()
    SpeedSystem.enabled = true
end

function SpeedSystem.disable()
    SpeedSystem.enabled = false
    SpeedSystem.resetSpeed()
end

function SpeedSystem.setMultiplier(mult)
    SpeedSystem.multiplier = _G.CheatUtils.clamp(mult, SpeedSystem.minSpeed, SpeedSystem.maxSpeed)
end

function SpeedSystem.resetSpeed()
    local playerId = PlayerId()
    local ped = PlayerPedId()
    
    SetRunSprintMultiplierForPlayer(playerId, 1.0)
    SetPedMoveRateOverride(ped, 1.0)
end

function SpeedSystem.update()
    if not SpeedSystem.enabled then return end
    
    local ped = PlayerPedId()
    if not DoesEntityExist(ped) then return end
    
    local playerId = PlayerId()
    
    -- Apply speed multiplier
    SetRunSprintMultiplierForPlayer(playerId, SpeedSystem.multiplier)
    SetPedMoveRateOverride(ped, SpeedSystem.multiplier)
end

_G.CheatSystem.registerModule("SpeedSystem", SpeedSystem)
return SpeedSystem
