-- =====================================================
-- NOTIFICATION SYSTEM - Toast Notifications
-- =====================================================

local NotificationSystem = {
    initialized = false,
    notifications = {},
    maxNotifications = 5,
    defaultDuration = 3000
}

function NotificationSystem.init()
    if NotificationSystem.initialized then return true end
    NotificationSystem.initialized = true
    _G.CheatUtils.info("NotificationSystem initialized")
    return true
end

function NotificationSystem.show(text, type, duration)
    type = type or "info"
    duration = duration or NotificationSystem.defaultDuration
    
    local notification = {
        text = text,
        type = type,
        startTime = GetGameTimer(),
        duration = duration,
        alpha = 0,
        slideX = 0
    }
    
    table.insert(NotificationSystem.notifications, notification)
    
    -- Remove old notifications if too many
    while #NotificationSystem.notifications > NotificationSystem.maxNotifications do
        table.remove(NotificationSystem.notifications, 1)
    end
    
    _G.CheatUtils.debug("Notification: [%s] %s", type, text)
end

function NotificationSystem.update()
    local toRemove = {}
    
    for i, notif in ipairs(NotificationSystem.notifications) do
        local elapsed = GetGameTimer() - notif.startTime
        local t = elapsed / notif.duration
        
        -- Animation
        if t < 0.15 then
            notif.alpha = t / 0.15
            notif.slideX = 0.3 * (1 - notif.alpha)
        elseif t > 0.85 then
            notif.alpha = 1 - ((t - 0.85) / 0.15)
            notif.slideX = 0.2 * (1 - notif.alpha)
        else
            notif.alpha = 1
            notif.slideX = 0
        end
        
        if t >= 1 then
            table.insert(toRemove, i)
        end
    end
    
    -- Remove expired
    for i = #toRemove, 1, -1 do
        table.remove(NotificationSystem.notifications, toRemove[i])
    end
end

function NotificationSystem.render()
    local themeManager = _G.CheatSystem.getModule("ThemeManager")
    if not themeManager then return end
    
    local theme = themeManager.getCurrentTheme()
    local y = 0.05
    
    for _, notif in ipairs(NotificationSystem.notifications) do
        local xPos = 0.85 + (notif.slideX or 0)
        local width = 0.28
        local height = 0.055
        local alpha = math.floor((notif.alpha or 0) * 255)
        
        -- Get color
        local color = theme.colors.accent
        if notif.type == "success" then color = theme.colors.success
        elseif notif.type == "danger" then color = theme.colors.danger
        elseif notif.type == "warning" then color = theme.colors.warning
        elseif notif.type == "info" then color = theme.colors.info
        end
        
        -- Shadow
        DrawRect(xPos + 0.003, y + 0.003, width, height, 0, 0, 0, alpha * 0.5)
        
        -- Background
        DrawRect(xPos, y, width, height, theme.colors.sidebar[1], theme.colors.sidebar[2], theme.colors.sidebar[3], alpha)
        
        -- Border
        DrawRect(xPos - width/2 + 0.005, y, 0.01, height * 0.8, color[1], color[2], color[3], alpha)
        
        -- Text
        SetTextFont(4)
        SetTextProportional(1)
        SetTextScale(0.0, 0.36)
        SetTextColour(theme.colors.text[1], theme.colors.text[2], theme.colors.text[3], alpha)
        SetTextEntry("STRING")
        AddTextComponentString(notif.text)
        DrawText(xPos - width/2 + 0.055, y - 0.014)
        
        y = y + height + 0.012
    end
end

_G.CheatSystem.registerModule("NotificationSystem", NotificationSystem)
return NotificationSystem
