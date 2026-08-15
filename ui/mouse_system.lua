-- =====================================================
-- MOUSE SYSTEM - Advanced Mouse Integration
-- =====================================================

local MouseSystem = {
    initialized = false,
    enabled = false,
    
    -- Mouse state
    position = {x = 0.5, y = 0.5},
    lastPosition = {x = 0.5, y = 0.5},
    
    -- Click state
    clicking = false,
    clickStart = {x = 0, y = 0},
    clickTime = 0,
    lastClickTime = 0,
    doubleClickThreshold = 300,
    
    -- Drag state
    dragging = false,
    dragStart = {x = 0, y = 0},
    dragThreshold = 0.01,
    dragTarget = nil,
    
    -- Hover state
    hoveredElement = nil,
    hoverStartTime = 0,
    tooltipDelay = 500,
    
    -- Scroll state
    scrollDelta = 0,
    
    -- Event listeners
    clickListeners = {},
    dragListeners = {},
    hoverListeners = {},
    scrollListeners = {}
}

-- =====================================================
-- INITIALIZATION
-- =====================================================

function MouseSystem.init()
    if MouseSystem.initialized then
        return true
    end
    
    MouseSystem.initialized = true
    _G.CheatUtils.info("MouseSystem initialized")
    
    return true
end

function MouseSystem.enable()
    MouseSystem.enabled = true
    
    -- Enable NUI cursor in FiveM
    if SetNuiFocus then
        SetNuiFocus(true, true)
    end
    
    -- Set cursor to center
    MouseSystem.setCursorPosition(0.5, 0.5)
    
    _G.CheatUtils.debug("Mouse system enabled")
end

function MouseSystem.disable()
    MouseSystem.enabled = false
    
    -- Disable NUI cursor
    if SetNuiFocus then
        SetNuiFocus(false, false)
    end
    
    -- Reset states
    MouseSystem.clicking = false
    MouseSystem.dragging = false
    MouseSystem.hoveredElement = nil
    MouseSystem.dragTarget = nil
    
    _G.CheatUtils.debug("Mouse system disabled")
end

-- =====================================================
-- POSITION MANAGEMENT
-- =====================================================

function MouseSystem.updatePosition()
    if not MouseSystem.enabled then return end
    
    -- Store last position
    MouseSystem.lastPosition.x = MouseSystem.position.x
    MouseSystem.lastPosition.y = MouseSystem.position.y
    
    -- Try multiple methods to get cursor position
    local success = false
    local x, y = 0.5, 0.5
    
    -- Method 1: NUI cursor position
    if GetNuiCursorPosition then
        local nuiSuccess, nuiX, nuiY = GetNuiCursorPosition()
        if nuiSuccess then
            local resX, resY = GetActiveScreenResolution()
            x = nuiX / resX
            y = nuiY / resY
            success = true
        end
    end
    
    -- Method 2: Fallback to stored position
    if not success then
        x = MouseSystem.position.x
        y = MouseSystem.position.y
    end
    
    -- Clamp to screen bounds
    MouseSystem.position.x = _G.CheatUtils.clamp(x, 0, 1)
    MouseSystem.position.y = _G.CheatUtils.clamp(y, 0, 1)
end

function MouseSystem.getPosition()
    return MouseSystem.position.x, MouseSystem.position.y
end

function MouseSystem.getLastPosition()
    return MouseSystem.lastPosition.x, MouseSystem.lastPosition.y
end

function MouseSystem.setCursorPosition(x, y)
    if SetCursorLocation then
        SetCursorLocation(x, y)
    end
    
    MouseSystem.position.x = _G.CheatUtils.clamp(x, 0, 1)
    MouseSystem.position.y = _G.CheatUtils.clamp(y, 0, 1)
end

-- =====================================================
-- CLICK HANDLING
-- =====================================================

