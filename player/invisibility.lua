-- =====================================================
-- INVISIBILITY - Complete Invisibility System
-- =====================================================

local Invisibility = {
    initialized = false,
    enabled = false
}

function Invisibility.init()
    if Invisibility.initialized then return true end
    Invisibility.initialized = true
    _G.CheatUtils.info("Invisibility initialized")
    return true
end

function Invisibility.enable()
    Invisibility.enabled = true
end

function Invisibility.disable()
    Invisibility.enabled = false
    local ped = PlayerPedId()
    if DoesEntityExist(ped) then
        SetEntityVisible(ped, true, false)
        ResetEntityAlpha(ped)
    end
end

function Invisibility.update()
    if not Invisibility.enabled then return end
    
    local ped = PlayerPedId()
    if DoesEntityExist(ped) then
        SetEntityVisible(ped, false, false)
        SetEntityAlpha(ped, 0, false)
    end
end

_G.CheatSystem.registerModule("Invisibility", Invisibility)
return Invisibility
