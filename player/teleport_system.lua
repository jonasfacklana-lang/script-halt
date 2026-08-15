-- =====================================================
-- TELEPORT SYSTEM - Teleportation
-- =====================================================

local TeleportSystem = {
    initialized = false,
    savedLocations = {},
    teleportGun = false
}

function TeleportSystem.init()
    if TeleportSystem.initialized then return true end
    TeleportSystem.initialized = true
    _G.CheatUtils.info("TeleportSystem initialized")
    return true
end

function TeleportSystem.teleportToCoords(x, y, z)
    local ped = PlayerPedId()
    if DoesEntityExist(ped) then
        SetEntityCoordsNoOffset(ped, x, y, z, false, false, false)
        _G.CheatUtils.info("Teleported to: %.1f, %.1f, %.1f", x, y, z)
    end
end

function TeleportSystem.teleportToWaypoint()
    local waypoint = GetFirstBlipInfoId(8)
    if DoesBlipExist(waypoint) then
        local coords = GetBlipInfoIdCoord(waypoint)
        local groundZ = 0.0
        local foundGround, z = GetGroundZFor_3dCoord(coords.x, coords.y, 1000.0, groundZ, false)
        
        if foundGround then
            TeleportSystem.teleportToCoords(coords.x, coords.y, z)
        else
            TeleportSystem.teleportToCoords(coords.x, coords.y, coords.z)
        end
    else
        _G.CheatUtils.warn("No waypoint set!")
    end
end

function TeleportSystem.saveLocation(name)
    local ped = PlayerPedId()
    if DoesEntityExist(ped) then
        local coords = GetEntityCoords(ped)
        TeleportSystem.savedLocations[name] = coords
        _G.CheatUtils.info("Location '%s' saved", name)
    end
end

function TeleportSystem.loadLocation(name)
    local coords = TeleportSystem.savedLocations[name]
    if coords then
        TeleportSystem.teleportToCoords(coords.x, coords.y, coords.z)
    else
        _G.CheatUtils.warn("Location '%s' not found", name)
    end
end

function TeleportSystem.enableTeleportGun()
    TeleportSystem.teleportGun = true
end

function TeleportSystem.disableTeleportGun()
    TeleportSystem.teleportGun = false
end

function TeleportSystem.update()
    if TeleportSystem.teleportGun and IsControlJustPressed(0, 24) then -- Left Click
        local ped = PlayerPedId()
        local coords = GetEntityCoords(ped)
        local forward = GetEntityForwardVector(ped)
        local destination = coords + (forward * 50.0)
        
        TeleportSystem.teleportToCoords(destination.x, destination.y, destination.z)
    end
end

_G.CheatSystem.registerModule("TeleportSystem", TeleportSystem)
return TeleportSystem
