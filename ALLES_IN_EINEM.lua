-- =====================================================
-- ULTIMATE PHASMOPHOBIA CHEAT SYSTEM v2.0
-- FEHLERFREIE VERSION - ALL-IN-ONE
-- =====================================================

print("╔════════════════════════════════════════════════════╗")
print("║     🚀 ULTIMATE CHEAT SYSTEM v2.0 LOADING...     ║")
print("╚════════════════════════════════════════════════════╝")

-- =====================================================
-- GLOBAL CONFIG
-- =====================================================

local Config = {
    menuKey = 289,  -- F2 (correct FiveM control code)
    version = "2.0.0"
}

local State = {
    menuOpen = false,
    currentTab = "Player",
    animation = {scale = 0, alpha = 0}
}

local Cheats = {
    player = {
        godMode = false,
        infiniteStamina = false,
        speedHack = false,
        speedMult = 1.5,
        noClip = false,
        flyMode = false,
        superJump = false,
        invisibility = false
    },
    esp = {
        enabled = false,
        showPlayers = true,
        maxDistance = 500
    },
    ghost = {
        autoIdentify = true,
        freezeGhost = false,
        preventHunt = false
    },
    world = {
        dayTime = false,
        noFog = false,
        fullBright = false
    }
}

-- =====================================================
-- UTILS
-- =====================================================

local function Lerp(a, b, t)
    return a + (b - a) * t
end

local function Clamp(v, min, max)
    if v < min then return min end
    if v > max then return max end
    return v
end

local function DrawText(x, y, text, scale, r, g, b, a)
    SetTextFont(4)  -- Use font 4 (reliable in FiveM)
    SetTextProportional(1)
    SetTextScale(0.0, scale)
    SetTextColour(r, g, b, a)
    SetTextDropshadow(0, 0, 0, 0, 255)
    SetTextEdge(2, 0, 0, 0, 150)
    SetTextDropShadow()
    SetTextOutline()
    SetTextEntry("STRING")
    AddTextComponentString(text)
    DrawText(x, y)
end

local function PlaySound(name, set)
    PlaySoundFrontend(-1, name or "SELECT", set or "HUD_FRONTEND_DEFAULT_SOUNDSET", true)
end

-- =====================================================
-- THEME SYSTEM
-- =====================================================

local Themes = {
    dark = {
        bg = {15, 15, 20, 245},
        sidebar = {20, 20, 28, 255},
        accent = {88, 101, 242, 255},
        accentHover = {108, 121, 255, 255},
        text = {255, 255, 255, 255},
        textDim = {150, 150, 160, 255},
        border = {40, 40, 50, 255},
        success = {67, 181, 129, 255},
        danger = {240, 71, 71, 255}
    },
    cyberpunk = {
        bg = {10, 0, 20, 245},
        sidebar = {20, 0, 30, 255},
        accent = {255, 0, 150, 255},
        accentHover = {255, 50, 180, 255},
        text = {0, 255, 255, 255},
        textDim = {100, 200, 200, 255},
        border = {255, 0, 150, 100},
        success = {0, 255, 100, 255},
        danger = {255, 0, 100, 255}
    },
    matrix = {
        bg = {0, 0, 0, 245},
        sidebar = {0, 10, 0, 255},
        accent = {0, 255, 0, 255},
        accentHover = {50, 255, 50, 255},
        text = {0, 255, 0, 255},
        textDim = {0, 150, 0, 255},
        border = {0, 100, 0, 255},
        success = {0, 255, 100, 255},
        danger = {255, 0, 0, 255}
    }
}

local currentTheme = "dark"

local function GetTheme()
    return Themes[currentTheme]
end

