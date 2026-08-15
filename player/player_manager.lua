-- =====================================================
-- PLAYER MANAGER - Central Player Management
-- =====================================================

local PlayerManager = {
    initialized = false
}

function PlayerManager.init()
    if PlayerManager.initialized then return true end
    PlayerManager.initialized = true
    _G.CheatUtils.info("PlayerManager initialized")
    return true
end

function PlayerManager.update()
    local stateManager = _G.CheatSystem.getModule("StateManager")
    if not stateManager then return end
    
    -- Update all player cheat modules based on state
    local godMode = _G.CheatSystem.getModule("GodMode")
    local stamina = _G.CheatSystem.getModule("StaminaSystem")
    local speed = _G.CheatSystem.getModule("SpeedSystem")
    local flight = _G.CheatSystem.getModule("FlightSystem")
    local movement = _G.CheatSystem.getModule("MovementHacks")
    local invisibility = _G.CheatSystem.getModule("Invisibility")
    
    -- Sync with state
    if godMode then
        local enabled = stateManager.getPlayerCheat("godMode")
        if enabled and not godMode.enabled then
            godMode.enable()
        elseif not enabled and godMode.enabled then
            godMode.disable()
        end
    end
    
    if stamina then
        stamina.enabled = stateManager.getPlayerCheat("infiniteStamina")
    end
    
    if speed then
        speed.enabled = stateManager.getPlayerCheat("speedHack")
        speed.multiplier = stateManager.getPlayerCheat("speedMultiplier") or 1.5
    end
    
    if flight then
        flight.enabled = stateManager.getPlayerCheat("flyMode")
    end
    
    if movement then
        movement.noClip = stateManager.getPlayerCheat("noClip")
        movement.superJump = stateManager.getPlayerCheat("superJump")
    end
    
    if invisibility then
        invisibility.enabled = stateManager.getPlayerCheat("invisibility")
    end
end

_G.CheatSystem.registerModule("PlayerManager", PlayerManager)
return PlayerManager
