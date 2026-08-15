-- =====================================================
-- FLIGHT SYSTEM - Advanced Flying System
-- =====================================================

local FlightSystem = {
    initialized = false,
    enabled = false,
    speed = 2.0,
    maxSpeed = 20.0,
    boostMultiplier = 2.0
}

function FlightSystem.init()
    if FlightSystem.initialized then return true end
    FlightSystem.initialized = true
    _G.CheatUtils.info("FlightSystem initialized")
    return true
end

function FlightSystem.enable()
    FlightSystem.enabled = true
    _G.CheatUtils.info("Flight Mode ENABLED - Use WASD + Space/Ctrl")
end

function FlightSystem.disable()
    FlightSystem.enabled = false
    local ped = PlayerPedId()
    if DoesEntityExist(ped) then
        SetEntityHasGravity(ped, true)
    end
end

function FlightSystem.update()
    if not FlightSystem.enabled then return end
    
    local ped = PlayerPedId()
    if not DoesEntityExist(ped) then return end
    
    local pos = GetEntityCoords(ped)
    local speedMult = FlightSystem.speed
    
    -- Boost with Shift
    if IsControlPressed(0, 21) then
        speedMult = speedMult * FlightSystem.boostMultiplier
    end
    
    -- Disable controls
    DisableControlAction(0, 30, true)
    DisableControlAction(0, 31, true)
    DisableControlAction(0, 21, true)
    DisableControlAction(0, 22, true)
    
    -- Get camera direction
    local camRot = GetGameplayCamRot(2)
    local forward = _G.CheatUtils.rotationToDirection(camRot)
    local right = vector3(-forward.y, forward.x, 0.0)
    
    local newPos = pos
    
    -- Movement
    if IsControlPressed(0, 32) then newPos = newPos + forward * speedMult end -- W
    if IsControlPressed(0, 33) then newPos = newPos - forward * speedMult end -- S
    if IsControlPressed(0, 34) then newPos = newPos - right * speedMult end   -- A
    if IsControlPressed(0, 35) then newPos = newPos + right * speedMult end   -- D
    if IsControlPressed(0, 22) then newPos = vector3(newPos.x, newPos.y, newPos.z + speedMult) end -- Space
    if IsControlPressed(0, 36) then newPos = vector3(newPos.x, newPos.y, newPos.z - speedMult) end -- Ctrl
    
    SetEntityCoordsNoOffset(ped, newPos.x, newPos.y, newPos.z, false, false, false)
    SetEntityVelocity(ped, 0.0, 0.0, 0.0)
    SetEntityHasGravity(ped, false)
end

_G.CheatSystem.registerModule("FlightSystem", FlightSystem)
return FlightSystem
