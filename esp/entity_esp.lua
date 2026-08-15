-- =====================================================
-- ENTITY ESP - General Entity ESP
-- =====================================================

local EntityESP = {
    initialized = false,
    showVehicles = false,
    showObjects = false
}

function EntityESP.init()
    if EntityESP.initialized then return true end
    EntityESP.initialized = true
    _G.CheatUtils.info("EntityESP initialized")
    return true
end

function EntityESP.render()
    -- Placeholder for vehicle/object ESP
end

_G.CheatSystem.registerModule("EntityESP", EntityESP)
return EntityESP
