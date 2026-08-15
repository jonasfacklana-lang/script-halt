-- =====================================================
-- ESP RENDERER - Main ESP Rendering Coordinator
-- =====================================================

local ESPRenderer = {
    initialized = false
}

function ESPRenderer.init()
    if ESPRenderer.initialized then return true end
    ESPRenderer.initialized = true
    _G.CheatUtils.info("ESPRenderer initialized")
    return true
end

function ESPRenderer.render()
    local playerESP = _G.CheatSystem.getModule("PlayerESP")
    local entityESP = _G.CheatSystem.getModule("EntityESP")
    
    if playerESP then playerESP.render() end
    if entityESP then entityESP.render() end
end

_G.CheatSystem.registerModule("ESPRenderer", ESPRenderer)
return ESPRenderer
