-- =====================================================
-- STAMINA SYSTEM - Infinite Stamina
-- =====================================================

local StaminaSystem = {
    initialized = false,
    enabled = false
}

function StaminaSystem.init()
    if StaminaSystem.initialized then return true end
    StaminaSystem.initialized = true
    _G.CheatUtils.info("StaminaSystem initialized")
    return true
end

function StaminaSystem.enable()
    StaminaSystem.enabled = true
end

function StaminaSystem.disable()
    StaminaSystem.enabled = false
end

function StaminaSystem.update()
    if not StaminaSystem.enabled then return end
    
    local playerId = PlayerId()
    RestorePlayerStamina(playerId, 1.0)
    ResetPlayerStamina(playerId)
end

_G.CheatSystem.registerModule("StaminaSystem", StaminaSystem)
return StaminaSystem
