-- =====================================================
-- PLAYER ESP - Player ESP Rendering
-- =====================================================

local PlayerESP = {
    initialized = false,
    enabled = true,
    showNames = true,
    showDistance = true,
    showHealth = true
}

function PlayerESP.init()
    if PlayerESP.initialized then return true end
    PlayerESP.initialized = true
    _G.CheatUtils.info("PlayerESP initialized")
    return true
end

function PlayerESP.render()
    if not PlayerESP.enabled then return end
    
    local espCore = _G.CheatSystem.getModule("ESPCore")
    if not espCore or not espCore.enabled then return end
    
    local playerPos = GetEntityCoords(PlayerPedId())
    local theme = _G.CheatSystem.getModule("ThemeManager")
    local espColor = theme and theme.getColor("success") or {50, 255, 50, 255}
    
    for _, entityData in ipairs(espCore.entities) do
        if entityData.type == "player" then
            local entity = entityData.entity
            local pos = GetEntityCoords(entity)
            local distance = #(playerPos - pos)
            
            local success, x, y = GetScreenCoordFromWorldCoord(pos.x, pos.y, pos.z)
            if success then
                local text = ""
                
                if PlayerESP.showNames then
                    text = text .. entityData.name
                end
                
                if PlayerESP.showDistance then
                    text = text .. string.format("\n%.1fm", distance)
                end
                
                if PlayerESP.showHealth then
                    local health = GetEntityHealth(entity)
                    text = text .. string.format("\nHP: %d", health)
                end
                
                -- Draw text
                SetTextFont(4)
                SetTextProportional(1)
                SetTextScale(0.0, 0.35)
                SetTextColour(espColor[1], espColor[2], espColor[3], espColor[4])
                SetTextDropshadow(2, 0, 0, 0, 255)
                SetTextEntry("STRING")
                AddTextComponentString(text)
                DrawText(x, y)
            end
        end
    end
end

_G.CheatSystem.registerModule("PlayerESP", PlayerESP)
return PlayerESP
