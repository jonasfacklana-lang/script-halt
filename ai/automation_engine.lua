-- AutomationEngine Module
local AutomationEngine = {initialized = false}
function AutomationEngine.init() AutomationEngine.initialized = true _G.CheatUtils.info("AutomationEngine initialized") return true end
_G.CheatSystem.registerModule("AutomationEngine", AutomationEngine)
return AutomationEngine
