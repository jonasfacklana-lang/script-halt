-- LightingSystem Module
local LightingSystem = {initialized = false}
function LightingSystem.init() LightingSystem.initialized = true _G.CheatUtils.info("LightingSystem initialized") return true end
_G.CheatSystem.registerModule("LightingSystem", LightingSystem)
return LightingSystem
