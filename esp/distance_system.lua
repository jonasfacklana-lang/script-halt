-- =====================================================
-- DISTANCE SYSTEM - Distance Calculations
-- =====================================================

local DistanceSystem = {
    initialized = false
}

function DistanceSystem.init()
    if DistanceSystem.initialized then return true end
    DistanceSystem.initialized = true
    _G.CheatUtils.info("DistanceSystem initialized")
    return true
end

function DistanceSystem.calculate2D(pos1, pos2)
    return _G.CheatUtils.distance2D(pos1, pos2)
end

function DistanceSystem.calculate3D(pos1, pos2)
    return _G.CheatUtils.distance(pos1, pos2)
end

_G.CheatSystem.registerModule("DistanceSystem", DistanceSystem)
return DistanceSystem