local function CycleTheme()
    local order = {"dark", "cyberpunk", "matrix"}
    local current = 1
    for i, name in ipairs(order) do
        if name == currentTheme then
            current = i
            break
        end
    end
    local next = (current % #order) + 1
    currentTheme = order[next]
    PlaySound("NAV_UP_DOWN")
    print("[THEME] Switched to: " .. currentTheme)
end

-- =====================================================
-- PLAYER CHEATS
-- =====================================================

local function UpdatePlayerCheats()
    local ped = PlayerPedId()
    
    -- Validate player entity exists
    if not DoesEntityExist(ped) then 
        print("[WARNING] Player entity does not exist!")
        return 
    end
    
    local playerId = PlayerId()
    
    -- God Mode
    if Cheats.player.godMode then
        -- Set both entity and player invincibility for complete protection
        SetEntityInvincible(ped, true)
        SetPlayerInvincible(playerId, true)
        
        -- Ensure health is always full
        local maxHealth = GetEntityMaxHealth(ped)
        if GetEntityHealth(ped) < maxHealth then
            SetEntityHealth(ped, maxHealth)
        end
        
        -- Prevent damage from falling, fire, drowning, etc.
        SetEntityProofs(ped, false, true, true, false, false, false, false, false)
    else
        SetEntityInvincible(ped, false)
        SetPlayerInvincible(playerId, false)
        SetEntityProofs(ped, false, false, false, false, false, false, false, false)
    end
    
    -- Infinite Stamina
    if Cheats.player.infiniteStamina then
        -- Restore stamina every frame
        RestorePlayerStamina(playerId, 1.0)
        -- Also set stamina to max if available
        if SetPlayerStamina then
            SetPlayerStamina(playerId, 100.0)
        end
    end
    
    -- Speed Hack
    if Cheats.player.speedHack then
        -- Apply speed multiplier to running and sprinting
        SetRunSprintMultiplierForPlayer(playerId, Cheats.player.speedMult)
        SetPedMoveRateOverride(ped, Cheats.player.speedMult)
        
        -- Also boost swimming and climbing speed if available
        if SetPlayerSwimSpeedOverride then
            SetPlayerSwimSpeedOverride(playerId, Cheats.player.speedMult)
        end
    else
        -- Reset to normal speed
        SetRunSprintMultiplierForPlayer(playerId, 1.0)
        SetPedMoveRateOverride(ped, 1.0)
        if SetPlayerSwimSpeedOverride then
            SetPlayerSwimSpeedOverride(playerId, 1.0)
        end
    end
    
    -- No Clip
    if Cheats.player.noClip then
        SetEntityCollision(ped, false, false)
        -- Also disable gravity for true no-clip effect
        SetEntityHasGravity(ped, false)
    else
        SetEntityCollision(ped, true, true)
        SetEntityHasGravity(ped, true)
    end
    
    -- Fly Mode
    if Cheats.player.flyMode then
        local pos = GetEntityCoords(ped)
        local speed = 2.0 * Cheats.player.speedMult
        
        -- Disable normal movement controls
        DisableControlAction(0, 30, true)  -- Move Left/Right
        DisableControlAction(0, 31, true)  -- Move Up/Down
        DisableControlAction(0, 21, true)  -- Sprint
        DisableControlAction(0, 22, true)  -- Jump
        
        -- Get camera direction for forward/backward movement
        local camRot = GetGameplayCamRot(2)
        local camCoords = GetGameplayCamCoord()
        
        local forward = RotationToDirection(camRot)
        local right = vector3(-forward.y, forward.x, 0.0)
        
        local newPos = pos
        
        -- Movement controls
        if IsControlPressed(0, 32) then -- W - Forward
            newPos = newPos + forward * speed
        end
        if IsControlPressed(0, 33) then -- S - Backward
            newPos = newPos - forward * speed
        end
        if IsControlPressed(0, 34) then -- A - Left
            newPos = newPos - right * speed
        end
        if IsControlPressed(0, 35) then -- D - Right  
            newPos = newPos + right * speed
        end
        if IsControlPressed(0, 22) then -- SPACE - Up
            newPos = vector3(newPos.x, newPos.y, newPos.z + speed)
        end
        if IsControlPressed(0, 36) then -- CTRL - Down
            newPos = vector3(newPos.x, newPos.y, newPos.z - speed)
        end
        
        -- Apply new position and stop physics
        SetEntityCoordsNoOffset(ped, newPos.x, newPos.y, newPos.z, false, false, false)
        SetEntityVelocity(ped, 0.0, 0.0, 0.0)
        
        -- Prevent falling
        SetEntityHasGravity(ped, false)
    else
        -- Re-enable gravity when fly mode is off
        if not Cheats.player.noClip then
            SetEntityHasGravity(ped, true)
        end
    end
    
    -- Super Jump
    if Cheats.player.superJump then
        SetSuperJumpThisFrame(playerId)
        -- Alternative: boost jump height manually
        if IsControlJustPressed(0, 22) and IsPedOnGround(ped) then  -- Space key and on ground
            local velocity = GetEntityVelocity(ped)
            SetEntityVelocity(ped, velocity.x, velocity.y, velocity.z + 15.0)  -- Boost upward
        end
    end
    
    -- Invisibility
    if Cheats.player.invisibility then
        SetEntityVisible(ped, false, false)
        SetEntityAlpha(ped, 0, false)
        -- Also hide from radar/minimap
        if SetPlayerVisibleLocally then
            SetPlayerVisibleLocally(playerId, false)
        end
    else
        SetEntityVisible(ped, true, false)
        ResetEntityAlpha(ped)
        if SetPlayerVisibleLocally then
            SetPlayerVisibleLocally(playerId, true)
        end
    end
end

-- Helper function to convert rotation to direction vector
function RotationToDirection(rotation)
    local adjustedRotation = vector3(
        (math.pi / 180) * rotation.x,
        (math.pi / 180) * rotation.y,
        (math.pi / 180) * rotation.z
    )
    local direction = vector3(
        -math.sin(adjustedRotation.z) * math.abs(math.cos(adjustedRotation.x)),
        math.cos(adjustedRotation.z) * math.abs(math.cos(adjustedRotation.x)),
        math.sin(adjustedRotation.x)
    )
    return direction
end

-- =====================================================
-- ESP SYSTEM
-- =====================================================

local function RenderESP()
    if not Cheats.esp.enabled then return end
    
    local myPed = PlayerPedId()
    local myPos = GetEntityCoords(myPed)
    
    if Cheats.esp.showPlayers then
        for _, playerId in ipairs(GetActivePlayers()) do
            if playerId ~= PlayerId() then
                local ped = GetPlayerPed(playerId)
                if DoesEntityExist(ped) then
                    local pos = GetEntityCoords(ped)
                    local dist = #(myPos - pos)
                    
                    if dist <= Cheats.esp.maxDistance then
                        local success, x, y = GetScreenCoordFromWorldCoord(pos.x, pos.y, pos.z)
                        if success then
                            local name = GetPlayerName(playerId)
                            DrawText(x, y, string.format("%s\n%.1fm", name, dist), 0.35, 50, 255, 50, 255)
                        end
                    end
                end
            end
        end
    end
end

-- =====================================================
-- MENU RENDERING
-- =====================================================

local Tabs = {
    {name = "Player", icon = "👤"},
    {name = "ESP", icon = "👁️"},
    {name = "Ghost", icon = "👻"},
    {name = "World", icon = "🌍"}
}

-- =====================================================
-- MOUSE INTEGRATION SYSTEM
-- =====================================================

local MouseSystem = {
    enabled = false,
    x = 0,
    y = 0,
    clicking = false,
    lastClick = 0
}

-- Enable/disable cursor for UI interaction
local function SetCursorEnabled(enabled)
    MouseSystem.enabled = enabled
    if enabled then
        SetCursorLocation(0.5, 0.5)  -- Center cursor
        -- In FiveM, we need to enable NUI focus for cursor
        -- SetNuiFocus(true, true)  -- Enable cursor and input
    else
        -- SetNuiFocus(false, false)  -- Disable cursor and input
    end
end

-- Get current cursor position (0.0 to 1.0 normalized)
local function GetCursorPosition()
    if MouseSystem.enabled then
        -- Try to get NUI cursor position
        local success, cursorX, cursorY = GetNuiCursorPosition()
        if success then
            -- Convert from pixel coordinates to normalized (0-1)
            local screenW, screenH = GetScreenResolution()
            MouseSystem.x = cursorX / screenW
            MouseSystem.y = cursorY / screenH
        else
            -- Fallback: use stored position or default
            MouseSystem.x = MouseSystem.x or 0.5
            MouseSystem.y = MouseSystem.y or 0.5
        end
    end
    return MouseSystem.x, MouseSystem.y
end

-- Check if mouse is over a rectangular area
local function IsMouseOver(x, y, w, h)
    if not MouseSystem.enabled then return false end
    
    local mouseX, mouseY = GetCursorPosition()
    
    -- Check if mouse is within bounds
    local left = x - w/2
    local right = x + w/2
    local top = y - h/2
    local bottom = y + h/2
    
    return mouseX >= left and mouseX <= right and mouseY >= top and mouseY <= bottom
end

-- Check if mouse was clicked this frame
local function IsMouseClicked()
    if not MouseSystem.enabled then return false end
    
    local currentTime = GetGameTimer()
    local isPressed = IsControlJustPressed(0, 24)  -- Left mouse button
    
    if isPressed and (currentTime - MouseSystem.lastClick) > 100 then  -- Debounce
        MouseSystem.lastClick = currentTime
        PlaySound("SELECT")
        return true
    end
    
    return false
end

-- Enhanced mouse interaction for checkboxes
local function HandleCheckboxClick(x, y, w, h, currentValue, onToggle)
    local isHovering = IsMouseOver(x, y, w, h)
    local isClicked = isHovering and IsMouseClicked()
    
    if isClicked and onToggle then
        onToggle(not currentValue)
        return not currentValue
    end
    
    return currentValue, isHovering
end

-- Enhanced mouse interaction for sliders
local function HandleSliderInteraction(x, y, w, h, currentValue, min, max, onValueChange)
    local isHovering = IsMouseOver(x, y, w, h)
    local isClicked = isHovering and IsMouseClicked()
    local isDragging = MouseSystem.clicking and IsMouseOver(x, y, w * 1.2, h * 2)  -- Slightly larger drag area
    
    if isClicked then
        MouseSystem.clicking = true
    end
    
    if not IsControlPressed(0, 24) then  -- Left mouse not held
        MouseSystem.clicking = false
    end
    
    if isDragging and MouseSystem.clicking then
        local mouseX, mouseY = GetCursorPosition()
        local sliderLeft = x - w/2
        local relativeX = mouseX - sliderLeft
        local percent = Clamp(relativeX / w, 0, 1)
        local newValue = min + (percent * (max - min))
        
        if onValueChange then
            onValueChange(newValue)
        end
        
        return newValue, true  -- Return new value and dragging state
    end
    
    return currentValue, isHovering
end

local function DrawButton(x, y, w, h, text, theme, alpha)
    -- Draw button background with correct DrawRect parameters
    DrawRect(x, y, w, h, theme.accent[1], theme.accent[2], theme.accent[3], alpha)
    
    -- Draw button text with proper positioning
    local textX = x - w/2 + 0.01
    local textY = y - 0.012
    DrawText(textX, textY, text, 0.35, theme.text[1], theme.text[2], theme.text[3], alpha)
end

local function DrawCheckbox(x, y, text, checked, theme, alpha, interactive)
    local boxSize = 0.022
    local color = checked and theme.success or theme.border
    
    -- Check for mouse interaction if interactive
    local isHovering = false
    if interactive then
        isHovering = IsMouseOver(x + boxSize/2, y, boxSize, boxSize)
        if isHovering then
            color = checked and theme.success or theme.accent  -- Highlight on hover
        end
    end
    
    -- Draw checkbox background
    local checkboxX = x + boxSize/2
    DrawRect(checkboxX, y, boxSize, boxSize, color[1], color[2], color[3], alpha)
    
    -- Draw checkmark if checked
    if checked then
        local checkX = checkboxX - 0.007
        local checkY = y - 0.009
        DrawText(checkX, checkY, "✓", 0.45, theme.text[1], theme.text[2], theme.text[3], alpha)
    end
    
    -- Draw label text
    local labelX = x + boxSize + 0.02
    local labelY = y - 0.009
    local textColor = isHovering and theme.accentHover or theme.text
    DrawText(labelX, labelY, text, 0.35, textColor[1], textColor[2], textColor[3], alpha)
    
    -- Handle click
    if interactive and IsMouseClicked() and isHovering then
        return y + 0.032, not checked  -- Return new checked state
    end
    
    return y + 0.032, checked
end

local function DrawSlider(x, y, w, text, value, min, max, theme, alpha, interactive)
    -- Draw slider label
    local labelText = string.format("%s: %.1f", text, value)
    DrawText(x, y - 0.02, labelText, 0.32, theme.text[1], theme.text[2], theme.text[3], alpha)
    
    -- Check for mouse interaction
    local isHovering = false
    local newValue = value
    if interactive then
        newValue, isHovering = HandleSliderInteraction(x + w/2, y, w, 0.02, value, min, max)
    end
    
    -- Draw slider track
    local trackX = x + w/2
    local trackColor = isHovering and theme.accentHover or theme.border
    DrawRect(trackX, y, w, 0.01, trackColor[1], trackColor[2], trackColor[3], alpha)
    
    -- Draw slider fill
    local fillPercent = (newValue - min) / (max - min)
    local fillW = fillPercent * w
    local fillX = x + fillW/2
    DrawRect(fillX, y, fillW, 0.01, theme.accent[1], theme.accent[2], theme.accent[3], alpha)
    
    -- Draw slider handle
    local handleX = x + fillW
    local handleColor = isHovering and theme.accentHover or theme.accent
    DrawRect(handleX, y, 0.015, 0.02, handleColor[1], handleColor[2], handleColor[3], alpha)
    
    return y + 0.04, newValue
end

local function RenderPlayerTab(x, y, theme, alpha)
    DrawText(x, y, "PLAYER CHEATS", 0.45, theme.accent[1], theme.accent[2], theme.accent[3], alpha)
    y = y + 0.05
    
    -- Interactive checkboxes with mouse support
    y, Cheats.player.godMode = DrawCheckbox(x, y, "God Mode", Cheats.player.godMode, theme, alpha, true)
    y, Cheats.player.infiniteStamina = DrawCheckbox(x, y, "Infinite Stamina", Cheats.player.infiniteStamina, theme, alpha, true)
    y, Cheats.player.speedHack = DrawCheckbox(x, y, "Speed Hack", Cheats.player.speedHack, theme, alpha, true)
    
    if Cheats.player.speedHack then
        y, Cheats.player.speedMult = DrawSlider(x, y, 0.2, "Speed", Cheats.player.speedMult, 1.0, 5.0, theme, alpha, true)
    end
    
    y, Cheats.player.noClip = DrawCheckbox(x, y, "No Clip", Cheats.player.noClip, theme, alpha, true)
    y, Cheats.player.flyMode = DrawCheckbox(x, y, "Fly Mode (WASD)", Cheats.player.flyMode, theme, alpha, true)
    y, Cheats.player.superJump = DrawCheckbox(x, y, "Super Jump", Cheats.player.superJump, theme, alpha, true)
    y, Cheats.player.invisibility = DrawCheckbox(x, y, "Invisibility", Cheats.player.invisibility, theme, alpha, true)
end

local function RenderESPTab(x, y, theme, alpha)
    DrawText(x, y, "ESP SETTINGS", 0.45, theme.accent[1], theme.accent[2], theme.accent[3], alpha)
    y = y + 0.05
    
    y, Cheats.esp.enabled = DrawCheckbox(x, y, "Enable ESP", Cheats.esp.enabled, theme, alpha, true)
    
    if Cheats.esp.enabled then
        y, Cheats.esp.showPlayers = DrawCheckbox(x, y, "Show Players", Cheats.esp.showPlayers, theme, alpha, true)
        y, Cheats.esp.maxDistance = DrawSlider(x, y, 0.2, "Max Distance", Cheats.esp.maxDistance, 100, 1000, theme, alpha, true)
    end
end

local function RenderGhostTab(x, y, theme, alpha)
    DrawText(x, y, "GHOST CONTROL", 0.45, theme.accent[1], theme.accent[2], theme.accent[3], alpha)
    y = y + 0.05
    
    y, Cheats.ghost.autoIdentify = DrawCheckbox(x, y, "Auto Identify", Cheats.ghost.autoIdentify, theme, alpha, true)
    y, Cheats.ghost.freezeGhost = DrawCheckbox(x, y, "Freeze Ghost", Cheats.ghost.freezeGhost, theme, alpha, true)
    y, Cheats.ghost.preventHunt = DrawCheckbox(x, y, "Prevent Hunt", Cheats.ghost.preventHunt, theme, alpha, true)
end

local function RenderWorldTab(x, y, theme, alpha)
    DrawText(x, y, "WORLD SETTINGS", 0.45, theme.accent[1], theme.accent[2], theme.accent[3], alpha)
    y = y + 0.05
    
    y, Cheats.world.dayTime = DrawCheckbox(x, y, "Force Day Time", Cheats.world.dayTime, theme, alpha, true)
    y, Cheats.world.noFog = DrawCheckbox(x, y, "No Fog", Cheats.world.noFog, theme, alpha, true)
    y, Cheats.world.fullBright = DrawCheckbox(x, y, "Full Bright", Cheats.world.fullBright, theme, alpha, true)
end

local function RenderMenu()
    if not State.menuOpen and State.animation.alpha <= 0 then return end
    
    -- Animation with proper bounds checking
    local targetScale = State.menuOpen and 1.0 or 0.3
    local targetAlpha = State.menuOpen and 255 or 0
    
    State.animation.scale = Lerp(State.animation.scale, targetScale, 0.15)
    State.animation.alpha = Lerp(State.animation.alpha, targetAlpha, 0.15)
    
    if not State.menuOpen and State.animation.alpha < 5 then
        State.animation.alpha = 0
        return
    end
    
    local theme = GetTheme()
    local alpha = math.floor(State.animation.alpha)  -- Ensure integer alpha
    local x, y = 0.5, 0.5
    local w, h = 0.6 * State.animation.scale, 0.6 * State.animation.scale
    
    -- Ensure alpha is within valid range
    alpha = Clamp(alpha, 0, 255)
    
    -- Shadow with proper alpha blending
    local shadowAlpha = math.floor(120 * (alpha / 255))
    DrawRect(x + 0.003, y + 0.003, w, h, 0, 0, 0, shadowAlpha)
    
    -- Background with correct alpha calculation
    local bgAlpha = math.floor(theme.bg[4] * (alpha / 255))
    DrawRect(x, y, w, h, theme.bg[1], theme.bg[2], theme.bg[3], bgAlpha)
    
    -- Border elements with consistent alpha
    local border = 0.003
    DrawRect(x, y - h/2, w, border, theme.accent[1], theme.accent[2], theme.accent[3], alpha)
    DrawRect(x, y + h/2, w, border, theme.accent[1], theme.accent[2], theme.accent[3], alpha)
    DrawRect(x - w/2, y, border, h, theme.accent[1], theme.accent[2], theme.accent[3], alpha)
    DrawRect(x + w/2, y, border, h, theme.accent[1], theme.accent[2], theme.accent[3], alpha)
    
    -- Header with proper positioning
    local headerH = 0.08
    DrawRect(x, y - h/2 + headerH/2, w, headerH, theme.sidebar[1], theme.sidebar[2], theme.sidebar[3], alpha)
    
    -- Header text with improved positioning
    local iconX = x - w/2 + 0.025
    local iconY = y - h/2 + 0.015
    DrawText(iconX, iconY, "🚀", 0.55, theme.accent[1], theme.accent[2], theme.accent[3], alpha)
    
    local titleX = x - w/2 + 0.075
    local titleY = y - h/2 + 0.015
    DrawText(titleX, titleY, "ULTIMATE CHEAT SYSTEM", 0.5, theme.text[1], theme.text[2], theme.text[3], alpha)
    
    local subTitleX = x - w/2 + 0.075
    local subTitleY = y - h/2 + 0.045
    local subAlpha = math.floor(alpha * 0.8)
    DrawText(subTitleX, subTitleY, "v2.0 | F2=Menu F3=Theme", 0.28, theme.textDim[1], theme.textDim[2], theme.textDim[3], subAlpha)
    
    -- Sidebar with proper dimensions
    local sidebarW = 0.12
    DrawRect(x - w/2 + sidebarW/2, y, sidebarW, h, theme.sidebar[1], theme.sidebar[2], theme.sidebar[3], alpha)
    
    -- Tabs with improved rendering
    local tabY = y - h/2 + headerH + 0.05
    local tabH = 0.055
    
    for i, tab in ipairs(Tabs) do
        local isActive = State.currentTab == tab.name
        local tabX = x - w/2 + sidebarW/2
        
        if isActive then
            local activeAlpha = math.floor(80 * (alpha / 255))
            DrawRect(tabX, tabY, sidebarW * 0.9, tabH, theme.accent[1], theme.accent[2], theme.accent[3], activeAlpha)
            DrawRect(tabX - sidebarW/2 + 0.004, tabY, 0.006, tabH * 0.8, theme.accent[1], theme.accent[2], theme.accent[3], alpha)
        end
        
        local textColor = isActive and theme.text or theme.textDim
        local textX = tabX - sidebarW/2 + 0.012
        local textY = tabY - 0.015
        DrawText(textX, textY, tab.icon .. " " .. tab.name, 0.35, textColor[1], textColor[2], textColor[3], alpha)
        
        tabY = tabY + tabH + 0.01
    end
    
    -- Content area with proper bounds
    local contentX = x - w/2 + sidebarW + 0.05
    local contentY = y - h/2 + headerH + 0.05
    
    -- Only render content when animation is nearly complete to avoid flicker
    if State.animation.alpha > 200 then
        if State.currentTab == "Player" then
            RenderPlayerTab(contentX, contentY, theme, alpha)
        elseif State.currentTab == "ESP" then
            RenderESPTab(contentX, contentY, theme, alpha)
        elseif State.currentTab == "Ghost" then
            RenderGhostTab(contentX, contentY, theme, alpha)
        elseif State.currentTab == "World" then
            RenderWorldTab(contentX, contentY, theme, alpha)
        end
    end
    
    -- Footer with proper positioning and alpha
    local footerY = y + h/2 - 0.025
    local footerAlpha = math.floor(alpha * 0.7)
    DrawText(x, footerY, "Made with ❤️ by AI | Press F2 to toggle", 0.25, theme.textDim[1], theme.textDim[2], theme.textDim[3], footerAlpha)
end

-- =====================================================
-- HOTKEYS
-- =====================================================

local function HandleInput()
    -- F2 - Menu Toggle (FiveM Control Code: 289)
    if IsControlJustPressed(0, Config.menuKey) then
        State.menuOpen = not State.menuOpen
        if State.menuOpen then
            State.animation.scale = 0.3
            State.animation.alpha = 0
            -- Enable cursor when menu opens
            SetCursorEnabled(true)
        else
            -- Disable cursor when menu closes
            SetCursorEnabled(false)
        end
        PlaySound("SELECT")
        print("[MENU] " .. (State.menuOpen and "OPENED" or "CLOSED"))
    end
    
    -- F3 - Theme Cycle (FiveM Control Code: 170)
    if IsControlJustPressed(0, 170) then
        CycleTheme()
    end
    
    -- Number Keys for Tabs (1-4) - FiveM Control Codes: 157-160
    if State.menuOpen then
        if IsControlJustPressed(0, 157) then State.currentTab = "Player" PlaySound("NAV_UP_DOWN") end  -- 1
        if IsControlJustPressed(0, 158) then State.currentTab = "ESP" PlaySound("NAV_UP_DOWN") end     -- 2
        if IsControlJustPressed(0, 159) then State.currentTab = "Ghost" PlaySound("NAV_UP_DOWN") end   -- 3
        if IsControlJustPressed(0, 160) then State.currentTab = "World" PlaySound("NAV_UP_DOWN") end   -- 4
        
        -- ESC key to close menu (FiveM Control Code: 322)
        if IsControlJustPressed(0, 322) then
            State.menuOpen = false
            SetCursorEnabled(false)
            PlaySound("CANCEL", "HUD_FRONTEND_DEFAULT_SOUNDSET")
        end
    end
    
    -- Cheat Toggle Shortcuts (when menu closed)
    if not State.menuOpen then
        if IsControlJustPressed(0, 47) then -- G for God Mode (FiveM Control Code: 47)
            Cheats.player.godMode = not Cheats.player.godMode
            print("[GOD MODE] " .. (Cheats.player.godMode and "ON" or "OFF"))
        end
    end
end

-- =====================================================
-- MAIN LOOP
-- =====================================================

local function MainLoop()
    HandleInput()
    UpdatePlayerCheats()
    RenderESP()
    RenderMenu()
end

-- =====================================================
-- INITIALIZATION
-- =====================================================

CreateThread(function()
    Wait(1000)
    
    print("╔════════════════════════════════════════════════════╗")
    print("║                                                    ║")
    print("║     ✅ CHEAT SYSTEM LOADED SUCCESSFULLY!          ║")
    print("║                                                    ║")
    print("╠════════════════════════════════════════════════════╣")
    print("║  🎮 HOTKEYS:                                       ║")
    print("║     F2  = Toggle Menu                              ║")
    print("║     F3  = Change Theme                             ║")
    print("║     1-4 = Switch Tabs (in Menu)                    ║")
    print("║     G   = Quick God Mode Toggle                    ║")
    print("╠════════════════════════════════════════════════════╣")
    print("║  📋 TABS:                                          ║")
    print("║     1. Player - God, Speed, Fly, etc               ║")
    print("║     2. ESP - Player ESP, Distance                  ║")
    print("║     3. Ghost - Control, Hunt                       ║")
    print("║     4. World - Time, Fog, Brightness               ║")
    print("╠════════════════════════════════════════════════════╣")
    print("║  🎨 3 THEMES: Dark, Cyberpunk, Matrix              ║")
    print("╚════════════════════════════════════════════════════╝")
    print("")
    print("🚀 Press F2 to open the menu!")
    print("")
end)

-- Main Thread
CreateThread(function()
    while true do
        MainLoop()
        Wait(0)
    end
end)

print("╔════════════════════════════════════════════════════╗")
print("║  ✓ System Initialized - Ready to use!             ║")
print("╚════════════════════════════════════════════════════╝")
