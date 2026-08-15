-- =====================================================
-- GOD MODE - Complete Invincibility System
-- =====================================================

local GodMode = {
    initialized = false,
    enabled = false,
    stats = {
        damageBlocked = 0,
        timesActivated = 0,
        totalUptime = 0,
        lastActivation = 0
    }
}

function GodMode.init()
    if GodMode.initialized then return true end
    GodMode.initialized = true
    _G.CheatUtils.info("GodMode initialized")
    return true
end

function GodMode.enable()
    GodMode.enabled = true
    GodMode.stats.timesActivated = GodMode.stats.timesActivated + 1
    GodMode.stats.lastActivation = GetGameTimer()
    _G.CheatUtils.info("God Mode ENABLED")
end

function GodMode.disable()
    GodMode.enabled = false
    _G.CheatUtils.info("God Mode DISABLED")
end

function GodMode.toggle()
    if GodMode.enabled then
        GodMode.disable()
    else
        GodMode.enable()
    end
    return GodMode.enabled
end

function GodMode.update()
    if not GodMode.enabled then return end
    
    local ped = PlayerPedId()
    if not DoesEntityExist(ped) then return end
    
    local playerId = PlayerId()
    
    -- Complete invincibility
    SetEntityInvincible(ped, true)
    SetPlayerInvincible(playerId, true)
    
    -- Ensure full health
    local maxHealth = GetEntityMaxHealth(ped)
    if GetEntityHealth(ped) < maxHealth then
        SetEntityHealth(ped, maxHealth)
        GodMode.stats.damageBlocked = GodMode.stats.damageBlocked + 1
    end
    
    -- Protection from all damage types
    SetEntityProofs(ped, false, true, true, false, false, false, false, false)
    
    -- Prevent ragdoll
    SetPedCanRagdoll(ped, false)
    SetPedCanRagdollFromPlayerImpact(ped, false)
    
    -- Update uptime
    GodMode.stats.totalUptime = GodMode.stats.totalUptime + 1
end

_G.CheatSystem.registerModule("GodMode", GodMode)
return GodMode