function MouseSystem.updateClicks()
    if not MouseSystem.enabled then return end
    
    local currentTime = GetGameTimer()
    local isPressed = IsControlPressed(0, 24) -- Left mouse button
    local justPressed = IsControlJustPressed(0, 24)
    local justReleased = IsControlJustReleased(0, 24)
    
    -- Handle click start
    if justPressed then
        MouseSystem.clicking = true
        MouseSystem.clickStart.x = MouseSystem.position.x
        MouseSystem.clickStart.y = MouseSystem.position.y
        MouseSystem.clickTime = currentTime
        
        -- Check for double click
        local timeSinceLastClick = currentTime - MouseSystem.lastClickTime
        local isDoubleClick = timeSinceLastClick < MouseSystem.doubleClickThreshold
        
        -- Notify click listeners
        MouseSystem.notifyClickListeners("press", MouseSystem.position.x, MouseSystem.position.y, isDoubleClick)
    end
    
    -- Handle click end
    if justReleased then
        local clickDuration = currentTime - MouseSystem.clickTime
        local distance = MouseSystem.getDistance(MouseSystem.clickStart, MouseSystem.position)
        
        -- Determine if this was a click or drag
        if distance < MouseSystem.dragThreshold and clickDuration < 1000 then
            -- It's a click
            MouseSystem.notifyClickListeners("click", MouseSystem.position.x, MouseSystem.position.y, false)
        end
        
        MouseSystem.clicking = false
        MouseSystem.dragging = false
        MouseSystem.dragTarget = nil
        MouseSystem.lastClickTime = currentTime
        
        -- Notify release listeners
        MouseSystem.notifyClickListeners("release", MouseSystem.position.x, MouseSystem.position.y, false)
    end
    
    -- Handle dragging
    if MouseSystem.clicking and not MouseSystem.dragging then
        local distance = MouseSystem.getDistance(MouseSystem.clickStart, MouseSystem.position)
        if distance > MouseSystem.dragThreshold then
            MouseSystem.dragging = true
            MouseSystem.dragStart.x = MouseSystem.clickStart.x
            MouseSystem.dragStart.y = MouseSystem.clickStart.y
            
            -- Notify drag start
            MouseSystem.notifyDragListeners("start", MouseSystem.dragStart.x, MouseSystem.dragStart.y)
        end
    end
    
    -- Update dragging
    if MouseSystem.dragging then
        MouseSystem.notifyDragListeners("drag", MouseSystem.position.x, MouseSystem.position.y)
    end
end

-- =====================================================
-- HOVER HANDLING
-- =====================================================

function MouseSystem.updateHover()
    if not MouseSystem.enabled then return end
    
    local currentTime = GetGameTimer()
    
    -- Check if mouse moved
    local moved = MouseSystem.getDistance(MouseSystem.position, MouseSystem.lastPosition) > 0.001
    
    if moved then
        -- Reset hover state if mouse moved
        if MouseSystem.hoveredElement then
            MouseSystem.notifyHoverListeners("exit", MouseSystem.hoveredElement)
            MouseSystem.hoveredElement = nil
        end
        MouseSystem.hoverStartTime = currentTime
    end
    
    -- Update hover time for tooltips
    if not moved and MouseSystem.hoveredElement then
        local hoverTime = currentTime - MouseSystem.hoverStartTime
        if hoverTime > MouseSystem.tooltipDelay then
            MouseSystem.notifyHoverListeners("tooltip", MouseSystem.hoveredElement)
        end
    end
end

-- =====================================================
-- SCROLL HANDLING
-- =====================================================

function MouseSystem.updateScroll()
    if not MouseSystem.enabled then return end
    
    -- Check for scroll wheel input
    local scrollUp = IsControlJustPressed(0, 241) -- Mouse wheel up
    local scrollDown = IsControlJustPressed(0, 242) -- Mouse wheel down
    
    if scrollUp then
        MouseSystem.scrollDelta = 1
        MouseSystem.notifyScrollListeners("up", 1)
    elseif scrollDown then
        MouseSystem.scrollDelta = -1
        MouseSystem.notifyScrollListeners("down", -1)
    else
        MouseSystem.scrollDelta = 0
    end
end

-- =====================================================
-- HIT TESTING
-- =====================================================

function MouseSystem.isMouseOver(x, y, width, height)
    if not MouseSystem.enabled then return false end
    
    local mouseX, mouseY = MouseSystem.getPosition()
    
    local left = x - width / 2
    local right = x + width / 2
    local top = y - height / 2
    local bottom = y + height / 2
    
    return mouseX >= left and mouseX <= right and mouseY >= top and mouseY <= bottom
end

function MouseSystem.isMouseOverRect(rect)
    return MouseSystem.isMouseOver(rect.x, rect.y, rect.width, rect.height)
end

function MouseSystem.isMouseOverCircle(x, y, radius)
    if not MouseSystem.enabled then return false end
    
    local mouseX, mouseY = MouseSystem.getPosition()
    local distance = math.sqrt((mouseX - x)^2 + (mouseY - y)^2)
    
    return distance <= radius
end

function MouseSystem.getMouseOverElement(elements)
    if not MouseSystem.enabled then return nil end
    
    -- Check elements in reverse order (top to bottom)
    for i = #elements, 1, -1 do
        local element = elements[i]
        if element.visible ~= false then
            if MouseSystem.isMouseOver(element.x, element.y, element.width, element.height) then
                return element
            end
        end
    end
    
    return nil
end

-- =====================================================
-- INTERACTION HELPERS
-- =====================================================

function MouseSystem.handleButtonClick(x, y, width, height, onClick)
    if not MouseSystem.enabled then return false end
    
    local isOver = MouseSystem.isMouseOver(x, y, width, height)
    local clicked = isOver and MouseSystem.wasClicked()
    
    if clicked and onClick then
        onClick()
    end
    
    return clicked, isOver
end

