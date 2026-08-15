-- =====================================================
-- MOVEMENT HACKS - No Clip & Special Movement
-- =====================================================

local MovementHacks = {
    initialized = false,
    noClip = false,
    superJump = false
}

function MovementHacks.init()
    if MovementHacks.initialized then return true end
    MovementHacks.initialized = true
    _G.CheatUtils.info("MovementHacks initialized")
    return true
end

function MovementHacks.enableNoClip()
    MovementHacks.noClip = true
end

function MovementHacks.disableNoClip()
    MovementHacks.noClip = false
    local ped = PlayerPedId()
    if DoesEntityExist(ped) then
        SetEntityCollision(ped, true, true)
        SetEntityHasGravity(ped, true)
    end
end

function MovementHacks.enableSuperJump()
    MovementHacks.superJump = true
end

function MovementHacks.disableSuperJump()
    MovementHacks.superJump = false
end

function MovementHacks.update()
    local ped = PlayerPedId()
    if not DoesEntityExist(ped) then return end
    
    -- No Clip
    if MovementHacks.noClip then
        SetEntityCollision(ped, false, false)
        SetEntityHasGravity(ped, false)
    end
    
    -- Super Jump
    if MovementHacks.superJump then
        SetSuperJumpThisFrame(PlayerId())
    end
end

_G.CheatSystem.registerModule("MovementHacks", MovementHacks)
return MovementHacks