function MouseSystem.handleCheckboxClick(x, y, size, currentValue, onChange)
    if not MouseSystem.enabled then return currentValue, false end
    
    local isOver = MouseSystem.isMouseOver(x, y, size, size)
    local clicked = isOver and MouseSystem.wasClicked()
    
    if clicked and onChange then
        local newValue = not currentValue
        onChange(newValue)
        return newValue, isOver
    end
    
    return currentValue, isOver
end

function MouseSystem.handleSliderDrag(x, y, width, height, currentValue, minValue, maxValue, onChange)
    if not MouseSystem.enabled then return currentValue, false end
    
    local isOver = MouseSystem.isMouseOver(x, y, width, height)
    local isDragging = isOver and MouseSystem.isDragging()
    
    if isDragging and onChange then
        local mouseX = MouseSystem.position.x
        local sliderLeft = x - width / 2
        local relativeX = mouseX - sliderLeft
        local percent = _G.CheatUtils.clamp(relativeX / width, 0, 1)
        local newValue = minValue + (percent * (maxValue - minValue))
        
        onChange(newValue)
        return newValue, isOver
    end
    
    return currentValue, isOver
end

-- =====================================================
-- EVENT LISTENERS
-- =====================================================

function MouseSystem.addClickListener(id, callback)
    MouseSystem.clickListeners[id] = callback
end

function MouseSystem.removeClickListener(id)
    MouseSystem.clickListeners[id] = nil
end

function MouseSystem.notifyClickListeners(eventType, x, y, isDoubleClick)
    for id, callback in pairs(MouseSystem.clickListeners) do
        local success, error = pcall(callback, eventType, x, y, isDoubleClick)
        if not success then
            _G.CheatUtils.error("Error in click listener %s: %s", id, error)
        end
    end
end

function MouseSystem.addDragListener(id, callback)
    MouseSystem.dragListeners[id] = callback
end

function MouseSystem.removeDragListener(id)
    MouseSystem.dragListeners[id] = nil
end

function MouseSystem.notifyDragListeners(eventType, x, y)
    for id, callback in pairs(MouseSystem.dragListeners) do
        local success, error = pcall(callback, eventType, x, y)
        if not success then
            _G.CheatUtils.error("Error in drag listener %s: %s", id, error)
        end
    end
end

function MouseSystem.addHoverListener(id, callback)
    MouseSystem.hoverListeners[id] = callback
end

function MouseSystem.removeHoverListener(id)
    MouseSystem.hoverListeners[id] = nil
end

function MouseSystem.notifyHoverListeners(eventType, element)
    for id, callback in pairs(MouseSystem.hoverListeners) do
        local success, error = pcall(callback, eventType, element)
        if not success then
            _G.CheatUtils.error("Error in hover listener %s: %s", id, error)
        end
    end
end

function MouseSystem.addScrollListener(id, callback)
    MouseSystem.scrollListeners[id] = callback
end

function MouseSystem.removeScrollListener(id)
    MouseSystem.scrollListeners[id] = nil
end

function MouseSystem.notifyScrollListeners(direction, delta)
    for id, callback in pairs(MouseSystem.scrollListeners) do
        local success, error = pcall(callback, direction, delta)
        if not success then
            _G.CheatUtils.error("Error in scroll listener %s: %s", id, error)
        end
    end
end

-- =====================================================
-- UTILITY FUNCTIONS
-- =====================================================

function MouseSystem.getDistance(pos1, pos2)
    local dx = pos1.x - pos2.x
    local dy = pos1.y - pos2.y
    return math.sqrt(dx*dx + dy*dy)
end

function MouseSystem.wasClicked()
    return IsControlJustReleased(0, 24) and MouseSystem.enabled
end

function MouseSystem.isClicking()
    return MouseSystem.clicking
end

function MouseSystem.isDragging()
    return MouseSystem.dragging
end

function MouseSystem.getDragDistance()
    if not MouseSystem.dragging then return 0 end
    
    return MouseSystem.getDistance(MouseSystem.dragStart, MouseSystem.position)
end

function MouseSystem.getScrollDelta()
    return MouseSystem.scrollDelta
end

-- =====================================================
-- MODULE UPDATE
-- =====================================================

MouseSystem.update = function()
    if not MouseSystem.enabled then return end
    
    MouseSystem.updatePosition()
    MouseSystem.updateClicks()
    MouseSystem.updateHover()
    MouseSystem.updateScroll()
    
    -- Update state manager
    local stateManager = _G.CheatSystem.getModule("StateManager")
    if stateManager then
        stateManager.set("input.mouse.position", MouseSystem.position)
        stateManager.set("input.mouse.clicking", MouseSystem.clicking)
        stateManager.set("input.mouse.dragging", MouseSystem.dragging)
        stateManager.set("input.mouse.scrolling", MouseSystem.scrollDelta)
    end
end

-- =====================================================
-- MODULE REGISTRATION
-- =====================================================

_G.CheatSystem.registerModule("MouseSystem", MouseSystem)

return MouseSystem